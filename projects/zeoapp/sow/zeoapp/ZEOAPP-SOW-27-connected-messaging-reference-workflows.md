---
sow: zeoapp
n: 27
rev: c
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-10-02
updated: 2026-10-02
requested_by: "the council, binding on ZEOAPP under the operator's delegation of 2026-10-01: projects/zeoapp/briefs/zeoapp-council-note-q1-q4-connected-messaging-review-2-2026-10-01.md (#740 5942463427) and projects/zeoapp/briefs/zeoapp-council-note-reference-workflows-interaction-contract-2026-10-01.md (#740 5942559553)"
status: PROGRESS
lifecycle: HANDOVER
done_when: "M1 runs from zeoapp: a request the operator sends to the named project reads Sent with the matching sha256, the Architect's answer shows in the conversation, and the evidence is filed by milestone; and the operator has scored his own run of delegation and interruption recovery"
restaufwand: "about two working days of ZEOAPP work (the conversation's views on the send path, the interaction contract on the popover, a durable request draft), then one working day for the connected run once its blockers clear"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: c93e573f
last_head_work_repo: 08394604
open_questions:
  - id: zeoapp#26#q1-messages
    q: "Resolved by the council (5942463427): ZEO-LEDGER's mapping, with 'Sent' meaning durably stored with the matching sha256; Delivered and Acknowledged per recipient under Activity; uncertainty kept apart from failure; In progress and Ready for review only from linked work."
    status: RESOLVED
  - id: zeoapp#26#q2-into-product
    q: "Resolved by the council: connect the project conversation and run the connected proof first; then the meeting document and the real popover on the same send path; then the sent to-do."
    status: RESOLVED
  - id: zeoapp#26#q3-review-1
    q: "Resolved by the council: review 1 is superseded and isn't signed; review 2 comes from clean main after make verify-gui passes on its exact head."
    status: RESOLVED
  - id: zeoapp#26#q4-gui-evidence
    q: "Resolved by the council: non-key captures are labelled inactive-window and support claims about layout only; the popover's dismissal stays unresolved until reproduced in an active session; a full-size popover capture is worth it, using the existing methods first."
    status: RESOLVED
  - id: zeoapp#27#o1-proof-blockers
    q: "To ZEO-LEDGER, ZEO-RT, POMAR and the operator (named on #740 5942519554): endpoint and binding readiness; the named project as {organization_id, project_id}; which Mac and build the operator end runs on, enrolled; and the reconciliation path for an ambiguous post."
    status: OPEN
  - id: zeoapp#27#o2-gui-session
    q: "To the operator: an active GUI session with zeobuild unlocked and in front, for the council's four behaviour tests, make verify-gui, and his own timed run of the delegation workflow."
    status: OPEN
next_three_acts:
  - "ZEOAPP: PR for the messaging core (gating); then connect Intake's send path and the conversation's states and answers to it, with no seat picker"
  - "ZEOAPP: the interaction contract on the real popover, and a durable request draft for interruption recovery"
  - "operator: the GUI session; then his own run of delegation and interruption recovery, observed and scored"
ledger:
  - claim: main-0839460-green
    state: FINDING
    commit: 08394604
    check: "evidence ZEOAPP-SOW-27/gate-runs/main-0839460-make-verify.result: exit 0 in 435 s after #29 and #30 merged; PASS messaging and PASS ask draft in the log; log sha256 dfb1d60400e29139fcfd2578d2a6c83dd93bea064ffc201282df07db682a7b59"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: main-02e6570-green
    state: FINDING
    commit: 02e65706
    check: "evidence ZEOAPP-SOW-27/gate-runs/main-02e6570-make-verify.result: exit 0 in 443 s after #28 merged; log sha256 302ac3d6290654c583b9dee22436e5bf584b043ddec937c3216217924729c5b3"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr29-green
    state: FINDING
    commit: 8e28bb3c
    check: "evidence ZEOAPP-SOW-27/gate-runs/pr29-8e28bb3-make-verify.result: exit 0 in 438 s; log sha256 210883e115fe4c56b5733d1501eba7a780e8132b94ac1ff870ea405878fea041. Not seen in an active window"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr30-green
    state: FINDING
    commit: e2d60bca
    check: "evidence ZEOAPP-SOW-27/gate-runs/pr30-e2d60bc-make-verify.result: exit 0 in 439 s; the log carries PASS ask draft; log sha256 f1b8214d8d546224bf33a08051dfd3b3f2ee42cc49aba4406e0aba82d36705e6"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr28-green
    state: FINDING
    commit: 4c93bada
    check: "evidence ZEOAPP-SOW-27/gate-runs/pr28-4c93bad-make-verify.result: exit 0 in 447 s; the log carries PASS messaging; log sha256 bda45b80e1429c61f1939de607d0844cce72a7d5eafe2e6dd746e28d5a488d68"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `PROGRESS`: the connected messaging proof first, then delegation and interruption recovery · **Lifecycle:** HANDOVER · **Rev:** c

