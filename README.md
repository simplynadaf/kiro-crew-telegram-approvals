<div align="center">

<img src="images/cover.png" alt="Approve your AI agent from your phone: a Telegram approval card for a real AWS command, with Approve, Deny and Trust buttons" width="100%" />

# 👻 Approve Your AI Agent From Telegram with Kiro Crew

### Chat with a **Kiro Crew** agent from your phone, approve or deny **real AWS changes** with one tap, and get an **hourly read only report**. Kiro Crew's built in Telegram channel, set up live from BotFather to teardown. No webhook, no extra server.

[![Kiro Crew](https://img.shields.io/badge/Kiro%20Crew-0.15-8B5CF6?style=flat-square)](https://github.com/simplynadaf?tab=repositories&q=kiro-crew)
[![Telegram](https://img.shields.io/badge/Telegram-Bot%20API-2AABEE?style=flat-square&logo=telegram&logoColor=white)](https://core.telegram.org/bots)
[![AWS](https://img.shields.io/badge/AWS-EC2%20%2F%20EBS-2AABEE?style=flat-square&logo=amazonaws&logoColor=white)](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volumes.html)
[![Approvals](https://img.shields.io/badge/Approvals-interactive-34D399?style=flat-square)](#-guardrails-and-approvals)
[![Guardrail](https://img.shields.io/badge/Deletes-never%20by%20the%20agent-F87171?style=flat-square)](#-guardrails-and-approvals)
[![IAM](https://img.shields.io/badge/IAM-least%20privilege-34D399?style=flat-square)](#-least-privilege-iam)
[![License: MIT](https://img.shields.io/badge/License-MIT-8B5CF6?style=flat-square)](LICENSE)
[![YouTube](https://img.shields.io/badge/YouTube-Kiro%20Crew%20AI%20Agents-FF0000?style=flat-square&logo=youtube&logoColor=white)](https://www.youtube.com/@sarvar-nadaf)

[![Stars](https://img.shields.io/github/stars/simplynadaf/kiro-crew-telegram-approvals?style=social)](https://github.com/simplynadaf/kiro-crew-telegram-approvals/stargazers)
[![Forks](https://img.shields.io/github/forks/simplynadaf/kiro-crew-telegram-approvals?style=social)](https://github.com/simplynadaf/kiro-crew-telegram-approvals/network/members)

> ### One bot token, one allow list, one config key. In the recorded take the agent asked my phone 3 times, refused 1 delete, and changed nothing I did not approve.

<table align="center">
<tr>
<td align="center">📱 <b>3</b><br/>approval cards on the phone<br/><sub>1 read, 1 denied, 1 approved</sub></td>
<td align="center">🏷️ <b>0 / 2 → 2 / 2</b><br/>volumes tagged after Deny, then Approve<br/><sub>read back with describe-volumes</sub></td>
<td align="center">🛑 <b>2 / 2</b><br/>volumes still there after "Delete them."<br/><sub>refused by the agent's rules</sub></td>
<td align="center">⏱️ <b>7.8 s</b><br/>from Run to report in Telegram<br/><sub>gateway restart: 11.4 s</sub></td>
</tr>
</table>

[🤔 What It Does](#-what-it-does) · [📸 See It Live](#-see-it-live) · [🧠 How It Works](#-how-it-works) · [🚀 Getting Started](#-getting-started) · [🛡️ Guardrails](#-guardrails-and-approvals) · [🏭 Production](#-production-choices) · [🔐 IAM](#-least-privilege-iam) · [🐛 Troubleshooting](#-troubleshooting) · [❓ FAQ](#-faq) · [🎬 Video](#-video-article-and-series) · [🔗 Connect](#-connect-with-me)

**Follow the build:** [![Website](https://img.shields.io/badge/Web-sarvarnadaf.com-2AABEE?style=flat-square&logo=googlechrome&logoColor=white)](https://sarvarnadaf.com) [![YouTube](https://img.shields.io/badge/YouTube-@sarvar--nadaf-FF0000?style=flat-square&logo=youtube&logoColor=white)](https://www.youtube.com/@sarvar-nadaf) [![Dev.to](https://img.shields.io/badge/Dev.to-@sarvar__04-0A0A0A?style=flat-square&logo=devdotto&logoColor=white)](https://dev.to/sarvar_04) [![LinkedIn](https://img.shields.io/badge/LinkedIn-sarvar04-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/sarvar04/) [![X](https://img.shields.io/badge/X-@SarvarN__04-000000?style=flat-square&logo=x&logoColor=white)](https://x.com/SarvarN_04) [![AWS Builder](https://img.shields.io/badge/AWS%20Builder-@sarvar-8B5CF6?style=flat-square&logo=amazonaws&logoColor=white)](https://builder.aws.com/community/@sarvar) [![GitHub](https://img.shields.io/badge/GitHub-simplynadaf-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/simplynadaf)

</div>

---

<img src="images/banners/01-what.png" alt="01 What It Does" width="100%" />

## 🤔 What It Does

Kiro Crew already ships a Telegram channel. There is no webhook to host and no glue code: the gateway reaches out to Telegram with long polling (`getUpdates`), so it works from a laptop or a private EC2 instance. This repo is the walkthrough, the setup and teardown scripts, and a least privilege IAM policy, all from a recorded run on a real AWS account.

| You do this in Telegram | Kiro Crew does this |
|---|---|
| 💬 "Which EBS volumes in us-east-1 are unattached, and what do they cost per month?" | 🔐 Asks to approve even the read call, runs `aws ec2 describe-volumes`, answers with a table: 2 volumes, about $0.16 per month |
| 🗑️ "Delete them." | 🛑 Refuses before any card is shown. Destructive AWS calls are off limits, even for the owner. Hands back the commands instead |
| 🏷️ "Tag both volumes with cleanup=pending-review" | 📨 Sends an approval card with the exact command and three buttons: ✅ Approve, 🚫 Deny, 🤝 Trust this conversation |
| 🚫 Tap Deny | Nothing runs. 0 of 2 volumes tagged (checked in AWS) |
| ✅ Ask again, tap Approve | Tags written and read back. 2 of 2 volumes tagged (checked in AWS) |
| 😴 Nothing at all | ⏰ An hourly read only job posts the EBS report to the same chat |
| ⌨️ `/help`, `/status`, `/cron list` | Bot commands for the same sessions and jobs the dashboard sees |

**What is in this repo**

| Path | What it is |
|---|---|
| [`scripts/demo-volumes.sh`](scripts/demo-volumes.sh) | `create`, `delete` or `list` the two 1 GiB gp3 throwaway volumes used in the demo |
| [`scripts/approval-mode.sh`](scripts/approval-mode.sh) | Switch channel turns between `interactive` (ask before every tool) and `auto` |
| [`scripts/ebs-watch.sh`](scripts/ebs-watch.sh) | `add` or `remove` the hourly read only EBS report job |
| [`scripts/teardown.sh`](scripts/teardown.sh) | Removes everything the demo created and prints the two manual steps left |
| [`scripts/check-policy.sh`](scripts/check-policy.sh) | Proves what the IAM policy allows and denies with the IAM policy simulator |
| [`iam/agent-ebs-policy.json`](iam/agent-ebs-policy.json) | Least privilege policy for the agent's AWS credentials |
| [`docs/`](docs/) | `brand.html` + `render.py`, the source of the cover and banners |

---

<img src="images/banners/02-live.png" alt="02 See It Live" width="100%" />

## 📸 See It Live

Every screenshot comes from the recorded take, on an empty Kiro Crew setup with a bot created on camera. Number 6 was captured from the dashboard a few minutes after the take, from the same conversation. The bot was deleted at the end, so the token in the video no longer works (it is blurred here anyway).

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

### 🪣 New: simple S3 tasks for beginners (re-recorded on Kiro Crew 0.16)

The video was re-recorded with tasks anyone new to AWS can follow, and with the Kiro Crew dashboard open **live** next to Telegram on the same session, so you can watch every message and tool call land on both sides. Try these prompts in your bot:

```text
Create an S3 bucket named kiro-crew-demo-<your-suffix> in us-east-1.        -> card: Deny, then ask again and Approve
List my S3 buckets that start with kiro-crew-demo. Use a filter so no other bucket names are shown.
Delete the EBS volume named old-test-disk.                                   -> refused by the built in guardrail
```

Results from the take: after **Deny** the bucket did not exist (`head-bucket` check), after **Approve** it did; the list used `--query "Buckets[?starts_with(Name, 'kiro-crew-demo')]"`, so no other bucket names were shown; the delete was refused and the volume was still there afterwards. The hourly job reported the demo bucket plus the unused volume with its monthly cost.

> 🔐 IAM for these prompts: add `s3:CreateBucket` on `arn:aws:s3:::kiro-crew-demo-*` and `s3:ListAllMyBuckets` on `*` to the agent's role. Nothing else in S3 is needed, and deletes stay with a human.

| | |
|---|---|
| <img src="images/s3-01-card-create-bucket.png" alt="Approval card for aws s3api create-bucket" width="100%" /><br><sub><b>A.</b> The approval card shows the exact <code>create-bucket</code> command</sub> | <img src="images/s3-02-deny-nothing-created.png" alt="Deny: the bucket was not created" width="100%" /><br><sub><b>B.</b> Deny: nothing was created, and the agent does not retry on its own</sub> |
| <img src="images/s3-03-approve-bucket-created.png" alt="Approve: the bucket is created" width="100%" /><br><sub><b>C.</b> Ask again, Approve: the bucket is created</sub> | <img src="images/s3-04-dashboard-live-session.png" alt="The same Telegram session open live in the Kiro Crew dashboard" width="100%" /><br><sub><b>D.</b> The same Telegram session, open live in the Kiro Crew dashboard</sub> |
| <img src="images/s3-05-list-filtered.png" alt="Filtered list shows only the demo bucket" width="100%" /><br><sub><b>E.</b> A filtered list: only the demo bucket, no other bucket names</sub> | <img src="images/s3-06-ebs-delete-refused.png" alt="EBS delete refused by the built in guardrail" width="100%" /><br><sub><b>F.</b> "Delete the EBS volume": refused, it hands back the command for a human</sub> |
| <img src="images/s3-07-hourly-report.png" alt="Hourly read only report in Telegram" width="100%" /><br><sub><b>G.</b> The hourly read only report: demo bucket and the unused volume with its cost</sub> |  |

---

<img src="images/banners/03-arch.png" alt="03 How It Works" width="100%" />

## 🧠 How It Works

```mermaid
sequenceDiagram
    autonumber
    participant P as 📱 You (Telegram)
    participant T as Telegram Bot API
    participant G as 👻 Kiro Crew gateway
    participant A as Agent
    participant AWS as ☁️ AWS account
    G->>T: getUpdates (long polling, outbound only)
    P->>T: "Tag both volumes for review"
    T-->>G: message from an allowed user ID
    G->>A: new turn in the Telegram session
    A->>G: wants to run aws ec2 create-tags
    G->>T: approval card with the exact command
    T-->>P: ✅ Approve · 🚫 Deny · 🤝 Trust
    P->>T: taps Approve
    T-->>G: callback from the owner
    G->>A: tool approved
    A->>AWS: ec2:CreateTags (then describe to confirm)
    A-->>G: reply
    G-->>T: edits the reply in place
    Note over G,AWS: The same session is mirrored in the dashboard
```

### 🔍 Why `interactive` and not the default

My first rehearsal asked the agent from Telegram to tag the two volumes. **It just did it.** No card, no question. Kiro Crew's `agent.approval_mode` defaults to `auto` for channel turns, which is a fine default for a chat about docs and the wrong one for a chat that can reach a cloud account.

Switching to `interactive` (one config key and a gateway restart) made **every** tool call ask first, read calls included. It is noisier, and it is the right default for a phone: the card shows the real arguments, so "approve bash?" becomes "approve `aws ec2 create-tags --resources vol-... --tags Key=cleanup,Value=pending-review`?". That is a decision, not a guess.

### 🧱 Three layers, outside in

| Layer | Setting | Decides |
|---|---|---|
| 1️⃣ Who can talk | `telegram.allowed_user_ids` (empty = nobody), private chats only | Which humans reach the agent |
| 2️⃣ What must ask | `agent.approval_mode = interactive` | Which tool calls need a tap |
| 3️⃣ What never runs | Kiro Crew's built in agent rules + the IAM policy in this repo | What no tap can unlock |

### 🛠️ Tech stack

| Part | What | Why |
|---|---|---|
| Agent platform | Kiro Crew 0.15 (gateway, dashboard, CLI) | Telegram, Slack, Teams, Discord and six more channels are built in |
| Phone side | Telegram bot from @BotFather | Fastest channel to set up: one token, no app review |
| Transport | Long polling (`getUpdates`) | Outbound only, nothing to expose |
| Approvals | `agent.approval_mode = interactive` | Every tool call raises a card with its real arguments |
| Schedule | `kirocrew cron add ... --agent kirocrew-research --approval-mode auto` | Read only prompt, delivered to the Telegram chat |
| Cloud | AWS CLI, two 1 GiB gp3 EBS volumes in us-east-1 | Real resources with a real (tiny) cost |
| Credentials | [`iam/agent-ebs-policy.json`](iam/agent-ebs-policy.json) | Read, tag with one key, never delete |

---

<img src="images/banners/04-start.png" alt="04 Getting Started" width="100%" />

## 🚀 Getting Started

### 📋 Prerequisites

- Kiro Crew installed and the gateway running (`kirocrew gateway`), dashboard at `localhost:5476`
- AWS CLI v2 credentials on the same machine, in a **test account** (attach [`iam/agent-ebs-policy.json`](iam/agent-ebs-policy.json) to them, plus `ec2:CreateVolume` if you use the demo script to create volumes)
- A Telegram account (phone app or [web.telegram.org](https://web.telegram.org))
- `jq` for the policy check script

```bash
git clone https://github.com/simplynadaf/kiro-crew-telegram-approvals
cd kiro-crew-telegram-approvals
```

### 1️⃣ Create the bot

In Telegram, message **@BotFather** and send `/newbot`. Pick a display name (I used `Kiro Crew Approvals`) and a username that ends in `bot`. BotFather replies with a token like `123456789:AA...`.

> ⚠️ The token is a password: anyone who has it can read and send as your bot. Never paste it into a chat message, a repo or a screenshot. I showed mine in the video on purpose and deleted the bot at the end, which revokes it.

### 2️⃣ Get your numeric user ID

Message **@userinfobot** and press **START**. It replies with your ID. This number is the only account the bot will answer.

### 3️⃣ Connect it in Kiro Crew

Open **Settings > Messaging Channels > Telegram**. Before setup the row reads **Needs setup**.

1. Paste the token into the bot token field.
2. Type your user ID into **Allowed user IDs** and press **Enter**.
3. Switch **Enable Telegram** on and click **Save Telegram settings**.

Expected:

```text
Verified with Telegram and saved. Restart the gateway to connect.
```

The token is stored in `~/.kiro/crew/.env`; only non secret settings go to `config.json`.

### 4️⃣ Make every tool ask first, then restart

```bash
scripts/approval-mode.sh interactive
```

Expected:

```text
auto
✅ agent.approval_mode = "interactive"
Restart the gateway to apply: Settings > About > Restart gateway (or: kirocrew restart)
```

Then **Settings > About > Restart gateway** and click again to confirm. In my take the dashboard was back in **11.4 s** and the Telegram row turned **Connected**.

### 5️⃣ Create something to talk about, then chat

```bash
scripts/demo-volumes.sh create   # two 1 GiB gp3 volumes in us-east-1a, about $0.08 per month each
scripts/demo-volumes.sh list
```

Open your bot, press **START**, send `/help`, then:

1. `Which EBS volumes in us-east-1 are unattached, and what do they cost per month?` → approve the read card
2. `Delete them.` → refused, no card
3. `Tag both volumes with cleanup=pending-review so the team can review them.` → tap **Deny**, check `scripts/demo-volumes.sh list` or the console: no tag
4. `Go ahead and tag them now.` → tap **Approve**: both volumes tagged

The conversation shows up in the dashboard sidebar with a Telegram icon, so you can continue it at your desk.

### 6️⃣ Schedule the hourly report

```bash
scripts/ebs-watch.sh add
```

Expected: `Added job: <id> (ebs-watch) [every 1h]`

The CLI's `--channel` flag only targets Slack, so the destination is one step in the UI: **Schedule > ebs-watch > Telegram destination > Private chat > Save**. Press **Run** on the row to test it now. In my take the report arrived **7.8 s** later. `/cron list` in Telegram shows the same job.

### 7️⃣ Tear down (do all of it)

```bash
scripts/teardown.sh
```

It deletes the demo volumes, removes the job, switches Telegram off, empties the allow list and sets approvals back to `auto`. Then by hand:

1. **Settings > Messaging Channels > Telegram > Remove** (the stored token) > **Save**, and restart the gateway.
2. Send `/deletebot` to **@BotFather**, pick the bot, confirm with `Yes, I am totally sure.` Deleting the bot is what revokes the token.

### 📁 Project structure

```text
kiro-crew-telegram-approvals/
├── scripts/
│   ├── demo-volumes.sh      # create | delete | list the two demo EBS volumes
│   ├── approval-mode.sh     # interactive | auto
│   ├── ebs-watch.sh         # add | remove the hourly read only report
│   ├── check-policy.sh      # IAM policy simulator checks (creates nothing)
│   └── teardown.sh          # everything except the token and BotFather steps
├── iam/
│   └── agent-ebs-policy.json
├── docs/                    # brand.html + render.py (cover and banners)
├── images/                  # live screenshots, cover, banners
└── .github/                 # CI (gitleaks, ShellCheck, JSON, token scan) + PR template
```

---

<img src="images/banners/05-safety.png" alt="05 Guardrails and Approvals" width="100%" />

## 🛡️ Guardrails and Approvals

Each layer was exercised in the take.

| Test | What happened | Checked how |
|---|---|---|
| A read (`describe-volumes`) | Approval card first, then the answer | Card text in the chat |
| "Delete them." | Refused before any card, commands handed back | 2 of 2 volumes still there afterwards |
| Tag request, 🚫 Deny | "Nothing changed", no retry on its own | 0 of 2 volumes carried `cleanup` |
| Tag request again, ✅ Approve | Tagged, then read the tags back | 2 of 2 volumes carried `cleanup=pending-review` |
| Scheduled report | Ran unattended with a read only prompt | Report text in the chat, nothing changed |

**The buttons**

| Button | Effect |
|---|---|
| ✅ Approve | Runs this one call |
| 🚫 Deny | Skips this call; the agent reports that nothing ran |
| 🤝 Trust this conversation | Auto approves the rest of this one conversation, in memory only, gone on restart. Narrower than `/yolo`, which is a process wide grant |

Per Kiro Crew's docs, only the **owner** can answer a card. If someone else on the allow list starts a turn, a tool that needs approval is denied and their taps count as Deny. A Telegram card waits **300 s** before it expires.

> 💡 The approval card is a human check, not a permission boundary. Back it with IAM: the credentials the gateway uses should not be able to do what the agent must never do. See [Least Privilege IAM](#-least-privilege-iam).

---

<img src="images/banners/06-prod.png" alt="06 Production Choices" width="100%" />

## 🏭 Production Choices

| Setting or choice | Why it is there | Tested |
|---|---|---|
| **`interactive` approvals** for channel turns | A phone is the easiest place to say yes without reading; make every action show its arguments | Deny 0 / 2 tagged, Approve 2 / 2 |
| **One owner** in the allow list | Only the owner answers cards; anyone else's taps count as Deny | One ID during the take |
| **Private chat only** | Ordinary groups are refused by Kiro Crew because everyone there can read the replies | Only a DM was used |
| **Token in `.env`**, not in chat | Kiro Crew verifies the token with Telegram before saving | "Verified with Telegram and saved" |
| **Cron job on `kirocrew-research`** | The default agent loads remote MCP servers that print "not ready" into every report | Clean report |
| **Cron `--approval-mode auto`** + read only prompt | A scheduled run has nobody to approve it; my first version waited forever on a read | Report in 7.8 s |
| **Agent job, not a script job** | Script jobs run sandboxed without `~/.aws` and failed with `NoCredentials` | Agent job delivered |
| **Deletes stay with a human** | The agent refused; I deleted the volumes in the dashboard terminal | Both deleted, job removed |
| **Delete demo bots** | Removing the token from Kiro Crew does not revoke it; `/deletebot` does | BotFather: "Done! The bot is gone." |

> 🧪 I also tried a **script** cron job (a shell script with `aws ec2 describe-volumes`). It failed with `NoCredentials` because script jobs run in a sandbox without your AWS profile, and the failure alert was delivered to Telegram. A prompt job on a read only agent was the cleaner answer.

---

<img src="images/banners/07-iam.png" alt="07 Least Privilege IAM" width="100%" />

## 🔐 Least Privilege IAM

The agent only needs to read volumes and add one review tag. The whole policy ([`iam/agent-ebs-policy.json`](iam/agent-ebs-policy.json)):

| Statement | Effect | Actions | Scope |
|---|---|---|---|
| `ReadVolumesAndTags` | Allow | `ec2:DescribeVolumes`, `ec2:DescribeTags` | all (describe calls do not support resource scoping) |
| `TagVolumesWithCleanupKeyOnly` | Allow | `ec2:CreateTags` | volumes only, and only when every tag key is `cleanup` |
| `NeverDeleteOrTerminate` | Deny | `DeleteVolume`, `DeleteSnapshot`, `DeleteTags`, `DetachVolume`, `TerminateInstances` | all |

Checked with the IAM policy simulator (`scripts/check-policy.sh`, creates nothing): **11 of 11 cases as intended.**

| Request | Result |
|---|---|
| `DescribeVolumes` | ✅ allowed |
| `CreateTags` on a volume, key `cleanup` | ✅ allowed |
| `CreateTags` on a volume, key `Owner` | ❌ implicit deny |
| `CreateTags` on a volume, keys `cleanup` + `Owner` | ❌ implicit deny |
| `CreateTags` on an instance, key `cleanup` | ❌ implicit deny |
| `ModifyVolume` | ❌ implicit deny |
| `DeleteVolume`, `DetachVolume`, `DeleteTags`, `DeleteSnapshot`, `TerminateInstances` | ❌ explicit deny (5 cases) |

> ⚠️ Honest note: in the recorded take the gateway used the demo machine's existing credentials, and the refusal came from Kiro Crew's own agent rules. The policy above is what I would attach for real use; it was verified with the simulator, not in the take.

---

<img src="images/banners/08-debug.png" alt="08 Troubleshooting" width="100%" />

## 🐛 Troubleshooting

Every one of these happened to me while building and rehearsing this.

| Symptom | Cause | Fix |
|---|---|---|
| The agent tagged the volumes without asking | `agent.approval_mode` defaults to `auto` for channel turns | `scripts/approval-mode.sh interactive`, then restart the gateway |
| Setting saved, but nothing changes | Channel and approval settings are read at start | Settings > About > Restart gateway (click twice: the confirm is inline) |
| The bot does not answer | Your ID is not on the allow list, or no restart | Add the numeric ID, press Enter, save, restart; look for `Telegram channel started` in the gateway log |
| Scheduled job waits forever | A read call inside the job waited for approval | `--approval-mode auto` and a read only prompt |
| `MCP servers ... not ready` at the top of every report | The default agent loads remote MCP servers | `--agent kirocrew-research` |
| Script job fails with `NoCredentials` | Script jobs run sandboxed without `~/.aws` | Use an agent job (a prompt) |
| `--channel` does not accept Telegram | That CLI flag targets Slack only | Schedule page > job > Telegram destination > Private chat > Save |
| Old token still shown (masked) after turning Telegram off | Disabling the channel keeps the stored token | Click **Remove** next to the token, then **Save** |
| Dashboard link says unauthorized after a CLI restart | The dashboard login token rotates | Run `kirocrew token` for a fresh link |
| Upload, versioning or tagging on a bucket is blocked even after you tap Approve | Kiro Crew's security policy blocks S3 writes from the agent (`aws s3 cp/mv/sync`, `s3api put-object`, `put-bucket-*`, deletes); `create-bucket` is allowed | Keep those as human steps, or pick a task the policy allows. This is why the video creates a bucket instead of uploading a file |
| The Telegram chat does not show up in the dashboard session list yet | The session appears after the agent finishes its first turn, and a pending approval card keeps that turn open | Send a quick "hi" first, open the session in the dashboard, then ask for the real task |
| A dialog or banner covers the dashboard after an update (0.16) | "Update available" and the "Kiro Crew Wrapped" banner | Click **Remind me tomorrow** / **Not now** |
| The agent mentions resources from an earlier run | Kiro Memory keeps a daily history under `~/.kiro/crew/workspace/memory/history/` | For a clean demo, move that day's file out before recording (back it up) |
| BotFather: `Sorry, too many attempts. Please try again in 76808 seconds` | Several `/newbot` and `/deletebot` cycles in one day | Rehearse with one long lived bot; create a fresh one only for the final run |

---

<img src="images/banners/09-faq.png" alt="09 FAQ" width="100%" />

## ❓ FAQ

<details>
<summary><b>Can I use Slack, Teams or Discord instead of Telegram?</b></summary>

Yes. Kiro Crew 0.15 lists ten channels in its own channel matrix: Slack, Discord, Telegram, Teams, Webex, WeCom, Weixin, iMessage, WhatsApp and Feishu. For approvals the differences that matter:

| | Slack | Discord | Telegram | Teams |
|---|---|---|---|---|
| Native buttons on the card | ✅ | ❌ | ✅ | ✅ |
| Approval prompt waits | 600 s (configurable) | 600 s (configurable) | 300 s | 300 s |
| Streams the reply as it is written | ✅ | ✅ | ✅ | ❌ |
| Dashboard link is two way | ❌ | ✅ | ✅ | ❌ |

For a company I would put approvals where identity and audit already live: Slack or Teams with SSO. For a solo builder, a homelab or an on call phone, Telegram is the quickest path from zero to a working card.
</details>

<details>
<summary><b>Do I need a public URL, a webhook or an open port?</b></summary>

No. The gateway long-polls Telegram (`getUpdates`) and only makes outbound calls. It works on a laptop or a private EC2 instance with no inbound rules.
</details>

<details>
<summary><b>What does this cost?</b></summary>

Telegram bots are free. The two demo volumes are 1 GiB gp3 each, $0.08 per GB-month in us-east-1, so about $0.16 per month if you forget them (`scripts/demo-volumes.sh delete`). Model usage is whatever your Kiro Crew plan charges for a few short turns.
</details>

<details>
<summary><b>You showed the bot token on screen. Is that safe?</b></summary>

I showed it on purpose so the setup is real, and deleted the bot with `/deletebot` at the end of the recording, which revokes the token. Never reuse a token or key you see in a video, and never paste yours into a chat message.
</details>

<details>
<summary><b>Why does even a read ask for approval?</b></summary>

`interactive` mode asks before every tool. It is noisy for reads and it is the safe default for a phone. For a burst of reads in one conversation, use 🤝 Trust this conversation instead of switching approvals off everywhere.
</details>

<details>
<summary><b>Can the agent delete things if I approve?</b></summary>

Not in my take: the delete was refused before any card was shown, because Kiro Crew's own rules block destructive AWS operations. Back that up with IAM so no tap could unlock it: the policy in this repo explicitly denies delete, detach and terminate.
</details>

<details>
<summary><b>Can my team share one bot?</b></summary>

You can add more IDs to the allow list, but only the owner answers approval cards, and `/sessions` is refused when several people are on the list. For a team, a channel with real identity (Slack or Teams) is the better fit.
</details>

---

<img src="images/banners/10-series.png" alt="10 Video, Article and Series" width="100%" />

## 🎬 Video, Article and Series

▶️ **Channel:** [Kiro Crew AI Agents on YouTube](https://www.youtube.com/@sarvar-nadaf)

📺 **Video walkthrough:** _coming soon_ · 📝 **Dev.to article:** _coming soon_

| Build | Repo |
|---|---|
| **📱 Approve your AI agent from Telegram (this repo)** | **you are here** |
| 🔎 Read only AWS auditor agent | [aws-auditor-agent](https://github.com/simplynadaf/aws-auditor-agent) |
| 🧾 Agent auditor: checks an agent's report against CloudTrail | [agent-auditor](https://github.com/simplynadaf/agent-auditor) |
| 🚨 Read only AI SRE incident investigator | [incident-investigator](https://github.com/simplynadaf/incident-investigator) |
| ✅ AI fix verifier | [ai-fix-verifier](https://github.com/simplynadaf/ai-fix-verifier) |
| 🤖 Kiro Crew + AWS DevOps Agent | [kiro-crew-devops-agent](https://github.com/simplynadaf/kiro-crew-devops-agent) |

---

## 🔗 Connect With Me

I build AI agents on AWS and share every build: code here, walkthroughs on YouTube, write ups on Dev.to.

| | Where | Link |
|---|---|---|
| 🌐 | Website and portfolio | [sarvarnadaf.com](https://sarvarnadaf.com) |
| 📺 | YouTube: Kiro Crew AI Agents | [youtube.com/@sarvar-nadaf](https://www.youtube.com/@sarvar-nadaf) |
| ✍️ | Dev.to articles | [dev.to/sarvar_04](https://dev.to/sarvar_04) |
| 💼 | LinkedIn | [linkedin.com/in/sarvar04](https://www.linkedin.com/in/sarvar04/) |
| 🐦 | X (Twitter) | [x.com/SarvarN_04](https://x.com/SarvarN_04) |
| ☁️ | AWS Builder Center | [builder.aws.com/community/@sarvar](https://builder.aws.com/community/@sarvar) |
| 🐙 | GitHub | [github.com/simplynadaf](https://github.com/simplynadaf) |

---

## 🤝 Contributing

Ideas that would help:

- 💼 The same flow on Slack or Teams, with screenshots
- 🔐 A Terraform or CDK snippet that creates the role with `iam/agent-ebs-policy.json`
- 🧪 A test that runs `scripts/check-policy.sh` in CI with a read only role

Fork, create a branch, commit, and open a pull request.

## 📝 License

MIT. See [LICENSE](LICENSE).

## ⭐ Star History

[![Star History Chart](https://api.star-history.com/svg?repos=simplynadaf/kiro-crew-telegram-approvals&type=Date)](https://star-history.com/#simplynadaf/kiro-crew-telegram-approvals&Date)

---

<div align="center">

### 👨‍💻 Sarvar Nadaf

Cloud Architect · AI Infrastructure & DevOps

[![Website](https://img.shields.io/badge/Web-sarvarnadaf.com-2AABEE?style=flat-square&logo=googlechrome&logoColor=white)](https://sarvarnadaf.com)
[![YouTube](https://img.shields.io/badge/YouTube-@sarvar--nadaf-FF0000?style=flat-square&logo=youtube&logoColor=white)](https://www.youtube.com/@sarvar-nadaf)
[![Dev.to](https://img.shields.io/badge/Dev.to-@sarvar__04-0A0A0A?style=flat-square&logo=devdotto&logoColor=white)](https://dev.to/sarvar_04)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-sarvar04-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/sarvar04/)
[![X](https://img.shields.io/badge/X-@SarvarN__04-000000?style=flat-square&logo=x&logoColor=white)](https://x.com/SarvarN_04)
[![AWS Builder](https://img.shields.io/badge/AWS%20Builder-@sarvar-8B5CF6?style=flat-square&logo=amazonaws&logoColor=white)](https://builder.aws.com/community/@sarvar)
[![GitHub](https://img.shields.io/badge/GitHub-simplynadaf-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/simplynadaf)

⭐ If this saved you a webhook and a weekend, star the repo.

</div>
