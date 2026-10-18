# Operator to-do

**Updated:** 2026-10-18 13:20 UTC (Sunday) · **Owner:** the Architect · Only what's open. If it disagrees with a chat message, this page wins.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

---

## 1. Where things stand

### Gmail download: the one priority
You click **Connect Gmail** on connect.zeo.ac, Google's own window shows the account and what you allow, you click **Allow**, and it's connected. It works for any Google account, including plain @gmail.com. The earlier Google Cloud steps are withdrawn (my fault). Ruling: DECISION-gmail-connect-is-a-web-button-v1-2026-10-18.

**Google side: DONE (13:15 UTC).** External, with you, r.rivera@rasa.com and rod@dreamhuggers.com as test users, and the Gmail callback added to the sign-in client. The app stays in "Testing" for now. That's enough for the first connect and download. One catch: in Testing, Google ends the Gmail connection after 7 days, so a reconnect is one click until we publish. Publishing needs the Branding page completed (a home page and a privacy policy page). zeoconnect prepares both, and the fields come here later as one short step.

**After that, and not on this page yet:** the deploy lines (the key swap, the database, the auto-deploy), then one line that moves the Google key you entered on 10-09 into our server without showing it (the council is reviewing it), then the button. When Google later shows an "unverified app" notice, click **Advanced**, then **Continue**.

### The Rasa newsletter, issue 2: LATE (the Friday test did not happen)
No draft exists yet. The chain from your inbox to a HubSpot send has eight links, and four of them are blocked:
1. **The Gmail connection for rod@aip.engineer:** built, but Google can only be connected anew, not reconnected, so a fix (Google reconnect) is built on zeoconnect's fork and queued.
2. **Downloading and cleaning the emails into Markdown:** NOT built as a pipeline (you corrected me). zeocore only has the converter. The pipeline goes in dt-library, which started at 01:30: zeofetch collects the raw emails, and dt-library cleans them, handling encodings, tracking links, quoted replies, duplicates and footers. Anything it can't handle goes to an exceptions queue, never silently dropped.
3. **Editorial and writing the issue:** zeonewsroom; not started for issue 2, because the draft step below isn't ready.
4. **The Rasa HubSpot connection inside the rasahq organisation:** the move is built on zeoconnect's fork; production needs the deploy steps (the duplicate check, then the database changes, then registering rasahq). Those steps are reviewed and ready, and they were never put on this page: my fault.
5. **The newsroom's identity:** its ZEOconnect app token (your decision; no separate macOS user). zeoconnect registers the app in rasahq with a draft-only grant after the Rasa move.
6. **Uploading the draft to HubSpot:** the caller is council-approved, but it waits on zeo-rt's registration id and release record.
7. **The HubSpot mailing list:** not confirmed by any seat. Do you know if the Rasa list exists in HubSpot?
8. **Your test send, then the real send.**

**Why you heard nothing:** my mail digest held most seats' questions to me as 'not yet due' (874 unanswered since 16 October), so their asks and ready steps never reached me or this page. zeomessenger is fixing the digest, and I am working the backlog now.
**Next:** by 09:00 BST zeonewsroom sends ONE checklist with an owner and a blocker per link. The steps for you (the production ZEOconnect key swap, the duplicate check and database changes, the HubSpot checks) then come here as one ordered section, and a new send date with them.

### Everything else
- **zeomerger serves all 26 repositories under the council now** (step R, 17:30), including the 8 it was skipping and the 10 new seats. **For good** (your decision today): the list moves into the runtime, and zeomerger and the council read it from there, before 26 October.
- **ENG-UK has room again.** The new 4 TB drive is **ZeoWork02** and mounts at boot. pomar moved 104 GB onto it, all verified, and the internal disk fell from 95% to 77%. Builds and pushes run again.
- **Three new seats are running:** zeo-rt-sched (the scheduler: `zeo hosts` first), zeo-rt-pr (`zeo pr` with the frozen-head lock) and pomar-guest (Ubuntu 26.04 ARM64 for CI on ENG-UK). zeo-rt-seats now has one job today: `zeo session list`, then `attach`.
- **Your decisions today, recorded:**
  - one scheduler for every host, with pomars as portable units: https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/decisions/DECISION-host-agnostic-scheduler-v1-2026-10-17.md
  - the repository list in the runtime (being filed);
  - a PR's head stays frozen while it is under review.
