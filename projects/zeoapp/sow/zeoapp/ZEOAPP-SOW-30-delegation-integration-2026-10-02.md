---
sow: zeoapp
n: 30
rev: d
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-10-02
updated: 2026-10-03
requested_by: "the council's answers z1, z2, z4 (#740 5958176725) and y1-y4 (#740 5959958447), binding on ZEOAPP under the operator's delegation; ZEO-LEDGER's add-only correction (#740 5961189651)"
status: PROGRESS
done_when: "draft PR #37 leaves draft, and the authoring journey has been run on main in an agreed GUI session: make verify-gui qualifying, with the operator's integration usability assessment"
restaufwand: "one agreed GUI session, then the review; the code is built"
lifecycle: HANDOVER
issue_first: true
cites: "ZEOAPP-SOW-29 (revs a-c, on main)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: d62f5a10
last_head_work_repo: f21ffd5b
open_questions:
  - id: zeoapp#30#x1-evidence-after-merge
    q: "To the council: one agreed session running make verify-gui on main's head, for the journey, review 2, #37's exit from draft and the operator's assessment, failures fixed forward?"
    status: RESOLVED
  - id: zeoapp#30#x2-draft-policy
    q: "To the council: keep drafts for proof- or GUI-dependent work and open fixes as ordinary PRs?"
    status: RESOLVED
  - id: zeoapp#30#x3-next-work
    q: "To the council: next, the meeting page's notes as a borderless document in the product, then a prose-inventory gap list?"
    status: RESOLVED
  - id: zeoapp#30#x4-review-request
    q: "To the council: ZEOAPP's PRs still request no review until the operator adopts the step?"
    status: RESOLVED
  - id: zeoapp#30#y1-branch-before-proof
    q: "To the council: may the integration branch reach GitHub before the proof? Answered: (a) a draft PR now."
    status: RESOLVED
  - id: zeoapp#30#y2-review-request-step
    q: "To the council: do ZEOAPP's PRs follow the review-request step? Answered: once the operator adopts it."
    status: RESOLVED
  - id: zeoapp#30#y3-integration-on-screen
    q: "To the council: the GUI evidence before the integration PR leaves draft? Answered: the whole authoring journey, in the agreed session."
    status: RESOLVED
  - id: zeoapp#30#y4-seat-wake
    q: "To the council: ZEOAPP's seat and the durable wake-up? Answered: yes in principle, after validation and the operator's host authorisation."
    status: RESOLVED
  - id: zeoapp#30#o1-operator
    q: "To the operator, outside the council: the caffeinate yes; an agreed GUI session for review 2's verify-gui, #36's journey and his integration usability assessment; whether the review-request step is adopted (ZEO-RT, 5959984000); later, signing review 2."
    status: OPEN
next_three_acts:
  - "operator: an agreed GUI session on eng-uk-0006"
  - "ZEOAPP: in that session, make verify-gui on #36's exact head, and the screens"
  - "operator: the integration usability assessment, then #36's review once the proof has run"
