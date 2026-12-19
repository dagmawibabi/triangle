import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:handy_tdlib/api.dart' as td;

import '../../../app/theme.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../ai/data/ai.dart';
import '../../ai/data/decision_settings.dart';
import '../../../infrastructure/telegram/telegram_client.dart';
import '../../chat/presentation/widgets/tool_card.dart';
import '../../integrations/integrations_store.dart';
import '../../telegram/data/telegram_tools.dart';
import '../../telegram/presentation/chat_actions.dart' show confirmAction;
import '../data/settings.dart';
import 'apps_screen.dart';
import 'cloud_settings.dart';
import '../../development/development_screen.dart';
import 'settings_screen.dart' show SettingsScreen, SettingsSection;
import 'telegram_tab.dart';
import '../../../infrastructure/telegram/accounts.dart';
import '../../account/account_switcher.dart';
import '../../telegram/data/account_tools.dart';

/// The kinds of tools Settings → Tools switches between.
enum ToolGroup {
  telegram('Telegram', Icons.send_rounded),
  explore('Explore', Icons.explore_outlined),
  apps('Apps & web', Icons.hub_outlined),
  development('Development', Icons.terminal_rounded),
  device('Device', Icons.phone_android_rounded);

  const ToolGroup(this.label, this.icon);
  final String label;
  final IconData icon;

  bool has(TelegramTool t) => switch (this) {
    ToolGroup.explore => t.category.isExplore,
    ToolGroup.apps => t.category.onAppsScreen && !t.category.isDevelopment && !t.category.isExplore,
    ToolGroup.development => t.category.isDevelopment,
    ToolGroup.device => (t.category == ToolCategory.device || t.category == ToolCategory.code),
    ToolGroup.telegram => !t.category.onAppsScreen && !t.category.isExplore && t.category != ToolCategory.device && t.category != ToolCategory.code,
  };
}

List<TelegramTool> toolsIn(ToolGroup group) => [
  for (final t in telegramTools)
    if (group.has(t)) t,
];

/// The account whose own tool switches the page edits; null for the
/// switches every account shares. Overridden by [ToolsScreen].
final toolScopeProvider = Provider<String?>((ref) => null, dependencies: const []);

/// The tool switches in scope: one account's, or all accounts'.
///
/// With an account picked, a switch changes that account only: the first
/// change gives it its own copy of the switches. With "All accounts", a
/// switch changes every account, those with their own copies included.
class ToolSwitches {
  ToolSwitches._(this._ref, this.settings, this.account, this.accounts);

  factory ToolSwitches.of(WidgetRef ref) {
    final id = ref.watch(toolScopeProvider);
    final accounts = ref.watch(accountsProvider);
    return ToolSwitches._(ref, ref.watch(settingsProvider), id == null ? null : accounts.byId(id), accounts);
  }

  final WidgetRef _ref;
  final AppSettings settings;
  final AccountsState accounts;

  /// The account being edited, or null for all of them.
  final TelegramAccount? account;

  AccountsController get _ctl => _ref.read(accountsProvider.notifier);

  bool editable(TelegramTool t) => true;

  bool _ownChoice(TelegramAccount a, TelegramTool t) =>
      t.destructive ? a.enabledDangerTools!.contains(t.name) : !a.disabledTools!.contains(t.name);

  bool chosen(TelegramTool t) => account != null && account!.customTools
      ? _ownChoice(account!, t)
      : settings.toolChosen(t.name, destructive: t.destructive);

  bool on(TelegramTool t) => account == null ? t.isOn(settings) : toolOnFor(t, settings, account!);

  /// Gives [a] its own switches (a copy of the shared ones) if it has none.
  void _ensureOwn(TelegramAccount a) {
    if (!a.customTools) {
      _ctl.setCustomTools(a.id, true, disabled: settings.disabledTools, danger: settings.enabledDangerTools);
    }
  }

  Future<void> set(TelegramTool t, bool enabled) => setAll([t], enabled);

  Future<void> setAll(Iterable<TelegramTool> tools, bool enabled) async {
    final list = tools.toList();
    if (account != null) {
      _ensureOwn(account!);
      for (final t in list) {
        _ctl.setAccountTool(account!.id, t.name, enabled, destructive: t.destructive);
      }
      return;
    }
    // All accounts: the shared switches, and every account's own copy.
    for (final a in accounts.accounts.where((a) => a.customTools)) {
      for (final t in list) {
        _ctl.setAccountTool(a.id, t.name, enabled, destructive: t.destructive);
      }
    }
    for (final danger in [false, true]) {
      final names = [for (final t in list) if (t.destructive == danger) t.name];
      if (names.isNotEmpty) {
        await _ref.read(settingsProvider.notifier).setToolsEnabled(names, enabled, destructive: danger);
      }
    }
  }
}

/// Every tool the assistant can use, each one switchable, in three groups:
/// Telegram, apps and the web, and the phone itself. Destructive tools have
/// their own red tab and start off.
class ToolsScreen extends ConsumerStatefulWidget {
  const ToolsScreen({super.key, this.group = ToolGroup.telegram, this.accountId});
  final ToolGroup group;

  /// Opens on this account's own Telegram tool switches.
  final String? accountId;

