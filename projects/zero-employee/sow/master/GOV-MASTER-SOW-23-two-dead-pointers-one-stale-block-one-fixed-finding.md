---
sow: gov-master
project: zero-employee
corpus: org
n: 23
rev: a
schema_rev: 17
predecessor: GOV-MASTER-SOW-22-handover-before-restart-covers-gate-still-owed.md
created: 2026-08-20
updated: 2026-08-20
supersedes: 22
status: SUPERSEDED
lifecycle: SELF-CORRECTION
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
issue_first: true
cites: [RULING-319, RULING-251, RULING-320]
requested_by: "zeo-release-SOW-6 (routing relay, circle-of-control handoff); RULING-319 (ghost-binary finding and orphan disposition)"
done_when: "N/A — this rev's own act is the done_when: SOW-16's stale BLOCKED status is closed as moot and SOW-22's forward-pointing sow-lint citation is corrected to past-tense/resolved, both verified against live bytes in this same filing"
restaufwand: 0
ledger:
  - claim: "SOW-16's BLOCKED status and its cd-to-sovereignagents/sow-lint unblock ritual describe a merge deadlock that WAS RESOLVED THE VERY NEXT REV (SOW-17), and downstream work confirms it landed — the block is stale, not live, and the dead path inside it is historical narrative about a specific 2026-08-07 incident, not a forward-pointing instruction anyone follows today"
    state: FINDING
    commit: self
    check: "GOV-MASTER-SOW-17-keep-the-dot-and-gate-the-invariant.md:101-112 disposes SOW-16's exact blocked claim (`RULING-210-IS-BUILT-AND-GATED-GREEN-AND-I-CANNOT-MERGE-IT`) via `git merge-tree --write-tree origin/main 710adf5` -> CLEAN, then 'MERGE IT'. gov-master-SOW-20-archaeology-recon.md s5(1) independently re-confirms this as RESOLVED, citing downstream ds-6-SOW-06/07/08 as landing evidence. Re-verified myself this session: `find . -iname '*ds-6*SOW-0[678]*'` -> ds-6-SOW-06-ghost-gate-wired-and-findings.md, ds-6-SOW-06-ghost-gate-wired-and-proven.md, ds-6-SOW-07-genre-visibility-shipped.md, ds-6-SOW-08-board-honours-resolved-by.md, all present on disk. SOW-16's `sow_repo`/`sow_worktree`/`work_worktree`/ritual `cd` targets (sovereignagents/org, sovereignagents/sow-lint) also predate BOTH the org rename (sovereignagents -> zeroemployeeorg) and the sow-lint rebrand (-> zero-employee) — they are not merely a dead tool path, the whole rev is addressed to a repo layout that no longer exists. Per RULING-004 s5 / RULING-319 s6 append-don't-revert, a historical filing's dead paths are NOT rewritten; SOW-16 itself is superseded (this rev), its BLOCKED status corrected to reflect the resolution that already happened two revs later, and the ritual text is left as-is as the historical record of what the incident looked like at the time."
    gate: "none — a status/frontmatter correction on a prior rev's terminal state, not a code change"
  - claim: "SOW-22's 'the real fix belongs in zeroemployeeorg/sow-lint's own source' (the VOIDED-tombstone false-collision defect, RULING-251 s1) IS NOW FIXED, in the correct current repo (zeroemployeeorg/zero-employee, not the dead sovereignagents/sow-lint SOW-22 named), independently confirmed live on disk this session"
    state: FINDING
    commit: self
    check: "RULING-319 amendment A1.1's verification table grades RULING-251 s1 ('VOIDED files counted as live ruling-collision claimants') as FIXED, quoting the exact wire-up: `_NOT_LIVE = {\"VOIDED\",\"SUPERSEDED\"}` in the collision check, verified against the installed PyPI zero-employee 0.4.0 build. Independently re-verified myself this session, not trusted from the ruling's paraphrase: `grep -n _NOT_LIVE /Users/rodbot/code/zeroemployeeorg/zero-employee/src/zero_employee/core.py` -> line 2388 `_NOT_LIVE = {\"VOIDED\", \"SUPERSEDED\"}`, line 2394 `live = status not in _NOT_LIVE`, inside check_ruling_corpus — present on disk, in the LIVE current-name repo, at HEAD 65c7b57 (2026-08-20). SOW-22's own text named the fix's target repo as `zeroemployeeorg/sow-lint`, which never existed under that name in this org (the repo that existed was `sovereignagents/sow-lint`, now archived per RULING-319 s5/s6) — a second, independent naming slip layered on top of the substantive claim, also corrected here."
    gate: "none — a finding-correction on a prior rev, citing a landed ruling as the check"
