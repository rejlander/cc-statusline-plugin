# cc-statusline marketplace

A single-plugin Claude Code marketplace hosting **cc-statusline** — a
one-button toggle for a rich, multi-line statusline powered by
[`ccstatusline`](https://www.npmjs.com/package/ccstatusline).

## Install

```bash
claude plugin marketplace add https://github.com/rejlander/cc-statusline-plugin
claude plugin install cc-statusline
```

Then in any Claude Code window:

- `/statusline-on` — install `ccstatusline` (via npm) if missing, write the bundled default config (only when none exists), and add the `statusLine` block to `~/.claude/settings.json`.
- `/statusline-off` — remove the `statusLine` block.
- `/statusline-status` — report current state, config path, and binary path.

Open a new Claude Code window for changes to take effect.

## Plugin source

See [`plugins/cc-statusline/`](./plugins/cc-statusline) for the plugin
itself, including the bundled default config snapshot and the controller
script.

## License

MIT.
