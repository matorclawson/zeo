---
ruling: "264"
title: "quackverse-lint-mypy-backlog round 23 chartered on the union-attr cluster: SOW-52's fresh error-code clustering pass on the 238-error surface (operator's own choice of RULING-263 s8 candidate 2 over candidate 1) found 22 distinct mypy codes, read the seven largest (154/238 findings) in full and confirmed none is uniform by code label alone. Two candidates reached full charter depth: union-attr (11 test findings/2 files, this chain's own established assert X is not None idiom, zero new risk -- CHARTERED here) and dict-item (19 test findings/4 files, single root cause but a genuinely NEW fix idiom -- a type annotation on the dict literal's own declaration, not an assert at a read site -- HELD for its own round per this chain's own precedent of isolating a first-time idiom, same reasoning applied to round 22's guard-absent Group C). Three new production union-attr sites and two new production dict-item sites named and excluded, cross-checked against every prior ruling's own exclusion list to catch reappearance under a different mypy code (confirmed: the join_path pair and log_level mismatch reappear under arg-type, drive/service.py:903-904 is the union-attr twin of the already-excluded :905,909 index pair). All four gates independently re-verified live by Master, including a full independent reproduction of the 238-error, 22-code census against the raw mypy log (every count matched exactly) and direct source reads of the union-attr guard contexts."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-52-recon-round23-error-code-clustering-238-surface-two-candidates.md (section 9 recommendation: charter candidate A now, candidate B as its own round)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the round23 stream's SOW cites RULING-264"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-264 — round 23 chartered: union-attr cluster, 11 findings / 2 files; dict-item held for its own round

## 0 — gates re-verified live before chartering, not trusted from SOW-52's text alone

Per CLAUDE.md's TEXTUAL-vs-BEHAVIOURAL rule and this chain's own standing discipline,
Master independently re-ran `make typecheck` live on quackverse main before chartering,
separately from the recon stream's own citation:

`[BYTES-READ: fresh make typecheck run live on quackverse main, HEAD 750aa65a, git
status --short confirmed clean, git rev-parse HEAD and origin/main both resolved to
750aa65a exactly before measuring.]`

Result: **238 errors / 76 files** — byte-identical to RULING-263 and to SOW-52's own
citation. Master additionally extracted the `[code]` suffix from every error line and
independently reproduced the full 22-code census: `attr-defined 39, assignment 29,
arg-type 29, no-any-return 28, dict-item 21, union-attr 15, var-annotated 12, call-arg
12, misc 11, method-assign 9, return-value 6, override 6, abstract 6, index 3,
unused-ignore 2, operator 2, nonetype-type 2, type-arg 1, redundant-cast 1, no-redef 1,
list-item 1, import-not-found 1, call-overload 1` — every single count matched SOW-52's
own table exactly, independently reproduced, not merely re-read.

Master also directly read source for the union-attr candidate before accepting it:
`test_artifacts.py`'s guard-absent sites (`RunManifest.provenance`, both the
`test_manifest_with_provenance`-family test and the separate
`test_load_manifest_success_fixture` function, confirmed via direct read these are
distinct functions each needing their own assert, per SOW-52 §4), and
`test_integration.py`'s `GitHubIntegration.client` guard chain — confirmed directly in
`quack_core/integrations/github/service.py:239` that `self.client = GitHubClient(...)`
is set unconditionally immediately before `self._initialized = True` and a success
result, matching SOW-52's account of a guard-via-earlier-unconditional-call shape
exactly, not taken on the recon's word.

## 1 — the recon, and what it found

RULING-263 §8 named two round-23 candidates. The operator chose candidate 2 (a fresh
error-code clustering pass on the 238-error surface, from scratch, no prior round's
clustering assumed to hold) over candidate 1 (the four now-excluded production sites
needing an `isinstance`-narrowing design) — candidate 1 remains untouched, unreconned,
available for a future round.

Master spawned a `zeo-stream` recon (stream `quackverse-lint-mypy-backlog`, filed as
SOW-52) with instructions to census the entire 238-error surface programmatically, read
the largest codes in full (not assume uniformity from the mypy code label alone — the
same discipline SOW-50 applied to find the index-error cluster was three root causes,
not one), and reconn 1-3 candidate clusters to full charter depth.

**SOW-52's findings**:

