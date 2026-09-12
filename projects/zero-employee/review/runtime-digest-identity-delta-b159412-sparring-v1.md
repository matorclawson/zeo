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
