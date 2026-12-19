import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omni_ai/omni_ai.dart' show ModelsDev;
import 'package:teleai/features/remote/agent_models.dart';
import 'package:teleai/features/remote/mcp_server.dart';

Map<String, dynamic> _model(String name, String date, {bool tools = true}) => {
  'name': name,
  'release_date': date,
  'tool_call': tools,
  'reasoning': true,
  'limit': {'context': 200000, 'output': 64000},
  'cost': {'input': 3, 'output': 15},
  'modalities': {
    'input': ['text', 'image'],
    'output': ['text'],
  },
};

void main() {
  final dev = ModelsDev.parse(
    jsonEncode({
      'anthropic': {
        'models': {
          'claude-sonnet-4-5': _model('Claude Sonnet 4.5', '2025-09-29'),
          'claude-sonnet-4-5-20250929': _model('Claude Sonnet 4.5', '2025-09-29'),
          'claude-opus-4-1': _model('Claude Opus 4.1', '2025-08-05'),
          'claude-embed': _model('Embedder', '2025-10-01', tools: false),
        },
      },
      'openai': {
        'models': {'gpt-5-codex': _model('GPT-5 Codex', '2025-09-15')},
      },
    }),
  );
  final cat = AgentModelCatalog(dev: dev);

  test('each agent gets its labs\' models from models.dev, one per name, newest first', () {
    final claude = McpClient(id: '1', address: '', transport: 'http')..name = 'claude-code (channel)';
    final ids = agentModelList(claude, cat).map((m) => m.modelId).toList();
    expect(ids, ['claude-sonnet-4-5', 'claude-opus-4-1']);

    final codex = McpClient(id: '2', address: '', transport: 'http')..name = 'codex-mcp-client';
    final m = agentModelList(codex, cat).single;
    expect(m.modelId, 'gpt-5-codex');
    expect(m.contextWindow, 200000);
    expect(m.inputPrice, 3);
  });

  test('models an agent reports come first, with models.dev details; Claude Code\'s aliases only when offline', () {
    final codex = McpClient(id: '2', address: '', transport: 'http')
      ..name = 'codex-mcp-client'
      ..reportedModels = const [(id: 'gpt-5-codex', label: 'GPT-5 Codex (high)')];
    final list = agentModelList(codex, cat);
    expect(list.first.name, 'GPT-5 Codex (high)');
    expect(list.first.reasoning, isTrue);
    expect(list, hasLength(1));

    final claude = McpClient(id: '1', address: '', transport: 'http')..name = 'claude-code';
    expect(agentModelList(claude, const AgentModelCatalog()).map((m) => m.modelId), containsAll(['opus', 'sonnet']));
  });
}