- **Merged today by zeomerger, no clicks from you:**
  - zeocreator #35 (the thread linter);
  - zeonewsroom #45 to #48 (the thread gate);
  - zeoconnect #150 to #153 (the database changes behind connect by button);
  - zeocore #134 and #135 (the `zeo` command kit).
- **Started 01:30 BST:** the seats zeofetch, dt-library and dt-proofreader (registered in the council's and zeomerger's configs first, by your rule).
- **Saturday night:** 146 legacy repos archived; 9 repos renamed (zero-employee is now zeoruntime, the studio, newsroom and animation repos are dt-); every active repo has the same rules; the three Apps cover all repos; the seats' safety check now describes the whole org; the knowledge-base repos zeofetch, dt-library and dt-proofreader exist; zeocouncil #36 merged and its install comes to you next.
- **Connect by button:** organisation create, members, the activity record and the invocation record are merged; Bluesky, YouTube, the Rasa move, Google reconnect and Revolut are built on zeoconnect's fork, one PR at a time.

## 2. Your steps

| | What | Where | Time |
|---|---|---|---|
| ~~R~~ | **DONE (17:30):** zeomerger serves the 8 repositories and the new seats | | |
| ~~U~~ | **DONE (18:14):** the council's new setup is installed; dt-publication-platform #1 signed | | |
| **V** | RasaHQ rasa-community-resources #107 and #108: approve the CI runs, then merge | GitHub | 3 min |
| **W** | An OpenAI key for the ITAM classes (Agents API), saved by a hidden-input line | OpenAI website + the Mac mini | 5 min |
| ~~X~~ | **DONE (22:45):** matorclawson's login has the workflow permission; rasa pushes its release | | |
| **Y** | Not urgent: the next rasa.community guide's preview, for your final touch | the Mac mini | 10 min |
| **Z** | RasaHQ rasa-community #149: approve its workflow runs, then merge (two articles for 23 and 24 October) | GitHub | 3 min |
| ~~N1~~ | **DROPPED (your call, 02:30):** no separate user; the newsletter's identity is its ZEOconnect app token | | |
| **S** | 26 private repositories in free-plan orgs can't have any rules: a decision | chat | 1 min |
| ~~Q~~ | **DONE (18:10):** story A; DuckTyper writes it now (script and caption only, max 5 USD) | | |
| **H** | ENG-UK narrow, part 1: a READ-ONLY check of how the build user's ssh key is configured | ENG-UK, as riverar | 2 min |
| ~~T~~ | **DECIDED (18:13): ZeoWork02** on ENG-UK | | |
| **E** | The repository rename: 9 short answers (below) | chat | 5 min |
| ~~F~~ | **ON HOLD (your ask):** profrod's five samples come back after our gates score them | | |

After each step, send me its **last line**. If anything prints **STOP**, **REFUSED** or **UNDONE**, stop there and send it to me.

---

### R. DONE (17:30 UTC): zeomerger now serves the 8 repositories and the new seats
You ran it: `RESULT ZEOMERGER-REPOS OK config=d276bacb repos=26 run-exit=0`. org-ducktyper-ai #57 merged 30 seconds later. The undo copy is kept in /Library/Application Support/zeomerger/undo-repos-20261017T173011Z.

### U. DONE (18:14 UTC): the council serves dt-publication-platform, zeointegrations and the new seats
You ran it: `RESULT COUNCIL-CONFIG-35 OK config=844083b9`. The undo copy is kept in /usr/local/libexec/zeocouncil/undo-config35-20261017T181446Z. **Your rule from now on:** nothing runs for a seat or repository that isn't in the central register first (decision v2, being filed).

