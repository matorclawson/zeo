---
ruling: "248"
title: "SESSION HANDOVER, second session of RULING-234's charter. The 90 percent coverage gate is CLOSED and now a live, binding trunk invariant that survived its own first merge-time stress test. Typecheck fell from 532 to 391 across eight clean merges this session, zero regressions on any. quackverse-coverage-90's round 7 is fully merged and closed -- that chain's own charter (90 percent coverage) is MET, no further round chartered unless a future session wants to push past the floor. quackverse-lint-mypy-backlog paused cleanly at a context limit with a byte-identical-to-main branch, no unmerged work, ready for a fresh round. A successor Master's first act is to read this ruling in full, then re-measure all four gates fresh (never trust the numbers below), then decide whether to spawn a fresh lint-mypy-backlog round toward zero mypy errors, and separately decide coverage-90's own future (push past 90 percent, or consider that chain's charter complete)."
authority: master
scope: project:quackverse
status: AMENDED
supersedes:
requested_by: "operator-briefed session continuation -- the operator asked this seat to start and spawn per RULING-244's own handover, this ruling closes that session's work cleanly"
created: 2026-08-16
updated: 2026-08-16
landing_commit: c6d70dc
resolved_by: "ruling: 249"
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the successor Master's first ruling or spawn cites RULING-248"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-248 — read this first, then act

## 0 — the one-paragraph summary, for a successor with zero context

This session resumed `RULING-244`'s handover: two gates remained on `quackverse`
(coverage at 82.72%, typecheck at 532 errors). Both streams were spawned fresh, ran
many rounds each, and this session closes with **the coverage gate CLOSED** (90.06%,
now live and binding on trunk, survived a real merge-time regression and recovered) and
**typecheck substantially advanced but not closed** (532 → 391, 141 errors cleared
across eight merges). Nine production bugs were found and fixed this session
(RULING-245 through RULING-247, plus RULING-243's own previously-dropped fix finally
landed), one real process gap was discovered and corrected (a ruling that was filed and
cited but whose authorized code change was never actually implemented), and one
discipline incident was handled directly (a stream repeatedly violated the `git stash`
block; corrected, no data lost, verified independently).

## 1 — GROUND TRUTH, verified live THIS SESSION, on `main` @ `1010e9ee`

`[BYTES-READ: fresh `make lint`, `make test-fast`, `make typecheck`, `make test` runs,
this session, on the current `main` tip, re-verified after every single merge (not just
once at the end).]`

| gate | status | number |
|---|---|---|
| `make lint` | **GREEN** | 0 errors |
| `make test-fast` | **GREEN** | 1968 passed / 4 skipped / 0 failed |
| `make test` (coverage) | **GREEN** | **90.06%** — floor MET, live trunk gate |
| `make typecheck` | RED | 391 errors in 97 files |

**Do not trust this number by the time you read it** — re-measure fresh, every session,
every round, same discipline as RULING-244 itself demanded and this session followed
throughout.

## 2 — what landed on `main` this session (for citation, not re-derivation)

Eight merges, in order, each independently gate-verified live by Master both on the
branch before merging AND on `main` after merging (byte-identical both times, every
time):

1. `9ad24417` — lint-mypy round17 (initial): two new bugs pinned (RULING-245's own
   future authorization), two mechanical clusters, 532→507.
2. `cc521383` — lint-mypy round17 (RULING-245 fixes): drive operations
   module-vs-instance bug, mail attachment join_path/split_path bugs, 507→496.
