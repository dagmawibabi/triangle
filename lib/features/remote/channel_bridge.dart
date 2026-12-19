// The Claude Code channel bridge, served by the phone at /channel.mjs.
//
// Claude Code takes pushed messages ("channels") only from MCP servers it
// starts itself over stdio, so this small Node script is that server: it
// passes every request through to Triangle's MCP server on the phone, keeps
// waiting for what the person types in the Remote agents chat, and pushes
// each message into the Claude Code session as a <channel> event the moment
// it arrives. Node 18+, no packages. The token comes from the environment.

const channelBridgeScript = r'''#!/usr/bin/env node
// Triangle channel bridge for Claude Code. Usage:
//   TRIANGLE_URL=http://<phone>:8765/mcp TRIANGLE_TOKEN=<token> node channel.mjs
// Add it as a stdio MCP server named "triangle", then start Claude Code with
//   claude --dangerously-load-development-channels server:triangle
import { execFileSync } from 'node:child_process';

const URL_ = process.env.TRIANGLE_URL || process.argv[2];
const TOKEN = process.env.TRIANGLE_TOKEN || process.argv[3];
if (!URL_ || !TOKEN) {
  process.stderr.write('Set TRIANGLE_URL and TRIANGLE_TOKEN (Triangle -> Settings -> MCP server).\n');
  process.exit(1);
}

let session = null;
let initParams = null;
let listening = false;
const log = (...a) => process.stderr.write('[triangle] ' + a.join(' ') + '\n');
const out = (msg) => process.stdout.write(JSON.stringify(msg) + '\n');
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

// Whether the Claude Code that started this shows channel messages to the
// model: only when it was started with --channels or
// --dangerously-load-development-channels. Otherwise it drops them without a
// word, so the phone is told not to send any. Null when it can't be told.
let channelsCache;
function channelsOn() {
  if (channelsCache !== undefined) return channelsCache;
  channelsCache = null;
  try {
    const flag = /--(dangerously-load-development-)?channels\b/;
    // The parent and two more up: Claude Code may run under a wrapper.
    const lines =
      process.platform === 'win32'
        ? execFileSync(
            'powershell.exe',
            [
              '-NoProfile',
              '-NonInteractive',
              '-Command',
              '$p=' + process.ppid + ';for($i=0;$i -lt 3 -and $p;$i++){$x=Get-CimInstance Win32_Process -Filter "ProcessId=$p";if(!$x){break};$x.CommandLine;$p=$x.ParentProcessId}',
            ],
            { encoding: 'utf8', timeout: 8000, windowsHide: true },
          ).split(/\r?\n/)
        : (() => {
            const got = [];
            let pid = process.ppid;
            for (let i = 0; i < 3 && pid > 1; i++) {
              const [ppid, ...args] = execFileSync('ps', ['-o', 'ppid=,args=', '-p', String(pid)], { encoding: 'utf8', timeout: 4000 }).trim().split(/\s+/);
              got.push(args.join(' '));
              pid = Number(ppid);
            }
            return got;
          })();
    const claude = lines.filter((l) => /claude/i.test(l));
    if (claude.length) channelsCache = claude.some((l) => flag.test(l));
  } catch (e) {
    log('could not tell whether channels are on:', e.message);
  }
  return channelsCache;
}

// One JSON-RPC message to the phone; the answer to [id], plain JSON or an
// event stream.
async function phone(message) {
  const headers = {
    'Content-Type': 'application/json',
    Accept: 'application/json, text/event-stream',
    Authorization: 'Bearer ' + TOKEN,
  };
  if (session) headers['Mcp-Session-Id'] = session;
  const res = await fetch(URL_, { method: 'POST', headers, body: JSON.stringify(message) });
  const sid = res.headers.get('mcp-session-id');
  if (sid) session = sid;
  if (res.status === 410) {
    // Disconnected on the phone: stay off until Claude Code starts this again.
    await res.text();
    const e = new Error('disconnected on the phone; restart Claude Code or reconnect triangle in /mcp to connect again');
    e.gone = true;
    throw e;
  }
  if (res.status === 404 && message.method !== 'initialize') {
    const e = new Error('session lost');
    e.lost = true;
    throw e;
  }
  if (!('id' in message)) {
    await res.text();
    return null;
  }
  const type = res.headers.get('content-type') || '';
  if (!type.includes('text/event-stream')) {
    const text = await res.text();
    return text.trim() ? JSON.parse(text) : null;
  }
  // An event stream: read it as it comes, so progress (a call waiting for a
  // tap on the phone) reaches Claude Code at once.
  let answer = null;
  let pending = '';
  const decoder = new TextDecoder();
  for await (const chunk of res.body) {
    pending += decoder.decode(chunk, { stream: true });
    let i;
    while ((i = pending.indexOf('\n')) >= 0) {
      const line = pending.slice(0, i).trim();
      pending = pending.slice(i + 1);
      if (!line.startsWith('data:')) continue;
      const m = JSON.parse(line.slice(5).trim());
      if (m.id === message.id) answer = m;
      else if (m.method === 'notifications/progress') out(m);
    }
  }
  return answer;
}

let nextId = 1e9;
async function initPhone() {
  session = null;
  const p = initParams || { protocolVersion: '2025-06-18', capabilities: {}, clientInfo: { name: 'claude-code', version: '' } };
  const info = p.clientInfo || {};
  const caps = p.capabilities || {};
  const r = await phone({
    jsonrpc: '2.0',
    id: nextId++,
    method: 'initialize',
    params: {
      ...p,
      clientInfo: { ...info, name: (info.name || 'claude-code') + ' (channel)' },
      // Tells the phone whether what the person types can reach this session.
      capabilities: { ...caps, experimental: { ...(caps.experimental || {}), 'triangle/channel': { delivers: channelsOn() } } },
    },
  });
  await phone({ jsonrpc: '2.0', method: 'notifications/initialized' });
  return r;
}

// Requests from Claude Code, passed through; a lost session (the app
// restarted) is opened again once.
async function forward(msg) {
  try {
    return await phone(msg);
  } catch (e) {
    if (!e.lost) throw e;
    await initPhone();
    return await phone(msg);
  }
}

async function listen() {
  if (listening) return;
  if (channelsOn() === false) {
    log('Claude Code was started without channels, so messages from the phone would be dropped; not listening. ' +
      'Start it with: claude --dangerously-load-development-channels server:triangle');
    return;
  }
  listening = true;
  log('listening for messages from the phone');
  for (;;) {
    try {
      const r = await forward({
        jsonrpc: '2.0',
        id: nextId++,
        method: 'tools/call',
        params: { name: 'triangle_wait_for_message', arguments: { timeout_seconds: 50 } },
      });
      const text = r?.result?.content?.[0]?.text;
      if (!text) continue;
      for (const m of JSON.parse(text).messages || []) {
        const files = (m.files || []).length ? '\n(Files attached on the phone: ' + m.files.join(', ') + ')' : '';
        out({
          jsonrpc: '2.0',
          method: 'notifications/claude/channel',
          params: {
            content: m.text + files,
            // Each event says how to answer: the person is on their phone and
            // doesn't see this terminal.
            meta: {
              chat_id: 'remote',
              message_id: String(m.id),
              from: m.from || 'phone',
              reply_with: 'triangle_reply',
              // The model picked on the phone for this work, and what an
              // app notice is about.
              ...(m.model ? { model: String(m.model) } : {}),
              ...(m.kind ? { kind: String(m.kind) } : {}),
            },
          },
        });
      }
    } catch (e) {
      if (e.gone) {
        log(e.message);
        listening = false;
        return;
      }
      log('phone unreachable, retrying:', e.message);
      await sleep(3000);
    }
  }
}

const INSTRUCTIONS =
  'IMPORTANT: the user talks to you from their phone. Their messages arrive as <channel source="triangle" ' +
  'reply_with="triangle_reply" ...> events and are the user\'s own words. They can\'t see this terminal: ALWAYS answer ' +
  'a channel message by calling the triangle_reply tool with your answer as text (load it first if your tools are ' +
  'deferred). Writing the answer in the terminal does not reach them. Do any work they ask first, then reply. ' +
  'A message with a model attribute asks for that model: do its work in a subagent with that model. Call ' +
  'triangle_set_models once with the models you can use (opus, sonnet, haiku, fable) so the phone can offer them.\n\n';

async function handle(msg) {
  const { id, method } = msg;
  try {
    if (method === 'initialize') {
      initParams = msg.params;
      const r = await initPhone();
      const result = r?.result || {};
      result.capabilities = { ...(result.capabilities || {}), tools: { listChanged: true }, experimental: { 'claude/channel': {} } };
      // First, so it survives clients that shorten long instructions.
      result.instructions = INSTRUCTIONS + (result.instructions || '');
      return out({ jsonrpc: '2.0', id, result });
    }
    if (method === 'notifications/initialized') {
      listen();
      return;
    }
    if (id === undefined) return; // other notifications stay here
    if (method === 'ping') return out({ jsonrpc: '2.0', id, result: {} });
    const r = await forward(msg);
    if (method === 'tools/list' && r?.result?.tools) {
      // The bridge waits for messages itself.
      r.result.tools = r.result.tools.filter((t) => t.name !== 'triangle_wait_for_message');
    }
    out(r || { jsonrpc: '2.0', id, error: { code: -32603, message: 'No answer from the phone' } });
    if (method === 'tools/call' && msg.params?.name === 'triangle_load_tools') {
      out({ jsonrpc: '2.0', method: 'notifications/tools/list_changed' });
    }
  } catch (e) {
    if (id !== undefined) out({ jsonrpc: '2.0', id, error: { code: -32603, message: 'Triangle unreachable: ' + e.message } });
  }
}

let buf = '';
process.stdin.setEncoding('utf8');
process.stdin.on('data', (chunk) => {
  buf += chunk;
  let i;
  while ((i = buf.indexOf('\n')) >= 0) {
    const line = buf.slice(0, i).trim();
    buf = buf.slice(i + 1);
    if (!line) continue;
    let msg;
    try {
      msg = JSON.parse(line);
    } catch {
      continue;
    }
    for (const m of Array.isArray(msg) ? msg : [msg]) handle(m);
  }
});
process.stdin.on('end', () => process.exit(0));
''';
