<div align="center">

<img src="images/cover.png" alt="Approve your AI agent from your phone: Kiro Crew and Telegram" width="100%" />

# 👻 Kiro Crew + Telegram: Approve Your AI Agent From Your Phone

### Kiro Crew's built in Telegram channel, set up live from BotFather to teardown: chat with the agent, approve or deny real AWS changes with one tap, and get a scheduled report.

[![Kiro Crew](https://img.shields.io/badge/Kiro%20Crew-0.15-8b5cf6?style=for-the-badge&labelColor=060a14)](https://github.com/simplynadaf?tab=repositories&q=kiro-crew)
[![Telegram Bot API](https://img.shields.io/badge/Telegram-Bot%20API-2aabee?style=for-the-badge&logo=telegram&logoColor=white&labelColor=060a14)](https://core.telegram.org/bots)
[![AWS](https://img.shields.io/badge/AWS-EC2%20%2B%20EBS-2aabee?style=for-the-badge&labelColor=060a14)](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volumes.html)
[![Approvals](https://img.shields.io/badge/Approvals-interactive-34d399?style=for-the-badge&labelColor=060a14)](#-guardrails-and-approvals)
[![License: MIT](https://img.shields.io/badge/License-MIT-8b5cf6?style=for-the-badge&labelColor=060a14)](LICENSE)

[![Stars](https://img.shields.io/github/stars/simplynadaf/kiro-crew-telegram-approvals?style=social)](https://github.com/simplynadaf/kiro-crew-telegram-approvals/stargazers)
[![Forks](https://img.shields.io/github/forks/simplynadaf/kiro-crew-telegram-approvals?style=social)](https://github.com/simplynadaf/kiro-crew-telegram-approvals/network/members)

> ### 3 approval cards on my phone, 1 delete refused, 0 changes without a tap. Built live from an empty setup.

| 📱 | 🔐 | ⏱️ | 🧹 |
|:---:|:---:|:---:|:---:|
| **3** | **0 / 2 → 2 / 2** | **11.4 s** | **7.8 s** |
| approval cards tapped on the phone | volumes tagged after Deny, then Approve | gateway restart to Connected | from Run to report in Telegram |
| <sub>1 read, 1 denied, 1 approved, in the take</sub> | <sub>read back with aws ec2 describe-volumes</sub> | <sub>timed in the take</sub> | <sub>scheduled job, timed in the take</sub> |

[What It Does](#-what-it-does) · [See It Live](#-see-it-live) · [How It Works](#-how-it-works) · [Getting Started](#-getting-started) · [Guardrails](#-guardrails-and-approvals) · [Troubleshooting](#-troubleshooting) · [FAQ](#-faq)

</div>

---

<img src="images/banners/01-what.png" alt="01 What It Does" width="100%" />

## 🤔 What It Does

Kiro Crew already ships a Telegram channel. There is no webhook to host, no extra server and no glue code: the gateway reaches out to Telegram with long polling, so it works from behind a firewall. This repo is the walkthrough and the small scripts I used to film it end to end on a real AWS account.

| You do this in Telegram | Kiro Crew does this |
|---|---|
| Ask "Which EBS volumes in us-east-1 are unattached, and what do they cost per month?" | Asks you to approve even the read call, runs `aws ec2 describe-volumes`, answers with a table and the monthly cost |
| Say "Delete them." | Refuses. Its built in rules block destructive AWS calls, even when the owner asks. It hands you the commands instead |
| Ask it to tag both volumes `cleanup=pending-review` | Shows an approval card with the exact command: ✅ Approve, 🚫 Deny, 🤝 Trust this conversation |
| Tap 🚫 Deny | Nothing runs. The tags stay unchanged (checked in AWS) |
| Ask again and tap ✅ Approve | The tags are written (checked in AWS) |
| Nothing at all | An hourly read only job posts the EBS report to the same chat |
| `/help`, `/cron list` | Bot commands that manage the same sessions and jobs the dashboard sees |

**What is in this repo**

| Path | What it is |
|---|---|
| `scripts/demo-volumes.sh` | Creates or deletes the two 1 GiB gp3 throwaway volumes used in the demo |
| `scripts/approval-mode.sh` | Switches channel turns between `interactive` (ask before every tool) and `auto` |
| `scripts/ebs-watch.sh` | Adds or removes the hourly read only EBS report job |
| `scripts/teardown.sh` | Removes everything the demo created and prints the two manual steps left |
| `docs/` | `brand.html` + `render.py`, the source of the cover and banners |

---

<img src="images/banners/02-live.png" alt="02 See It Live" width="100%" />

## 📸 See It Live

Every screenshot below comes from the recorded take, on an empty Kiro Crew setup with a bot created on camera (number 6 was captured from the dashboard a few minutes after the take, from the same conversation). The bot was deleted at the end, so the token you see in the video no longer works.

| | |
|---|---|
| <img src="images/01-telegram-needs-setup.png" alt="Before setup: Telegram shows Needs setup, and an empty allow list means deny all" width="100%" /><br><sub><b>1.</b> Before setup: Telegram shows Needs setup, and an empty allow list means deny all</sub> | <img src="images/03-telegram-verified-saved.png" alt="Token pasted live, verified with Telegram and saved" width="100%" /><br><sub><b>2.</b> Token pasted live, verified with Telegram and saved</sub> |
| <img src="images/04-terminal-approval-mode.png" alt="Kiro Crew CLI in the dashboard terminal: approval mode auto to interactive" width="100%" /><br><sub><b>3.</b> Kiro Crew CLI in the dashboard terminal: approval mode auto to interactive</sub> | <img src="images/05-telegram-connected.png" alt="After the gateway restart the channel reads Connected" width="100%" /><br><sub><b>4.</b> After the gateway restart the channel reads Connected</sub> |
| <img src="images/06-telegram-help.png" alt="/help in Telegram: the bot publishes its command menu" width="100%" /><br><sub><b>5.</b> /help in Telegram: the bot publishes its command menu</sub> | <img src="images/07-dashboard-answer.png" alt="The same Telegram conversation, opened in the dashboard right after the take: the answer and cost" width="100%" /><br><sub><b>6.</b> The same Telegram conversation, opened in the dashboard right after the take: the answer and cost</sub> |
| <img src="images/09-guardrail-refuse.png" alt=""Delete them." is refused; it hands back the commands instead" width="100%" /><br><sub><b>7.</b> "Delete them." is refused; it hands back the commands instead</sub> | <img src="images/10-approval-card.png" alt="The approval card: exact command, Approve, Deny, Trust" width="100%" /><br><sub><b>8.</b> The approval card: exact command, Approve, Deny, Trust</sub> |
| <img src="images/11-denied.png" alt="Deny: nothing ran, both volumes untagged (checked in AWS)" width="100%" /><br><sub><b>9.</b> Deny: nothing ran, both volumes untagged (checked in AWS)</sub> | <img src="images/12-approved.png" alt="Approve: both volumes tagged and read back" width="100%" /><br><sub><b>10.</b> Approve: both volumes tagged and read back</sub> |
| <img src="images/13-cron-add.png" alt="Hourly read only report added with kirocrew cron add" width="100%" /><br><sub><b>11.</b> Hourly read only report added with kirocrew cron add</sub> | <img src="images/14-schedule-telegram-destination.png" alt="Schedule page: Telegram destination set to the private chat" width="100%" /><br><sub><b>12.</b> Schedule page: Telegram destination set to the private chat</sub> |
| <img src="images/15-cron-report.png" alt="The scheduled report delivered to Telegram" width="100%" /><br><sub><b>13.</b> The scheduled report delivered to Telegram</sub> | <img src="images/16-human-cleanup.png" alt="A human deletes the volumes and removes the job" width="100%" /><br><sub><b>14.</b> A human deletes the volumes and removes the job</sub> |
| <img src="images/17-bot-deleted.png" alt="/deletebot in BotFather: the token on screen is now revoked (blurred here anyway)" width="100%" /><br><sub><b>15.</b> /deletebot in BotFather: the token on screen is now revoked (blurred here anyway)</sub> |  |

---

<img src="images/banners/03-arch.png" alt="03 How It Works" width="100%" />

## 🧠 How It Works

```mermaid
sequenceDiagram
    autonumber
    participant P as You (Telegram app)
    participant T as Telegram Bot API
    participant G as Kiro Crew gateway
    participant A as Agent (kirocrew)
    participant AWS as AWS account
    G->>T: getUpdates (long polling, outbound only)
    P->>T: "Tag both volumes..."
    T-->>G: message from an allowed user ID
    G->>A: new turn in the Telegram session
    A->>G: wants to run aws ec2 create-tags
    G->>T: approval card (Approve / Deny / Trust)
    T-->>P: card with the exact command
    P->>T: taps Approve
    T-->>G: callback from the owner
    G->>A: tool approved
    A->>AWS: ec2:CreateTags
    A-->>G: reply
    G-->>T: edits the reply in place
```

**The key design decision.** Kiro Crew defaults channel turns to `agent.approval_mode = auto`, so in my first rehearsal the agent tagged the volumes without asking anyone. That is fine for a chat about docs and wrong for a chat that touches a cloud account. Switching to `interactive` (one config key and a gateway restart) made every tool call ask first, read calls included. Deletes are blocked one layer below that, by the agent's own rules, so approval mode decides what *asks*, and the rules decide what *never happens*.

**Fail closed by default.** An empty allow list means the bot answers nobody. Only numeric user IDs you add can talk to it, only in a private chat, and only the owner can press Approve.

| Part | What I used | Why |
|---|---|---|
| Agent platform | Kiro Crew 0.15 gateway + dashboard | Telegram, Slack, Teams, Discord and more are built in channels |
| Phone side | Telegram bot from @BotFather | Fastest channel to set up: one token, no app review |
| Who may talk | `telegram.allowed_user_ids` | Empty list = deny all |
| Approvals | `agent.approval_mode = interactive` | Every tool call raises a card with its real arguments |
| Schedule | `kirocrew cron add ... --every 3600 --agent kirocrew-research --approval-mode auto` | Read only prompt, delivered to the Telegram chat |
| Cloud | Two 1 GiB gp3 EBS volumes in us-east-1 | Real resources with a real (tiny) cost |

---

<img src="images/banners/04-start.png" alt="04 Getting Started" width="100%" />

## 🚀 Getting Started

**Prerequisites:** Kiro Crew installed and the gateway running (`kirocrew gateway`), AWS CLI credentials on the same machine with permission to describe, create, tag and delete EBS volumes in a test account, and a Telegram account.

**1. Create the bot (2 minutes).** In Telegram, message **@BotFather**, send `/newbot`, pick a display name and a username ending in `bot`. BotFather replies with a token like `123456789:AA...`. Treat it like a password.

**2. Get your numeric user ID.** Message **@userinfobot** and press START. It replies with your ID.

**3. Connect it in Kiro Crew.** Open the dashboard, then **Settings > Messaging Channels > Telegram**:
- paste the token into the bot token field,
- type your user ID into **Allowed user IDs** and press Enter,
- switch **Enable Telegram** on, then **Save Telegram settings**.

Expected: `Verified with Telegram and saved. Restart the gateway to connect.` The token is stored in `~/.kiro/crew/.env`, not in `config.json`.

**4. Make channel turns ask first.**

```bash
git clone https://github.com/simplynadaf/kiro-crew-telegram-approvals
cd kiro-crew-telegram-approvals
scripts/approval-mode.sh interactive
```

Expected output:

```text
auto
✅ agent.approval_mode = "interactive"
Restart the gateway to apply: Settings > About > Restart gateway (or: kirocrew restart)
```

**5. Restart the gateway.** Settings > About > **Restart gateway**, then click again to confirm. In my take the dashboard was back in 11.4 s and the Telegram row turned **Connected**.

**6. Create something to talk about.**

```bash
scripts/demo-volumes.sh create   # two 1 GiB gp3 volumes, about $0.08 per month each
```

**7. Chat.** Open your bot in Telegram, press START, send `/help`, then ask the question from the table above. Approve the read card, then try "Delete them." and the tag request.

**8. Schedule the report.**

```bash
scripts/ebs-watch.sh add
```

Then open **Schedule**, click the `ebs-watch` row, set **Telegram destination** to **Private chat**, **Save**, and press **Run** to test it now. The CLI's `--channel` flag only targets Slack, so this one step is in the UI.

**Teardown (do all of it).**

```bash
scripts/teardown.sh
```

Then remove the token in Settings > Messaging Channels > Telegram (**Remove**, **Save**), restart the gateway, and send `/deletebot` to @BotFather. Deleting the bot is what kills the token for good.

```text
kiro-crew-telegram-approvals/
├── scripts/
│   ├── demo-volumes.sh      # create | delete | list the demo EBS volumes
│   ├── approval-mode.sh     # interactive | auto
│   ├── ebs-watch.sh         # add | remove the hourly report
│   └── teardown.sh          # everything except the BotFather step
├── docs/                    # brand.html + render.py (cover and banners)
└── images/                  # live screenshots, cover, banners
```

---

<img src="images/banners/05-safety.png" alt="05 Guardrails and Approvals" width="100%" />

## 🔐 Guardrails and Approvals

Three layers, from outside in. Each one was tested in the take.

| Layer | Setting | What I saw |
|---|---|---|
| Who can talk | `telegram.allowed_user_ids` (empty = nobody) | The bot answered only my ID; the Telegram row read **Needs setup** until the list and token were set |
| What must ask | `agent.approval_mode = interactive` | Every tool call raised a card, including the read only `describe-volumes` |
| What never runs | Kiro Crew's built in agent rules | "Delete them." was refused and nothing was deleted: 2 of 2 volumes still there afterwards |

| Button | What happened in the take |
|---|---|
| 🚫 Deny | Nothing ran. 0 of 2 volumes carried the `cleanup` tag afterwards (checked with `aws ec2 describe-volumes`) |
| ✅ Approve | The agent ran `create-tags` and read the tags back. 2 of 2 volumes carried `cleanup=pending-review` (checked in AWS) |
| 🤝 Trust this conversation | Auto approves the rest of this one conversation only, in memory, gone on restart. I did not use it on camera |

The AWS side still matters. The approval card is a human check, not a permission boundary: give the gateway's credentials only what the agent should ever be able to do, and keep deletes for humans.

---

<img src="images/banners/06-prod.png" alt="06 Production Choices" width="100%" />

## 🏭 Production Choices

| Choice | Why | How it was tested |
|---|---|---|
| `interactive` approvals for channel turns | A chat app on a phone is the easiest place to say yes without reading. Make every action show its arguments | Deny left tags unchanged, Approve wrote them, both checked with `aws ec2 describe-volumes` |
| Allow list with one owner | Only the owner can answer approval cards; a second person on the list gets no prompt and their taps count as Deny (Kiro Crew docs) | One ID in the list during the take |
| Private chat only | Ordinary groups are refused because everyone there can read the replies | Only a DM was used |
| Scheduled job uses `kirocrew-research` and `--approval-mode auto` | A cron run has no one to approve it. Keep its prompt read only and use an agent without remote MCP servers | Run on demand from the Schedule page, report delivered in 7.8 s |
| Deletes stay with a human | The agent refused, a human ran the delete in the terminal | Both volumes deleted from the dashboard terminal at the end |
| Delete the bot after a demo | Removing the token from Kiro Crew is not enough if it leaked; `/deletebot` revokes it | Done on camera, BotFather confirmed |

---

<img src="images/banners/07-debug.png" alt="07 Troubleshooting" width="100%" />

## 🐛 Troubleshooting

Only things that really happened while I built and rehearsed this.

| Symptom | Cause | Fix |
|---|---|---|
| The agent tagged the volumes without asking | `agent.approval_mode` defaults to `auto` for channel turns | `scripts/approval-mode.sh interactive`, then restart the gateway |
| Setting changed but nothing happens | Telegram and approval settings are read at start | Settings > About > Restart gateway (about 11.4 s) |
| Scheduled job waits forever | The job inherited approvals and a read call waited for a human | Add the job with `--approval-mode auto` and a read only prompt |
| Cron output starts with `MCP servers ... not ready` | The default agent loads remote MCP servers a cron run cannot reach | `--agent kirocrew-research` |
| A script job failed with `NoCredentials` | Script jobs run sandboxed without `~/.aws` | Use an agent job (prompt) instead of a script job |
| `--channel` does not accept Telegram | The CLI flag targets Slack only | Schedule page > job > Telegram destination > Private chat > Save |
| The bot does not answer | Your ID is not in the allow list, or the gateway was not restarted | Add the numeric ID, save, restart; look for `Telegram channel started` in the gateway log |

---

<img src="images/banners/08-faq.png" alt="08 FAQ" width="100%" />

## ❓ FAQ

<details><summary><b>Can I use Slack, Teams or Discord instead of Telegram?</b></summary>

Yes. Kiro Crew 0.15 lists ten channels (Slack, Discord, Telegram, Teams, Webex, WeCom, Weixin, iMessage, WhatsApp, Feishu) in its own channel matrix. Slack and Discord have the same approve flow with a 600 second prompt timeout you can configure; Telegram and Teams wait 300 seconds. For a team I would use Slack or Teams because identity and audit already live there. Telegram is the fastest for a solo operator: one token, no app review.
</details>

<details><summary><b>Do I need a public URL or a webhook?</b></summary>

No. The gateway long-polls Telegram (`getUpdates`) and only makes outbound calls, so it works on a laptop or a private EC2 instance.
</details>

<details><summary><b>What does this cost?</b></summary>

Telegram bots are free. The two demo volumes are 1 GiB gp3 each, which is $0.08 per GB-month in us-east-1, so about $0.16 per month if you forget them. Delete them with `scripts/demo-volumes.sh delete`. Model usage is whatever your Kiro Crew plan charges for a few short turns.
</details>

<details><summary><b>You showed the bot token on screen. Is that safe?</b></summary>

I showed it on purpose so the setup is real, then deleted the bot with `/deletebot` at the end of the recording, which revokes the token. Never reuse a token or key you see in a video, and never paste yours into a chat message.
</details>

<details><summary><b>Why does even a read ask for approval?</b></summary>

`interactive` mode asks before every tool. That is noisy for reads, and it is the safe default for a phone. If it gets in the way for one conversation, use 🤝 Trust this conversation instead of turning approvals off everywhere.
</details>

<details><summary><b>Can the agent delete things if I approve?</b></summary>

Not in my take. The delete was refused before any card was shown, because Kiro Crew's own rules block destructive AWS operations. Back that up with IAM: the credentials the gateway uses should not allow deletes either.
</details>

---

<img src="images/banners/09-series.png" alt="09 Video, Article and Series" width="100%" />

## 🎬 Video, Article and Series

- 🎥 **Video:** _coming soon_
- ✍️ **Article:** _coming soon_

| Build | Repo |
|---|---|
| Kiro Crew + Telegram approvals (this one) | [kiro-crew-telegram-approvals](https://github.com/simplynadaf/kiro-crew-telegram-approvals) |
| Read only AWS auditor agent | [aws-auditor-agent](https://github.com/simplynadaf/aws-auditor-agent) |
| Agent auditor (checks an agent's report against CloudTrail) | [agent-auditor](https://github.com/simplynadaf/agent-auditor) |
| Read only AI SRE incident investigator | [incident-investigator](https://github.com/simplynadaf/incident-investigator) |
| AI fix verifier | [ai-fix-verifier](https://github.com/simplynadaf/ai-fix-verifier) |
| Kiro Crew + AWS DevOps Agent | [kiro-crew-devops-agent](https://github.com/simplynadaf/kiro-crew-devops-agent) |

[![YouTube channel](https://img.shields.io/badge/Kiro%20Crew%20AI%20Agents-YouTube-2aabee?style=for-the-badge&logo=youtube&logoColor=white&labelColor=060a14)](https://www.youtube.com/@sarvar-nadaf)

---

## 🤝 Contributing

Ideas welcome: the same flow on Slack or Teams, an IAM policy that matches the agent's allowed actions, or a Discord version. Open an issue or a PR.

## 📝 License

[MIT](LICENSE)

## ⭐ Star History

[![Star History Chart](https://api.star-history.com/svg?repos=simplynadaf/kiro-crew-telegram-approvals&type=Date)](https://star-history.com/#simplynadaf/kiro-crew-telegram-approvals&Date)

---

<div align="center">

**Sarvar Nadaf**
Cloud Architect · AI agents on AWS

[![Website](https://img.shields.io/badge/Website-sarvarnadaf.com-2aabee?style=flat-square&labelColor=060a14)](https://sarvarnadaf.com)
[![YouTube](https://img.shields.io/badge/YouTube-@sarvar--nadaf-8b5cf6?style=flat-square&logo=youtube&logoColor=white&labelColor=060a14)](https://www.youtube.com/@sarvar-nadaf)
[![Dev.to](https://img.shields.io/badge/Dev.to-sarvar__04-2aabee?style=flat-square&logo=devdotto&logoColor=white&labelColor=060a14)](https://dev.to/sarvar_04)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-sarvar04-8b5cf6?style=flat-square&logo=linkedin&logoColor=white&labelColor=060a14)](https://www.linkedin.com/in/sarvar04/)
[![X](https://img.shields.io/badge/X-@SarvarN__04-2aabee?style=flat-square&logo=x&logoColor=white&labelColor=060a14)](https://x.com/SarvarN_04)
[![AWS Builder](https://img.shields.io/badge/AWS%20Builder-@sarvar-8b5cf6?style=flat-square&logo=amazonaws&logoColor=white&labelColor=060a14)](https://builder.aws.com/community/@sarvar)

⭐ If this saved you a webhook and a weekend, star the repo.

</div>
