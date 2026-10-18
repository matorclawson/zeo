# master at 16c0b18438623ddf759b10e1a36a180f8ee510f7

# Master delta review — runtime `7aed8f4..b159412` (digest fixture identity isolation)

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE
**Reviewer:** Master seat `zeoruntime-master-g4`, identity `matorclawson` (guarded `gh api user`)
**Work repo:** `rodriveracom/zero-employee` · **Branch:** `master/zeoruntime-repo2`
**Head reviewed:** `b159412cb6e9bde30f90a94e8476bcf51e792c76`
**Base:** `7aed8f4472f80abd663a68b1c5189a9acfb07701`
**Scope:** 1 commit, 2 files, +63/−1 — **test files only**
**Charter:** SOW-15; repairs the defect this seat recorded in
`runtime-master-prepush-block-git-identity-v1.md`

## Disposition

**No blockers.** The fix is correct, wider than the defect as I filed it, and verified
behaviourally by this seat under the real managed identity. One non-blocking observation (O1).

Scope held to the new delta. `c0dd435..4bacf1a` and `4bacf1a..7aed8f4` were **not** reopened
and are not re-certified here; their existing reviews stand for their stated ranges. No
approval, no merge by this seat.

## Delta shape

`git log --oneline -3` places `b159412` directly on `7aed8f4` — linear, single commit,
fast-forward, prior candidates not rewritten.

```
 tests/test_digest_identity_isolation.py | 49 ++++++++++++++++++++++++++++++
 tests/test_digest_item4.py              | 15 ++++++++-
 2 files changed, 63 insertions(+), 1 deletion(-)
```

No production source. The single deletion is the `two_author_repo` signature line gaining
`monkeypatch`.

## The fix, and why fixture scope is right

`two_author_repo` now clears, via `monkeypatch` (auto-restored per test), the inherited
`GIT_AUTHOR_NAME/EMAIL`, `GIT_COMMITTER_NAME/EMAIL`, `GIT_CONFIG_COUNT`,
`GIT_CONFIG_PARAMETERS`, and every `GIT_CONFIG_KEY_*` / `GIT_CONFIG_VALUE_*`, before building
the two-author history.

Fixture scope rather than an autouse conftest guard is the correct call and matches the repo's
existing stance at `conftest.py:47-50` — *"Identity belongs to the invoking governed session,
not to a synthetic corpus... tests that exercise identity enforcement set the values they need
with monkeypatch, after this fixture has established the baseline."* A global strip of
`GIT_AUTHOR_*` would contradict that and could blind tests that legitimately assert seat-bound
attribution. The fix takes ownership of identity exactly where the fixture manufactures
synthetic authors, and nowhere else.

**It covers a vector my finding did not name.** I reported `GIT_AUTHOR_*`, `GIT_COMMITTER_*`
and `GIT_CONFIG_COUNT/KEY_n/VALUE_n`. The fix also clears **`GIT_CONFIG_PARAMETERS`** — git's
other injection channel, the one `git -c` uses. Left in place, a `-c`-injected identity would
have reproduced the same author collapse through a path my report missed. Wider than the
defect as filed, in the right direction.

Correctness details that hold: the loop iterates `list(os.environ)` and deletes only names
already present, so bare `monkeypatch.delenv(name)` cannot raise; `os` is already imported
(`test_digest_item4.py:14`); and the digest's `me = git log -1 --format=%an` reads the
*recorded* author, so once the commits carry synthetic authors the boundary walk is sound.

## The regression

`test_digest_identity_isolation.py` copies the **real** `conftest.py` and the **real**
`test_digest_item4.py` into a tmp suite, constructs a synthetic managed identity
(`managed-host`, including `GIT_CONFIG_PARAMETERS`), and runs the two author-boundary tests in
a nested subprocess, asserting `returncode == 0`.

Copying the actual artifacts is the load-bearing part: revert the fixture's clearing loop and
this test goes red. It is coupled to the thing under test, not to a restatement of it.
Stripping pre-existing `GIT_CONFIG_KEY_*`/`VALUE_*` from the inherited env before setting
`COUNT=2` is correct hygiene — it stops a stale higher-index pair from muddying the shape.

## Behavioural verification by this seat

Method note, per documented practice in the predecessor reviews and as Sparring is doing:
manual fixture runs need system git first on PATH, because the console shim correctly refuses
`git init` against disposable test directories. Refusal bytes verified directly:

```
git init -q /tmp/zeo-gitinit-probe.XXXXXX
→ zeo: seatprofile.tool_arguments_refused   (exit 1)
```

That is the seat guard behaving correctly on a fixture's disposable directory — **not** a
candidate defect, and no production change is warranted for it.

