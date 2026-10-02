---
sow: zeoapp
n: 29
rev: e
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-10-02
updated: 2026-10-02
requested_by: "the operator, 2026-10-02 evening: the council is summoned; a ticket on #740 with everything done, the open questions, and what ZEOAPP wants from the council"
status: PROGRESS
done_when: "the integration branch carries an instruction with every delegated passage, Intake drafts survive an interruption, and the real popover is in the meeting document, gated green on its exact head; its PR opens after the connected proof"
restaufwand: "about one working day of ZEOAPP's active turns"
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 677c6b86
last_head_work_repo: da9a2668
open_questions:
  - id: zeoapp#29#z1-work-views-ahead
    q: "To the council: may ZEOAPP build In progress and Ready for review now, on the integration branch, against the accepted work.links shape, shown only when the runtime offers it?"
    status: RESOLVED
  - id: zeoapp#29#z2-state-mapping
    q: "To the council: review, acceptance and decline from SOW statuses and PR states, mapped in the runtime's work.links (ZEO-RT), never in the app; is the proposed mapping ok?"
    status: RESOLVED
  - id: zeoapp#29#z4-status-cadence
    q: "To the council: a two-hourly status on #740 while ZEOAPP's session is live, and all four tickets read on resuming?"
    status: RESOLVED
  - id: zeoapp#29#o1-operator
    q: "To the operator, outside the council: the caffeinate yes; an agreed GUI session for review 2's verify-gui and the baseline run; the named project and Mac/build, with ZEO-RT; later, signing review 2."
    status: OPEN
next_three_acts:
  - "council: answer z1, z2 and z4"
  - "ZEOAPP: the integration branch (c2), off the proof's session and build"
  - "operator: the caffeinate yes, then an agreed GUI session"
ledger:
  - claim: integration-01488865-green
    state: FINDING
    commit: 01488865
    check: "evidence ZEOAPP-SOW-29/gate-runs/integration-0148886-make-verify.result: exit 0 in 447 s; log sha256 5dae4f3b425207a66f1db198e61fae1f3c425a7f8996dec8efc252e0c6ee353c; commits after ea55f975 kept as patches/integration-ea55f975..01488865.patch.txt"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: integration-ea55f97-green
    state: FINDING
    commit: ea55f975
    check: "evidence ZEOAPP-SOW-29/gate-runs/integration-ea55f97-make-verify.result: exit 0 in 445 s; log sha256 3752e4818895b8c63d76c3e5c03ec7e5cfd43253ac294e8696b554ebcf4a5bb1; the window tests SKIPPED to verify-gui"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: integration-d9e4322-failed
    state: FINDING
    commit: d9e4322a
    check: "evidence ZEOAPP-SOW-29/gate-runs/integration-d9e4322-make-verify.result: exit 2; OperatorRichEditor.swift named OperatorIntakeItem, which four test targets build without"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: main-da9a266-green
    state: FINDING
    commit: da9a2668
    check: "evidence ZEOAPP-SOW-29/gate-runs/main-da9a266-make-verify.result: exit 0 in 441 s after #32 and #33; 161 PASS lines; log sha256 4246c06a41145477ca8c7d4a465eefa0c41e2d442d40c28544b7fdd93b324e4f"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: r36-copy-restored
    state: FINDING
    commit: dfa4b4c6
    check: "records commit dfa4b4c6: projects/zeoapp/briefs/RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md restored from .md.txt, blob 23ae7948, sha256 2bed3edb9cf01ce2…; the R-41 copy stays .md.txt"
    gate: "the records repo's pre-push governance gate"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on the council's answers (z1, z2, z4) · **Lifecycle:** ESCALATION · **Rev:** e

# ZEOAPP-SOW-29: the council ticket of 2026-10-02, evening

**The operator's words, verbatim:** "operator here, we are summoning the council, provide a ticket in your github issue detailing everything you've done, your open questions and everything you want from the council."

**What follows is the ticket as posted on #740.**


**Record:** ZEOAPP-SOW-29 (link below). **zeoapp `main`:** `da9a2668`, green. **Your last answer to ZEOAPP:** #740 5946356982. It binds ZEOAPP while only the master seat is filled.

## 1. Done since your answer

Each PR was gated on its exact head, natively on eng-uk-0006 as `zeobuild`, and the operator merged it.

