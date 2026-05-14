# cc-statusline

A Claude Code plugin that adds a one-button toggle for a rich, multi-line
statusline powered by [`ccstatusline`](https://www.npmjs.com/package/ccstatusline).

## What it looks like

```
Model: Opus 4.7 | Session: 36% · Block: 2h5m | Weekly: 39% · Reset: 1d28m
Thinking: high | Context: [█░░░░░░░░░░░░░░░] 68k/1000k (7%) | Session: 52m
Total: 23.6M   In: 384  Out: 198k  Cached: 23.4M   | Cost: $1.23
```

- Line 1 — model · 5-hour quota & reset · weekly quota & reset
- Line 2 — thinking effort · context bar · session clock
- Line 3 — token breakdown · session cost (USD)

## Slash commands

| Command | What it does |
|---|---|
| `/statusline-on` | Install `ccstatusline` if missing, write the bundled default config (only if no config exists yet), and add the `statusLine` block to `~/.claude/settings.json`. |
| `/statusline-off` | Remove the `statusLine` block from `~/.claude/settings.json`. Leaves the binary and config untouched. |
| `/statusline-status` | Report current on/off state, config path, and binary path. |

Open a new Claude Code window for changes to take effect — the current
window keeps the statusline it loaded at startup.

## Install

### From git (recommended for cross-machine use)

```bash
claude plugin marketplace add <git-url-of-this-repo>
claude plugin install cc-statusline
```

### Local, session-scoped (for testing)

```bash
claude --plugin-dir ~/projects/cc-statusline-plugin
```

### Local, persistent

Place this directory inside any marketplace you control, or point Claude
Code's plugin loader at it.

## Customize

After the first `/statusline-on`, edit
`~/.config/ccstatusline/settings.json` directly, or run the upstream TUI in
a **real terminal** (not via Claude Code's `!` shortcut, which has no TTY):

```bash
ccstatusline
```

The bundled default lives at `assets/default-config.json` and is only
copied when no user config exists — your customizations are safe across
`/statusline-on` re-runs.

## Requirements

- `node` / `npm` (used once, to install `ccstatusline` globally)
- `python3` (used by the controller script for JSON edits — bundled with macOS Xcode CLT)