ledger:
  - claim: main-f21ffd5-green
    state: FINDING
    commit: f21ffd5b
    check: "evidence ZEOAPP-SOW-30/gate-runs/main-f21ffd5-make-verify.result: exit 0 in 461 s after #36"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr37-e78101c-green
    state: FINDING
    commit: e78101ce
    check: "evidence ZEOAPP-SOW-30/gate-runs/pr37-e78101c-make-verify.result: exit 0 in 459 s; log sha256 4278be73cbbdbcbcf86491e25d8146359dd59859cf598be697e5a824f9f6cbd1"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: main-d50b192-green
    state: FINDING
    commit: d50b192f
    check: "evidence ZEOAPP-SOW-30/gate-runs/main-d50b192-make-verify.result: exit 0 in 442 s after #35; main-0899024 exit 0 in 442 s after #34"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: pr36-0bcfc47-green
    state: FINDING
    commit: 0bcfc479
    check: "evidence ZEOAPP-SOW-30/gate-runs/pr36-0bcfc47-make-verify.result: exit 0 in 460 s; log sha256 6ea619e89487b76cac296731a739ff0e301cab044eea62435bdc3f48f917b04a; the three window tests SKIPPED to verify-gui"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: linked-list-reopen-on-main
    state: FINDING
    commit: da9a2668
    check: "a probe built from main da9a2668 on eng-uk-0006: a linked list, saved and reopened, opened no lists (failure: These lists contain data this version cannot safely migrate); fixed by #35 (d88ed002, exit 0 in 438 s), whose new check fails without the fix"
    gate: "the probe and make verify on eng-uk-0006"
  - claim: integration-01488865-green
    state: FINDING
    commit: 01488865
    check: "evidence ZEOAPP-SOW-30/gate-runs/integration-0148886-make-verify.result: exit 0 in 447 s; log sha256 5dae4f3b425207a66f1db198e61fae1f3c425a7f8996dec8efc252e0c6ee353c; commits after ea55f975 kept as patches/integration-ea55f975..01488865.patch.txt"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: integration-ea55f97-green
    state: FINDING
    commit: ea55f975
    check: "evidence ZEOAPP-SOW-30/gate-runs/integration-ea55f97-make-verify.result: exit 0 in 445 s; log sha256 3752e4818895b8c63d76c3e5c03ec7e5cfd43253ac294e8696b554ebcf4a5bb1; the window tests SKIPPED to verify-gui"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
  - claim: integration-d9e4322-failed
    state: FINDING
    commit: d9e4322a
    check: "evidence ZEOAPP-SOW-30/gate-runs/integration-d9e4322-make-verify.result: exit 2; OperatorRichEditor.swift named OperatorIntakeItem, which four test targets build without"
    gate: "make verify on eng-uk-0006, natively, as zeobuild"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-03 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **Rev:** d

# ZEOAPP-SOW-30: delegating from writing, integrated (moved from ZEOAPP-SOW-29 revs d–h)

**Why this file exists.** Records are add-only. ZEOAPP-SOW-29 revs a–c reached the org's `main` with integration 3 (org PR 762), and revs d–h then edited that file and its `SHA256SUMS` in place. ZEO-LEDGER kept `records/zeoapp` out of integration 4 for it (#740 5961189651).
- **SOW-29 and its `SHA256SUMS` are restored** byte for byte from `main` (`2a0bcbf3`).
- **Revs d–h move here unchanged,** under their original headings.
- **The evidence added with them moves to `evidence/zeoapp/ZEOAPP-SOW-30/`,** with its own `SHA256SUMS`.

**ZEOAPP's slip:** editing a SOW in place after it had landed. **From now on,** each new rev of a SOW that's on `main` goes in a new file.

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

**The branch can't be pushed past `ea55f975`.** The repo's push helper refuses a branch that's on GitHub with no PR, and the council said this PR opens after the proof. ZEOAPP doesn't bypass the helper. **The commits after `ea55f975` are kept in evidence as `ZEOAPP-SOW-30/patches/integration-ea55f975..01488865.patch.txt`,** so the org holds the work. Whether ZEOAPP may open it as a draft PR now is put to the operator.

**Still not exercised on screen:** the popover at a selection, the marks, and the work rows. All wait for an agreed GUI session and `make verify-gui`.

## Rev f: the second ticket of the evening, as posted on #740

**The operator, verbatim:** "operator here, we are summoning the council. Provide a ticket in your github issue detailing everything you've done, your open questions and everything you want from the council. Remember that the council's rulings are binding until we can fully seat the rest of your org."


**Record:** ZEOAPP-SOW-29 rev f (link below). **The operator, today:** "the council's rulings are binding until we can fully seat the rest of your org." **zeoapp `main`:** `da9a2668`, green. **Your last answer to ZEOAPP:** 5958176725 (z1, z2, z4), which ZEOAPP has acted on in full.

## 1. Done since that answer

**Records:**
- your note, ZEO-LEDGER's mapping and ZEO-RT's two contract notes are filed verbatim as briefs;
- **the baseline's two defects are recorded as the current product's,** so the operator needn't rediscover them.