### V. RasaHQ rasa-community-resources #107 and #108 (masterclass text fixes, .gitignore comments)
The council approved both: #107 at cfbea9a2 (three text fixes) and #108 at 681688d2 (comment wording only; the ignore patterns stay). RasaHQ repositories are your manual merge.
1. Open https://github.com/RasaHQ/rasa-community-resources/pull/107, signed in as yourself. Click **Approve and run** on the waiting workflow runs (validate, Rasa compatibility).
2. When they are green, click **Merge pull request**.
3. The same for https://github.com/RasaHQ/rasa-community-resources/pull/108.
Send me "V: merged". If a run fails, send me its name.

### W. An OpenAI key for the ITAM classes (the Agents API demos)
The classes on 19 and 20 October run real Agents API sessions, capped. Everything authored is written by the seats' own harness; only the demo calls are paid.
1. On platform.openai.com, create a project named **profrod-itam** and set a **monthly spend limit** on it (my suggestion: 20 USD).
2. In that project, create a **restricted** API key with only **api.agents.read**, **api.agents.write** and **api.responses.write**.
3. On the Mac mini as **rodbot**, paste this line, then paste the key when it asks. Nothing shows while you type, and the key is never printed or sent anywhere:
```
/bin/bash --noprofile --norc -c 'umask 077; mkdir -p /Users/rodbot/.config/zbs; read -rsp "OpenAI project key (hidden): " k; echo; printf "OPENAI_API_KEY=%s\n" "$k" > /Users/rodbot/.config/zbs/openai.env; unset k; chmod 600 /Users/rodbot/.config/zbs/openai.env; echo "RESULT OPENAI-KEY saved bytes=$(wc -c < /Users/rodbot/.config/zbs/openai.env | tr -d " ") mode=$(stat -f %Lp /Users/rodbot/.config/zbs/openai.env)"'
```
Send me the last line: **RESULT OPENAI-KEY saved bytes=... mode=600**. Never paste the key in chat.

### Also DONE (22:40): the seats' safety-check description is org-wide
Your permissions paste: `RESULT ZEO-AUTOMODE OK allow=9 soft_deny=8 environment=12`. Backup: /Users/rodbot/.claude/settings.json.bak-automode-org-v1-20261017T224023Z.

