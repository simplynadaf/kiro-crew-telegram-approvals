#!/usr/bin/env bash
# Remove everything the demo created, except the bot itself (delete that in BotFather: /deletebot).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
"$here/demo-volumes.sh" delete
"$here/ebs-watch.sh" remove
kirocrew config set telegram.enabled false 2>/dev/null
kirocrew config set telegram.allowed_user_ids '[]' 2>/dev/null
kirocrew config set agent.approval_mode auto 2>/dev/null
echo "Done. Now: Settings > Messaging Channels > Telegram > Remove token > Save, restart the gateway,"
echo "and send /deletebot to @BotFather so the old token stops working."
