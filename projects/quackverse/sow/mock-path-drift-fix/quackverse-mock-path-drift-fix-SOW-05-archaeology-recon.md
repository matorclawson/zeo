---
sow: quackverse-mock-path-drift-fix
project: quackverse
rev: 4
n: 5
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 3
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: 7de3d28
last_head_work_repo: 9ad2441
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'done_when' quackverse-mock-path-drift-fix-SOW-01-ops-to-operations-rename-seed.md → hit at line 45; (quackverse repo) git merge-base --is-ancestor a7584f3b origin/main → exit 1 (NOT an ancestor); git log --oneline --all --grep='mock-path-drift' → 0c6070e1/832fbd6d carry the identical content under rebased SHAs; git log --oneline --all --grep='mock-path-drift Finding' → 60372846/e2987cfe/33dd99fc/7708689a, all citing this chain's own named findings by name"
    gate: "none — recon citation re-grep, not a project verify gate"
genre: sow
---

# RECON — quackverse-mock-path-drift-fix chain archaeology (RULING-241)

**Chain read: 4 files, birth order SOW-01 → SOW-02 → SOW-03 → SOW-04, read to EOF this
session** (`git log --diff-filter=A --format='%h %ad %s' --date=short` per file confirms
filename order matches birth order exactly — no reordering). Schema-era throughout
(`schema_rev: 17`). This stream is board-visible, `status: SHIPPED`, RESTING (`zeo --board`:
`quackverse-mock-path-d... 4 SHIPPED 2026-08-16`) — NOT dark, NOT closed by this recon. This
recon is read-only archaeology; it changes nothing and files no stub.

**Inbox / diary.** `zeo --inbox mock-path-drift-fix`: 4 documents, all readable, 0 open, 0
answered-by-ruling, 0 resolved, 0 by-supersession — no ruling was ever requested or landed for
this stream. `learnings/mock-path-drift-fix/` (fleet-wide root) does not exist on disk
(checked, absent).

## 3a. DoD as first stated, and what the last rev claims

- **First stated**, frontmatter `done_when` (SOW-01:45-48): `pytest quack-core/tests -q | grep
  -c "has no attribute '_ops'" | grep -qx "0"` — a **whole-repo** predicate, zero `_ops`
  AttributeErrors anywhere in `quack-core/tests`.
- **This is in latent tension with SOW-01's own scope statement in the same document.**
  `restaufwand` (SOW-01:72-82) names exactly three in-scope subsystems (google/drive,
  google/mail, pandoc) and explicitly excludes github: "The remaining ~125 non-`_ops` failures
  across other subsystems (**github**, core, http, llms, plugins, paths, contracts, config) are
  NOT this charter's scope either" (SOW-01:125-128). As literally written, the frontmatter
  `done_when` (whole-repo) could not be met while restricting work to the three named
  subsystems — github's 21 `_ops` sites would keep the whole-repo grep nonzero. SOW-01 never
  flags this tension itself.
- **Resolved, not by a ruling, but by the chain extending its own scope.** SOW-02 (n:2) treats
  its own `done_when` as scoped to the three named subsystems only (SOW-02:33-39,
  "in the three in-scope subsystems") and separately names github's 21 as a "candidate follow-on
  rev in this chain" (SOW-02:463-466) — not yet closing the seed's literal whole-repo predicate.
  SOW-04 (n:4, the last rev) picks github up as a fourth rev in the SAME chain and its
  `done_when` reverts to the seed's original whole-repo wording verbatim (SOW-04:30-33). SOW-04's
  closing claim: "Zero `_ops`-pattern AttributeErrors remain anywhere in `quack-core/tests`,
  repo-wide, directly measured. The charter's own `done_when`... is MET IN FULL for the first
  time this chain" (SOW-04:328-331). So the DoD-as-literally-stated in SOW-01 is met only as of
  SOW-04 — three revs later than the seed's own restaufwand scope would suggest, and via a scope
  expansion (github folded in) that the seed itself flagged as *not yet chartered*
  (SOW-01:65-70's subsystem list omits github; SOW-01:127 lists it only among the undiagnosed
  ~125), not via a ruling.
