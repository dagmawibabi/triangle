<script lang="ts">
	import { onMount } from 'svelte';
	import { setupReveals } from '#lib/motion.js';
	import Tri from '#lib/components/Tri.svelte';

	// How the computer reaches the phone. The setups below follow it.
	type Via = 'wifi' | 'usb';
	let via = $state<Via>('wifi');
	const host = $derived(via === 'wifi' ? '192.168.1.20' : '127.0.0.1');
	const url = $derived(`http://${host}:8765/mcp`);
	const token = '<token>';

	const guides = {
		wifi: {
			label: 'Wi-Fi',
			note: 'The computer and the phone are on the same network. Nothing is installed on the computer, and you can walk away from the desk.',
			steps: [
				{
					title: 'Turn the server on',
					text: 'In Triangle, open <strong>Settings → MCP server</strong> and tap <strong>Turn it on</strong>. The first start makes a secret token.'
				},
				{
					title: 'Open Connect',
					text: 'The <strong>Connect</strong> tab shows the server URL, like <code>http://192.168.1.20:8765/mcp</code>, and the token. If there’s no address, join Wi-Fi (or turn on the hotspot) and refresh.'
				},
				{
					title: 'Copy the setup for your client',
					text: 'Under <strong>Set up a client</strong>, pick yours and tap <strong>Copy setup</strong>. It already has the address and the token in it. Paste it where the setup says.'
				},
				{
					title: 'Start your agent',
					text: 'It shows under <strong>Connected agents</strong> on the Overview tab, and you can talk to it in the <strong>Remote agents</strong> chat.'
				}
			]
		},
		usb: {
			label: 'USB',
			note: 'Over a cable with adb. Works without Wi-Fi, and nothing on your network can reach the phone. Turn off Allow Wi-Fi connections under Access to use USB only.',
			steps: [
				{
					title: 'Connect the cable',
					text: 'Turn on <strong>USB debugging</strong> in the phone’s developer options, plug it in, and allow the computer when the phone asks.'
				},
				{
					title: 'Turn the server on',
					text: 'In Triangle, open <strong>Settings → MCP server</strong> and tap <strong>Turn it on</strong>. Under <strong>Connect</strong>, choose USB.'
				},
				{
					title: 'Forward the port',
					text: 'On the computer, run <code>adb forward tcp:8765 tcp:8765</code>. The phone’s server is now at <code>http://127.0.0.1:8765/mcp</code>. Run it again after you reconnect the cable.'
				},
				{
					title: 'Copy the setup for your client',
					text: 'Tap <strong>Copy setup</strong> for yours, paste it, and start your agent. It shows under <strong>Connected agents</strong>.'
				}
			]
		}
	} as const;

	const clients = $derived([
		{
			id: 'claude',
			name: 'Claude Code',
			where: 'Run in a terminal (Node 18+), then start Claude Code with the last line.',
			note: 'Your messages from the Remote agents chat land in the session as they arrive. The small bridge script is served by the phone itself.',
			text: [
				`curl -o triangle-channel.mjs ${url.replace(/\/mcp$/, '/channel.mjs')}`,
				`claude mcp add triangle -e TRIANGLE_URL=${url} -e TRIANGLE_TOKEN=${token} -- node "<full path to>/triangle-channel.mjs"`,
				'claude --dangerously-load-development-channels server:triangle'
			].join('\n')
		},
		{
			id: 'claude-tools',
			name: 'Claude Code (tools)',
			where: 'Run in a terminal.',
			note: 'Tools only. Claude Code can use everything, but what you type in the Remote agents chat can’t reach it.',
			text: `claude mcp add --transport http triangle ${url} --header "Authorization: Bearer ${token}"`
		},
		{
			id: 'codex',
			name: 'Codex',
			where: '~/.codex/config.toml',
			text: `[mcp_servers.triangle]\nurl = "${url}/${token}"`
		},
		{
			id: 'cursor',
			name: 'Cursor',
			where: '~/.cursor/mcp.json',
			text: JSON.stringify(
				{
					mcpServers: { triangle: { url, headers: { Authorization: `Bearer ${token}` } } }
				},
				null,
				2
			)
		},
		{
			id: 'vscode',
			name: 'VS Code',
			where: '.vscode/mcp.json',
			text: JSON.stringify(
				{
					servers: {
						triangle: { type: 'http', url, headers: { Authorization: `Bearer ${token}` } }
					}
				},
				null,
				2
			)
		},
		{
			id: 'others',
			name: 'Windsurf, Gemini',
			where: 'Their MCP settings file.',
			text: JSON.stringify(
				{
					mcpServers: {
						triangle: {
							serverUrl: url,
							httpUrl: url,
							headers: { Authorization: `Bearer ${token}` }
						}
					}
				},
				null,
				2
			)
		},
		{
			id: 'desktop',
			name: 'Claude Desktop',
			where: 'Add a custom connector, or paste into any URL field.',
			note: 'For clients that can’t send headers: the token goes in the address.',
			text: `${url}/${token}`
		},
		{
			id: 'sse',
			name: 'Older (SSE)',
			where: 'For clients that only speak HTTP+SSE.',
			text: `${url.replace(/\/mcp$/, '/sse')}/${token}`
		}
	]);
	let clientId = $state('claude');
	const client = $derived(clients.find((item) => item.id === clientId) ?? clients[0]);

	let copied = $state(false);
	let copiedTimer: ReturnType<typeof setTimeout> | undefined;
	async function copy() {
		try {
			await navigator.clipboard.writeText(client.text);
			copied = true;
			clearTimeout(copiedTimer);
			copiedTimer = setTimeout(() => (copied = false), 1600);
		} catch {
			copied = false;
		}
	}

	const flow = [
		{
			title: 'Your computer',
			text: 'Claude Code, Codex, Cursor, VS Code, Claude Desktop or any MCP client, with its own AI.',
			items: ['No install', 'Your agent, your model']
		},
		{
			title: 'Triangle on your phone',
			text: 'An MCP server at /mcp on port 8765. Every request carries the token.',
			items: ['Wi-Fi or USB', 'Token required']
		},
		{
			title: 'The app’s own tools',
			text: 'Calls go through the same path as Triangle’s assistant: your switches, approvals and holds.',
			items: ['Telegram and apps', 'Phone, files, web']
		}
	];

	const works = [
		{
			title: 'One tool path',
			text: 'A call from your agent runs exactly like one from Triangle’s own assistant. Switched-off tools are never offered, and anything that needs your OK waits for a tap on the phone.'
		},
		{
			title: 'Tools load as needed',
			text: 'Agents start with the core groups (messages, chats, memory, files, web and a few more). They list the rest with <code>triangle_tool_groups</code>, add groups with <code>triangle_load_tools</code>, or find one with <code>triangle_search_tools</code> and run it with <code>triangle_call</code>. Their context stays small.'
		},
		{
			title: 'A chat with your agent',
			text: 'The Remote agents chat on the phone shows every call, the approvals waiting for you, and a conversation with the agent. It picks up your messages with <code>triangle_wait_for_message</code> and answers with <code>triangle_reply</code>.'
		},
		{
			title: 'Pick its model from the phone',
			text: 'The model menu in the Remote agents chat lists the agent’s own models (Claude Code’s Opus, Sonnet, Haiku and Fable, or what others report with <code>triangle_set_models</code>), so you choose who does the work.'
		},
		{
			title: 'Standard transports',
			text: 'Streamable HTTP at /mcp, and the older HTTP+SSE at /sse for clients that only speak that. Protocol versions 2025-06-18, 2025-03-26 and 2024-11-05.'
		}
	];

	const uses = [
		{
			title: 'Ask your coding agent about your chats',
			text: '“Summarize what the team said about the release in the dev group, then draft a reply.” The draft waits for your OK on the phone.'
		},
		{
			title: 'Hear from it when it’s done',
			text: 'Tell Claude Code to message you on Telegram when the build passes or the tests fail, so you can leave the desk.'
		},
		{
			title: 'Steer it from your phone',
			text: 'Away from the computer, type in the Remote agents chat. The agent gets your message, keeps working, and replies there.'
		},
		{
			title: 'Hand it your phone’s reach',
			text: 'Reminders, files, saved notes, web pages and the apps you connected become tools for whichever agent you already use.'
		}
	];

	const modes = [
		{
			title: 'Follow my approval settings',
			text: 'The default. As for the app’s own assistant (Settings → Approvals): rules, holds and the content check apply.'
		},
		{
			title: 'Ask for every action',
			text: 'Anything that sends, changes or deletes waits for a tap on the phone.'
		},
		{
			title: 'Read only',
			text: 'Agents only get tools that read. Nothing can be sent, changed or deleted.'
		}
	];

	const faqs = [
		{
			question: 'Does it work when the phone is locked?',
			answer: 'The server runs while the app is alive. Turn on “Keep running in the background” to keep it up with the screen off.'
		},
		{
			question: 'Who can connect?',
			answer: 'Only this phone (over USB) and private network addresses (over Wi-Fi), and only with the token. Requests from web pages are refused. Anyone on your network who has the token can use the tools you have on, within your approval settings.'
		},
		{
			question: 'The token leaked. What now?',
			answer: 'Under Connect, open the menu next to the token and choose “Make a new token”. Every connected agent is disconnected, and each client needs the new token.'
		},
		{
			question: 'My agent says it can’t receive messages.',
			answer: 'It was added as tools only. In Claude Code, use the Claude Code setup (with the channel bridge) and start it with the --dangerously-load-development-channels line. It can still use every tool either way.'
		},
		{
			question: 'It says the port is in use.',
			answer: 'Something else on the phone has port 8765. Under Access → Network, pick another port between 1024 and 65535, then copy the setup again.'
		},
		{
			question: 'Where do I see what an agent did?',
			answer: 'The Audit tab records every session, connection, refusal and tool call, with what it was asked and how it ended. The Overview shows calls today and who is connected, and you can disconnect any agent there.'
		}
	];

	onMount(() => setupReveals());
