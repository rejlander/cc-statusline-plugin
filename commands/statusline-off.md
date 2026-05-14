---
description: 关闭 cc-statusline 状态栏(从 ~/.claude/settings.json 中移除 statusLine 块,保留 ccstatusline 二进制和配置文件)
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/scripts/cc-statusline-ctl.sh:*)
---

Run `${CLAUDE_PLUGIN_ROOT}/scripts/cc-statusline-ctl.sh off` and report its output verbatim. Then remind the user in one sentence that they need to open a new Claude Code window to see the status bar disappear.