  @override
  ConsumerState<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends ConsumerState<ToolsScreen> {
  late ToolGroup _group = widget.group;

  /// Whose Telegram tool switches are shown: null for all accounts.
  late String? _account = widget.accountId;

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(accountsProvider);
    // An account that is gone (signed out meanwhile) falls back to all.
    if (_account != null && accounts.byId(_account!)?.signedIn != true) _account = null;
    final scoped = accounts.hasSeveral;
    final account = scoped ? _account : null;
    return ProviderScope(
      key: ValueKey(account),
      overrides: [toolScopeProvider.overrideWithValue(account)],
      child: _page(context, accounts, scoped, account),
    );
  }

  Widget _page(BuildContext context, AccountsState accounts, bool scoped, String? account) {
    final all = toolsIn(_group);
    final partitions = {for (final access in ToolAccess.values)
      access: all.where((t) => t.access == access).toList()};
    String intro(ToolAccess access) => switch (access) {
      ToolAccess.read => 'Reads and inspects data. These are the only tools available in read-only mode.',
      ToolAccess.modify => 'Creates, sends, saves or changes data or device state. Hidden from the assistant in read-only mode. Approval follows your settings.',
      ToolAccess.destructive => 'Deletes, removes or replaces data. Off until enabled and always asks for approval. Hidden in read-only mode.',
    };
    return DefaultTabController(
      key: ValueKey(_group),
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tools'),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(scoped ? 152 : 104),
            child: Column(
              children: [
                if (scoped)
                  SizedBox(
                    height: 48,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(Space.l, 0, Space.l, Space.s),
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            showCheckmark: false,
                            avatar: Icon(Icons.groups_outlined, size: 18, color: account == null ? AppColors.accent : AppColors.text2),
                            label: const Text('All accounts'),
                            selected: account == null,
                            onSelected: (_) => setState(() => _account = null),
                          ),
                        ),
                        for (final a in accounts.signedIn)
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: ChoiceChip(
                              showCheckmark: false,
                              avatar: AccountAvatar(account: a, size: 20),
                              label: Text(a.label),
                              selected: account == a.id,
                              onSelected: (_) => setState(() => _account = a.id),
                            ),
                          ),
                      ],
                    ),
                  ),
                // Five groups don't fit side by side on a phone: a row
                // that scrolls.
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(Space.l, 0, Space.l, Space.s),
                    children: [
                      for (final g in ToolGroup.values)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            showCheckmark: false,
                            avatar: Icon(g.icon, size: 16, color: _group == g ? AppColors.accent : AppColors.text2),
                            label: Text('${g.label} · ${toolsIn(g).length}'),
                            selected: _group == g,
                            onSelected: (_) => setState(() => _group = g),
                          ),
                        ),
                    ],
                  ),
                ),
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.center,
                  tabs: [for (final access in ToolAccess.values)
                    Tab(child: Text('${access.label} · ${partitions[access]!.length}',
                      style: TextStyle(color: access == ToolAccess.destructive ? AppColors.danger : null))),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [for (final access in ToolAccess.values)
            _ToolList(key: ValueKey('$_group-$access-$account'), tools: partitions[access]!,
              danger: access == ToolAccess.destructive, intro: intro(access)),
          ],
        ),
      ),
    );
  }
}

/// The tabs of Settings → Apps & web, in order.
enum AppsWebTab { composio, exa, e2b, telegram }

/// Settings → Apps & web: the keys and connections behind the app and web
/// tools, one tab per service (their tools are under Settings → Tools).
class AppsWebScreen extends ConsumerWidget {
  const AppsWebScreen({super.key, this.tab = AppsWebTab.composio});

  /// The tab it opens on, e.g. Telegram from "Connect Telegram".
  final AppsWebTab tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final connected = ref.watch(integrationsProvider).connected.length;
    final ready = ref.watch(authStateProvider).value is td.AuthorizationStateReady;
    return DefaultTabController(
      length: AppsWebTab.values.length,
      initialIndex: tab.index,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Apps & web'),
          actions: [
            TextButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ToolsScreen(group: ToolGroup.apps)),
              ),
              icon: const Icon(Icons.handyman_outlined, size: 18),
              label: const Text('Tools'),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: s.hasComposioKey ? 'Composio · $connected' : 'Composio'),
              Tab(text: s.hasExaKey ? 'Exa ✓' : 'Exa'),
              Tab(text: s.hasE2bKey ? 'E2B ✓' : 'E2B'),
              Tab(text: ready ? 'Telegram ✓' : 'Telegram'),
            ],
          ),
        ),
        body: const TabBarView(children: [AppsTab(), ExaTab(), E2bTab(), TelegramTab()]),
      ),
    );
  }
}

class _ToolList extends ConsumerStatefulWidget {
  const _ToolList({super.key, required this.tools, required this.intro, this.danger = false});
  final List<TelegramTool> tools;
  final String intro;
  final bool danger;

  @override
  ConsumerState<_ToolList> createState() => _ToolListState();
}

