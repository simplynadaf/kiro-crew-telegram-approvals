#!/usr/bin/env bash
# Hourly read-only EBS report. add: registers the job; remove: deletes it.
# After "add", open Schedule > ebs-watch > Telegram destination > Private chat > Save (the CLI --channel flag is Slack only).
# Usage: scripts/ebs-watch.sh add|remove
set -euo pipefail
PROMPT="Read-only: list unattached EBS volumes in us-east-1 as short bullets with id, Name, size, age and monthly cost at 0.08 USD per GB. Total at the end. Never change anything."
case "${1:-}" in
  add)
    kirocrew cron add ebs-watch "$PROMPT" --every 3600 --agent kirocrew-research \
      --minimal-context --approval-mode auto 2>/dev/null ;;
  remove)
    id="$(kirocrew cron list 2>/dev/null | awk '$3 == "ebs-watch" {print $2}' | head -1)"
    if [ -z "$id" ]; then echo "no ebs-watch job"; exit 0; fi
    kirocrew cron remove "$id" 2>/dev/null ;;
  *) echo "usage: $0 add|remove" >&2; exit 2 ;;
esac
