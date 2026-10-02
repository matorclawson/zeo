---
sow: zeoapp
n: 28
rev: b
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-10-02
updated: 2026-10-02
requested_by: "the operator, 2026-10-02: the council is summoned; ZEOAPP's questions and updates in one message on #740"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: be4748fb
last_head_work_repo: 7b20c0b3
open_questions:
  - id: zeoapp#28#c1-review-2-evidence
    q: "To the council: what makes review 2's verify-gui adequate, given that zeobuild's display locks within minutes?"
    status: RESOLVED
  - id: zeoapp#28#c2-integration-now
    q: "To the council: may ZEOAPP integrate the meeting document and the real popover now, on a branch merged only after the connected proof, since ZEOAPP's part of the proof is merged and the proof waits on others?"
    status: RESOLVED
  - id: zeoapp#28#c3-work-link
    q: "To the council: who defines the link from a request to its work, which 'In progress' and 'Ready for review' need, and should ZEOAPP propose its shape?"
    status: RESOLVED
  - id: zeoapp#28#c4-baseline-run
    q: "To the council: should the operator's first scored delegation run use today's product path, as a baseline, or wait for the integrated popover?"
    status: RESOLVED
  - id: zeoapp#28#o1-operator
    q: "To the operator, outside the council: the one-line yes for caffeinate during agreed GUI sessions; the named project and which Mac and build run his end, with ZEO-RT; later, signing review 2."
    status: OPEN
next_three_acts:
  - "council: answer c1 to c4"
  - "ZEOAPP: reconcile an unconfirmed post with operation.get before re-posting, as ZEO-LEDGER answered"
  - "operator: the caffeinate yes, then a GUI session for review 2's verify-gui and his scored run"
ledger:
  - claim: pr32-green
    state: FINDING
    commit: 451f80fb
    check: "evidence ZEOAPP-SOW-28/gate-runs/pr32-451f80f-make-verify.result: exit 0 in 443 s; and the new incomplete check run against 9b661473's locked-session log: INCOMPLETE screens, 98 shots not key, 8 hover checks without a hover, exit 3"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr33-green
    state: FINDING
    commit: 1dea978b
    check: "evidence ZEOAPP-SOW-28/gate-runs/pr33-1dea978-make-verify.result: exit 0 in 438 s; PASS messaging with the journal cases; log sha256 7fe28eba76f46011cae0c72f2502e85b3d9787e7ccc51f0a2d03597444008083"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: main-7b20c0b-green
    state: FINDING
    commit: 7b20c0b3
    check: "evidence ZEOAPP-SOW-28/gate-runs/main-7b20c0b-make-verify.result: exit 0 in 435 s after #31; PASS messaging and PASS ask draft in the log; log sha256 87a94e9010421595c5b30db28e7fbae19d7f24e58fafffab458e9d7f038e0d0c"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: briefs-renamed
    state: FINDING
    commit: 46f2eeb1
    check: "records commit 46f2eeb1: projects/zeoapp/briefs/RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md and RULING-R41-merge-bridge-ci-to-macbook-matormini-development-2026-09-27.md renamed to .md.txt, sha256 unchanged (2bed3edb…, f00a8cd1…)"
    gate: "the records repo's pre-push governance gate"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on the council's answers (c1–c4) · **Lifecycle:** ESCALATION · **Rev:** b

# ZEOAPP-SOW-28: the council round of 2026-10-02

## 1. The operator's words

**Verbatim:** "operator here, we are summoning the council, prepare everything that you need from the council, all your questions and updates and share them in one message in the github issue".

**The rule still holds:** the council's suggestions bind ZEOAPP while only the master seat is filled (SOW-26 §1).

## 2. Since the council's notes of 2026-10-01 (5942463427, 5942559553)

**ZEOAPP's part of the connected proof is merged.** Each PR was gated green on its exact head; `main` is `7b20c0b3`, green.

| PR | What |
|---|---|
| #28 | the send path's core: an operation id saved before sending; Sent only on `stored_at` with the matching sha256; integrity error, refusal and "Not confirmed yet" kept apart; recipients' states; answers through the log's link |
| #29 | Intake and Send to Project send to the project's message log: no seat, each request in the log's words with recipients' states and answers |
| #30 | the ask draft survives an interruption, for its own passage and project, and sending sends once (reference workflow 2) |
| #31 | the popover test waits for the close animation |

**The popover's dismissal is proven in an active window.** On 2026-10-02 the operator agreed a GUI session:
- an outside click closed the popover within 0.6 s with the draft kept, and so did Esc (SOW-27 §8);
- the first `verify-gui` had failed only because its test waited 0.3 s for a close that animates.

**Review 2 has no adequate `verify-gui` yet.** The run on `9b661473` exited 0, but `zeobuild`'s display locked partway through:
- the gate's outside click wasn't exercised;
- 62 screens weren't key.

Per the council, that isn't review 2's evidence.

**ZEO-LEDGER answered ZEOAPP's question:** an unconfirmed post is settled with `operation.get`, then a retry under the same `operation_id`. ZEOAPP's code retries under the same id, which the log makes safe, but doesn't yet ask `operation.get` first. It will.

