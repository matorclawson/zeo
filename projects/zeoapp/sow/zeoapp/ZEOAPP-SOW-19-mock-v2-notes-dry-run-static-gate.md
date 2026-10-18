---
sow: zeoapp
n: 19
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-27
updated: 2026-09-27
requested_by: "operator 2026-09-27 'pr merged, meanwhile continue with your tasks, you aren't allowed to stop'; ZEOAPP-SOW-18 §5 (then: the dry-run tool, the mock brought up to date); SOW-18 o3 (the static gate gap)"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 12fdefa8
last_head_work_repo: 3019cfa
open_questions:
  - id: zeoapp#19#o1-mock-v2
    q: "To the operator: the authoring-loop mock v2 (evidence ZEOAPP-SOW-19/mock-v2/README.md, rendered for GitHub). Yes, or what to change, for each of its three frames. r8 §5 step 3, and r5 §4's meeting-notes fix inside it, wait on it. It replaces v1 for judging (zeoapp#14#o2)."
    status: OPEN
  - id: zeoapp#19#o2-merge-order
    q: "To the operator: the merge order. #18 (the red-main fix) first; then #20 (the static gate, stacked on #18); then #19 (the markdown dry run). #19 and #20 are gated on their exact heads once each is brought up to date after the merge before it."
    status: OPEN
  - id: zeoapp#18#o1-red-main
    q: "Carried: merge #18 first."
    status: OPEN
  - id: zeoapp#18#o2-gate-host
    q: "Carried: to the elders, where zeoapp's native gate runs under R-41a.5."
    status: OPEN
  - id: zeoapp#16#o3-markdown-storage
    q: "Carried: the markdown dry run. #19 builds it (read-only). Running it on his iMac, once #19 is in a signed build, is his yes."
    status: OPEN
next_three_acts:
  - "operator: merge #18, then #20, then #19; the mock v2 verdict"
  - "ZEOAPP: after each merge, bring the next PR up to date, gate its exact head, and post the gate on it; make verify on main after each merge"
  - "ZEOAPP: step 3 once the mock is approved"
ledger:
  - claim: static-gap-proven
    state: FINDING
    commit: 4d23b434
    check: "evidence ZEOAPP-SOW-19/static-gate/static-negative-test.txt: in a throwaway clone, an earlier commit leaves a blank line at EOF under a later clean commit; the old check exits 0, the new static-v1.sh exits 2 and names the file"
    gate: "bash scripts/ci/static-v1.sh on matormini (source checks only)"
  - claim: dry-run-read-only
    state: FINDING
    commit: 3019cfa
    check: "OperatorNotesDryRunTests (run by the document tests on eng-uk-0006): 'PASS notes dry run: every note sorted into moves or stays with its losses named, shared notes read, an unreadable body reported, nothing changed on disk'"
    gate: "document-tests on eng-uk-0006; make ci-static exit 0 (static-gate/ci-static-notes-dry-run-3019cfa.log)"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator: #18 first, then #20 and #19, and the mock v2 verdict · **Lifecycle:** HANDOVER · **Rev:** a

# ZEOAPP-SOW-19: the authoring-loop mock v2, the markdown dry run, and a static gate that sees the whole branch

## 1. What arrived

**The operator, in chat, verbatim:** "pr merged, meanwhile continue with your tasks, you aren't allowed to stop". The PR was #17.

**Since SOW-18:** #18 is still open. eng-uk-0006 has been busy, at a load of about 5–7, which is most likely SOW-63's work under R-41b.
- So ZEOAPP has kept its host builds to typechecks and one test binary.
- Each full `make verify` waits for its PR's turn in the merge order, and is posted on the PR then.

## 2. The authoring-loop mock, v2 (o1)

`evidence/ZEOAPP-SOW-19/mock-v2/README.md` renders on GitHub. The mock's HTML is rendered by Quick Look into one image per frame, since GitHub shows HTML only as source.

**Three frames, updated from v1:**
1. **The meeting** has its own title, with no "Meetings" page title above it. Its notes (editable) and transcript (content) share one page. It belongs to a list linked to a project, so ⇧⌘T's to-dos know where they go.
2. **Sending from a note:**
   - the project is chosen from the list's link;
   - the seat is a picker, disabled until seats are served;
   - "Not delivered" until intake is served.
3. **A to-do opened:**
   - where it came from;
   - what became of it, from `intake.status`;
   - a stage the runtime can't read shown as Unavailable with a hollow dot.

**The operator's yes, or changes,** starts r8 §5 step 3. r5 §4's meeting-notes fix is inside it.

## 3. The markdown dry run: PR #19 (draft)

- **Where:** Settings, On this Mac, "Notes as markdown", then **Run the Dry Run…**.
- **What it does:** reads every note's saved body, runs the round-trip check that guards Show Markdown Source, and shows:
  - how many notes would move losslessly;
  - what the rest would lose, and in how many notes;
  - each note.

  **Copy Report** puts the report on the clipboard as markdown.
- **It writes nothing.** The test checks every file's bytes and modification date before and after.
- **It is in the app, not a separate tool,** because his iMac never compiles anything. He runs it from the signed build, and moving any note waits for his yes (SOW-16 §4.3, r11 §6).

## 4. The static gate: PR #20 (draft, stacked on #18)

**The gap (SOW-18 o3):** `static-v1.sh` checked only the last commit, so #17 passed while its merge made `main` red.

**The fix:** check every committed file against the empty tree. This needs no base branch, which the gate's clone doesn't have.
- Three older files ended in a blank line and are fixed in the same PR.
- The proof is `static-gate/static-negative-test.txt`: the old check exits 0 on an earlier blank line, and the new one exits 2 and names the file.

## 5. Evidence

`evidence/zeoapp/ZEOAPP-SOW-19/`, every file under 1 MB, listed with its hash in `SHA256SUMS`:
- `mock-v2/`: the README, the three frames and the mock's HTML;
- `static-gate/`: the negative test and two `ci-static` logs.

## 6. Resting status

`HELD` on the operator:
- **#18 first.** Then #20, and then #19, each brought up to date and gated on its exact head before it merges.
- **The mock v2 verdict.**

Everything else is carried from SOW-18.

**Channel audit:**
- the operator's words are quoted in §1;
- the pointer goes on #740;
- no decision exists only in chat.