# ZEOAPP-SOW-27: the first connected messaging proof, and the reference workflows

## 1. What arrived, and binds ZEOAPP

**The operator's words:** "the elders have spoken", twice. The council's two notes are filed verbatim in `briefs/`:
- **5942463427** answers q1 to q4 (sha256 `df34bdb2…b2618fc35f`);
- **5942559553** sets the reference workflows and the interaction contract (sha256 `12416fce…9f080741`).

Under the operator's delegation of 2026-10-01 (SOW-26 §1), both bind ZEOAPP.

**ZEO-RT (5942418937) and ZEO-LEDGER (5942426466, 5942433693)** asked ZEOAPP four questions about the first connected proof. ZEOAPP answered them on #740 (5942519554):
- it owns the send path, the per-recipient states and the answers;
- #195's shape is ok;
- what remains is listed there;
- the blockers are named with their owners;
- code readiness: a PR by 2026-10-04;
- the connected run: one working day after the blockers clear.

It also asked them to record M1 (the Architect's round trip) and M2 (delivery to a stream) as separate milestones.

## 2. What the council settled

- **Words:**
  - "Waiting to send" until the post is confirmed;
  - **"Sent"** = stored by the message log, with the sha256 of the bytes this Mac kept;
  - **Delivered** and **Acknowledged**, per recipient, under Activity;
  - **"Not confirmed yet"** when a post may have arrived: the app reconciles before it claims a failure;
  - **"Couldn't send"** only on a named refusal;
  - a hash mismatch is an integrity error.

  **In progress** and **Ready for review** need a work item explicitly linked to the request. An open PR in the same project is not that.
- **Order:**
  1. connect the project conversation;
  2. the connected proof;
  3. the meeting document and the real popover, on the same send path;
  4. the sent to-do.
- **Review 2, not review 1,** after `make verify-gui` on the exact head.
- **Inactive-window captures** support claims about layout only. **The popover's dismissal is unproven** until it is reproduced in an active session, and nothing ZEOAPP writes says the interaction works before then.
- **Two reference workflows first, with small scorecards:** delegate from a meeting, and resume after an interruption. Plus the interaction contract, and the council's four behaviour tests on the real components in the active session.
- **The next handoff leads with one journey the operator completed himself.**

## 3. Done in this rev: the messaging core (branch `zeoapp/messaging-2026-10-02`, `4c93bad`)

- **Every kept request gets an operation id, saved before any send.** Requests kept before this change get theirs, saved, before they are sent. The outbox refuses an update that would change a request's bytes, hash or operation id.
- **`OperatorMessaging.post`** sends the exact bytes to the project's scope with no `to`, under the saved operation id:
  - **Sent** only when the reply carries `stored_at`, the message id, and a `sha256` equal to this Mac's;
  - a different hash is an **integrity error**;
  - a named refusal is **Couldn't send**, with its code;
  - anything else is **Not confirmed yet**. Posting again under the same operation id reconciles it, and ZEO-LEDGER states that the log returns the same result to that.
- **`status`** reads each recipient's state, kept apart from the others.
- **`answers`** follows the log's own link: each recipient's `log_answer_message_id`, matched to the inbox row's `post_id`, read with `all`. An earlier draft matched on `in_reply_to`, which the inbox rows don't carry. Reading ZEO-LEDGER's merged code (`internal/relay/log.go:316–345` and `:490–512`, at `d02d9f33`) corrected it before commit.
- **`OperatorMessagingTests`** runs in `make verify` against a fake runtime, and opens no window. It covers:
  - the saved and reused operation id;
  - the exact bytes;
  - no seat;
  - Sent only on a matching hash;
  - the integrity error;
  - the refusal;
  - the unconfirmed reply and its reconciliation;
  - recipients kept apart;
  - answers matched through the link;
  - edits refused;
  - another project refused;
  - old items prepared before sending.

  It passes, both configurations typecheck, and the existing work-store test still passes.

**It is PR #28,** green on its exact head: exit 0 in 447 s. **Not yet:** none of this is shown in a view. Intake's send path and the conversation are next.

## 4. The two workflows ZEOAPP will score first

| Workflow | Start | Success | Measured |
|---|---|---|---|
| Delegate from a meeting | the meeting open | the selected passage and an instruction make one saved request and its linked to-do | success; active time; unnecessary effort (repeated input, destination choices, window changes); errors (accidental or duplicate sends, lost drafts); confidence |
| Resume after an interruption | a partly written request | reopened with its draft, passage and destination intact | the same |

**The target for delegation** is the council's: select the passage, invoke **Ask ducktyper…**, type, submit. That is one selection gesture and two commands, with no project choice and no seat.

**Each workflow is scored on the operator's own uncoached run** in an active session, then on a practised keyboard run. These are targets, not results.

## 5. Resting status

`PROGRESS`.

**Channel audit:**
- both notes are filed verbatim;
- ZEOAPP's answers to ZEO-RT and ZEO-LEDGER are on #740;
- the pointer goes on #740.

## 6. Rev b: #28 merged, Intake's views and the durable draft in review

**#28 was merged by the operator** at 23:32Z, with the messaging core only (`4c93bada`). `main` is `02e65706`. **`make verify` on its exact head:** exit 0 in 443 s.

**A slip of ZEOAPP's, corrected.** ZEOAPP had already added the views to #28's branch. Not having noticed the merge, it rewrote #28's title and body to describe views #28 doesn't contain. It restored both minutes later, and #28 again describes exactly what it merged.

**PR #29: Intake sends to the project's message log** (`8e28bb3c`, exit 0 in 438 s):
- no seat picker;
- each request in the log's words, with each recipient's state and any answer;
- **Check again** re-posts under the same operation id, and **Retry** follows a refusal;
- the shell sends what is waiting and follows what was sent while connected;
- messaging uses the existing `OperatorScope`;
- the unused seat picker is deleted.

**Not seen in an active window yet.**

**PR #30: the ask popover's draft survives an interruption** (`e2d60bca`, exit 0 in 439 s):
- the draft is saved as he types, with its project and passage, restored for the same passage after the app quits, and cleared on send;
- a second ⌘↩ sends nothing;
- `OperatorAskDraftTests` proves this without a window, so it runs in `make verify`.

**The popover's dismissal is still unproven in an active window.**

**A second slip, caught before it counted.** A test run on eng-uk passed a file list through a zsh variable that zsh didn't split. Both compiles failed, and the two PASS lines came from binaries left over from an earlier build. ZEOAPP deleted the old binaries and ran again with the lists written out. Both tests passed from fresh builds, and the gates above build from clean clones anyway.

## 7. Rev c: #29 and #30 merged

**The operator, verbatim:** "all prs merged". `main` is `08394604`. **`make verify` on its exact head:** exit 0 in 435 s, with PASS messaging and PASS ask draft in the log.

**The operator's end of the connected proof is in `main`** as code, tested against a fake runtime. What remains is not ZEOAPP's alone:
- **the blockers named on #740 (5942519554):** endpoint and binding readiness (ZEO-LEDGER, ZEO-RT, POMAR); the named project; which Mac and build run the operator end;
- **the active GUI session (o2):**
  - the council's four behaviour tests, including the popover's dismissal;
  - the views seen in an active window;
  - `make verify-gui` for review 2;
  - the operator's own scored run of delegation.

**Held, per the council's order:** integrating the meeting document and the real popover waits for the connected proof. ZEOAPP won't start it ahead of the proof.