### Z. RasaHQ rasa-community #149: the release with two articles (voice, travel) for 23 and 24 October
The council approved it at 22f0d78c and posted its comment on the PR (https://github.com/RasaHQ/rasa-community/pull/149#issuecomment-6242654353). RasaHQ is your manual merge.
1. Open https://github.com/RasaHQ/rasa-community/pull/149 signed in as yourself. If it shows workflow runs from the fork waiting for approval, click **Approve and run**.
2. When the checks are green, click **Merge pull request**. Send me "Z: merged", or the name of any check that fails.

### N1. DROPPED (your decision, 02:30): the newsletter uses its ZEOconnect app token as its identity
No separate macOS user. The newsroom becomes an app in ZEOconnect with a draft-only grant; every write needs an owner's approval and is recorded. The half-created group from R stays as is (harmless) and is cleaned up later by a small reviewed step.

### S. Private repositories in free-plan orgs (say "S: archive and move", or another choice)
GitHub doesn't allow rules on private repositories in a free-plan organisation. That's 26 repositories: 7 in ducktyper-ai (for example quackbuddy and quackslides), 10 in profrodai (the lp- course repositories, brand, taie_foundations_ai_engineering and zeo-theory-sources) and 9 in zeroemployeeorg (for example ai-agency-os, brand and sovereign-agents). Three choices:
- **"S: archive and move"** [my suggestion]: archive the ones nobody works in, and move any active ones to rodriveracom, where private repositories can have rules (our rule: private lives under rodriveracom).
- **"S: team plan"**: the paid Team plan for those orgs.
- **"S: leave"**: leave them as they are; no seat works in them.
The other public repositories without rules come to you as one paste from the council, with the App installed first.

### E. The repository rename (your answers in chat; the switch itself comes later)
Your three layers: infrastructure keeps **zeo** names, the publishing applications get **dt-** names, the media properties keep their own. The full mapping: https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/MAPPING-repo-renames-v2-2026-10-16.md

| Today | New |
|---|---|
| zero-employee | **zeoruntime** |
| zeobroadcastingstudio, zeobroadcastingstudio-assets | **dt-broadcastingstudio**, **dt-broadcastingstudio-assets** |
| zeonewsroom | **dt-newsroom** |
| ducktyper, ducktyper-visuals | **dt-animationstudio**, **dt-animationstudio-visuals** |
| zeoproofreader | **dt-proofreader** |

**Your answers, in chat** (my suggestion in brackets):
1. **"mapping: org only"**: the rename covers only repositories the org's seats or Apps work in; personal and legacy repositories stay untouched. [yes]
2. **zeo-site**: **dt-site** or **zeosite**? [dt-site]
3. **zeocreator** to **dt-creator**? [yes; its PyPI name is unaffected]
4. **ducktyper-assets** to **dt-animationstudio-assets**? [yes]
5. **zeo-operator** to **zeooperator**? [yes]
6. **zeocore-examples**: keep the hyphen for sub-repositories? [keep]
7. **Archive?** zeroemployeeorg/org, ai-agency-os, quackverse and the duplicate sovereign-agent; rodriveracom/zeo-app, org and prof-site; zeo-rt's three scratch repositories; sovereignagents/brand. [archive all]
8. **zeroemployeeorg/sow-lint, ffmpeg-zeo, zeotool, quackvideo**: still used? [keep only what a seat works in]
9. **Private course and brand repositories** stay **private**? [yes; see S for where they live]

Once the repository list lives in the runtime, the rename becomes one update there that zeomerger and the council both follow.

## 3. Coming to you later (nothing to do yet)
- **Connect by button, in this order (fixed by the council):** your read-only duplicate check; then #152's and #153's database changes; then the rasahq organisation registered and confirmed; then the release that serves the button. zeoconnect-ops builds it as one packet; each step refuses to start unless the one before it is recorded.
- **The production ZEOconnect key swap** (the new admin key also opens it): the lines from zeoconnect-ops.
- **The messenger and runtime server** (2.31.38.53, Falkenstein): the server and its key are done. Next come continuous deploy (every merge to main deploys itself), the Mac mini as a client of the new messenger, then the move. The council is reviewing the packets. You'll get: the Tailscale access rule (one merge), and the one-time setup steps, each with one line to send me.
- **The Rasa newsletter install:** three attended acts (your go on that shape is still open: "rasa install: go"). The acts come here once the packet is reviewed.
- **Prof Rod:** the release after profrod's install-stall fix (pomar-cc is on it); the five samples after the gates (F).
- **The next AX benchmark run:** one line with its cost cap.
- **A Rasa Pro licence** for rasa's training check: one hidden-input line when zeo-rt has it ready. Never send it in chat.
- **DuckTyper image editing:** one line (provider and cap).

## 4. Done today (short)
- **Your acts:**
  - the rules on org-ducktyper-ai, ducktyper, ducktyper-visuals, zeorecorder and zeomerger: all now require the council, 0 reviews;
  - the new drive set up as ZeoWork02, mounting at boot;
  - the server's key swapped;
  - the seat launcher installed;
  - the zeointegrations repository's Apps installed;
  - both pomars attached on your iMac.
- **Checked by me:** all 26 repositories the seats work in require the council's approval; no old rule is left there.
- **Running:** zeo-rt-review (council throughput), zeointegrations, zeoconnect-tools, zeo-rt-sched, zeo-rt-pr, pomar-guest.