</script>

<svelte:head>
	<title>MCP server: Triangle</title>
	<meta
		name="description"
		content="Turn Triangle into an MCP server. Claude Code, Codex, Cursor, VS Code and other agents on your computer use your phone’s tools over Wi-Fi or USB, with your approvals."
	/>
	<meta property="og:title" content="Triangle as an MCP server" />
	<meta property="og:type" content="website" />
</svelte:head>

<main id="main" class="mcp">
	<section class="catalogue-top mcp-top" aria-labelledby="mcp-heading">
		<h1 id="mcp-heading" class="catalogue-title">
			<span class="line"><span>Your phone,</span></span>
			<span class="line"><span>as an MCP server.</span></span>
		</h1>
		<p class="catalogue-intro">
			Claude Code, Codex, Cursor, VS Code, Claude Desktop and other MCP clients on your computer
			connect straight to Triangle on your phone and use its tools with their own AI. Nothing is
			installed on the computer, and nothing goes out until you say so.
		</p>
		<div class="companion-actions mcp-actions">
			<a class="button" data-magnetic href="#setup"><span>Set it up</span><Tri turn={180} /></a>
			<a class="link" href="/tools"><span>See the tools it shares</span></a>
		</div>
	</section>

	<section class="mcp-how band" id="how" aria-labelledby="how-heading">
		<div class="heading" data-reveal="type"><h2 id="how-heading">How it works.</h2></div>
		<ol class="mcp-flow" data-reveal>
			{#each flow as item, index}
				<li style={`--i: ${index}`}>
					<span class="mcp-flow-step">{index + 1}</span>
					<h3>{item.title}</h3>
					<p>{item.text}</p>
					<ul>
						{#each item.items as tag}<li>{tag}</li>{/each}
					</ul>
					{#if index < flow.length - 1}<Tri size={14} class="mcp-flow-tri" />{/if}
				</li>
			{/each}
		</ol>
		<ul class="principles mcp-works" data-reveal>
			{#each works as item}
				<li>
					<h3>{item.title}</h3>
					<p>{@html item.text}</p>
				</li>
			{/each}
		</ul>
	</section>

	<section class="mcp-uses band" aria-labelledby="uses-heading">
		<div class="heading" data-reveal="type"><h2 id="uses-heading">What you can do with it.</h2></div>
		<div class="companion-facts mcp-use-grid" data-reveal>
			{#each uses as item}
				<div>
					<h4>{item.title}</h4>
					<p>{item.text}</p>
				</div>
			{/each}
		</div>
	</section>

	<section class="companion-section band" id="setup" aria-labelledby="setup-heading">
		<div class="heading" data-reveal="type"><h2 id="setup-heading">Set it up.</h2></div>
		<div class="guide">
			<div class="guide-side" data-reveal>
				<h3>How the computer reaches the phone.</h3>
				<div
					class="modes"
					role="group"
					aria-label="How to connect"
					style={`--mode: ${via === 'wifi' ? 0 : 1}`}
				>
					{#each Object.entries(guides) as [mode, guide]}
						<button
							type="button"
							class:active={via === mode}
							aria-pressed={via === mode}
							onclick={() => (via = mode as Via)}
						>
							{guide.label}
						</button>
					{/each}
				</div>
				{#key via}<p class="mode-note">{guides[via].note}</p>{/key}
			</div>
			{#key via}
				<ol class="guide-steps">
					{#each guides[via].steps as step, index}
						<li style={`--i: ${index}`}>
							<h4>{step.title}</h4>
							<p>{@html step.text}</p>
						</li>
					{/each}
				</ol>
			{/key}
		</div>

		<div class="mcp-clients" data-reveal>
			<div class="mcp-clients-head">
				<h3>Set up a client.</h3>
				<p>
					The app makes these for you with your real address and token. Here they show
					<code>{host}</code> and <code>{token}</code> in their place.
				</p>
			</div>
			<div class="mcp-client-list" role="tablist" aria-label="MCP clients">
				{#each clients as item (item.id)}
					<button
						type="button"
						role="tab"
						aria-selected={clientId === item.id}
						class:active={clientId === item.id}
						onclick={() => (clientId = item.id)}
					>
						{item.name}
					</button>
				{/each}
			</div>
			<div class="mcp-snippet" role="tabpanel">
				<div class="mcp-snippet-bar">
					<span>{client.where}</span>
					<button type="button" class="mcp-copy" onclick={copy}>
						{copied ? 'Copied' : 'Copy'}
					</button>
				</div>
				{#key client.id + via}<pre><code>{client.text}</code></pre>{/key}
				{#if client.note}<p class="mcp-snippet-note">{client.note}</p>{/if}
			</div>
		</div>
	</section>

	<section class="control band mcp-access" aria-labelledby="access-heading">
		<div class="control-copy">
			<div data-reveal="type"><h2 id="access-heading">You decide what agents may do.</h2></div>
			<ul class="principles" data-reveal>
				{#each modes as item}
					<li>
						<h3>{item.title}</h3>
						<p>{item.text}</p>
					</li>
				{/each}
			</ul>
		</div>
		<div class="approval mcp-tabs" data-reveal>
			<p class="approval-top">Settings → MCP server</p>
			<h3>Four tabs.</h3>
			<dl>
				<dt>Overview</dt>
				<dd>Whether it’s running, connected agents, calls today, and shortcuts.</dd>
				<dt>Connect</dt>
				<dd>The address, the token, a QR code, and a setup for each client.</dd>
				<dt>Access</dt>
				<dd>Approvals, whether agents see every tool at once, Wi-Fi and the port.</dd>
				<dt>Audit</dt>
				<dd>Every session and tool call, and every refused connection.</dd>
			</dl>
			<p class="approval-note">
				Even when a tool is allowed, a call waits for you if the agent has just read messages,
				emails or pages written by someone else.
			</p>
		</div>
	</section>

	<section class="faq band" aria-labelledby="mcp-faq-heading">
		<div class="heading" data-reveal="type"><h2 id="mcp-faq-heading">Questions.</h2></div>
		<div class="faq-list" data-reveal>
			{#each faqs as item}
				<details name="mcp-faq">
					<summary><span>{item.question}</span><Tri size={12} class="faq-mark" /></summary>
					<p>{item.answer}</p>
				</details>
			{/each}
		</div>
	</section>

	<section class="catalogue-more">
		<p>Triangle also connects to other MCP servers, and to your PC with the companion.</p>
		<a class="button" data-magnetic href="/#download"><span>Get Triangle</span><Tri /></a>
	</section>
</main>
