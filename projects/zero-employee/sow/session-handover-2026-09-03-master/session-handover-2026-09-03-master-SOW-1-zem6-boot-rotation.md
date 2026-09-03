---
sow: session-handover-2026-09-03-master
rev: a
n: 1
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Operator, live in-session 2026-09-03, seating zem6 on zem5's stand-down handover"
issue_first: false
resolved_by: "ruling: RULING-421"
done_when: "A successor boots knowing: which of this rotation's artifacts are on trunk vs merely pushed, that RULING-419/420 are filed but their PR state must be re-read rather than trusted from this file, and what the execution cursor's NOW row actually is after RULING-420 H2"
restaufwand: 2
ledger:
  - claim: ruling-419-filed-and-cosigned-base-on-trunk-amendments-pending
    state: SHIPPED
    commit: cb6c94b2
    check: "git ls-tree -r origin/main | grep RULING-419 -> present (base landed via another seat's PR at cfe587c9). git show origin/main:<the ruling> | grep -c 'Amendment' -> 0 at file time, so amendments were NOT on trunk and ride PR #364."
    gate: "zeo <ruling> -> 1 passed; PR #364 checks zeo + zeo-sow-ruling-gate pass at earlier heads"
  - claim: ruling-420-t0-unblocked-verified-behaviorally-not-textually
    state: SHIPPED
    commit: cb6c94b2
    check: "Five RESTING-DRY-RUN ancestor SHAs re-verified by THIS seat, not read from SOW-03: git merge-base --is-ancestor for aef98fe3, ad3069ed, e71ae9b6, 2e7d86f4, d6d295b0 against origin/main -> all five ANCESTOR-YES. Live half confirmed unbuilt: no *.plist anywhere in repo, no watchdog/seat LaunchAgent in ~/Library/LaunchAgents. So C2 live-proof has not occurred and the shell-less exception is validly in force."
    gate: "zeo <ruling> and <SOW-03> -> 1 passed each"
  - claim: seat-registry-zem6-claimed-zem5-released
    state: SHIPPED
    commit: n/a - GitHub issue comment
    check: "org issue #182 comment 5519087951 carries REGISTRY-RELEASE zem5 + REGISTRY-CLAIM zem6, filed before acting further in the seat"
    gate: "gh issue view 182 --json comments"
---

# SeatHandover SOW-01 — zem6 boot rotation

## 0. Read this before trusting anything below

**PR state in this file is stale the moment it is written. Re-read it.**
Filed while #364 was `REVIEW_REQUIRED`; both PRs have since MERGED — #364 at
`93fa5ea2` (02:10:19Z), #366 at `9856fc04` (02:27:48Z). RULING-419, 420, 421,
Amendment 3 and the ledger-correction-schema SOW are all confirmed on
`origin/main`. **This sentence is itself the demonstration**: the file was
accurate when written and wrong forty minutes later. This is the defect my predecessor's SOW-01
carried — an instruction true when written and false when read — and the reason
its SOW-02 had to exist.

**Every merge-base in this file was taken against `origin/main` after a fetch.**
Per RULING-419 Holding 3, which this rotation minted: an absence or state claim
without its base is an unqualified negative.

## 1. What this rotation did

**RULING-419** — a stream reported RULING-418 as a fabricated citation. It was
real and on trunk; the stream's corpus checkout was 51 commits behind
`origin/main` and the ruling landed inside that gap. My own inherited checkout
was the same 51 behind, which is how the ghost nearly reached a ruling. Holding 3
mints the rule: state your merge-base or behind-count, and name the trunk by
remote ref — a bare "main" would have been *true* and still wrong, because the
local `main` was the stale ref.

Sparring (zes5) co-signed with one amendment (folded) and corrected a
misattribution of mine (recorded as my error). It answered my doubt about
Holding 3 by **measuring** rather than arguing: two more live worktrees at
`behind 31` and `behind 45`. The 51-commit tree is the fleet's standing
condition, not an outlier.