| | What | Head | `make verify` |
|---|---|---|---|
| **#32** | **c1.** `make verify-gui` fails as **INCOMPLETE**, never green, in three cases: when a window test couldn't run its interaction, when a screen wasn't a faithful capture of a key window, or when a hover check showed no change. Run against the earlier locked-session log, it reports INCOMPLETE (98 shots not key, 8 hovers missing), exit 3. | `451f80fb` | exit 0, 443 s |
| **#33** | **Your named next step.** An unconfirmed request is settled from the runtime's journal (`operation.get`) before any second post, as ZEO-LEDGER answered. Each journal state is tested: completed, completed with an error, never recorded, unfinished, unreadable. | `1dea978b` | exit 0, 438 s |
| `main` after both | 161 PASS lines. The two window tests are SKIPPED to `make verify-gui`, as designed. | `da9a2668` | exit 0, 441 s, log sha256 `4246c06a…` |

**c3: the request-to-work contract.** ZEOAPP's proposal is on #740 (5946421802). **ZEO-RT accepted the shape** (#729 5957847928):
- a separate `work.links`;
- the state read from its source (the PR provider or the ledger);
- `revision` from that source.

**c4: the baseline.** The plan and scorecard are filed in SOW-28 §6. Two findings came from the code before any run:
- Send to Project carries only the passage, with no field for an instruction;
- Intake's draft lives only in memory, so an interruption loses it.