class _ToolListState extends ConsumerState<_ToolList> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final switches = ToolSwitches.of(ref);
    final account = switches.account;
    final several = ref.watch(accountsProvider.select((a) => a.hasSeveral));
    final connected = ref.watch(integrationsProvider).connected;
    final telegram = ref.watch(authStateProvider).value is td.AuthorizationStateReady;
    final danger = widget.danger;
    final intro = widget.intro;
    final q = _q.toLowerCase().trim();
    final all = widget.tools;
    final tools = q.isEmpty
        ? all
        : all
              .where(
                (t) =>
                    t.name.contains(q) || t.category.label.toLowerCase().contains(q) || t.label.toLowerCase().contains(q) || t.description.toLowerCase().contains(q),
              )
              .toList();
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Space.l, 0, Space.l, Space.x4),
          children: [
            if (account != null)
              Padding(
                padding: const EdgeInsets.only(top: Space.m),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        account.customTools
                            ? 'These switches are ${account.label}\'s own: changes here apply to it alone.'
                            : 'Same as all accounts. Change one to give ${account.label} its own switches.',
                        style: context.text.bodySmall,
                      ),
                    ),
                    if (account.customTools)
                      TextButton(
                        onPressed: () => ref.read(accountsProvider.notifier).setCustomTools(account.id, false),
                        child: const Text('Match all'),
                      ),
                  ],
                ),
              )
            else if (several)
              Padding(
                padding: const EdgeInsets.only(top: Space.m),
                child: Text(
                  'Changes here apply to every account. Pick an account above to change it alone.',
                  style: context.text.bodySmall,
                ),
              ),
            if (account != null && account.readOnly && !s.readOnlyMode)
              Padding(
                padding: const EdgeInsets.only(top: Space.s),
                child: Text(
                  '${account.label} is read-only for the assistant, so only tools that read are offered there.',
                  style: context.text.bodySmall?.copyWith(color: AppColors.accent),
                ),
              ),
            if (s.readOnlyMode)
              Container(
                margin: const EdgeInsets.only(top: Space.m),
                padding: const EdgeInsets.all(Space.m),
                decoration: BoxDecoration(
                  color: AppColors.tint.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(Radii.m),
                ),
                child: Row(
                  children: [
                    Icon(Icons.lock_outline_rounded, size: 18, color: AppColors.accent),
                    const SizedBox(width: Space.s),
                    Expanded(
                      child: Text(
                        'Read-only mode is on: only tools that read are offered. Turn it off in Settings to use the rest.',
                        style: context.text.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(top: Space.m),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.done_all_rounded, size: 18),
                      label: const Text('Enable all'),
                      style: danger ? OutlinedButton.styleFrom(foregroundColor: AppColors.danger) : null,
                      onPressed: () async {
                        if (danger &&
                            !await confirmAction(
                              context,
                              title: 'Turn on every destructive tool?',
                              message: 'The assistant could then delete, leave, block and ban, each time after you approve.',
                              action: 'Enable all',
                            )) {
                          return;
                        }
                        await switches.setAll(tools, true);
                      },
                    ),
                  ),
                  const SizedBox(width: Space.s),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.remove_done_rounded, size: 18),
                      label: const Text('Disable all'),
                      onPressed: () => switches.setAll(tools, false),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: Space.m),
              padding: danger ? const EdgeInsets.all(Space.m) : const EdgeInsets.symmetric(horizontal: Space.xs),
              decoration: danger
                  ? BoxDecoration(
                      color: AppColors.danger.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(Radii.m),
                      border: Border.all(color: AppColors.danger.withValues(alpha: 0.4)),
                    )
                  : null,
              child: Text(
                intro,
                style: context.text.bodySmall?.copyWith(color: danger ? AppColors.danger : null),
              ),
            ),
            if (q.isEmpty) _NewTools(tools: [for (final t in all) if (newToolNames.contains(t.name)) t]),
            Padding(
              padding: const EdgeInsets.only(top: Space.m),
              child: TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: 'Search ${all.length} tools',
                  prefixIcon: Icon(Icons.search_rounded, size: 20, color: AppColors.text3),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                ),
              ),
            ),
            if (tools.isEmpty)
              Padding(
                padding: const EdgeInsets.all(Space.xl),
                child: Center(child: Text('No tool matches', style: context.text.bodySmall)),
              ),
            for (final category in _categoryOrder)
              if (tools.any((t) => t.category == category)) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.xs, Space.xxl, Space.xs, Space.s),
                  child: Text(
                    '${category.label.toUpperCase()} · ${tools.where((t) => t.category == category && switches.on(t)).length}/${tools.where((t) => t.category == category).length}',
                    style: context.text.labelSmall?.copyWith(color: danger ? AppColors.danger : null),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(Radii.l),
                    border: Border.all(color: danger ? AppColors.danger.withValues(alpha: 0.5) : AppColors.line),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Material(
                    type: MaterialType.transparency,
                    child: Column(
                      children: [
                        for (final (i, t) in tools.where((t) => t.category == category).indexed) ...[
                          if (i > 0) const Divider(indent: 56),
                          _ToolRow(
                            tool: t,
                            enabled: switches.chosen(t),
                            blocked: s.readOnlyMode && t.modifiesData,
                            needs: toolPrerequisiteProblems(t, s, telegram: telegram, connected: connected, decisionsReady: ref.watch(decisionsReadyProvider)).firstOrNull,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
          ],
        ),
      ),
    );
  }
}