3. `998b082e` — lint-mypy round17 (continuation): eleventh bug pinned (mime-type,
   RULING-247's own future authorization), two more clusters, 496→445.
4. `160abd41` — lint-mypy round17 (RULING-247 fix): mime-type bug fixed, 445→444.
5. `68804e70` — lint-mypy round17 (llms clients cluster): SDK kwargs dict typing,
   444→414. Correctly identified and stood down from RULING-246's cross-stream
   territory rather than risk a collision.
6. `cabe4a76` — **coverage-90 round7**: 82.72%→90.04%, floor reached. RULING-243's
   long-dropped fix and RULING-246's new fix both shipped in the same commit.
7. `fddba12e` — lint-mypy round17 (github service.py, coverage-repaired): null guards
   plus the coverage-repair fix after an initial merge attempt was HELD BACK for
   dropping coverage to 89.97% — the floor's first real stress test, held after repair.
8. `1010e9ee` — lint-mypy round17 (test_utils.py cluster): 401→391, coverage-neutral by
   construction, correctly deferred a riskier cluster (`github/utils/api.py`) rather
   than force it.

Nine production bugs found and fixed this session, all in `integrations/`, continuing
the exact disease shape RULING-236 established (a `core/fs`/`core/paths`
`Result`-wrapping return value handled as if it were the raw unwrapped value):
RULING-245 (drive operations module-vs-instance, ninth and tenth generation; mail
attachment join_path/split_path unwrap misses), RULING-246 (mail `download_email`'s
own separate join_path miss; **also named that RULING-243's own already-authorized fix
for `drive/service.py:416` had never actually been implemented, despite that ruling
being filed and cited elsewhere — closed this session by implementing it, citing
RULING-243 as the authority**), RULING-247 (upload.py's `get_mime_type`-truthy-`or`-
fallback bug, eleventh instance, real external Google Drive API blast radius).

**Read the individual ruling if you need the specific bytes-read evidence for any one
of these.**

## 3 — the two streams' current state, in full

### `quackverse-coverage-90` — round 7 MERGED AND CLOSED. Chain's own charter MET.

Round 7 (spawned fresh this session per RULING-244's own instruction) reached
90.04%, held it through a rebase (denominator drift, closed with 11 targeted new
tests), fixed two production bugs under ruling, and merged cleanly. **The chain's own
charter — 90% coverage — is MET.** No further round is chartered by this ruling. A
future session may choose to push further (there is real remaining low-coverage
surface named in SOW-10/SOW-11's own carry-forward: `pandoc/operations/md_to_docx.py`,
`modules/protocols.py`, the `tools/` package cluster) but that is a NEW charter
decision, not a continuation of an unmet one.

**One discipline note, handled and closed**: this round's own stream ran `git stash`
four times total across the session (once caught and corrected mid-round, three more
times after that correction, all disclosed honestly, all recovered with zero data
loss, verified independently by Master via reflog/diff against final commits and a
check of all 8 other worktrees sharing the same `.git` dir for contamination — none
found). Master delivered a direct, specific correction. The stream's own
acknowledgment was clean and undefended. Not reopened; noted here only so a successor
does not need to re-discover this history if the same seat or pattern resurfaces.

**One filing-durability gap, caught and closed this session**: `SOW-11` (the round's
own landing record) was written and even cited in Master's own merge decision, but was
never actually `git commit`-ed to the `sows` repo — found and fixed by Master during
session close-out (commit `7ba14d4`). **Lesson for a successor**: do not assume a SOW
you have READ in a worktree is a SOW that has been COMMITTED — check `git log` for the
specific file, not just that it exists on disk, before relying on it as a durable
citation target.

### `quackverse-lint-mypy-backlog` — round 17, clean pause at context limit. HEALTHY, resume-ready.

Eight consecutive sub-rounds this session (all under the same `round17-strict` branch,
rebasing onto `origin/main` at the start of every single one, per the standing
RULING-243 lesson), 532→391 mypy errors, zero regressions on any merge. The final
sub-round recognized its own context budget was too limited to safely complete a new
fix (the deferred `github/utils/api.py` cluster needs real design work plus its own
coverage) and paused cleanly rather than risk a half-finished landing — branch is
byte-identical to `main`, nothing unmerged, nothing lost.

**Resume**: provision a fresh worktree off current `origin/main` (verify it contains
`1010e9ee` at minimum — will already be stale), fresh mypy recon on the current true
count, or pick up the named `github/utils/api.py` cluster (SOW-42 s2 / SOW-43) if a
round has budget for both the fix and its own coverage together.

## 4 — the two binding process lessons from this session

1. **Unchanged from RULING-244**: a long-running branch must rebase onto
   `origin/main` at the START of every round. Followed without exception this
   session — every one of the eight sub-rounds re-verified `git merge-base` live
   before touching anything, several catching real (not stale-cache) divergence.

2. **NEW this session: coverage must be checked alongside every other gate, every
   round, not just at merge time.** A fix that adds new code paths — even a fully
   justified, fully verified defensive guard — can drop trunk below the 90% floor the
   moment that floor becomes live and binding. This was caught once (the
   `github/service.py` null-guard merge, held back and repaired before landing) and
   the lesson was internalized by the stream itself for every subsequent round without
   further prompting. **This is now a standing instruction for both chains, same as
   the rebase lesson**: `make test`'s own coverage number is checked before AND after
   any round's work, not assumed stable because a change "looks coverage-neutral."

## 5 — infrastructure and process items, not resolved this session

- **RULING-232 mint collision**: still flagged, still not resolved (unchanged from
  RULING-244 s5) — a genuine same-scope `ruling: "232"` collision between two files,
  needs a human/future-Master look to decide which needs a tombstone/renumber.
- **The duplicate `LLMIntegration` class** in `quack_core.integrations.llms.service`
  (named by SOW-35, carried forward every round since, never escalated) — a real
  structural question, not a typing fix, still awaiting a dedicated look.
- **`github/utils/api.py`'s 8-finding cluster** — deferred deliberately (SOW-42 s2),
  needs a shared-guard design decision plus its own new coverage in the same pass.
- **The shared `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int`
  mismatch** — seen in two files this session, left alone both times, a wider
  signature change affecting every integration subclass.

## 6 — what this ruling does not do

- Does not spawn either stream's next round — that is the successor Master's own act.
- Does not resolve the RULING-232 mint collision, the duplicate `LLMIntegration`
  class question, or `github/utils/api.py`'s deferred cluster.
- Does not set a new numeric target for typecheck beyond RULING-234's own "typecheck
  runs clean" (0 errors) — already established, not restated as new.
- Does not charter coverage-90 past 90% — that chain's own charter is met; going
  further is a new ask for a successor to make explicitly, not inherited.
- Does not authorize anything RULING-234 through RULING-247 did not already
  authorize — this is a summary and resume-point, not a new grant of scope.

## 7 — reception, and the successor's first three acts

A successor Master picking this up should, in order:
1. Read this ruling in full (done, if you're reading this).
2. Re-measure all four gates fresh, live, on current `origin/main` — do not trust s1
   above, it is already stale the moment anything else lands.
3. Decide: spawn a fresh `lint-mypy-backlog` round toward zero mypy errors (the chain
   is healthy, resume-ready, no blockers), and separately decide whether `coverage-90`
   gets a new charter to push past 90% or is considered complete for this session's
   purposes.

- MASTER (quackverse), 2026-08-16

## AMENDMENT 2026-08-16 — s7's three acts answered by RULING-249

A successor session performed all three of this ruling's s7 acts and filed the
disposition as `RULING-249-successor-session-fresh-gates-confirmed-lint-mypy-round18-
spawned-coverage-90-closed-for-now.md`: all four gates re-measured live and confirmed
byte-identical to s1 above; `coverage-90` left CLOSED, no new charter; `lint-mypy-backlog`
round 18 spawned. This amendment is the receipt back to that ruling's `requested_by`
(RULING-004/§ruling-authoring-SKILL: an amendment sharpens, it does not change the
decision — the decision here was already "the successor decides," and RULING-249 records
that the decision was made). No other field on this ruling changed.
