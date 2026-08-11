# ClawSouls for herdr

Agent identity for your panes. herdr shows you *what state* your agents are in — this plugin shows you *who they are*.

Three popup panes, powered by [Soul Spec](https://github.com/clawsouls/soulspec) files (`SOUL.md`, `IDENTITY.md`, …) and the [`clawsouls`](https://www.npmjs.com/package/clawsouls) CLI:

| Pane | What it does |
|---|---|
| **Who is this agent?** (`persona`) | Reads the focused workspace's Soul Spec files and shows the agent's identity, file inventory, and freshness |
| **SoulScan safety check** (`soulscan`) | Runs SoulScan on the workspace: integrity (checksums), 53 safety patterns, persona consistency |
| **Installed souls** (`souls`) | Lists installed souls and shows install/switch/restore commands |

## Install

```bash
herdr plugin install clawsouls/clawsouls-herdr-plugin
```

Then open a pane from herdr's plugin pane menu, or:

```bash
herdr plugin pane open --plugin clawsouls --entrypoint persona
```

Requires `node`/`npx` (for the `clawsouls` CLI; installed on demand via `npx -y`) and `python3` (context parsing — present on macOS by default).

## Local development

```bash
git clone https://github.com/clawsouls/clawsouls-herdr-plugin
herdr plugin link ./clawsouls-herdr-plugin
```

## Quick test checklist

1. `herdr` (start or attach a session) in a workspace that has a `SOUL.md` (any OpenClaw-style agent workspace works)
2. Open **Who is this agent?** → expect the file inventory + identity header
3. Open **SoulScan safety check** → expect the scan report (first run may take a moment while `npx` fetches the CLI)
4. Open **Installed souls** → expect your installed soul list + command hints
5. In a workspace *without* persona files, **Who is this agent?** should show the "no persona files" hint instead

## License

Apache-2.0