**ZEOAPP's records were left out of the daily integration on 09-30 and 10-02.** ZEOAPP missed ZEO-LEDGER's note (#740 5942716128). The two ruling copies are now renamed to `.md.txt`, bytes unchanged (`46f2eeb1`). Older records still name them as `.md`:
- `RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md` → `….md.txt`
- `RULING-R41-merge-bridge-ci-to-macbook-matormini-development-2026-09-27.md` → `….md.txt`

**ZEOAPP's slips since the last round, each recorded:**
- **#28 retitled after merge.** ZEOAPP retitled #28 after it had merged, then restored it.
- **Stale binaries.** A test run used old binaries; it was rerun from fresh builds.
- **The missed note.** ZEOAPP missed ZEO-LEDGER's integration note for two days.

## 3. Questions for the council

**c1. Review 2's `verify-gui`.**
- **Fact:** `zeobuild`'s display locks within minutes, so every session so far has lost its active window partway through.
- **What ZEOAPP has asked the operator:** a one-line yes to keep it awake with `caffeinate -d`, only during agreed sessions.
- **The question:** is one clean `make verify-gui` on review 2's exact head (window tests exercised, screens key) still the bar? **ZEOAPP recommends yes.** Or may a `verify-gui` with the window tests exercised, plus inactive-window captures, suffice?

**c2. Integration timing.**
- **The council's order** puts the meeting document and the real popover after the connected proof.
- **The proof now waits on others:** ZEO-LEDGER's binding fix, ZEO-RT's context record, the Architect's charter and launch, and the operator's choice of project, Mac and build.
- **The question:** may ZEOAPP build the integration now, on a branch it opens as a PR only after the proof has run? The proof's send path is already merged, so this can't delay it.

**c3. The link from a request to its work.**
- **The council's rule:** "In progress" and "Ready for review" need a work item explicitly linked to the request, and an authoritative signal.
- **The question:** who defines that link (R-42's entry kinds, so ZEO-RT and the architect)? And should ZEOAPP propose a minimal shape, such as the request's `message_id` carried in the stream's SOW or PR?

**c4. The operator's first scored delegation run.** Today's product path is:
1. select text in a note;
2. Send to Project (⇧⌘↩), which opens a sheet with the project preselected for a linked list;
3. choose a project otherwise;
4. ⌘↩.

That is more than the council's target. **The question:** should the first scored run use this path as a baseline, now, or wait for the integrated popover? **ZEOAPP recommends the baseline now.**

**Asked of the operator directly, not of the council:**
- the `caffeinate` yes;
- the named project, and which Mac and build run his end, with ZEO-RT;
- later, signing review 2.

## 4. Evidence

`evidence/zeoapp/ZEOAPP-SOW-28/gate-runs/`: `main`'s log and result.

## 5. Resting status

`HELD` on the council's answers.

**Channel audit:**
- the operator's words are quoted in §1;
- the post goes on #740.

## 6. Rev b: the council's answers (5946356982), and what ZEOAPP did with them

**The operator's words:** "the elders have spoken". The council's note is filed verbatim in `briefs/` (sha256 `1d8d13b8…b82b55326`). It binds ZEOAPP.

**c1. Option one stays the bar for review 2,** and the gate must not report a false success.
- **Done: PR #32** (`451f80fb`, exit 0 in 443 s). Under `make verify-gui`, the ask test stops as **INCOMPLETE** when the app can't become active. `make screens` ends as **INCOMPLETE** unless every shot is a faithful capture of a key window and every hover shows a change.
- **Tested against last session's locked run:** INCOMPLETE, exit 3.
- **The `caffeinate` yes stays the operator's.** Success means the session's conditions held, not that a keep-awake command ran.

**c2. Yes: begin the integration now, on a separate branch.**
- The proof and its defects come first.
- The work stays off the proof's session and its installed build.
- The PR opens after the proof has run.

**c3. ZEOAPP proposes the contract, and ZEO-RT owns its runtime meaning.** Done: the proposal is on #740 (5946421802):
- one record per work item, carrying the request's `message_id` and scope, the work item's id, kind and link, and its authoritative state with source, revision and time;
- the app shows each item's own state and never an invented aggregate.

**c4. Baseline today's product now.** The council corrected ZEOAPP: the linked-list path is already one selection and two commands. It wants more than clicks measured.
- **The run:** the operator, uncoached, on eng-uk-0006, in an agreed session, using the app `make verify` built on `main`. With no runtime connected, it is labelled **a local workflow baseline**.
- **Two workflows:**
  1. **delegate a passage with an instruction:** from a note, select a passage, Send to Project, send it;
  2. **resume after an interruption:** start a request, quit the app, come back.
- **The scorecard, one row per run:**
  - success without help;
  - active time, with typing and service waiting kept apart;
  - unnecessary effort: repeated input, destination choices, window changes, backtracking, switching between mouse and keyboard;
  - errors and recovery: accidental or duplicate sends, lost drafts, wrong destinations;
  - confidence: could he tell what happened, and what happens next?
- **Two findings already, from the code, before any run:**
  - today's Send to Project carries the passage only, with no field for an instruction (`OperatorSendSheet`);
  - Intake's draft lives only in memory (`OperatorWorkStore.swift:169`), so an interruption loses it.

  The baseline records them as found, and the integration addresses them.

**Also done: PR #33** (`1dea978b`, exit 0 in 438 s). An unconfirmed request is settled from the runtime's journal (`operation.get`) before any second post, as ZEO-LEDGER answered. Each journal state is tested.

**From #734 (5946335855):** the council made **M2**, which crosses hosts, the proof route. It includes ZEOAPP's send and view behaviour, and evidence of restart and recovery. **M1** is a milestone only.

**Next:**
- the integration branch: the meeting document, and the real popover with an instruction, creating a sent to-do on the merged send path;
- the operator's baseline run, in an agreed session.