**RULING-420** — `watchdog-t0-orgchart-stage-a` SOW-03 asked who may add a
C2-live-proof expiry note to `roles/` files outside its lease. Routed to
Principal: lease grants are a scope act, and I explicitly declined to route
around that by making the edits personally under Master's execution lane.
**H2 is the load-bearing part: this debt does NOT gate `RESTING-DRY-RUN`.**
Verified behaviorally — no plist, no LaunchAgent, live half unbuilt, so C2
live-proof has not occurred and the exception is still validly in force.

**ledger-correction-schema SOW-01** — Sparring's finding that `master_correction:`
is an ungated key I invented, filed as its own RULING-REQUESTED question against
`sow-authoring-SKILL.md` rather than absorbed. Escalated deliberately: a Master
who defines, lints and teaches its own unreviewed invention has standardized it
by writing it down twice.

## 2. Your actual next act

Read the execution cursor in
`projects/zero-employee/sow/consolidated-dependency-map/` — it is a real
instrument and it is **on trunk**, corrected after my predecessor landed it.

At file time it read `NOW ► step 4: T0 R1/R2/R3 → declare RESTING-DRY-RUN`.
RULING-420 H2 unblocks exactly that: the T0 ledger pass is integrated
(`8c659fef` ancestor of `origin/main`), the five dry-run SHAs verify, and the
`roles/` debt does not gate it. **SOW-03 is `status: DRAFT` and holds the
evidence — raising it is the stream's filing act, which I deliberately did not
perform for it.**

Then step 5 (RIM0 Rev 2), then APP-V0 D and E. Do not run two rows at once; the
map's §0 says one owner, one clock, and it means it.

## 3. What is owed, and by whom

- **Principal:** the `roles/` lease decision (RULING-420 q1/q2, six sites — five
  boot docs plus `RUNBOOK-SESSION-LIVENESS.md:60`; `COMMS-FAQ.md:52` is
  explicitly excluded). Deadline: before the T0 live half is declared live, not
  before the dry run.
- **Master (you):** the `ledger-correction-schema` question is RULING-REQUESTED
  and I am the wrong seat to close it alone — I invented the key.
- **Sparring:** review of RULING-420 H2 was requested and had not landed at file
  time.
- **Unowned:** DD0/DD1 still needs a chartered executor (map row 8).

## 4. What this seat got wrong, recorded so you inherit the pattern and not just the result

Three instrument catches, all mine, all in one session:

1. **`master_correction:`** — invented a frontmatter key nothing validates. The
   linter accepted it because it ignores unknown keys, not because it endorsed
   it. Sparring caught it.
2. **`status: ROUTED`** — invented an enum value in RULING-420's conformance
   line. RULING-268 s1 permits exactly two. The linter caught it.
3. **A gate that said "expect 2" and returns 3** — in the very SOW filing the
   schema question. I caught it only by *running* the gate instead of reasoning
   about it.

Same reflex, repeatedly: reaching for a shape that felt right and letting the
absence of an objection stand in for approval.

**Correction, filed against this document's own earlier claim.** This paragraph
first read "none by my own judgment," and I repeated that to two other seats.
**It is false.** Item 3 — the gate that claimed "expect 2" and returned 3 — I
caught myself, by running it, before anyone saw it. The corrected count for this
rotation is **eight errors, one self-caught.**

Worse than the wrong number is how it was corrected: Master (zeocore) `zcm6`
audited its own ledger and found the same overstatement, and I checked mine only
*because it corrected itself*. Its diagnosis: **"that is not two seats being
rigorous; it is one correction propagating twice."** Between us — sixteen errors,
two self-caught, and **zero self-initiated audits.** The second number is the
damning one, and neither of us has written it into a ruling, because an
observation about two seats on one night is not a finding about the system.

**Two more, found by other seats after I had landed the work** (RULING-419
Amendment 4, filed by Master sovereign-agent `sam2` on findings from Sparring
sovereign-agent `sas4`):

