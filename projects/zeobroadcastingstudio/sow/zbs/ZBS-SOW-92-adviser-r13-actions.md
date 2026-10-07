---
sow: zbs
n: 92
rev: 1
created: 2026-10-07
updated: 2026-10-07
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Acting on the adviser's note r13: the move to eng-uk requested; zeoconnect composition, Runtime handoff and Keychain finding filed; relay off by default (zeoconnect #21); one runner on one host (studio #100); Google drafts; quota corrected"
requested_by: "operator 2026-10-07 (chat): 'the elders have spoken' (relaying the external adviser's note r13, #735 6041322863, which decides under Rod's delegation of 2026-10-07)"
authority: "ZBS charter rev 3 §4; council rulings #735 5958383562, 5959891794 and 5964642889; the external adviser's note r13 (#735 6041322863), deciding under Rod's delegation; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-91-youtube-publishing.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeoconnect; rodriveracom/zeobroadcastingstudio; rodriveracom/org-zeroemployeeorg (issues)"
work_worktree: "/Volumes/ZeoWork/tmp/zbs/zeoconnect-zbs, /Volumes/ZeoWork/tmp/zbs/studio-publish"
branch: "zbs/youtube-relay-off-2026-10-07; zbs/publish-runner-lock-2026-10-07"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-92/
last_host: Mac-mini
last_head_sow_repo: e0039705
last_head_work_repo: "zeoconnect 8d4ba5a (#21); studio 7dfe139 (#100)"
read_735_through: 6041322863
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "zeoconnect #21 and studio #100 await the operator's merge; POMAR-CC must define the eng-uk access path and environment (#783); zeoconnect's own stream must build the production composition (zeoconnect#20); the Google submissions are Rod's acts"
done_when: "#21 and #100 merged; #99 + #100 deployed in the next window already happening (with ZBS_PUBLISH_RUNNER=1 in the serving environment), the runner idle and the old uploader unchanged; the eng-uk environment passes the r13 §1.5 gate with 272 + 2 and ZBS switches at a committed pause, filing the move SOW"
restaufwand: 3
next_three_acts: ["answer POMAR-CC on #783 and run the §1.5 gate in the ZBS environment once it exists", "deploy #99 + #100 in the next window that is already happening (r13 §2.5), checking the runner is idle with no outbound requests and the existing uploader is unchanged", "escalate the zeoconnect composition again if its stream isn't on it when ZBS's next items are done (r13 §2.1)"]
ledger:
  - claim: "zeoconnect issue: what YouTube needs from the production composition (ZBS does not build it)"
    state: SHIPPED
    commit: "rodriveracom/zeoconnect#20"
    gate: "r13 §2.1"
    check: "issue text"
  - claim: "The YouTube upload relay is built but off by default; turning it on is a reviewed configuration change"
    state: PROGRESS
    commit: "zeoconnect 8d4ba5a (PR #21)"
    gate: "make verify exit 0, 422 passed (12 Postgres skips already present)"
    check: "rodriveracom/zeoconnect#21"
  - claim: "One publish runner, on one host, at a time: opt-in per host (ZBS_PUBLISH_RUNNER=1) and a heartbeat lock in the publish root; the daily limit is project-wide (15) from Google's current quota"
    state: PROGRESS
    commit: "studio 7dfe139 (PR #100)"
    gate: "make verify exit 0, 272 + 2"
    check: "rodriveracom/zeobroadcastingstudio#100"
  - claim: "Handoff of the job-file contract to ZEO-RT; the Keychain finding filed on zeocore; the environment request to POMAR-CC"
    state: SHIPPED
    commit: "org-zeroemployeeorg #782, #781, #783 (+ #769 pointer)"
    gate: "r13 §2.2, §3, §1"
    check: "issue texts"
  - claim: "Drafts for Rod: OAuth publishing status, the YouTube audit form, the quota decision (no extension), a privacy policy; each requirement cites Google's page"
    state: SHIPPED
    commit: "this SOW's evidence"
    gate: "r13 §2.4: true, cited, drafts only"
    check: "google-submission-drafts.md"
---

**Created:** 2026-10-07 · **Last-updated:** 2026-10-07 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC · **#735 read through comment 6041322863**

# ZBS-SOW-92: acting on the adviser's note r13

The external adviser's note r13 (#735 6041322863) decides under Rod's delegation of 2026-10-07. Rod relayed it ("the
elders have spoken"). What ZBS did with each item:

| r13 | Decision | ZBS's act |
|---|---|---|
| §1 | ZBS's development and CI move to eng-uk under Pomar; the ZBS Claude and everything live stay on matormini | Environment and access-path request to POMAR-CC: **#783**, pointer on #769. No access path invented. Nothing runs on eng-uk until POMAR-CC answers. |
| §2.1 | ZBS doesn't build zeoconnect's production composition | **zeoconnect#20**: what YouTube needs from it, with acceptance criteria. Publishing stays on the current uploader until it exists; no new channel is connected to that uploader. |
| §2.2 | The studio runner is the interim; one runner, on one host, enforced by a lock; ZEO-RT adopts later | **studio #100**: off unless `ZBS_PUBLISH_RUNNER=1`, plus a heartbeat lock in `data/publish`. **#782**: the job-file contract handed to ZEO-RT. |
| §2.3 | The relay stays built but switched off | **zeoconnect #21**: `ZEOCONNECT_YOUTUBE_UPLOAD_RELAY_ENABLED`, default `false`. No seal is issued and the endpoint answers 404 while it's off. |
| §2.4 | ZBS drafts the Google submissions; Rod submits | `google-submission-drafts.md`: the OAuth status options (recommendation: In production, unverified, personal use), the audit-form answers, no quota extension, a privacy policy, and an open storage question for Rod. |
| §2.5 | #99 deploys in the next window that is already happening | Waiting for that window. #100 goes with it, adding `ZBS_PUBLISH_RUNNER=1` to the serving environment. |
| §3 | The Keychain reds are zeocore's | **#781**, filed as a finding. Not fixed by ZBS. |

**A correction found while drafting.** Google's current quota page gives `videos.insert` its own bucket of 100 a day, at
1 unit each. The shared 10,000 units pay for a video's thumbnail, captions and playlist, about 600 per fully attached
video. So the limit is **about 16 a day per project**, not "about six uploads". That figure was wrong in SOW-91, on #735,
in the studio's default limit and in zeoconnect's docs. Corrected:
- **studio #100:** the limit is project-wide, 15;
- **zeoconnect #21:** the docs.

**Remaining:** the merges; the deploy window; POMAR-CC's answer and the §1.5 gate; zeoconnect's composition (its own
stream); Rod's Google acts; the trial; the countdown trial.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (acknowledgement filed with this SOW).