next_three_acts:
  - "no further act owed by this chain on either item — both are closed as of this filing; a future Master resuming gov-master picks up wherever SOW-22 s2's covers-gate/RULING-292-cosign items landed, unrelated to this rev"
  - "if a fresh live defect in zero-employee's collision scan is found, it is a NEW finding against current bytes, not a reopening of RULING-251 s1 (which the table above shows fixed) or of this rev"
  - "the sibling live-reference sweep (zeo-release-SOW-6's finding of seven live pointers, two of which were this chain's) is itself out of this chain's circle-of-control for the other five — leave them to their own streams"
---
# GOV-MASTER SOW-23 — two dead pointers in this chain, one stale block closed, one finding now resolved

**EXECUTION MODEL: AGENT** (RULING-206 conformance).

## 0 — WHY THIS EXISTS

`zeo-release-SOW-6` fixed a real incident tonight: this host's global `zeo`/`sow-lint` tool had
drifted to install from `/Users/rodbot/code/zeroemployeeorg/sow-lint`, an abandoned repo
(`sovereignagents/sow-lint`, now archived — `RULING-319`). While sweeping the corpus for remaining
live, forward-looking instructions pointing at the dead path, it found two inside THIS chain and
correctly declined to touch them itself — circle-of-control, it does not own `gov-master`. This rev
picks up both.

**Neither turned out to be "edit the string."** Both needed the chain read first.

## 1 — SOW-16: THE BLOCK WAS RESOLVED THE VERY NEXT REV, THIRTEEN DAYS AGO

`GOV-MASTER-SOW-16-the-donewhen-was-the-bug.md` (2026-08-07) sits at `status: BLOCKED`, its
`done_when` reading *"both sow-lint branches are ancestors of origin/main and org main is
pushed."* Its s4 unblock ritual instructs `cd /Users/rodbot/code/sovereignagents/sow-lint` and a
merge sequence, describing a specific deadlock: two gated-green branches (`ds-6/commit-check-fixtures`,
`ds-6/ruling-210-genre-visibility`) that the Master seat was mechanically unable to merge because
`git merge`/`git rebase` sit in the committed deny list and deny beats allow in Claude Code.

**That deadlock did not survive to see a second sunrise.** `GOV-MASTER-SOW-17` — the CHAIN'S OWN
VERY NEXT REV, same day — disposes it directly: `git merge-tree --write-tree origin/main 710adf5`
ran clean, no conflicts, and SOW-17 s3 says plainly, "MERGE IT." The chain's own later archaeology
(`gov-master-SOW-20-archaeology-recon.md` §5(1)) independently re-confirms this as **RESOLVED
within the chain's own arc**, citing `ds-6-SOW-06/07/08` as landing evidence. I re-checked that
citation myself rather than trust the recon's paraphrase — all four files are present on disk
(`ds-6-SOW-06-ghost-gate-wired-and-findings.md`, `ds-6-SOW-06-ghost-gate-wired-and-proven.md`,
`ds-6-SOW-07-genre-visibility-shipped.md`, `ds-6-SOW-08-board-honours-resolved-by.md`).

**So the fix here is not "swap `sovereignagents/sow-lint` for `zeroemployeeorg/zero-employee` in
the ritual."** The ritual is not live. Nobody will ever run it again — the branches it names are
merged, the deadlock it describes is gone, and the repo layout it addresses (`sovereignagents/org`,
`sovereignagents/sow-lint` as `sow_repo`/`work_repo`/`work_worktree`) predates BOTH the org rename
(`sovereignagents` → `zeroemployeeorg`) and the tool's rebrand (`sow-lint` → `zero-employee`).
Correcting the path inside a dead ritual would manufacture a false impression that the ritual is
still something a seat might execute. It is not, and hasn't been since 2026-08-07.