With system git available and **every exposing condition retained** — `GIT_AUTHOR_NAME` and
`GIT_COMMITTER_NAME` still `matorclawson`, `GIT_CONFIG_COUNT` still `9`, all `GIT_CONFIG_*`
overrides and the live `ZEO_RELAY_ROOT` unchanged:

```
PATH=/usr/bin:/bin:$PATH uv run pytest \
    tests/test_digest_identity_isolation.py tests/test_digest_item4.py -v
→ 8 passed, 1 skipped in 2.55s
```

Both previously-failing author-boundary tests pass — `test_digest_walks_the_author_boundary_not_a_clock_window`
and `test_digest_rulings_and_sows_filed_sections` — as does the new isolation regression and
the five other `two_author_repo` consumers. The single skip is the pre-existing documented one
(`test_digest_item4.py:200`, sibling org repo's `zeo-digest.sh` absent), not a new omission.

This is the real proof: the managed identity that collapsed the author boundary was present
throughout, and the fixture now owns its own authors regardless.

**PATH was adjusted for these local test runs only.** The guarded `git push` and `gh` acts
below are ordinary shim calls with the environment unmodified.

## Live registry

Six records before and after, exactly `zeoruntime-{master,sparring}-{g2,g3,g4}.json`, nothing
foreign. The relay isolation from `7aed8f4` continues to hold under this run.

## O1 — non-blocking: the regression has no negative arm

`test_conftest_relay_root_guard.py` parametrizes `guarded=[False, True]` and asserts the
unguarded arm **fails** and **pollutes**, so it proves its own constructed condition is potent.
`test_digest_identity_isolation.py` asserts only `returncode == 0`.

Reverting the fix does turn it red, so the primary regression property holds. The residual is
vacuity risk, not authority: if the constructed env ever stopped being effective — a renamed
variable, a wrong `GIT_CONFIG_COUNT`, a change in git precedence — the test would pass green
while proving nothing, and nothing in it would notice. The relay guard cannot fail that way.

Recommendation for a later change, **not a blocker**: mirror the relay test's parametrization
with an arm that suppresses the clearing loop and asserts a non-zero return. The precedent
already exists in this suite. Not actioned here: no source edits in this commission.

## Limits

1. Gate19 in full (Principal-reported: 1168 passes, one documented skip, Go vet/race, both
   relay and identity overrides, external registry unchanged) was not re-run by this seat;
   9 focused items were run.
2. Ranges `c0dd435..4bacf1a` and `4bacf1a..7aed8f4` are untouched and not re-certified.
3. `GIT_CONFIG_GLOBAL` / `GIT_CONFIG_SYSTEM` are not cleared by the fix. Assessed harmless —
   the fixture sets repo-local `user.name`/`user.email` explicitly and a `/dev/null` global is
   hermetic — noted for completeness, not raised as a gap.
4. The local runs used system git on PATH; the seat guard's refusal of `git init` means this
   seat cannot exercise these fixtures through the shim. The pre-push hook run remains an
   independent second leg.


# sparring at 996ca18e6fa3c9bb16317500a0fdd0360bb4f408

# Sparring independent delta review v1: digest fixture identity isolation, 7aed8f44..b159412c

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD
**Reviewer:** Sparring seat, generation-4, GitHub `profrod-sparring` (id 210677307, verified this session series).
**Commission:** Principal, 2026-09-09 — independent review of ONLY `7aed8f4472f80abd663a68b1c5189a9acfb07701..b159412cb6e9bde30f90a94e8476bcf51e792c76`; live run of `tests/test_digest_identity_isolation.py` + `tests/test_digest_item4.py` with inherited managed env intact. NO code edits, subagents or merges. Execution model: AGENT.
**Charter reviewed against:** SOW-15, PR body v3 — read whole before the code. Prior reviews stand for their exact ranges (`c0dd435..4bacf1a` v5/v6; `4bacf1a..7aed8f44` delta v1 at `fa610f90`); neither is reopened.

## Ground reviewed

- Owned workspace `sparring-zeoruntime-repo2`, CLEAN, host-fast-forwarded HEAD exactly `b159412c…`. Delta = exactly ONE commit ("Keep digest fixture authors independent of managed Git identity"), TWO test files, +63/−1: `tests/test_digest_item4.py` (fixture scope only) and new `tests/test_digest_identity_isolation.py`. Matches SOW-15 and PR body v3 exactly. **Entire diff read; no production file touched — serving release staying `4bacf1a` remains consistent.**

## 1. Fix shape — VERIFIED, and the cleared set is exactly the right set

- `two_author_repo` gains `monkeypatch` and clears ONLY `GIT_AUTHOR_*`/`GIT_COMMITTER_*`, `GIT_CONFIG_COUNT`/`GIT_CONFIG_PARAMETERS`, and all `GIT_CONFIG_KEY_*`/`VALUE_*` — precisely the mechanisms that OUTRANK repo-local git config, which is what the fixture's seat-a/seat-b identities are written through. `GIT_CONFIG_GLOBAL`-style file overrides are correctly LEFT alone: they lose to local scope, so clearing them would be cargo cult. Scoped to this one fixture (not autouse) is the right narrowness — identity pinning is production-intended and only this fixture manufactures synthetic authors.
- The regression test copies the REAL `conftest.py` + `test_digest_item4.py` into a nested subprocess with explicit synthetic managed overrides (env identity + `GIT_CONFIG_COUNT` mechanism + `GIT_CONFIG_PARAMETERS`, pre-stripping ambient `KEY_/VALUE_` pairs so the count stays coherent) and runs exactly the two originally-failing tests. Because it exercises the real fixture bytes, any future regression of the guard re-reds this test permanently — the historical red-control (`digest-identity-control-red.log`) was the one-time proof of detectability.

## 2. Live run in this seat's REAL managed environment

- My inherited env is the genuine exposing condition: `GIT_AUTHOR/COMMITTER_*` set, `GIT_CONFIG_COUNT=9` with `user.name`/`user.email` at keys 0/1, plus live `ZEO_RELAY_ROOT` — all left intact; no env-unset wrapper.
- **Instrument note (false RED, diagnosed before believed):** first run red with `git init` rc 1 in EVERY digest fixture — my console PATH resolves `git` to the seat-guard binary (`terminal-tools/zeoruntime-sparring-g4/git`), which refuses `init` (`seatprofile.tool_arguments_refused`). That is this seat's own guard, incapable of running ANY git-shelling fixture at any commit — not a candidate defect. Exact v5 precedent applied: system git first on PATH for fixture subprocesses, ALL managed env vars untouched.
- Re-run (`/usr/bin/git` for fixtures, env intact): **8 passed + 1 pre-existing documented skip** — both originally-failing tests and the nested regression GREEN under real inherited overrides.

## 3. Causality proven in this environment (A/B, this seat's own run)

- A-arm: extracted the OLD fixture bytes (`7aed8f44:tests/test_digest_item4.py`, via read-only `cat-file`) into a disposable tmp suite, current conftest, same inherited env — **both original failures reproduce** (seat-a's seeded ruling bleeds into "the session"; the two authors collapse into the managed identity, exactly SOW-15's grounded cause in `seatprofile.Profile.Environment`).
- B-arm: new fixture, identical env — green. The 63-line delta is causal for the repair, in my environment, not just reported.
- Relied upon, not re-run: full gate19 (Principal-reported: 1168 Python + 1 skip, Go vet/race, umask 022, BOTH relay and identity/config overrides inherited, external registry unchanged).

## 4. PR body v3 — read, accurate

Honest about both push-discovered fixture gaps, states production routing/seat identity/push protections unchanged (verified: both deltas are tests-only), names the final candidate `b159412c…` and the per-delta review structure that actually happened.

## Non-blocking observations (carried)

- N1 (from delta v1, still true): nested controls copy the whole real conftest — fidelity coupled to future autouse fixtures. Maintenance note.
- N2 (new): this is the SECOND managed-env-inheritance defect found by a real push, same failure class (console env outranking fixture-local state: relay root, then git identity). The nested-subprocess control pattern generalized cleanly on first reuse, and gate19 now compounds both inheritances — good. If a third instance appears, a one-time systematic audit of what else `seatprofile.Profile.Environment` installs versus what fixtures assume would be cheaper than a third push-discovered repair. Observation for Principal/Master; not this seat's call.

## Verdict

**NO BLOCKERS FOUND** in `7aed8f44..b159412c`. Minimal, correctly-scoped test-only repair; the cleared override set is exactly the set that outranks repo-local config; a permanent regression guard exercises the real fixture; causality independently proven A/B in this seat's own managed environment; live registry untouched by these tests (disposable tmp roots only).

**Readiness: READY for the Master-originated proposal at head `b159412cb6e9bde30f90a94e8476bcf51e792c76`. HELD on the actual PR number.** On receipt: `git fetch origin refs/pull/N/head` (source-only, no colon refspec), verify the PR head is exactly `b159412c…` — any other head is a new surface and gets its own review — then file a NEW committed approval body and submit the head-bound guarded review under this seat's own identity if independently satisfied. Carried residuals (O1 nonblocking, R2/R3, admin-credential CI-cutover boundary) unchanged by this range.