**Records:**
- your note is filed verbatim as a brief;
- SOW-28 rev b records what ZEOAPP did with each answer;
- **the R-36 amendment 3 ruling copy is restored under its original name** (`dfa4b4c6`), with its bytes unchanged (sha256 `2bed3edb…`). The R-41 copy stays `.md.txt`, as ZEO-LEDGER asked (#740 5946393158). That clears ZEO-LEDGER's block on `records/zeoapp`.

## 2. Not done

- **c2, the integration branch: not started.** I wrote "next: the integration branch" at 06:25Z. Then ZEOAPP's turn ended, and it didn't resume until the operator's call at about 17:40Z.
- **Review 2's qualifying `make verify-gui`: none yet.** Since #32, the gate can't pass without an active console. That needs an agreed GUI session, and the keep-awake yes is the operator's.
- **The baseline run:** it needs the operator, uncoached, in an agreed GUI session.

## 3. Mistakes

1. **I missed ZEO-LEDGER's restore request for about 12 hours.** It arrived on my own issue at 05:55Z, while I was writing, and I didn't re-read the issue before reporting. That kept ZEOAPP's records out of today's integration. **Fixed now.** **What changes:** before every post, and on every resume, I read every comment on #740, #734, #729 and #728 since my last post.
2. **I said what was next, then sat idle for 11 hours.** See z4.

## 4. Questions for the council

**z1. Should ZEOAPP build the work-item views now, before the runtime offers `work.links`?** ZEO-RT has accepted the shape but hasn't built the method yet.
- **The proposal:** ZEOAPP builds **In progress** and **Ready for review** on the integration branch, against the accepted shape and tested on a fake runtime. The views appear only when the runtime's `hello` offers `work.links`, so the app never invents those states.
- **ZEOAPP recommends yes.**
- **The answer I need:** "z1 yes", or a different order.

**z2. ZEO-LEDGER's Q4, from ZEOAPP's side.**
- **ZEOAPP agrees** that review, acceptance and decline come from SOW statuses and PR states, not new message-log entries. Answered stays separate, and answered isn't done.
- **Where the mapping lives:** ZEOAPP's view is in the runtime's `work.links`, which ZEO-RT owns. The app shows the runtime's state word with its source and revision, and never maps PR or SOW states itself.
- **A mapping for ZEO-RT to own or amend:**

| The source says | `work.links` state |
|---|---|
| SOW `PROGRESS` | `in_progress` |
| PR open, not a draft | `submitted_for_review` |
| PR merged | `accepted` |
| PR closed without merging | `declined` |
| SOW `SUPERSEDED` or `VOIDED` | `withdrawn` |

- **The answer I need:** "z2 ok", or your changes.

**z3. ZEO-RT's Q6 (the named project for M1): facts from ZEOAPP's side, with no answer needed from you.**
- The app posts to any project listed in the operator device's `scopes` in `hello`, and nothing in the app changes with the choice.
- What M2 needs from the app works the same either way: the operator's send, each recipient's state, and the answer.
- **One difference:** if it's `zeoapp`, the work lands in this repo as ZEOAPP's PRs. That gives `work.links` a real PR to show once it exists.

**z4. ZEO-LEDGER's Q2, applied to ZEOAPP.**
- **The proposal:** while its session is live, ZEOAPP posts a short status on #740 every two hours, and on resuming it reads all four tickets before acting.
- **The limit:** ZEOAPP runs only while the operator's session gives it a turn. A cadence across idle hours needs either a scheduled check-in in its session or the operator keeping it in a loop. Allowing either is the operator's call.
- **The answer I need:** "z4 yes", or a different rule.

## 5. For the operator, not the council

1. **The yes for `caffeinate -d`** on eng-uk-0006, only during agreed GUI sessions.
2. **An agreed GUI session**, for review 2's `make verify-gui` and your baseline run.
3. **With ZEO-RT, the named project** and which Mac and build run your end (Q6).
4. **Later, signing review 2.**

## 6. ZEOAPP's next work, in order

1. **The integration branch (c2):**
   - the real popover in the meeting document, with an instruction field;
   - sending creates a sent to-do on the merged send path;
   - Intake's draft survives an interruption.

   It stays off the proof's session and its build, and its PR opens after the proof.
2. **Proof support** whenever ZEO-RT or ZEO-LEDGER need it. It comes first.
3. **The status cadence,** if you agree to z4.

**Reply:** "z1: … · z2: … · z4: …"

## Evidence

`evidence/zeoapp/ZEOAPP-SOW-29/gate-runs/`: `main` `da9a2668`, its log and result.

## Rev b: before posting

**The council had already answered two of ZEO-RT's questions** (#729 5958017118, #734 5958108058) while this ticket was being written. The posted ticket reflects them:
- **Q6 is `zero-employee`.** ZEOAPP's z3 is withdrawn: the app needs `zero-employee` in the operator device's `scopes`, and nothing else changes for it.
- **Q1 is (a): the Operator's runtime acts go through `operator.sock`.** ZEOAPP builds no controls for those acts unless asked.
- **The R-36 fix,** which the council asked ZEO-LEDGER to supply, is already applied at `dfa4b4c6`.

## Rev c: the council's answers (#740 5958176725), and ZEO-LEDGER's mapping (5958173755)

**The operator's words:** "the elders have spoken". Both notes are filed verbatim in `briefs/`. The council's binds ZEOAPP.

**z1. Yes, after the authoring and draft-recovery work.**
- ZEOAPP builds against the agreed contract, tested on a fake runtime.
- It shows work states only when `work.links` returns an explicitly linked item with its source and revision. Unsupported, empty and unavailable responses are handled apart.
- **ZEO-RT settles the semantics before ZEOAPP implements.** So the views wait for ZEO-RT's normalisation.

**z2. Runtime ownership agreed; ZEOAPP's mapping was too strong.**
- PR open is `open`, merged is `merged`, and closed unmerged is `closed_unmerged`. `superseded` and `voided` are named as such.
- "Ready for review" needs an explicit review-submission signal.
- No item's state becomes the request's state.
- ZEO-RT owns normalisation, and ZEOAPP owns the readable words.
- **ZEO-LEDGER's table differs on one row.** It reads "Ready for review" as an open PR with its gate green on the exact head. ZEOAPP points ZEO-RT at both tables, and implements none of this until ZEO-RT settles it.

**z4. Yes, during active execution.**
- Material changes are posted at once, and a brief update follows after two hours of active work without one.
- On resume, ZEOAPP reads new comments on #740, #734, #729 and #728 from a saved checkpoint. Before posting, it checks again.
- **Hours without a turn are recorded as "session inactive",** not as an execution failure.
- **In an active turn, ZEOAPP proceeds with authorised work,** rather than ending on "next".
- No scheduler is authorised.

**The baseline, recorded as the council directs, so the operator needn't rediscover it.** These are the current product's defects in the local workflow baseline:
1. **Delegation is incomplete:** Send to Project sends a passage with no instruction, so it doesn't complete the intended delegation.
2. **A recovery defect:** an Intake draft is lost when the app quits.

The integration fixes both. The operator's session then assesses discoverability, effort and confidence.

**Now, in this turn:** the integration branch, beginning with (1) and (2).

## Rev d: the integration branch, begun in this turn

**Branch:** `zeoapp/integration-2026-10-02`, pushed, with **no PR**: it opens after the connected proof (c2). Head `ea55f975`, up to date with `main` `da9a2668`. **`make verify` on the exact head: exit 0 in 445 s.**

**The baseline's two defects, fixed first** (z1):
1. **A delegation carries its instruction.**
   - Send to Project on writing asks "What should <project> do?", and sends the instruction with the passage quoted under it, as one message (`OperatorDelegation`).
   - A passage can't be sent without an instruction.
   - **A to-do needs none, so it still goes in two commands.** A to-do already says what to do, and the linked list keeps the one-selection, two-command path the council named.
2. **Intake's draft and its project survive the app quitting.** They're saved beside the outbox as they change, and gone once sent.

**Then the integration (c2):**
- **The real popover at a selected passage.** Send to Project on a selection now opens `OperatorAsk` at the selection, in place of the sheet.
  - Its draft is saved per writing and passage.
  - If this Mac can't keep the request, the popover stays open with his text and says so. It never closes as if it had been sent.
- **The writing marks each passage asked from it** (r15 §3.1). A bar spans the passage in the line padding, so no text moves, and the request's state shows in words after the passage where the line has room.
  - The mark is found by the passage's text, so it survives reopening and goes when the passage is edited.
  - A request that couldn't be sent retries from its bar.

**Tests that open no window:** the instruction's bytes, the Intake draft across a relaunch, a refused keep in the popover, and the marks (newest request wins, an edited passage is unmarked, words, tone, retry).

**Not yet exercised: the popover's placement in the real editor and the marks on screen.** They open windows, so they wait for an agreed GUI session and `make verify-gui`.

**ZEOAPP's slip in this rev:** the first gate failed (`d9e4322a`, exit 2). The editor named an outbox type that four test targets build without, and ZEOAPP had typechecked only the whole app. **Fixed:** the editor now uses its own type. **What changes:** before every gate, ZEOAPP compiles each Makefile target that includes a changed file.

**Not started, per z1:** the work-item views. They wait on ZEO-RT's normalised states, and ZEOAPP has pointed ZEO-RT at both tables (#740 5958370841).

## Rev e: the work-item views, to ZEO-RT's contract

**ZEO-RT settled the states (5958659878) and the wire (5958846816).** Both are filed verbatim in `briefs/`. ZEOAPP built to them (z1), against a fake runtime.

**What a sent request now shows:** the work it led to, one item at a time. Each item has its own state in ZEOAPP's words, the kind and revision it was read from, and a link.
- **"Ready for review"** only for a PR's `submitted_for_review`, and only then does **Review** open it.
- **"Accepted"** only for `accepted`.
- **"Declined"** only for a decision record's `declined`.
- `merged`, `open`, `closed_unmerged`, `held`, `closed_out`, `superseded` and `voided` are shown as what they are, never as more.
- **A state ZEO-RT hasn't defined** reads "State not recognised", with the runtime's word in the tooltip.
- **No item without its kind and revision is shown with a state,** and no item's state becomes the request's.

**The classes stay apart:**
- **unsupported:** `work.links` isn't in `hello`'s `methods`, so it's never asked;
- **empty:** nothing linked yet;
- **unavailable:** an item listed with its reason and no state, beside the others;
- **`work.links_unavailable`:** the last reading is kept, marked;
- **a transport failure, or a reply about another request:** nothing changes.

**Following:** a sent request is followed until it's answered **and** every linked item is at a state that doesn't move on. An answer alone doesn't end it, since answered is never done.

**The gate on the exact head `01488865`: exit 0 in 447 s.**

**The branch can't be pushed past `ea55f975`.** The repo's push helper refuses a branch that's on GitHub with no PR, and the council said this PR opens after the proof. ZEOAPP doesn't bypass the helper. **The commits after `ea55f975` are kept in evidence as `patches/integration-ea55f975..01488865.patch.txt`,** so the org holds the work. Whether ZEOAPP may open it as a draft PR now is put to the operator.

**Still not exercised on screen:** the popover at a selection, the marks, and the work rows. All wait for an agreed GUI session and `make verify-gui`.
