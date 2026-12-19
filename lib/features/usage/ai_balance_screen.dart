import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:omni_ai/omni_ai.dart' show ElevenLabsProvider, OmniAI, ProviderCredits;

import '../../app/theme.dart';
import '../ai/data/ai.dart';
import 'spend_limits.dart' show formatUsd;
import 'usage.dart';

/// What each AI provider with a key has left, read live with omni_ai
/// (`ai.credits`) where the provider has a balance API, and what this phone
/// spent through it in the last 30 days for every provider.
class AiBalanceScreen extends ConsumerStatefulWidget {
  const AiBalanceScreen({super.key});

  @override
  ConsumerState<AiBalanceScreen> createState() => _AiBalanceScreenState();
}

/// One provider's balance, as read.
class _Balance {
  const _Balance({this.credits, this.characters, this.error});
  final ProviderCredits? credits;

  /// ElevenLabs: characters used and the plan's limit this period.
  final ({int used, int limit, DateTime? resets})? characters;
  final String? error;
}

class _AiBalanceScreenState extends ConsumerState<AiBalanceScreen> {
  final Map<String, Future<_Balance>> _reads = {};

  @override
  void initState() {
    super.initState();
    _readAll();
  }

  void _readAll() {
    final ai = ref.read(aiProvider);
    _reads.clear();
    for (final id in _providersWithKeys(ai)) {
      if (balanceProviders.contains(id) || id == 'elevenlabs') _reads[id] = _read(ai, id);
    }
  }

  static Future<_Balance> _read(OmniAI ai, String id) async {
    try {
      if (id == 'elevenlabs') {
        final p = ai.provider(id) as ElevenLabsProvider;
        final s = await p.subscription().timeout(const Duration(seconds: 20));
        final reset = (s['next_character_count_reset_unix'] as num?)?.toInt();
        return _Balance(
          characters: (
            used: (s['character_count'] as num?)?.toInt() ?? 0,
            limit: (s['character_limit'] as num?)?.toInt() ?? 0,
            resets: reset == null ? null : DateTime.fromMillisecondsSinceEpoch(reset * 1000),
          ),
        );
      }
      return _Balance(credits: await ai.credits(id).timeout(const Duration(seconds: 20)));
    } catch (e) {
      return _Balance(error: aiErrorText(e));
    }
  }

  /// Provider ids with a key or address, in Settings order.
  static List<String> _providersWithKeys(OmniAI ai) => [
    for (final p in ai.configuredProviders)
      if (_title(p.id) != null) p.id,
  ];

  static String? _title(String id) =>
      AiRouter.values.where((r) => r.providerId == id).firstOrNull?.title ??
      moreProviders.where((m) => m.id == id).firstOrNull?.title ??
      switch (id) {
        'elevenlabs' => 'ElevenLabs',
        'addis' => 'Addis AI',
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final ai = ref.watch(aiProvider);
    final usage = ref.watch(usageProvider);
    final since = DateTime.now().subtract(const Duration(days: 30));
    final ids = _providersWithKeys(ai);
    double spent(String id) => usage
        .where((e) => e.at.isAfter(since) && canonicalModelId(e.model).startsWith('$id:'))
        .fold<double>(0, (n, e) => n + e.cost);
    final total = ids.fold<double>(0, (n, id) => n + spent(id));
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI balance'),
        actions: [
          IconButton(
            tooltip: 'Check again',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => setState(_readAll),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, Space.x4),
            children: [
              Text(
                'Read live from each provider where it offers a balance (Vercel AI Gateway, OpenRouter, DeepSeek, '
                'ElevenLabs). For the others, the amount shown is what this phone spent through them in the last '
                '30 days; check their dashboards for the account balance.',
                style: context.text.bodySmall,
              ),
              const SizedBox(height: Space.l),
              if (ids.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(Space.x4),
                  child: Text('No AI provider has a key yet. Add one under Settings → AI.', textAlign: TextAlign.center, style: context.text.bodySmall),
                )
              else ...[
                Text('${formatUsd(total)} spent from this phone in 30 days', style: context.text.titleSmall),
                const SizedBox(height: Space.m),
                for (final id in ids)
                  _ProviderCard(
                    title: _title(id)!,
                    spent: spent(id),
                    balance: _reads[id],
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  const _ProviderCard({required this.title, required this.spent, required this.balance});
  final String title;
  final double spent;
  final Future<_Balance>? balance;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: Space.s),
    padding: const EdgeInsets.all(Space.l),
    decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(Radii.l)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: context.text.titleSmall)),
            Text('${formatUsd(spent)} · 30 d', style: context.text.labelSmall?.copyWith(fontFeatures: tabularFigures)),
          ],
        ),
        const SizedBox(height: Space.s),
        if (balance == null)
          Text('This provider has no balance API.', style: context.text.bodySmall)
        else
          FutureBuilder<_Balance>(
            future: balance,
            builder: (context, snap) {
              if (!snap.hasData) return const LinearProgressIndicator(minHeight: 3);
              final b = snap.data!;
              if (b.error != null) {
                return Text('Couldn\'t read the balance: ${b.error}', style: context.text.bodySmall?.copyWith(color: AppColors.warning));
              }
              if (b.characters case final c?) {
                final left = (c.limit - c.used).clamp(0, c.limit);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$left characters left', style: context.text.headlineSmall?.copyWith(fontFeatures: tabularFigures)),
                    const SizedBox(height: Space.xs),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(value: c.limit == 0 ? 0 : c.used / c.limit, minHeight: 5, backgroundColor: AppColors.surface3),
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      '${c.used} of ${c.limit} used'
                      '${c.resets == null ? '' : ' · resets ${MaterialLocalizations.of(context).formatMediumDate(c.resets!)}'}',
                      style: context.text.bodySmall,
                    ),
                  ],
                );
              }
              final c = b.credits!;
              final parts = [
                if (c.used != null) '${formatUsd(c.used!)} used',
                if (c.total != null) '${formatUsd(c.total!)} bought',
                if (c.limit != null) '${formatUsd(c.limit!)} key limit',
                if (c.source == 'key') 'this key only',
              ];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.balance == null ? 'Balance unknown' : '${formatUsd(c.balance!)} left',
                    style: context.text.headlineSmall?.copyWith(
                      fontFeatures: tabularFigures,
                      color: c.balance != null && c.balance! < 1 ? AppColors.warning : null,
                    ),
                  ),
                  if (parts.isNotEmpty) Text(parts.join(' · '), style: context.text.bodySmall),
                ],
              );
            },
          ),
      ],
    ),
  );
}