**Per RULING-004 s5 / RULING-319 s6's append-don't-revert discipline**, SOW-16's historical bytes
are left as filed — the ritual text stays exactly as it was, a true record of what the incident
looked like at the time, dead paths and all. What changes is the chain's own bookkeeping: SOW-16
is marked **SUPERSEDED** by this rev, its terminal state corrected from a thirteen-day-stale
`BLOCKED` to reflect that the block it names was resolved two revs later and confirmed landed by a
third. That correction belongs in the chain's newest filing, not by mutating SOW-16 itself.

## 2 — SOW-22: THE FORWARD-POINTING FINDING IS NOW A CLOSED ONE, AND IT NAMED THE WRONG REPO TOO

`GOV-MASTER-SOW-22-handover-before-restart-covers-gate-still-owed.md` §3(b) (2026-08-18) names a
live tool defect: `--commit-check-corpus` does not exempt `status: VOIDED` tombstones from its
collision scan, so a correctly-filed, correctly-backfilled tombstone permanently and falsely
collides with its own named successor. SOW-22 states: *"The real fix belongs in
`zeroemployeeorg/sow-lint`'s own source (the collision scan should skip `status: VOIDED`) and has
not been written by anyone yet."*

**Two things were true about that sentence when SOW-22 filed it, and neither is true now:**

**(a) The repo name was already wrong when written.** No repo named `zeroemployeeorg/sow-lint` has
ever existed in this org — the repo that existed under that lineage was `sovereignagents/sow-lint`
(the one `RULING-319` has since had archived) or, going forward, `zeroemployeeorg/zero-employee`.
SOW-22 conflated the org and the old tool name into a repo that was never real.

**(b) The finding itself is now fixed, and I did not take that on the ruling's word.** `RULING-251`
§1 — filed 2026-08-16, two days before SOW-22 — is the exact defect: *"the collision check counts
filenames rather than live claims... a VOIDED ruling holds BYTES, not a claim on the counter. The
collision check excludes `status: VOIDED`."* Tonight's `RULING-319` amendment A1.1 independently
re-verified RULING-251's four items against the live installed PyPI build and graded §1
**FIXED** — `_NOT_LIVE = {"VOIDED","SUPERSEDED"}` wired into the collision check. I re-verified
that claim myself, against source, not against either ruling's prose:

```
$ grep -n _NOT_LIVE /Users/rodbot/code/zeroemployeeorg/zero-employee/src/zero_employee/core.py
2388:    _NOT_LIVE = {"VOIDED", "SUPERSEDED"}
2394:            live = status not in _NOT_LIVE
```

Present on disk, inside `check_ruling_corpus`, in the correct current-name repo
(`zeroemployeeorg/zero-employee`), at HEAD `65c7b57` (2026-08-20). **This is the fix SOW-22 said had
not been written by anyone yet. It has been.**

The correction here is therefore not a path substitution either — SOW-22's finding moves from
forward-pointing ("has not been written by anyone yet... a real candidate for whoever next works
that package") to past-tense/resolved, citing `RULING-251` §1 as the defect and `RULING-319`
amendment A1.1 as the fix verification, independently re-confirmed against live source bytes in
this rev.

## 3 — WHAT THIS REV DOES NOT DO

I did not re-open RULING-251's other three items, RULING-320, or SOW-22's still-live threads (the
covers-gate operator eye-verdict, RULING-292's cosign) — none of those are the two dead-pointer
findings I was routed. I did not touch the other five live references `zeo-release-SOW-6` found
outside this chain — circle-of-control cuts both ways. I did not rewrite SOW-16's or SOW-22's
original prose bytes — both stay exactly as filed, append-don't-revert; this rev is the correction,
not an edit-in-place.

## CHANNEL AUDIT

All findings this session are filed in this SOW; nothing was decided in chat. No ruling-request
opened — both items closed on already-landed doctrine (`RULING-251`, `RULING-319`) plus this
chain's own prior revs (`SOW-17`, `SOW-20`), re-verified against live disk bytes rather than
trusted from any prior filing's prose.

— GOVERNANCE Master, 2026-08-20