- **Cross-check against live `quackverse` today (not stale-trusted).** SOW-04's own closing
  ledger commit `a7584f3b` (SOW-04:159,180,205) does **not** resolve as an ancestor of
  `origin/main` today (`git merge-base --is-ancestor a7584f3b origin/main` → exit 1). The
  identical content landed under a rebased SHA: `0c6070e1` ("mock-path-drift-fix: fix stale
  _ops mock-patch paths in github/test_operations.py (21 tests)"), merged via `832fbd6d`
  ("Merge quackverse-mock-path-drift-fix/github: 21 stale _ops mock-patch-path failures fixed,
  chain closed") — both **are** ancestors of `origin/main`. Same for SOW-02's ledger commit
  `40c83c9c` (SOW-02:121,152,188,233,270): not an ancestor; its rebased-and-merged equivalent is
  `27daff04` / `59c53289`, both of which **are** ancestors (this rebase is exactly what SOW-03
  documents — see 3c). The DoD's "met in full" claim is corroborated by content on `main` today,
  but the literal SHAs the ledger cites are orphaned local objects, not what a fresh `git log`
  would find.

## 3b. Dropped ideas (raised then absent from a later rev)

Checked the candidates most likely to have been dropped; none were:

- **"Consider splitting by subsystem" contingency** (SOW-01:107-110, 166-169) — not silently
  dropped, explicitly declined in the very next rev: "the seed's own split-by-subsystem
  contingency did not prove necessary" (SOW-02:31-32, restated SOW-02:445-447).
- **Finding 1 (google/drive pydantic `ok`-field gap)** — raised SOW-02:50-58, still named
  verbatim as unfixed in SOW-04 (the last rev, SOW-04:120-121, 333-335): `grep -n "pydantic"
  *.md` hits in SOW-02 and SOW-04 only, none dropped in between (SOW-03 is a narrow merge
  record and does not carry it, which is expected — it is not a disposition document).
- **Finding 2 (pandoc `fs`-alias-vs-origin `mock.patch` bug)** — raised SOW-02:60-86, still
  named verbatim as unfixed in SOW-04 (SOW-04:121-122, 335-336): same grep pattern, present in
  SOW-02 and SOW-04, absent (expectedly) from SOW-03 only.
- **The github `__getattr__`-shim gap** (SOW-04's own new finding, SOW-04:63-71, 119-123) — no
  later rev exists in this chain to test carry-forward against; this recon is that later check
  (see 3e).
- **The `RULING-REQUESTED` escalation path SOW-01 names as legitimate** for ambiguous targets
  (SOW-01:99-101) — never exercised. Every ambiguity encountered (google/mail's duplicate
  `attachments.py`/`email.py` functions, SOW-02:161-176; pandoc's two package-level `_ops.<fn>`
  targets, SOW-02:196-212) was resolved in-line without escalation, and the chain says so
  explicitly each time (`grep -n "RULING-REQUESTED" *.md` → SOW-01:101 only, plus SOW-02's three
  "NOT escalated"/"did NOT... require RULING-REQUESTED" hits at SOW-02:80,168,408). Not a drop —
  a standing option that was never needed, and the chain names that fact rather than leaving it
  silent.

Nothing in this chain fits "raised in rev K, silently absent by rev K+1 with no stated
disposition."

## 3c. Claims asserted without a check

- **Every ledger `commit:` field in SOW-02 and SOW-04 that names a pre-merge working-branch SHA
  does not resolve on `origin/main` today**, for the same reason (and via the same doctrine
  failure mode, CLAUDE.md §15 §SHARED-MAIN) the sibling `fs-internals-fix` chain's own
  archaeology recon already found: a Master-level rebase-then-merge re-SHAs the commit without
  the SOW being updated to record the new hash. Concretely: SOW-02's four `commit:
  quackverse@40c83c9c` citations (SOW-02:121,152,188,233,270) — orphaned, content lives at
  `27daff04`/`59c53289` (documented separately by SOW-03, so this is not an *undocumented* gap,
  but the ledger fields themselves are not self-resolving). SOW-04's three `commit:
  quackverse@a7584f3b` citations (SOW-04:159,180,205) — orphaned, content lives at
  `0c6070e1`/`832fbd6d`, and **no SOW-05-equivalent in this chain ever recorded that rename** —
  this recon is the first place it is written down. The claims are not false (content-verified
  equivalent landed, confirmed above in 3a), but as literally written none of these seven
  `commit:` citations independently resolve without the extra archaeology done here.
- **No `check: "none — <reason>"` claims anywhere in this chain** (`grep -n 'check: "none'
  *.md` → zero hits) — every SHIPPED/FINDING claim in all four files carries a runnable gate and
  a result-bearing check (specific before/after counts, `comm -23`/`comm -13` diffs, spot-read
  test bodies). Nothing in this chain fits the "asserted-unverified" pattern the SOW schema
  exists to catch; noting the negative result here since it is the opposite of what most chains'
  archaeology finds.

## 3d. Open questions answered in prose

- Question (implicit, SOW-02): should the two named findings (pydantic `ok`-field gap, pandoc
  `fs`-alias bug) be escalated as `RULING-REQUESTED`? Answered in the same breath, not escalated:
  "NOT escalated as RULING-REQUESTED — named as a finding per restaufwand's own standing
  precedent... since the fix... is systemic enough to warrant its own scoped stream rather than a
  same-session scope-creep fix" (SOW-02:80-86, restated SOW-02:408-410).
- Question (implicit, SOW-02): is `attachments.py`'s dead-code status (duplicated functions vs.
  `email.py`, never called from `service.py`) a live architecture question needing a ruling?
  Answered in prose, not escalated: "a live architecture question for a different charter, named
  here for completeness but not blocking" (SOW-02:174-176).
- Question (implicit, SOW-04): does the 24-vs-21 FAILED-count discrepancy in github mean the
  seed's own 21-count was wrong? Answered in prose by tracing the gap directly rather than
  treating it as open: the extra 3 are `test_auth.py`'s unrelated `__getattr__`-shim bug, "not
  `_ops`-pattern... left untouched, named here as a FINDING" (SOW-04:63-71).

## 3e. Blocked / deferred items, and whether a ruling landed

All three items this chain explicitly named as **out of its own bug-shape scope and handed
forward** (SOW-04:119-132, 333-339) were picked up — **none via a ruling** (`zeo --inbox
mock-path-drift-fix` confirms 0 open, 0 answered-by-ruling throughout this chain's life), all
three organically by the same sibling stream, each commit message explicitly naming this
chain's finding by name:

- **Finding 1 (google/drive pydantic `ok`-field gap, SOW-02:50-58)** — fixed by
  `quackverse` commit `60372846`, "test-fix-integrations-http: fix google drive
  mock-path-drift Finding 1 at scale, the ok field rename across
  FileInfoResult/OperationResult/WriteResult (13 of 13 fixed)". Ancestor of `origin/main`
  (confirmed).
- **Finding 2 (pandoc `fs`-alias-vs-origin `mock.patch` bug, SOW-02:60-86)** — fixed across two
  commits by the same sibling stream: `e2987cfe` ("fix pandoc mock-path-drift Finding 2 at the
  shared autouse fs_stub fixture level... 17 of 17 fixed, all 133 pandoc tests green") and
  `33dd99fc` ("fix pandoc mock-path-drift Finding 2 at scale in md_to_docx and utils... 9 of 9
  fixed"). Both ancestors of `origin/main` (confirmed); live `origin/main` copy of
  `test_integrations/pandoc/conftest.py`'s `fs_stub` fixture still exists and its docstring/
  comments now explicitly reference the import-time-alias mechanics SOW-02's Finding 2
  diagnosed (`grep -n "fs_stub\|standalone"` on the live file → hits at the exact lines
  describing that mechanism).
- **The github `__getattr__`-shim gap (SOW-04's own new finding, SOW-04:63-71)** — fixed by
  commit `7708689a`, "test-fix-integrations-http: fix github test_auth.py stale lazy-loading and
  auto-registration assertions to match the module's real, current explicit-registration
  contract (3 of 3 fixed, **mock-path-drift-fix SOW-04's own named finding**)". Ancestor of
  `origin/main` (confirmed). The fixing commit's own message cites this chain by name.

No item this chain deferred was left permanently unaddressed, and no item was closed by a
ruling — all three were absorbed by `quackverse-test-fix-integrations-http`'s own scope,
matching the same organic-pickup pattern (successor stream, not a ruling) the sibling
`fs-internals-fix` chain's archaeology recon already documented for its own deferred item.

— mock-path-drift-fix-archaeology Claude, 2026-08-16