- **238 errors, 22 distinct mypy codes**, extracted programmatically, sums cross-checked.
- **The seven largest codes (154/238, 65%) read in full, none uniform by code label**:
  `attr-defined` (39) split into 5 distinct shapes including a genuine test bug
  (`test_config.py`'s variable rebound across incompatible pydantic model types, not a
  narrowing gap) and 3 sites testing a module's own deliberate dynamic `__getattr__`
  behavior (not a narrowing gap at all). `assignment` (29) likewise split, including a
  production `llms/models.py` mismatch that looks like a genuine bug. `arg-type` (29)
  contains RULING-261's own already-named `join_path` production pair and RULING-263
  §5's own named `log_level` production debt, reappearing under a different mypy code
  than either ruling catalogued them under — reconciled, not double-counted.
  `no-any-return` (28) is mostly production (21/28) and the remaining 7 test sites are
  themselves production-adjacent (hand-written mocks deliberately broader than their
  declared return type) — wrong risk profile and wrong fix idiom, correctly not pursued.
- **Candidate A — `union-attr` (15 total, 11 in-scope test / 4 excluded production)**:
  root cause is two already-established shapes from this chain's own history —
  pydantic-model Optional fields (`test_artifacts.py`, guard-absent, same shape as round
  22's Group C) and `IntegrationResult.content`/instance-attribute Optional fields
  (`test_integration.py`, guard-present or guard-via-earlier-call, same shape as rounds
  20-22). `assert X is not None` applies cleanly and uniformly at all 11 sites, 8 unique
  insertions clear them. 4 production sites found and excluded: `drive/service.py:
  903,904` (the union-attr twin of the already-excluded `:905,909` index pair — same
  site, different code, not a new finding), `mail/service.py:175`, `pandoc/service.py:
  517` (both new instance-attribute production exclusions, same standing risk class).
- **Candidate B — `dict-item` (21 total, 19 in-scope test / 2 excluded production)**:
  single root cause (a dict literal's inferred-too-narrow value type flagging a later,
  genuinely different-typed key in the same literal), confirmed uniform at 100% read.
  **But the fix idiom is not this chain's 22-round `assert X is not None` pattern at
  all** — the problem is at the dict literal's own declaration (a write site), not an
  Optional read site, and needs a type annotation to widen the inferred type. SOW-52
  flags this explicitly as a genuinely new idiom, unprecedented in this chain, per the
  charter brief's own instruction not to assume the assert idiom transfers. SOW-52 also
  surfaces a risk nuance not previously seen: a type annotation changes nothing about
  runtime behavior (unlike an assert, which always narrows the code and can raise on
  failure in production), so the standing "production source, different risk class"
  exclusion reasoning this chain has applied to every assert-based exclusion
  (RULING-255/261/263) may not transfer cleanly to `dict-item`'s own 2 production sites.
  SOW-52 provisionally excludes them anyway (file-boundary default) but names the
  nuance for Master's own judgment rather than resolving it unilaterally.
- **Remaining 15 smaller codes read in full, correctly left scattered** — no hidden
  cluster found. Two small pre-clusters named for a possible future recon (a
  Protocol-variance `misc` sub-cluster, an `adapters/http/__init__.py` duplicate-
  signature issue) but not pursued to charter depth this round. `method-assign` (9) is
  named as the worst candidate found — no uniform fix idiom, explicitly not recommended
  for any round.

## 2 — the ruling: round 23 is chartered on candidate A; candidate B is held, not chartered

**`quackverse-lint-mypy-backlog` round 23 is chartered** on the 11-finding, 2-file
`union-attr` scope SOW-52 §4 established:

- `test_contracts/test_artifacts.py:188,344,345,368`
- `test_integrations/github/test_integration.py:80,86,87,256,273,278,279`

Fix idiom: `assert X is not None` — this chain's own 22-round precedent, zero change in
idiom or risk profile. Test-file-only, coverage-neutral by construction. **Explicitly
excluded from scope**: `google/drive/service.py:903,904`, `google/integrations/google/
mail/service.py:175`, `google/integrations/pandoc/service.py:517` (§1, production risk
class — the first is the union-attr twin of an already-excluded index-coded site, the
other two are new instance-attribute production exclusions on the same standing
grounds). Expected delta: 238 → ~227 (SOW-52 §9; no incidental free clearances
anticipated — SOW-52 specifically checked each in-scope site's surrounding statements
for a round-22-`len()`-style adjacent finding on the same variable and found none).

**`dict-item` (candidate B, 19 findings / 4 files) is NOT chartered by this ruling.**
Master accepts SOW-52's own preference: a genuinely new fix idiom earns its own round
the first time it ships, so its diff is legible and isolated for review, rather than
folded into a round using an entirely different, already-proven idiom — the same
reasoning this chain applied when round 22's Group C (the first guard-absent assert)
was named explicitly rather than silently folded into "same as everything else." This
is a sizing/legibility decision, not a rejection: `dict-item`'s root cause is confirmed
single-cause and 100%-read, and it is available to charter as its own round once a
continuing session re-verifies ground truth fresh and, per §3 below, resolves the risk
nuance SOW-52 named rather than carrying it forward unresolved a second time.

## 3 — the `dict-item` production-exclusion nuance — named, not resolved, not chartered around

SOW-52 §5 surfaces a genuine open question: does a type-annotation fix (which changes
zero runtime behavior, in test or production) carry the same "production source, don't
touch it" exclusion logic this chain has applied to every *assert*-based exclusion
(RULING-255/261/263, all reasoning from "an assert changes runtime behavior on
failure")? SOW-52 provisionally excludes `google/config.py:236,237` anyway, on the
file-boundary default, without resolving the nuance.

**Master does not resolve this here.** It is not a Master-scope call to make by
implication inside a different round's charter — if a future round charters
`dict-item`, that round's own recon or chartering ruling must address this nuance
explicitly (either affirm the exclusion on the existing grounds, extend it with a
type-annotation-specific rationale, or make the case that a type-annotation fix to a
production dict literal is safe to include). Named here so it is not silently dropped
between this ruling and whenever `dict-item` is next picked up.

## 4 — `coverage-90` — unchanged, still closed

Not touched by this ruling. Chain remains at `SOW-11` CLOSEOUT. No new charter.

## 5 — the two binding process lessons — carried forward again

1. Rebase-at-round-start: the round 23 stream verifies `HEAD == origin/main` exactly
   before starting, not just ancestor-of.
2. Coverage checked every round, not just at merge: the round 23 stream's gate table
   must show coverage at both start-of-round and post-fix.
3. **`git stash` is banned in this repo** (RULING-258, confirmed live collision earlier
   in this chain) — the round 23 stream must use a scratch worktree pinned to a known
   commit for any before/after comparison, never `git stash`.
4. `test_artifacts.py:368`'s assert must land in `test_load_manifest_success_fixture`,
   not shared with the separate `test_manifest_with_provenance`-family test covering
   lines 344/345 — confirmed as two distinct functions by Master's own direct read (§0),
   matching SOW-52's account. The stream must re-verify this itself before editing, not
   merely cite this ruling's or SOW-52's account of it.

## 6 — sibling-seat isolation, held throughout

Four concurrent `zeo-master` processes confirmed live via `ps aux`, consistent with
every ruling in this chain this session. `git status --short` checked clean (beyond
sibling-seat `STATE.md`/`stream-index.md`, filenames only, never touched) in both
`quackverse` and `org` repos before any mutating action.

## 7 — what this ruling does not do

- Does not execute round 23 — chartering is the grant of scope; a `zeo-stream` spawn is
  the next act, immediately following this ruling's filing.
- Does not charter `dict-item` (candidate B) — held for its own future round, per §2/§3.
- Does not charter RULING-263 §8 candidate 1 (the four excluded production sites) — the
  operator's own choice this round was candidate 2; candidate 1 remains unreconned.
- Does not resolve the `dict-item` production-exclusion risk nuance (§3) — explicitly
  deferred to whichever session next charters that cluster.
- Does not pursue the `test_http/test_auth.py` `arg-type` sub-cluster, the `misc`
  Protocol-variance sub-cluster, `no-any-return`, `method-assign`, or the
  `test_config.py` variable-rebinding bug — all named by SOW-52 §9 but none reconned to
  charter depth or recommended this round.
- Does not set a new numeric target beyond RULING-234's own "typecheck runs clean" (0
  errors) — already established.
- Does not charter `coverage-90` past 90%.
- Does not authorize anything RULING-234 through RULING-263 did not already authorize
  for the broader typecheck-clean charter — this narrows scope within it.

## 8 — reception, and the next act

1. Spawn `quackverse-lint-mypy-backlog` round 23 as a `zeo-stream`, scoped to this
   ruling's §2 site list, excluding the three named production sites, with particular
   care on `test_artifacts.py:368`'s separate-function assert (§5.4).
2. Round 23 gates on its own branch, merges `--no-ff` from the main-holding tree, gates
   again on main, pushes — per the standing merge ritual. A red at either gate reverts.
3. A follow-up ruling records the merge and re-measures all four gates fresh, same
   discipline every ruling in this chain has held itself to.
4. A future round may charter `dict-item` (candidate B) once its own recon or
   chartering ruling addresses the §3 production-exclusion nuance explicitly.

- MASTER (quackverse), 2026-08-16