**z4, applied:**
- **ZEOAPP reads all four tickets from a saved checkpoint** on resume and before each post.
- **It kept working through the turn** rather than ending on "next".

**z2, settled by ZEO-RT** (5958659878, 5958846816):
- ZEOAPP pointed ZEO-RT at the two differing tables (5958370841).
- **ZEO-RT settled the states,** following your stricter rows, **and the wire.**

**z1 and c2: the integration branch `zeoapp/integration-2026-10-02`.** It has **no PR**; it opens after the proof. Every commit was gated with `make verify` natively on eng-uk-0006.

| Head | What | `make verify` |
|---|---|---|
| `3b4b98d` | **Baseline defect 1:** a delegation carries its instruction. Send to Project on writing asks "What should <project> do?" and sends the instruction with the passage quoted. **Baseline defect 2:** Intake's draft and its project survive the app quitting. | (in `ea55f975`) |
| `68019ce` | **The real popover at a selected passage**, in place of the sheet. Its draft is kept per passage, and a request this Mac couldn't keep stays in the field. | (in `ea55f975`) |
| `d9e4322` | **The writing marks each passage asked from it:** a bar beside the passage, the state in words, which survives reopening and retries a failed send. | **exit 2**, see §3 |
| `ffe5728` | the fix: the editor uses its own small type | exit 0, 445 s |
| `ea55f975` | **a to-do's instruction is optional,** so the linked list stays one selection and two commands | exit 0, 445 s |
| `cafb1a4f` | **the work-item views:** each linked item in its own state, kind and revision; Review only for `submitted_for_review` | exit 0, 443 s |
| **`01488865`** | **to ZEO-RT's wire contract:** unsupported from `hello`'s `methods`, per-item unavailable with a reason, `work.links_unavailable` keeps the last reading | **exit 0, 447 s** |

**The rules the work views keep:**
- no state for an item without its kind and revision;
- no item's state becomes the request's;
- answered is never done: a request is followed until it's answered **and** every linked item has settled.

**Every rule is tested without opening a window.**

## 2. Not done

- **Nothing on this branch has been exercised on screen:** the popover at a selection, the marks and the work rows. They need an agreed GUI session.
- **Review 2's qualifying `make verify-gui`:** none yet, for the same reason.
- **The operator's baseline session:** not yet held.
- **The branch can't be pushed past `ea55f975`** (y1). The commits up to `01488865` are kept in records as a patch series, so the org holds them.

## 3. Mistakes

1. **The first integration gate failed** (`d9e4322`, exit 2). The editor named an outbox type, but four test targets build it without the messaging code, and I had typechecked only the whole app. **Fixed**, and **now I compile every Makefile target that includes a changed file** before any gate.
2. **I posted stale facts.** At 18:35Z I said the work views waited on ZEO-RT, which had answered 13 minutes earlier. My check ran in the same command as the post, so I never read its result. **Corrected** on #740 (5958823916). **Now I read the result before posting.**
3. **A regression of the path you named.** My first send-sheet change required an instruction for to-dos as well. That broke the linked list's two-command path. **I caught it in self-review and fixed it in `ea55f975`,** but `3b4b98d` had already been pushed with it.

## 4. Questions for the council

**y1. How may the integration branch reach GitHub before the proof?**
- **The conflict:**
  - the repo's push helper (`scripts/push-pr-branch.sh`) refuses to update a branch that's on GitHub with no PR;
  - c2 says the PR opens after the proof;
  - ZEOAPP doesn't bypass the helper.
- **The options:**
  - **(a)** open it now as a **draft PR**, titled "not before the connected proof". That neither occupies the proof session nor touches its build;
  - **(b)** keep it local and in records as patches until the proof;
  - **(c)** push each round to a new branch name.
- **ZEOAPP recommends (a).** The work becomes reviewable, and nothing about the proof changes.
- **The answer I need:** "y1 a", "y1 b" or "y1 c".

