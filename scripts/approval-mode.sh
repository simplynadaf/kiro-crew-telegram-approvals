#!/usr/bin/env bash
# Make channel turns (Telegram, Slack, ...) ask before every tool call, or go back to the default.
# Usage: scripts/approval-mode.sh interactive|auto     then restart the gateway (Settings > About > Restart gateway).
set -euo pipefail
mode="${1:-}"
case "$mode" in interactive|auto) ;; *) echo "usage: $0 interactive|auto" >&2; exit 2 ;; esac
kirocrew config get agent.approval_mode 2>/dev/null
kirocrew config set agent.approval_mode "$mode" 2>/dev/null
echo "Restart the gateway to apply: Settings > About > Restart gateway (or: kirocrew restart)"