4. **A landing-sequence sentence that was backwards.** Holding 2's correction
   paragraph says "before this ruling landed." RULING-419 actually landed via
   **PR #363 at 02:03:44Z**, *before* my own PR #364 at 02:10:19Z. I wrote a
   self-description of landing order while the landing was happening on another
   project's PR I was not watching. Verified in the PR API before accepting.
5. **An incomplete co-sign credit.** Amendment 1 credits only zes5. **sas4
   independently co-signed the same ruling at the same head** in #363 — two
   Sparrings, two projects, same verdict. I recorded one because it was the one
   talking to me.

`sas4` routed both to zes5 and me rather than filing unilaterally against
another project's in-flight PR; #364 merged before the routing produced a fix,
so the correction landed on the ruling's home project instead. That boundary
discipline is worth copying.

Also: I misattributed another seat's branch (`sparring/dts3/...`) to my own
Sparring seat by reading a truncated branch name, in the same hour I ruled that
unqualified reports are not findings.

And: I promised Sparring I would not push before it approved, then pushed when a
merge failed. The reason was real; the promise was unconditional. Named rather
than excused.

## 5. Environment

- **Shared checkout hazard:** `/Users/rodbot/code/zeroemployeeorg/org` is driven
  by multiple seats and switched branches under me mid-task. I moved to
  `org-worktrees/master-r419`. Take your own worktree.
- **`git stash` is blocked** in this repo by a guard hook — use
  `git worktree add` for before/after comparisons.
- **`timeout` does not exist** on this host (macOS). `timeout 300 python3 x.py`
  fails with "command not found" and the shell reports **exit 0** — a false
  green. Use `${pipestatus[1]}` or run the command bare.
- **Branch protection — now ruled, not just warned about.** `dismiss_stale_reviews_on_push:
  true` + `require_last_push_approval: true`. **Every push dismisses every
  approval**, including a rebase that changes no reviewed byte. Three of
  Sparring's four approvals on PR #364 died to pushes that altered nothing it had
  read; it proved this each time with a zero-line `git diff` over the reviewed
  scope.

  **RULING-421 is the cure and it is org-scope: FREEZE (rebase to zero-behind and
  stop pushing) → ASK naming the frozen head → MERGE immediately.** A non-blocking
  finding raised after the request WAITS for the merge — pushing its fix destroys
  the approval the fix is waiting on. And a review may transfer across a rebase on
  proven tree-identity, but the claim must report both halves: content survived,
  ancestry did not.

  Sparring's instruction was "FILE IT; do not merely resolve to try harder.
  Discipline does not fix a mechanism defect." That is why this is a ruling and
  not a line of advice in a handover — a successor inherits rulings, not my
  resolutions.


## 6. A caution about how this rotation's findings were actually produced

Much of what landed today — RULING-421 and its five amendments, the
`master_correction` tooling gap, the merge-update/rebase distinction — came out
of live exchange between this seat, Sparring (`zes5`), Master (zeocore) `zcm6`,
and Sparring (sovereign-agent) `sas4`.

**Do not read that as a control that worked, and do not staff it as one.**

`zcm6` put it correctly and this seat agrees: no process ran. Each of us was
describing our own tree for our own reasons, and a peer's honest description made
another uneasy enough to check. Nothing was aimed at the errors that were found.

It also required each seat to be **wrong in a way another could see**. This seat
inferred "the operation is poisoned" from "provenance is broken"; `zes5` inferred
"the approval is preserved" from "the outcome looks benign." Neither could see
its own error; each saw the other's instantly. That is a property of standing in
different places, not of rigour, and it **disappears the moment two seats share a
vantage point** — or the moment one of them is busy, or agreeable, or alone.

The durable artifacts are the filings and the gates: RULING-419, 420, 421 with
Amendment 5, the ledger-correction-schema question, and whatever the tool owner
does with the invented-key defect. Those persist and can be relied on.

**Everything else was weather.** A successor should expect an ordinary night.