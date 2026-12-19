import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:omni_ai/omni_ai.dart' show ModelInfo;

import '../../app/theme.dart';
import '../settings/data/settings.dart';
import '../settings/presentation/model_picker_screen.dart';
import 'agent_models.dart';
import 'mcp_server.dart';
import 'mcp_server_screen.dart';

// The Remote agents chat's own pieces: a strip naming who is connected, the
// empty state, and the model menu that offers the connected agent's models.

/// The agents that would answer the Remote agents chat now.
List<McpClient> availableAgents(McpServerState m) => [
  for (final c in m.clients)
    if (c.auditId != null && c.available) c,
];

/// Agents connected for the tools whose client drops what's typed here
/// (Claude Code started without channels).
List<McpClient> deafAgents(McpServerState m) => [
  for (final c in m.clients)
    if (c.auditId != null && c.deaf) c,
];

/// The command that starts Claude Code with Triangle's messages turned on.
const claudeChannelsCommand = 'claude --dangerously-load-development-channels server:triangle';

/// Why an agent can't get messages from the phone, and how to fix it.
Future<void> showChannelsHelp(BuildContext context, String agent) => showModalBottomSheet<void>(
  context: context,
  useSafeArea: true,
  builder: (context) => Padding(
    padding: const EdgeInsets.fromLTRB(Space.xl, 0, Space.xl, Space.xl),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$agent can\'t receive messages', style: context.text.titleLarge),
        const SizedBox(height: Space.s),
        Text(
          'It is connected and can use Triangle\'s tools, but it was started without channels, so Claude Code drops '
          'what you type here. Sessions in the Claude desktop app start that way. Until one can receive them, '
          'your messages here go to Triangle\'s own assistant.',
          style: context.text.bodyMedium?.copyWith(color: AppColors.text2),
        ),
        const SizedBox(height: Space.l),
        Text('Start Claude Code in a terminal with:', style: context.text.labelLarge),
        const SizedBox(height: Space.s),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(Space.m, Space.xs, Space.xs, Space.xs),
          decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(Radii.m)),
          child: Row(
            children: [
              Expanded(
                child: SelectableText(claudeChannelsCommand, style: context.text.bodySmall?.copyWith(fontFamily: 'monospace')),
              ),
              IconButton(
                tooltip: 'Copy',
                icon: const Icon(Icons.copy_rounded, size: 18),
                onPressed: () {
                  Clipboard.setData(const ClipboardData(text: claudeChannelsCommand));
                  showSnack(context, 'Copied');
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.s),
        Text(
          'Use the server name you gave Triangle in claude mcp add if it isn\'t "triangle".',
          style: context.text.bodySmall,
        ),
      ],
    ),
  ),
);

void _openServer(BuildContext context) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const McpServerScreen()));

/// Under the app bar: the server's state and each connected agent.
class RemoteAgentsBar extends ConsumerWidget {
  const RemoteAgentsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(settingsProvider.select((s) => s.remoteMcp));
    final m = ref.watch(mcpServerProvider);
    final agents = availableAgents(m);

    Widget pill({required Widget child, VoidCallback? onTap}) => Material(
      color: AppColors.surface,
      shape: StadiumBorder(side: BorderSide(color: AppColors.line)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.fromLTRB(10, 6, 12, 6), child: child),
      ),
    );

    Widget dot(Color c) => Container(width: 7, height: 7, decoration: BoxDecoration(color: c, shape: BoxShape.circle));

    final List<Widget> items;
    if (!on) {
      items = [
        pill(
          onTap: () => _openServer(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              dot(AppColors.text3),
              const SizedBox(width: 6),
              Text('MCP server is off', style: context.text.labelMedium),
              const SizedBox(width: 6),
              Text('Turn on', style: context.text.labelMedium?.copyWith(color: AppColors.accent)),
            ],
          ),
        ),
      ];
    } else if (agents.isEmpty && deafAgents(m).isEmpty) {
      items = [
        pill(
          onTap: () => _openServer(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              dot(m.running ? AppColors.warning : AppColors.text3),
              const SizedBox(width: 6),
              Text(m.running ? 'No agent connected' : (m.error ?? 'Starting…'), style: context.text.labelMedium),
              const SizedBox(width: 6),
              Text('Connect', style: context.text.labelMedium?.copyWith(color: AppColors.accent)),
            ],
          ),
        ),
      ];
    } else {
      items = [
        for (final c in agents)
          pill(
            onTap: () => _openServer(context),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                dot(AppColors.success),
                const SizedBox(width: 6),
                Text(agentDisplayName(c.name), style: context.text.labelMedium?.copyWith(color: AppColors.text)),
                const SizedBox(width: 6),
                Text(
                  c.listening ? 'listening' : '${c.calls} call${c.calls == 1 ? '' : 's'}',
                  style: context.text.labelSmall,
                ),
              ],
            ),
          ),
        // Connected, but what's typed here can't reach them.
        for (final c in deafAgents(m))
          pill(
            onTap: () => showChannelsHelp(context, agentDisplayName(c.name)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                dot(AppColors.warning),
                const SizedBox(width: 6),
                Text(agentDisplayName(c.name), style: context.text.labelMedium?.copyWith(color: AppColors.text)),
                const SizedBox(width: 6),
                Text('can\'t receive messages', style: context.text.labelSmall?.copyWith(color: AppColors.warning)),
              ],
            ),
          ),
      ];
    }

    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(Space.l, Space.xs, Space.l, Space.xs),
        children: [
          for (final (i, w) in items.indexed) ...[
            if (i > 0) const SizedBox(width: Space.s),
            w,
          ],
        ],
      ),
    );
  }
}