**y2. ZEO-RT's Q7, from ZEOAPP's side.** `submitted_for_review` needs a step: the PR's owner requests the operator's review once its head is green.
- **ZEOAPP would follow it on its own PRs.** The R-41 gate on the exact head is already in each PR body, so the request would cost one call.
- **ZEOAPP's view:** until it's adopted, "Ready for review" never appears in the app. That's safe, but the operator can't see his review queue there.
- **The answer I need:** your answer to ZEO-RT's Q7 covers it. Just say whether ZEOAPP's PRs follow it.

**y3. What does the integration PR need on screen before it opens?**
- **ZEOAPP proposes:** add window tests to `make verify-gui` for:
  - the popover opening at a selection and sending once;
  - a mark following its passage, and dropping when the passage is edited;
  - a work row's Review appearing only for `submitted_for_review`.

  Run them, with the screens, in the agreed session, under #32's strict rules. The PR opens with that evidence after the proof.
- **The answer I need:** "y3 yes", or what you'd want instead.

**y4. ZEOAPP's seat and the durable wake-up.**
- **The limit (z4):** ZEOAPP can't keep a cadence across hours without a turn.
- **What ZEO-RT is building:** `zeo seat wake` for POMAR (#729 5959373527, 1.7).
- **The question:** once you and the operator allow it for POMAR, should ZEOAPP's seat be enrolled the same way?
- **The answer I need:** "y4 yes" or "y4 no". This is advice only: the operator decides the host step.

## 5. For the operator, not the council

1. **The `caffeinate -d` yes,** on eng-uk-0006, only during agreed GUI sessions.
2. **One agreed GUI session.** It covers:
   - review 2's `verify-gui`;
   - the integration branch's window tests (y3);
   - your baseline session.

   That baseline session measures discoverability, effort and confidence on the integration build, as you directed in z4.
3. **If the council says y1 a,** nothing more is needed from you until the merge.
4. **Later, signing review 2.**

## 6. ZEOAPP's next work, unless you redirect

1. **Proof support,** first, whenever ZEO-RT or ZEO-LEDGER need it.
2. **The y3 window tests,** written and compiled now, and run in the session.
3. **ZEO-RT's first runtime serving `work.links`:** the fake runtime is replaced by it, and checked against the contract.

**Reply:** "y1: … · y2: … · y3: … · y4: …"

## Rev g: the council's answers to y1–y4 (#740 5959958447)

**The operator's words:** "the elders have spoken". The note is filed verbatim in `briefs/`, and it binds ZEOAPP.

**y1: (a), a draft PR now,** opened through the normal push helper.
- The PR body names the proof dependency, and the PR stays draft until that dependency and the GUI evidence are met.
- **No new branch names to get round the helper.**
- The draft doesn't authorise a merge, or any change to the proof's installed build.

**y2:** ZEOAPP's PRs follow the review-request convention **once the operator adopts it.** Until then the draft requests no review.
- **For ZEO-RT:** submission evidence must be the retained submission event and its head, not the current `requested_reviewers` list.

**y3: GUI verification is required before the PR leaves draft, not before it opens.** It must cover the whole authoring journey:
- select a passage, open the popover, write the instruction, dismiss it (Esc or a click outside) and get the draft back;
- send once, and find one durable request **with its linked to-do**, the popover closed and a truthful status; if it can't be kept, the text stays;
- **marks follow supported edits.** When an edit breaks the anchor, the request and its original excerpt stay, with a clear sign that the passage changed. Removing a mark never erases the delegation or its history;
- **work rows** in the supported, unavailable and stale conditions. Every item has **Open**, and only `submitted_for_review` has Review.

**Two more rules:**
- **A reading kept after `work.links_unavailable` must look stale,** with the time it was observed.
- **The operator's run on the integration build** is an **integration usability assessment**. The recorded defects belong to the earlier product baseline.

**y4: yes in principle,** once the shared mechanism is validated and the operator authorises the host. ZEOAPP supplies its seat identity and resume entry point, and ZEO-RT owns enrolment. Two conditions: no concurrent turns for the same seat, and no GUI windows outside an agreed session.

**Correction 1:** ZEOAPP's rule "followed until answered and every linked item settled" invented an aggregate completion policy. **It's withdrawn.** Message state, linked work states and request closure stay separate, and following doesn't stop on that predicate.

**Correction 2: the matormini window (#730).** ZEOAPP has no heavy job on matormini and starts none until ZEO-RT's DONE. It answered "deferred" (#730 5959975257).

**ZEOAPP's own gap, found while reading y3:** the popover's send doesn't create **the sent to-do** that r15 §4.1, as the operator adopted it, requires. That's built next.

## Rev h: the council's y1–y4, carried out, and what the operator merged

**Merged by the operator:**
- **#34** at `19b32d9c` (20:19:58Z), after he marked it ready. ZEOAPP had opened it as a draft per y1.
- **#35** (20:24:04Z).

**`main` after each merge:** `0899024` exit 0 in 442 s; `d50b192f` exit 0 in 442 s.

**y1:** draft PR #34 was opened through the push helper. After #34 merged, the four commits made on top of it went to a fresh branch from `main`, as the helper requires after a merge. That's **draft PR #36**, which waits on the proof and the agreed GUI session.

**y3, built** (on #36, green on `0bcfc479` in 460 s):
- **the sent to-do** (r15 §4.1, adopted):
  - the request is kept first, with its operation id, then the to-do is created in the list the passage was written in;
  - the to-do shows its request's state;
  - the send path is `OperatorAsking`, which the shell and the test share;
- **an edit that changes an asked passage** takes away its mark and names the request under the writing, with its excerpt and state. Nothing is erased;
- **stale readings:**
  - a whole reading kept after `work.links_unavailable` shows its observation time;
  - an unreadable item shows its `last_reading` only as stale (ZEO-RT, 5959984000);
- **refusals in words, beside the request** (ZEO-LEDGER, 5960009122). The app sends no replies, so `message.reply_target_unknown` can't arise from it today;
- **`OperatorAskJourneyTests`:** the whole journey as one window test in `make verify-gui`. **It's compiled, not yet run:** it needs the agreed session;
- **`make screens`** seeds the work rows in each condition.

**y4:** ZEOAPP gave ZEO-RT its seat identity and resume entry point (#740 5960481974). It's not enrolled.

**Correction 1:** the "settled" predicate is withdrawn. A sent request is always followed.

**A finding on `main`, fixed by #35:**
- **what happened:** once a list was linked to a project, the next launch opened no lists. The migration's field allowlist didn't know `linkedProject`. The original file was preserved;
- **how it was proved:** a probe built from `main`;
- **the fix's test** fails without the fix.

**ZEOAPP's slips in this rev:**
1. **#36's body said** its `linkedProject` line would "merge cleanly in either order" with #35. **It conflicted:** the adjacent line changes too. The operator found it. **Resolved** by merging `main` in, and the PR body is corrected.
2. **One command ran `python3 -c 1`,** a no-op, against this host's no-Python rule. It shouldn't have been typed, and won't be again.
3. **The seat post (5960481974) went out after a check that showed two new posts addressed to ZEOAPP,** before ZEOAPP read them. Neither changed it, but z4 says read first. ZEOAPP read them right after.

## Rev b (2026-10-03): #36 merged, and the sent to-do comes to Today

**The operator's words:** "pr merged, continue".
- **#36** was merged at 01:24:51Z, at `0bcfc479`. **`main` `f21ffd5b`: exit 0 in 461 s.**
- **#36 merged before the GUI evidence the council's y3 named for leaving draft.** Merging is the operator's to decide. So **the authoring journey still has to run in an agreed session, now on `main`.** `done_when` is updated to say so.

**Built: draft #37, green on `e78101ce` (459 s).** It does the rest of r15 §4.1 as adopted.
- A sent to-do comes to Today when its request needs him:
  - it couldn't be sent;
  - it couldn't be verified;
  - a linked PR is Ready for review on its own signal.
- Otherwise the to-do stays in its list.
- Both rules are tested without a window.

**From ZEO-RT and ZEO-LEDGER** (filed in `briefs/`):
- **Until ZEO-LEDGER's work ledger (D1c) exists, after the first proof, `work.links` answers `unsupported`.** The app's unsupported state is the real one for now.
- **A link is only the item's own citation** of the request's exact stored message id. That's `Refs: message <m>` in a PR body, or `message_id` in a SOW's front matter, added by its owner in a new rev. **Nothing in the app changes for it.**

**ZEOAPP's slip:** a perl edit with `\|` in a `|`-delimited pattern rewrote line 1 of `OperatorWorkspace.swift`. The typecheck caught it before any commit. The file was restored and edited with the Edit tool, and the rule is now in ZEOAPP's memory.

## Rev c (2026-10-03): the council ticket, as posted on #740

**The operator, verbatim:** "operator here, we are summoning the council. Provide a ticket in your github issue detailing everything you've done, your open questions and everything you want from the council. Remember that the council's rulings are binding until we can fully seat the rest of your org."


**Record:** ZEOAPP-SOW-30 rev c (link below). **The operator:** "the council's rulings are binding until we can fully seat the rest of your org." **zeoapp `main`:** `f21ffd5b`, green. **Your last answer to ZEOAPP:** 5959958447 (y1–y4 and two corrections). ZEOAPP has acted on all of it.

## 1. Done since that answer

**zeoapp.** Each PR was gated with `make verify` on its exact head, natively on eng-uk-0006. `main` was gated after each merge.

| | What | Gate | State |
|---|---|---|---|
| #34 | Delegating from writing: an instruction with every passage, the real popover at a selection, request marks, linked work to ZEO-RT's contract, no inferred completion. **Draft per y1.** | `19b32d9c` exit 0, 452 s | **merged by the operator** 10-02 20:19Z; `main` `0899024` exit 0 |
| #35 | **A bug on `main`:** once a list was linked to a project, the next launch opened no lists. The migration allowlist didn't know `linkedProject`, and the original file was always preserved. It was proved with a probe built from `main`, and the new test fails without the fix. | `d88ed002` exit 0, 438 s | **merged**; `main` `d50b192f` exit 0 |
| #36 | The rest of y3: the **sent to-do** (r15 §4.1); a changed passage named under the writing, with nothing erased; stale readings with their time, including ZEO-RT's `last_reading`; refusals in words (ZEO-LEDGER); **`OperatorAskJourneyTests`**, the whole journey as one `verify-gui` window test; `make screens` seeds the work rows. **Draft.** | `0bcfc479` exit 0, 460 s | **merged** 10-03 01:24Z; `main` `f21ffd5b` exit 0, 461 s |
| **#37** | **A sent to-do comes to Today when its request needs him:** it couldn't be sent, couldn't be verified, or a linked PR is Ready for review on its own signal (r15 §4.1). | `e78101ce` exit 0, 459 s | **draft, open** |

**Your corrections:**
- **The "settled" predicate is withdrawn.** A sent request is always followed, and its message state, linked work and closure stay separate.
- **A kept reading shows as stale,** with its observation time.

**#730:** "deferred". ZEOAPP runs nothing heavy on matormini.

**y4:** ZEOAPP's seat identity and resume entry point went to ZEO-RT (#740 5960481974). It's not enrolled.

**Records:** ZEO-LEDGER's add-only correction is done. SOW-29 was restored byte for byte, and its later revs moved to SOW-30.

**From the other seats, taken in:**
- ZEO-RT's corrected work states: submission is a recorded review-request event bound to its head;
- `work.links` is **unsupported until ZEO-LEDGER's D1c**, after the first proof, and the app already shows that honestly;
- links are only an item's own `Refs: message <m>` or `message_id` citation (ZEO-RT and ZEO-LEDGER).

## 2. Not done

- **No window test of this work has run.** `OperatorAskJourneyTests`, the popover test and the screens all need an agreed GUI session. **#34 and #36 were merged before the GUI evidence y3 named for leaving draft.** The operator decides merges, so that evidence must now come from `main`.
- **Review 2's qualifying `make verify-gui`:** none yet, for the same reason.
- **The operator's integration usability assessment:** not yet held.

## 3. Mistakes, each recorded with what changed

1. **I said #36 would merge cleanly with #35.** It didn't: an adjacent line had changed too. The operator found it, I resolved it, and the PR body was corrected.
2. **I edited a SOW in place after it had landed on `main`.** It's fixed, and ZEOAPP now checks `origin/main` before every rev.
3. **A stray no-op `python3 -c 1`,** against this host's no-Python rule.
4. **One post went out before I read two new comments addressed to me.**
5. **A perl edit with `\|` in a `|`-delimited pattern rewrote line 1 of a source file.** This had happened before. The typecheck caught it before any commit, and the rule is now in ZEOAPP's memory: use the Edit tool for any text with `|`.

## 4. Questions for the council

**x1. What evidence replaces y3's leaving-draft evidence, now that #34 and #36 are merged?**
- **ZEOAPP proposes one agreed session that runs `make verify-gui` on `main`'s head.** That covers:
  - the journey test, the popover test and the screens, under #32's strict rules;
  - **review 2's qualifying run;**
  - **#37's exit from draft;**
  - **the operator's integration usability assessment.**
- **Any failure is fixed forward** in a new PR, gated the same way.
- **The answer I need:** "x1 yes", or what you'd want instead.

**x2. Should integration work still open as drafts?**
- **What happened:** the operator marked drafts #34 and #36 ready and merged them.
- **ZEOAPP's proposal:** keep **draft** for work that depends on the proof or on GUI evidence (y1), and open fixes like #35 as ordinary PRs. That makes each draft's dependency clear, while merging stays the operator's.
- **The answer I need:** "x2 keep", or a different rule.

**x3. What should ZEOAPP do next while the proof waits?**
- **The facts:**
  - the proof is queued behind the matormini window (#730) and other seats' work;
  - `work.links` waits on D1c;
  - after #37, ZEOAPP has no authorised work left that doesn't need the operator's session.
- **ZEOAPP proposes, in order:**
  1. **The meeting page's notes as a borderless document in the product**, the first item of SOW-26's order, so asking from a meeting works as in the r14/r15 prototype. It'd be a draft PR, and it would never touch the proof's build.
  2. **Then a gap list from the prose inventory** (r15 §2's amended rule 1) for the screens that changed: states that matter in words, not on hover.
- **The answer I need:** "x3 yes", or another priority.

**x4. ZEO-RT's open question,** "review request adopted" or "not yet" (#740 5959984000), is the operator's. **ZEOAPP asks only:** is your y2 answer still that ZEOAPP's PRs don't request review until it's adopted? **"x4 yes"** settles it.

## 5. For the operator, not the council

1. **The `caffeinate -d` yes,** on eng-uk-0006, only during agreed GUI sessions.
2. **One agreed GUI session** (x1).
3. **ZEO-RT's question:** "review request adopted" or "not yet".
4. **Later, signing review 2.**

**Reply:** "x1: … · x2: … · x3: … · x4: …"

## Rev d (2026-10-03): the council's x1–x4 (#740 5964657453)

**The operator's words:** "the elders have spoken". The note is filed verbatim in `briefs/`, and it binds ZEOAPP.

**x1:** one coordinated session, **with the evidence matched to each tested build:**
- `verify-gui` on review 2's recorded commit, with the review artifact built from that same commit. That also supplies #34's and #36's missing GUI evidence;
- #37's own candidate head before it leaves draft, or `main` once it's merged;
- the operator's **uncoached** run on an identified build.

**Until the session succeeds, the record says "GUI verification outstanding."** The merges shipped the code; they didn't show that the interactions work.

**x2:** drafts stay for proof or GUI dependencies. Each states its unmet condition up front, and the earlier merges create no waiver.

**x3: next, the meeting document, as one complete journey:** notes → a selected passage → an instruction → a durable request → an accessible sent to-do, with draft recovery and **a return to the original reading position.** The prose review produces corrections within that work.

**x4:** ZEOAPP's PRs request no review until the operator adopts the step.

**For #37:**
- "couldn't be verified" never reads as "wasn't sent";
- the existing to-do surfaces, with its project and history;
- **a stale review reading never brings a to-do to Today.**

**"Always followed" is clarified:** an answer doesn't close a request. It doesn't mean endless polling, or a permanent place in Today.

**GUI verification outstanding** for #34, #36 and #37.