/// One feature's tools ([category]) as the Tools page lists them: a switch
/// each, their tags, and their details a tap away. For that feature's own
/// settings page.
class FeatureTools extends ConsumerWidget {
  const FeatureTools({super.key, required this.category});
  final ToolCategory category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final connected = ref.watch(integrationsProvider).connected;
    final telegram = ref.watch(authStateProvider).value is td.AuthorizationStateReady;
    final ready = ref.watch(decisionsReadyProvider);
    final tools = [for (final t in telegramTools) if (t.category == category) t];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(Radii.l),
        border: Border.all(color: AppColors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            for (final (i, t) in tools.indexed) ...[
              if (i > 0) const Divider(indent: 56),
              _ToolRow(
                tool: t,
                enabled: s.toolChosen(t.name, destructive: t.destructive),
                blocked: s.readOnlyMode && t.modifiesData,
                needs: toolPrerequisiteProblems(t, s, telegram: telegram, connected: connected, decisionsReady: ready).firstOrNull,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A service's tools for its settings page, in three groups: Read (runs
/// freely), Modify (asks per your approval setting) and Destructive (off
/// until turned on, always asks). Each row has its switch and tags and
/// opens the tool's full page; each group can be switched on or off at once.
class ServiceTools extends ConsumerStatefulWidget {
  const ServiceTools({super.key, required this.categories});
  final Set<ToolCategory> categories;

  @override
  ConsumerState<ServiceTools> createState() => _ServiceToolsState();
}

class _ServiceToolsState extends ConsumerState<ServiceTools> {
  ToolAccess? _only;
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);
    final connected = ref.watch(integrationsProvider).connected;
    final telegram = ref.watch(authStateProvider).value is td.AuthorizationStateReady;
    final ready = ref.watch(decisionsReadyProvider);
    final switches = ToolSwitches.of(ref);
    final q = _q.trim().toLowerCase();
    final all = [
      for (final t in telegramTools)
        if (widget.categories.contains(t.category) &&
            (q.isEmpty || t.name.contains(q) || t.label.toLowerCase().contains(q) || t.description.toLowerCase().contains(q)))
          t,
    ];
    Color tint(ToolAccess a) => switch (a) {
      ToolAccess.read => AppColors.success,
      ToolAccess.modify => AppColors.warning,
      ToolAccess.destructive => AppColors.danger,
    };
    String intro(ToolAccess a) => switch (a) {
      ToolAccess.read => 'Look things up and never change anything. Run without asking; the only ones left in read-only mode.',
      ToolAccess.modify => 'Create, send, deploy or change. Ask first, following your approval setting.',
      ToolAccess.destructive => 'Delete, drop, revoke or replace. Off until you turn them on, and always ask first.',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            ChoiceChip(
              showCheckmark: false,
              label: Text('All · ${all.length}'),
              selected: _only == null,
              onSelected: (_) => setState(() => _only = null),
            ),
            for (final a in ToolAccess.values)
              ChoiceChip(
                showCheckmark: false,
                avatar: Icon(Icons.circle, size: 9, color: tint(a)),
                label: Text('${a.label} · ${all.where((t) => t.access == a).length}'),
                selected: _only == a,
                onSelected: (_) => setState(() => _only = _only == a ? null : a),
              ),
          ],
        ),
        const SizedBox(height: Space.s),
        TextField(
          onChanged: (v) => setState(() => _q = v),
          decoration: InputDecoration(
            isDense: true,
            hintText: 'Search these tools',
            prefixIcon: Icon(Icons.search_rounded, size: 20, color: AppColors.text3),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
          ),
        ),
        for (final access in ToolAccess.values)
          if ((_only == null || _only == access) && all.any((t) => t.access == access)) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.xs, Space.xl, 0, Space.xs),
              child: Row(
                children: [
                  Icon(
                    switch (access) {
                      ToolAccess.read => Icons.visibility_outlined,
                      ToolAccess.modify => Icons.edit_outlined,
                      ToolAccess.destructive => Icons.delete_outline_rounded,
                    },
                    size: 16,
                    color: tint(access),
                  ),
                  const SizedBox(width: Space.s),
                  Expanded(
                    child: Text(
                      '${access == ToolAccess.read ? 'NORMAL · READ' : access.label.toUpperCase()} · '
                      '${all.where((t) => t.access == access && switches.on(t)).length}/${all.where((t) => t.access == access).length} ON',
                      style: context.text.labelSmall?.copyWith(color: access == ToolAccess.destructive ? AppColors.danger : null),
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                    onPressed: () async {
                      final tools = [for (final t in all) if (t.access == access) t];
                      if (access == ToolAccess.destructive &&
                          !await confirmAction(
                            context,
                            title: 'Turn on ${tools.length} destructive tools?',
                            message: 'The assistant could then delete, drop and revoke, each time after you approve.',
                            action: 'Turn on',
                          )) {
                        return;
                      }
                      await switches.setAll(tools, true);
                    },
                    child: Text('All on', style: TextStyle(color: access == ToolAccess.destructive ? AppColors.danger : null)),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                    onPressed: () => switches.setAll([for (final t in all) if (t.access == access) t], false),
                    child: const Text('All off'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(Space.xs, 0, Space.xs, Space.s),
              child: Text(intro(access), style: context.text.bodySmall?.copyWith(color: access == ToolAccess.destructive ? AppColors.danger : null)),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(Radii.l),
                border: Border.all(color: access == ToolAccess.destructive ? AppColors.danger.withValues(alpha: 0.5) : AppColors.line),
              ),
              clipBehavior: Clip.antiAlias,
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  children: [
                    for (final (i, t) in all.where((t) => t.access == access).indexed) ...[
                      if (i > 0) const Divider(indent: 56),
                      _ToolRow(
                        tool: t,
                        enabled: switches.chosen(t),
                        blocked: s.readOnlyMode && t.modifiesData,
                        needs: toolPrerequisiteProblems(t, s, telegram: telegram, connected: connected, decisionsReady: ready).firstOrNull,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        if (all.isEmpty)
          Padding(
            padding: const EdgeInsets.all(Space.xl),
            child: Center(child: Text('No tool matches', style: context.text.bodySmall)),
          ),
      ],
    );
  }
}

/// Apps first, then the web tools; Telegram's and the Explore pages' in
/// their own order (Explore's as the side drawer lists them).
final _categoryOrder = [
  for (final c in ToolCategory.values)
    if (c.onAppsScreen && !c.isExplore && !_webCategories.contains(c)) c,
  for (final c in ToolCategory.values)
    if (!c.onAppsScreen || c.isExplore || _webCategories.contains(c)) c,
];

const _webCategories = {ToolCategory.web, ToolCategory.developer, ToolCategory.discover};

/// Tools added in the latest release, called out at the top of their list.
const newToolNames = {
  // Export
  'export_chat',
  'export_chat_members',
  // Telegram's own AI and Premium
  'premium_status',
  'telegram_summarize',
  'telegram_ai_rewrite',
  'telegram_ai_fix',
  'set_name_colors',
  'set_folder_tags',
  // Telegram Business
  'business_chat_links',
  'save_business_chat_link',
  'delete_business_chat_link',
  'set_business_start_page',
  // Channels and groups
  'set_chat_emoji_status',
  'set_auto_translation',
};

/// "New" with the recently added tools of a list, each a tap from its page.
class _NewTools extends ConsumerWidget {
  const _NewTools({required this.tools});
  final List<TelegramTool> tools;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (tools.isEmpty) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: Space.m),
      padding: const EdgeInsets.all(Space.m),
      decoration: BoxDecoration(
        color: AppColors.tint.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(Radii.l),
        border: Border.all(color: AppColors.tint.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome_rounded, size: 16, color: AppColors.tint),
              const SizedBox(width: Space.s),
              Text('NEW · ${tools.length}', style: context.text.labelSmall?.copyWith(color: AppColors.tint)),
            ],
          ),
          const SizedBox(height: Space.xs),
          Text(
            'Export chats and member lists, Telegram\'s own AI (summaries, rewrite, fix), Premium and Business settings, '
            'and channel emoji status and translation. Tap one for what it does and needs.',
            style: context.text.bodySmall,
          ),
          const SizedBox(height: Space.s),
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              for (final t in tools)
                ActionChip(
                  label: Text(t.name),
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    final scope = ref.read(toolScopeProvider);
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ProviderScope(
                          overrides: [toolScopeProvider.overrideWithValue(scope)],
                          child: ToolDetailScreen(tool: t),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ToolRow extends ConsumerWidget {
  const _ToolRow({required this.tool, required this.enabled, this.blocked = false, this.needs});
  final TelegramTool tool;
  final bool enabled;

  /// An app tool's missing connection, e.g. "Connect Gmail first".
  final String? needs;

  /// Read-only mode keeps it from the assistant whatever its switch says.
  final bool blocked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () {
        // The detail page edits the same account's switches as this list.
        final scope = ref.read(toolScopeProvider);
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProviderScope(
              overrides: [toolScopeProvider.overrideWithValue(scope)],
              child: ToolDetailScreen(tool: tool),
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.s, Space.m),
        child: Row(
          children: [
            Icon(
              toolIcon(tool.name),
              size: 22,
              color: tool.destructive ? AppColors.danger : (enabled ? AppColors.text : AppColors.text3),
            ),
            const SizedBox(width: Space.l),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tool.name,
                    style: context.text.titleSmall?.copyWith(
                      fontFamily: 'monospace',
                      fontSize: 13.5,
                      color: tool.destructive ? AppColors.danger : (enabled ? AppColors.text : AppColors.text3),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    tool.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodySmall?.copyWith(height: 1.35),
                  ),
                  const SizedBox(height: Space.xs + 2),
                  Wrap(
                    spacing: 6,
                    children: [
                      _Tag(tool.cost.label, color: tool.cost == ToolCost.local ? AppColors.success : AppColors.text2),
                      if (blocked) _Tag('Off in read-only mode', color: AppColors.text3),
                      if (needs != null) _Tag(needs!, color: AppColors.text3),
                      if (tool.destructive)
                        _Tag('Destructive · always asks', color: AppColors.danger)
                      else if (tool.alwaysAsk)
                        _Tag('Always asks', color: AppColors.warning),
                      _Tag(tool.access.label, color: AppColors.text2),
                    ],
                  ),
                ],
              ),
            ),
            Switch(
              value: enabled,
              activeThumbColor: tool.destructive ? AppColors.danger : null,
              onChanged: ToolSwitches.of(ref).editable(tool) ? (v) => ToolSwitches.of(ref).set(tool, v) : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.text, {required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999)),
    child: Text(text, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
  );
}


class ToolDetailScreen extends ConsumerWidget {
  const ToolDetailScreen({super.key, required this.tool});
  final TelegramTool tool;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final integrations = ref.watch(integrationsProvider);
    final telegram = ref.watch(authStateProvider).value is td.AuthorizationStateReady;
    final sees = ref.watch(modelCatalogProvider).byId(s.model)?.vision ?? true;
    final switches = ToolSwitches.of(ref);
    final enabled = switches.chosen(tool);
    final readOnly = s.readOnlyMode && tool.modifiesData;
    final needs = toolPrerequisiteProblems(
      tool,
      s,
      telegram: telegram,
      connected: integrations.connected,
      modelSeesImages: sees,
      decisionsReady: ref.watch(decisionsReadyProvider),
    );
    final doc = tool.documentation;
    final props = ((tool.parameters['properties'] as Map?) ?? const {}).cast<String, dynamic>();
    final required = ((tool.parameters['required'] as List?) ?? const []).cast<String>().toSet();
    final app = appToolkitOf(tool.name);
    final account = app == null ? null : integrations.accountFor(app);

    final (status, statusColor) = !enabled
        ? ('Off', AppColors.text3)
        : readOnly
        ? ('Off in read-only mode', AppColors.text3)
        : needs.isNotEmpty
        ? ('Needs setup', AppColors.warning)
        : ('Ready', AppColors.success);
    final accessColor = switch (tool.access) {
      ToolAccess.read => AppColors.success,
      ToolAccess.modify => AppColors.warning,
      ToolAccess.destructive => AppColors.danger,
    };

    // A Material, not a decorated box, so row taps show their ripple.
    Widget card(List<Widget> children) => Padding(
      padding: const EdgeInsets.only(top: Space.s),
      child: Material(
        color: AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.l),
          side: BorderSide(color: AppColors.line),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      ),
    );
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(top: Space.xl),
      child: Text(text, style: context.text.labelSmall),
    );
    Widget fact(IconData icon, String title, String body, {Color? color}) => ListTile(
      leading: lead(Icon(icon, color: color ?? AppColors.text2)),
      title: Text(title),
      subtitle: Text(body, style: context.text.bodySmall?.copyWith(height: 1.4)),
    );
    List<Widget> divided(List<Widget> rows) => [
      for (final (i, row) in rows.indexed) ...[if (i > 0) const Divider(indent: 56), row],
    ];
    Widget fold(IconData icon, String title, List<Widget> children) => ExpansionTile(
      leading: lead(Icon(icon, color: AppColors.text2)),
      title: Text(title),
      shape: const Border(),
      collapsedShape: const Border(),
      childrenPadding: const EdgeInsets.fromLTRB(Space.l, 0, Space.l, Space.l),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
    void open(Widget screen) => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));

    final approval = tool.destructive || tool.alwaysAsk
        ? 'Always asks first'
        : tool.requiresApproval
        ? 'Asks you first'
        : 'Runs without asking';
    final model = switch (tool.name) {
      'generate_image' => s.imageModel,
      'generate_audio' =>
        s.voiceEngine == VoiceEngine.elevenLabs
            ? 'ElevenLabs ${s.elevenModel} · ${s.elevenVoiceName.isEmpty ? 'default voice' : s.elevenVoiceName}'
            : '${s.voiceEngine == VoiceEngine.addis ? 'addis:voices-2' : s.speechModel} · '
                  '${s.aiVoice.isEmpty ? 'default voice' : s.aiVoice}',
      _ => null,
    };

    return Scaffold(
      appBar: AppBar(title: Text(tool.label)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(Space.l, Space.s, Space.l, Space.x4),
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(Space.m),
                    decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(Radii.m)),
                    child: Icon(toolIcon(tool.name), color: tool.destructive ? AppColors.danger : AppColors.accent),
                  ),
                  const SizedBox(width: Space.l),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SelectableText(tool.name, style: context.text.titleMedium?.copyWith(fontFamily: 'monospace')),
                        Text(tool.category.label, style: context.text.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Space.m),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _Tag(status, color: statusColor),
                  _Tag(tool.access.label, color: accessColor),
                  _Tag(tool.cost.label, color: tool.cost == ToolCost.local ? AppColors.success : AppColors.text2),
                ],
              ),
              const SizedBox(height: Space.s),
              card([
                SwitchListTile(
                  title: const Text('Available to the assistant'),
                  subtitle: Text(
                    readOnly
                        ? 'Read-only mode keeps it hidden whatever this switch says.'
                        : enabled
                        ? 'The assistant can call this tool.'
                        : 'Hidden from the assistant.',
                    style: context.text.bodySmall,
                  ),
                  value: enabled,
                  activeThumbColor: tool.destructive ? AppColors.danger : null,
                  onChanged: switches.editable(tool) ? (v) => switches.set(tool, v) : null,
                ),
                if (tool.name.startsWith('browser_')) ...[
                  const Divider(indent: Space.l, endIndent: Space.l),
                  SwitchListTile(
                    title: const Text('Fresh browser for each chat'),
                    subtitle: Text(
                      'When a different chat uses the browser, it starts clean: no pages, cookies or sign-ins from '
                      'the last one. Off, every chat shares one browser.',
                      style: context.text.bodySmall,
                    ),
                    value: ref.watch(settingsProvider).freshBrowserPerChat,
                    onChanged: ref.read(settingsProvider.notifier).setFreshBrowserPerChat,
                  ),
                ],
                if (needs.isNotEmpty) ...[
                  const Divider(indent: Space.l, endIndent: Space.l),
                  for (final need in needs)
                    ListTile(
                      dense: true,
                      leading: lead(Icon(Icons.error_outline_rounded, color: AppColors.warning, size: 20)),
                      title: Text(need, style: context.text.bodyMedium),
                      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.text3),
                      onTap: () => open(
                        need.contains('AI & models')
                            ? const SettingsScreen(section: SettingsSection.ai)
                            : tool.category.isDevelopment
                            ? DevelopmentScreen(service: DevService.of(tool.category))
                            : AppsWebScreen(tab: need.contains('Telegram') ? AppsWebTab.telegram : AppsWebTab.composio),
                      ),
                    ),
                ],
              ]),
              label('WHAT IT DOES'),
              const SizedBox(height: Space.s),
              Text(tool.description, style: context.text.bodyLarge),
              const SizedBox(height: Space.s),
              card(
                divided([
                  fact(
                    switch (tool.access) {
                      ToolAccess.read => Icons.visibility_outlined,
                      ToolAccess.modify => Icons.edit_outlined,
                      ToolAccess.destructive => Icons.delete_outline_rounded,
                    },
                    tool.access.label,
                    doc.effects,
                    color: accessColor,
                  ),
                  fact(
                    tool.requiresApproval ? Icons.front_hand_outlined : Icons.bolt_rounded,
                    approval,
                    toolApprovalDescription(tool, s),
                    color: tool.requiresApproval ? AppColors.warning : AppColors.text2,
                  ),
                  fact(
                    tool.cost == ToolCost.local ? Icons.offline_bolt_outlined : Icons.cloud_outlined,
                    doc.provider,
                    doc.location,
                  ),
                  fact(Icons.payments_outlined, 'Cost', doc.billing),
                  fact(Icons.checklist_rounded, 'Needs', doc.prerequisites),
                  if (account != null)
                    fact(
                      Icons.account_circle_outlined,
                      'Connected account',
                      '${account.alias ?? account.toolkit} · ${account.status}',
                    ),
                  if (model != null) fact(Icons.tune_rounded, 'Current model', model),
                  fact(Icons.stop_circle_outlined, 'Stopping a call', doc.cancellation),
                ]),
              ),
              label('PARAMETERS'),
              if (props.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: Space.s),
                  child: Text('None. The tool takes no input.', style: context.text.bodySmall),
                )
              else
                card([
                  for (final (i, e) in props.entries.indexed) ...[
                    if (i > 0) const Divider(),
                    Padding(
                      padding: const EdgeInsets.all(Space.l),
                      child: _Param(
                        name: e.key,
                        schema: Map<String, dynamic>.from(e.value as Map),
                        required: required.contains(e.key),
                      ),
                    ),
                  ],
                ]),
              if (doc.outputs.isNotEmpty) ...[
                label('RETURNS'),
                card([
                  Padding(
                    padding: const EdgeInsets.all(Space.l),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [for (final field in doc.outputs) _Code(field)],
                    ),
                  ),
                ]),
              ],
              if (doc.limits.isNotEmpty) ...[
                label('GOOD TO KNOW'),
                card(
                  divided([
                    for (final limit in doc.limits)
                      ListTile(
                        dense: true,
                        leading: lead(Icon(Icons.info_outline_rounded, size: 20, color: AppColors.text3)),
                        title: Text(limit, style: context.text.bodySmall?.copyWith(height: 1.4)),
                      ),
                  ]),
                ),
              ],
              label('REFERENCE'),
              card([
                if (doc.example.isNotEmpty) ...[
                  fold(Icons.data_object_rounded, 'Example input', [
                    _CodeBlock(const JsonEncoder.withIndent('  ').convert(doc.example)),
                    const SizedBox(height: Space.s),
                    Text('Placeholder values; nothing runs from here.', style: context.text.bodySmall),
                  ]),
                  const Divider(indent: 56),
                ],
                fold(Icons.schema_outlined, 'Full input schema', [
                  _CodeBlock(const JsonEncoder.withIndent('  ').convert(tool.parameters)),
                ]),
                const Divider(indent: 56),
                fold(Icons.replay_rounded, 'Errors and retrying', [
                  Text(
                    'Permissions, quotas and timeouts come back as an error on the call. A change can partly finish '
                    'before failing, so check what already happened before retrying. Open the call in chat to see its '
                    'recorded result.',
                    style: context.text.bodySmall?.copyWith(height: 1.4),
                  ),
                ]),
                const Divider(indent: 56),
                ListTile(
                  leading: lead(Icon(Icons.menu_book_outlined, color: AppColors.text2)),
                  title: const Text('Service documentation'),
                  subtitle: Text(Uri.parse(doc.referenceUrl).host, style: context.text.bodySmall),
                  trailing: Icon(Icons.open_in_new_rounded, size: 18, color: AppColors.text3),
                  onTap: () => launchUrl(Uri.parse(doc.referenceUrl), mode: LaunchMode.externalApplication),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

/// One input: its name, type, whether it is required, what it means and
/// its rules, with nested fields indented underneath.
class _Param extends StatelessWidget {
  const _Param({required this.name, required this.schema, this.required = false});
  final String name;
  final Map<String, dynamic> schema;
  final bool required;

  static String _type(Map s) {
    final items = s['items'];
    if (s['type'] == 'array' && items is Map && items['type'] != null) return 'list of ${items['type']}';
    if (s['type'] != null) return '${s['type']}';
    return s.containsKey('oneOf') || s.containsKey('anyOf') ? 'one of' : 'any';
  }

  @override
  Widget build(BuildContext context) {
    String v(String k) => schema[k] is String ? '${schema[k]}' : jsonEncode(schema[k]);
    final rules = [
      if (schema.containsKey('default')) 'default ${v('default')}',
      if (schema.containsKey('minimum')) 'min ${v('minimum')}',
      if (schema.containsKey('exclusiveMinimum')) 'over ${v('exclusiveMinimum')}',
      if (schema.containsKey('maximum')) 'max ${v('maximum')}',
      if (schema.containsKey('exclusiveMaximum')) 'under ${v('exclusiveMaximum')}',
      if (schema.containsKey('minItems')) 'at least ${v('minItems')} items',
      if (schema.containsKey('maxItems')) 'up to ${v('maxItems')} items',
      if (schema.containsKey('minLength')) 'at least ${v('minLength')} chars',
      if (schema.containsKey('maxLength')) 'up to ${v('maxLength')} chars',
      if (schema.containsKey('format')) v('format'),
      if (schema.containsKey('pattern')) 'pattern ${v('pattern')}',
      if (schema['uniqueItems'] == true) 'no duplicates',
    ];
    final values = schema['enum'] is List ? schema['enum'] as List : const [];
    final props = ((schema['properties'] as Map?) ?? const {}).cast<String, dynamic>();
    final requiredFields = ((schema['required'] as List?) ?? const []).cast<String>().toSet();
    final items = schema['items'];
    final nested = <Widget>[
      for (final e in props.entries)
        _Param(name: e.key, schema: Map<String, dynamic>.from(e.value as Map), required: requiredFields.contains(e.key)),
      if (items is Map && items['properties'] is Map)
        for (final e in (items['properties'] as Map).entries)
          _Param(
            name: '${e.key}',
            schema: Map<String, dynamic>.from(e.value as Map),
            required: ((items['required'] as List?) ?? const []).contains(e.key),
          ),
      for (final key in const ['oneOf', 'anyOf'])
        if (schema[key] is List)
          for (final (i, option) in (schema[key] as List).indexed)
            if (option is Map) _Param(name: 'option ${i + 1}', schema: Map<String, dynamic>.from(option)),
    ];
    final enumValues = values.isNotEmpty ? values : (items is Map && items['enum'] is List ? items['enum'] as List : const []);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(name, style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w600)),
            _Tag(_type(schema), color: AppColors.text2),
            if (required) _Tag('required', color: AppColors.accent),
          ],
        ),
        if (schema['description'] != null) ...[
          const SizedBox(height: Space.xs),
          Text('${schema['description']}', style: context.text.bodySmall?.copyWith(height: 1.4)),
        ],
        if (rules.isNotEmpty) ...[
          const SizedBox(height: Space.s),
          Wrap(spacing: 6, runSpacing: 6, children: [for (final r in rules) _Tag(r, color: AppColors.text3)]),
        ],
        if (enumValues.isNotEmpty) ...[
          const SizedBox(height: Space.s),
          Wrap(spacing: 6, runSpacing: 6, children: [for (final e in enumValues) _Code('$e')]),
        ],
        if (schema['type'] == 'object' && props.isEmpty) ...[
          const SizedBox(height: Space.xs),
          Text('Any fields the service accepts.', style: context.text.bodySmall?.copyWith(color: AppColors.text3)),
        ],
        if (nested.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: Space.m, left: 2),
            padding: const EdgeInsets.only(left: Space.m),
            decoration: BoxDecoration(border: Border(left: BorderSide(color: AppColors.line, width: 2))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, n) in nested.indexed) ...[if (i > 0) const SizedBox(height: Space.m), n],
              ],
            ),
          ),
      ],
    );
  }
}

class _Code extends StatelessWidget {
  const _Code(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(6)),
    child: Text(text, style: TextStyle(fontFamily: 'monospace', fontSize: 12, color: AppColors.text2)),
  );
}

class _CodeBlock extends StatelessWidget {
  const _CodeBlock(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(Space.m),
    decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(Radii.m)),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SelectableText(text, style: const TextStyle(fontFamily: 'monospace', fontSize: 12, height: 1.4)),
    ),
  );
}