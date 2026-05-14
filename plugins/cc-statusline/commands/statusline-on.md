---
description: 启用 cc-statusline 状态栏(必要时自动安装 ccstatusline 并写入默认配置)
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/scripts/cc-statusline-ctl.sh:*)
---

Run `${CLAUDE_PLUGIN_ROOT}/scripts/cc-statusline-ctl.sh on` and report its output verbatim. Then remind the user in one sentence that they need to open a new Claude Code window to see the new statusline take effect (the current window keeps the statusline it loaded at startup).