/// The Remote agents chat before anything happened in it.
class RemoteEmptyState extends ConsumerWidget {
  const RemoteEmptyState({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(settingsProvider.select((s) => s.remoteMcp));
    final agents = availableAgents(ref.watch(mcpServerProvider));

    Widget step(IconData icon, String title, String text) => Padding(
      padding: const EdgeInsets.only(bottom: Space.m),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(Radii.s)),
            child: Icon(icon, size: 17, color: AppColors.text2),
          ),
          const SizedBox(width: Space.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.text.titleSmall),
                Text(text, style: context.text.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Space.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.tint.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(Radii.l),
                ),
                child: Icon(Icons.terminal_rounded, color: AppColors.tint, size: 26),
              ),
              const SizedBox(height: Space.l),
              Text(
                agents.isEmpty ? 'Remote agents' : 'Talk to ${agents.map((c) => agentDisplayName(c.name)).join(' and ')}',
                style: context.text.headlineSmall,
              ),
              const SizedBox(height: Space.xs),
              Text(
                agents.isEmpty
                    ? 'Coding agents on your computer use this phone\'s tools through its MCP server. What they do shows here.'
                    : 'What you write here goes to the agent on your computer, and its answers come back here.',
                style: context.text.bodyMedium?.copyWith(color: AppColors.text2),
              ),
              const SizedBox(height: Space.xl),
              step(Icons.fact_check_outlined, 'Every call, as it happens', 'Each tool an agent uses shows as a card. Tap one for its session.'),
              step(Icons.front_hand_outlined, 'Actions wait for you', 'Sends and changes follow your approval settings, with the card here.'),
              step(Icons.memory_rounded, 'Pick its model', 'The model menu above the input box lists the connected agent\'s own models.'),
              if (agents.isEmpty) ...[
                const SizedBox(height: Space.s),
                FilledButton.icon(
                  icon: Icon(on ? Icons.cable_rounded : Icons.play_arrow_rounded),
                  label: Text(on ? 'Connect an agent' : 'Set up the MCP server'),
                  onPressed: () => _openServer(context),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The model menu's chip in the Remote agents chat: the connected agent and
/// the model picked for it.
class AgentModelChip extends ConsumerWidget {
  const AgentModelChip({super.key, required this.agents});
  final List<McpClient> agents;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final first = agents.first;
    final chosen = first.chosenModel;
    final model = chosen != null ? first.modelLabel(chosen) : (first.currentModel != null ? first.modelLabel(first.currentModel!) : 'its default');
    final name = agents.length == 1 ? agentDisplayName(first.name) : '${agents.length} agents';
    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.m, Space.xs, Space.m, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Material(
              color: AppColors.surface2,
              shape: StadiumBorder(side: BorderSide(color: AppColors.line)),
              child: InkWell(
                customBorder: const StadiumBorder(),
                onTap: () => showAgentModelSheet(context),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 5, 6, 5),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.terminal_rounded, size: 15, color: AppColors.success),
                      const SizedBox(width: 6),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 240),
                        child: Text(
                          '$name · $model',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.labelLarge?.copyWith(fontSize: 12.5, color: AppColors.text),
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.text3),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The connected agents' models, from models.dev, in the same tall sheet,
/// search, filters and model cards as the app's own model picker.
Future<void> showAgentModelSheet(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => const FractionallySizedBox(heightFactor: 0.92, child: _AgentModelSheet()),
);

enum _Sort { newest, cheapest, context, name }

class _AgentModelSheet extends ConsumerStatefulWidget {
  const _AgentModelSheet();

  @override
  ConsumerState<_AgentModelSheet> createState() => _AgentModelSheetState();
}

class _AgentModelSheetState extends ConsumerState<_AgentModelSheet> {
  String? _agentId;
  String _q = '';
  String? _lab;
  bool _reasoning = false;
  bool _vision = false;
  bool _older = false;
  _Sort _sort = _Sort.newest;

  static const _sortLabels = {
    _Sort.newest: 'Newest',
    _Sort.cheapest: 'Cheapest',
    _Sort.context: 'Largest context',
    _Sort.name: 'Name',
  };
  static const _labNames = {'anthropic': 'Anthropic', 'openai': 'OpenAI', 'google': 'Google', 'xai': 'xAI'};

  /// Models from before this are hidden unless asked for: agents run the
  /// current ones.
  static const _recent = '2025-01';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(agentModelCatalogProvider.notifier).ensureLoaded());
  }

  @override
  Widget build(BuildContext context) {
    final agents = availableAgents(ref.watch(mcpServerProvider));
    final cat = ref.watch(agentModelCatalogProvider);
    final server = ref.read(mcpServerProvider.notifier);
    final agent = agents.where((c) => c.id == _agentId).firstOrNull ?? agents.firstOrNull;
    final name = agent == null ? 'the agent' : agentDisplayName(agent.name);

    final all = agent == null ? const <ModelInfo>[] : agentModelList(agent, cat);
    final labs = agent == null ? const <String>[] : agentModelLabs(agent.name);
    final q = _q.toLowerCase().trim();
    final list = all.where((m) {
      // What the agent itself reported always shows.
      final own = m.provider == 'agent';
      if (!own && !_older && (m.releaseDate ?? '').compareTo(_recent) < 0) return false;
      if (_lab != null && m.lab != _lab) return false;
      if (_reasoning && !m.reasoning) return false;
      if (_vision && !m.vision) return false;
      return q.isEmpty || m.modelId.toLowerCase().contains(q) || m.name.toLowerCase().contains(q);
    }).toList();
    switch (_sort) {
      case _Sort.newest:
        break; // Already: its own first, then newest.
      case _Sort.cheapest:
        list.sort((a, b) => a.blendedPrice.compareTo(b.blendedPrice));
      case _Sort.context:
        list.sort((a, b) => (b.contextWindow ?? 0).compareTo(a.contextWindow ?? 0));
      case _Sort.name:
        list.sort((a, b) => a.name.compareTo(b.name));
    }

    void pick(String? id, {String? label}) {
      if (agent == null) return;
      server.chooseModel(agent.id, id, label: label);
      Navigator.pop(context);
    }

    String source(ModelInfo m) => m.provider == 'agent' ? 'From $name' : (_labNames[m.lab] ?? m.lab ?? m.provider);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.xl, 0, Space.s, Space.xs),
            child: Row(
              children: [
                Expanded(child: Text('Agent model', style: context.text.titleLarge)),
                if (agent != null)
                  IconButton(
                    tooltip: 'Ask $name for its models',
                    icon: const Icon(Icons.forum_outlined),
                    onPressed: () {
                      server.askForModels(agent.id);
                      showSnack(context, 'Asked $name for its models');
                    },
                  ),
                IconButton(
                  tooltip: 'Refresh from models.dev',
                  onPressed: cat.loading ? null : () => ref.read(agentModelCatalogProvider.notifier).refresh(),
                  icon: cat.loading
                      ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Column(
                  children: [
                    // One chip per connected agent, like the router chips.
                    if (agents.length > 1)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(Space.l, Space.xs, Space.l, Space.s),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              for (final c in agents)
                                Padding(
                                  padding: const EdgeInsets.only(right: 6),
                                  child: ChoiceChip(
                                    avatar: Icon(Icons.terminal_rounded, size: 15, color: AppColors.success),
                                    label: Text(agentDisplayName(c.name)),
                                    selected: c.id == agent?.id,
                                    onSelected: (_) => setState(() {
                                      _agentId = c.id;
                                      _lab = null;
                                    }),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(Space.l, Space.xs, Space.l, Space.m),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search $name\'s models',
                          prefixIcon: Icon(Icons.search_rounded, size: 20, color: AppColors.text3),
                        ),
                        onChanged: (v) => setState(() => _q = v),
                      ),
                    ),
                    SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: Space.l),
                        children: [
                          _menuChip<_Sort>(Icons.sort_rounded, _sortLabels[_sort]!, [
                            for (final s in _Sort.values) (s, _sortLabels[s]!),
                          ], (s) => setState(() => _sort = s)),
                          const SizedBox(width: 6),
                          if (labs.length > 1) ...[
                            _menuChip<String>(
                              Icons.business_outlined,
                              _lab == null ? 'All labs' : (_labNames[_lab] ?? _lab!),
                              [('', 'All labs'), for (final l in labs) (l, _labNames[l] ?? l)],
                              (l) => setState(() => _lab = l.isEmpty ? null : l),
                            ),
                            const SizedBox(width: 6),
                          ],
                          _filter('Reasoning', _reasoning, (v) => _reasoning = v, icon: Icons.psychology_alt_outlined),
                          _filter('Vision', _vision, (v) => _vision = v, icon: Icons.image_outlined),
                          _filter('Older', _older, (v) => _older = v, icon: Icons.history_rounded),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, 0),
                      child: Text(
                        'Runs on your computer, on $name\'s own plan or key. Your pick goes with each message you send '
                        'here, and the agent switches where its client allows.',
                        style: context.text.bodySmall?.copyWith(color: AppColors.text3),
                      ),
                    ),
                    if (cat.error != null && cat.dev == null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, 0),
                        child: Text(
                          'Couldn\'t load models.dev: ${cat.error}',
                          style: context.text.bodySmall?.copyWith(color: AppColors.danger),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(Space.xl, Space.m, Space.xl, Space.xs + 2),
                      child: Row(
                        children: [
                          Text('${list.length} models', style: context.text.labelSmall),
                          const Spacer(),
                          Text('Input / output per 1M tokens', style: context.text.labelSmall),
                        ],
                      ),
                    ),
                    Expanded(
                      child: agent == null
                          ? Center(
                              child: Text(
                                'No agent is connected now.',
                                style: context.text.bodyMedium?.copyWith(color: AppColors.text2),
                              ),
                            )
                          : cat.loading && all.isEmpty
                          ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
                          : ListView.separated(
                              padding: const EdgeInsets.fromLTRB(Space.l, Space.xs, Space.l, Space.x4),
                              itemCount: list.length + 1,
                              separatorBuilder: (_, _) => const SizedBox(height: Space.s),
                              itemBuilder: (ctx, i) {
                                if (i == 0) {
                                  return _DefaultTile(
                                    agent: name,
                                    current: agent.currentModel == null ? null : agent.modelLabel(agent.currentModel!),
                                    selected: agent.chosenModel == null,
                                    onTap: () => pick(null),
                                  );
                                }
                                final m = list[i - 1];
                                return ModelTile(
                                  model: m,
                                  source: source(m),
                                  selected: m.modelId == agent.chosenModel,
                                  onTap: () => pick(m.modelId, label: m.name),
                                  onInfo: () => showModelDetails(
                                    context,
                                    m,
                                    via: ('Runs in', name),
                                    useLabel: 'Use with $name',
                                    onUse: () => pick(m.modelId, label: m.name),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filter(String label, bool value, void Function(bool) set, {IconData? icon}) => Padding(
    padding: const EdgeInsets.only(right: 6),
    child: FilterChip(
      avatar: icon == null ? null : Icon(icon, size: 15, color: value ? AppColors.accent : AppColors.text3),
      label: Text(label),
      selected: value,
      onSelected: (v) => setState(() => set(v)),
    ),
  );

  Widget _menuChip<V>(IconData icon, String label, List<(V, String)> items, ValueChanged<V> onSelect) =>
      PopupMenuButton<V>(
        onSelected: onSelect,
        itemBuilder: (_) => [for (final i in items) PopupMenuItem(value: i.$1, child: Text(i.$2))],
        child: Chip(
          avatar: Icon(icon, size: 15, color: AppColors.text3),
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label),
              Icon(Icons.arrow_drop_down_rounded, size: 18, color: AppColors.text3),
            ],
          ),
        ),
      );
}

/// "Its default": leave the model to the agent. Styled like a model card.
class _DefaultTile extends StatelessWidget {
  const _DefaultTile({required this.agent, required this.current, required this.selected, required this.onTap});
  final String agent;
  final String? current;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? AppColors.accentDim : AppColors.surface,
    borderRadius: BorderRadius.circular(Radii.l),
    child: InkWell(
      borderRadius: BorderRadius.circular(Radii.l),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, Space.m),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Radii.l),
          border: Border.all(color: selected ? AppColors.tint.withValues(alpha: 0.6) : AppColors.line),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('$agent\'s default', style: context.text.titleSmall?.copyWith(fontSize: 15)),
                      if (selected) ...[
                        const SizedBox(width: Space.s),
                        Icon(Icons.check_circle_rounded, size: 16, color: AppColors.accent),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    current == null ? 'Whatever it is set to on your computer' : 'Now $current',
                    style: context.text.bodySmall?.copyWith(color: AppColors.text3, fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(Icons.computer_rounded, size: 20, color: AppColors.text3),
          ],
        ),
      ),
    ),
  );
}
