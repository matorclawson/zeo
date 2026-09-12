# Sparring independent delta review v1: relay-root test isolation, 4bacf1a..7aed8f44

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD
**Reviewer:** Sparring seat, generation-4, GitHub `profrod-sparring` (id 210677307, verified this session series).
**Commission:** Principal, 2026-09-09 — independent review of ONLY the new delta `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4..7aed8f4472f80abd663a68b1c5189a9acfb07701`; live exposing-condition run with the normal inherited `ZEO_RELAY_ROOT` (no env-unset wrapper); live-registry hygiene check. NO code edits, subagents or merges. Execution model: AGENT.
**Charter reviewed against:** SOW-13, SOW-14 (managed pre-push isolation repaired), PR body v2 — read whole before the code. The prior advance review (`4bacf1a`, this seat's v5/v6 chain) is NOT reopened; its range is unchanged and its verdict carries per its stated range.

## Ground reviewed

- Owned workspace `sparring-zeoruntime-repo2`, CLEAN, host-fast-forwarded HEAD exactly `7aed8f4472f80abd663a68b1c5189a9acfb07701`. Delta = exactly ONE commit ("Isolate managed relay state from inherited test environments"), TWO files, +62/−0: `tests/conftest.py` (+10), `tests/test_conftest_relay_root_guard.py` (+52, new). Matches SOW-14 and PR body v2 exactly. **Entire diff read; no production file touched — serving release staying at `4bacf1a` is consistent.**

## 1. Fix shape — VERIFIED at the bytes

- Root cause confirmed in source: `relay.py:54–71` — an installed `ZEO_RELAY_ROOT` takes priority over the corpus argument (production-intended, with strict private/owned/canonical checks). `tests/test_relay.py:147` (`test_relay_is_not_sow_inbox`) registers `stream-1` against a tmp corpus; under an inherited LIVE root that write lands in the managed registry — the exact paid pollution SOW-14 records (synthetic `stream-1.json`, since surgically removed with preserved evidence).
- The autouse `_no_inherited_relay_root` is minimal and idempotent: `monkeypatch.delenv("ZEO_RELAY_ROOT", raising=False)`, nothing else. Whole-surface grep: `relay.py:56` is the ONLY reader of the variable; the only tests needing a root (`test_managed_relay.py` ×3) `setenv` their OWN root after the baseline — explicit managed-root selection is preserved by construction and proven by test.

## 2. The nested controls are a real A/B falsification, not presence-grep

`test_hook_inherited_relay_root_is_isolated[False|True]`: nested `pytest` subprocess against a DISPOSABLE tmp external root holding a sentinel. Unguarded arm proves the failure is detectable (rc 1, "1 failed, 1 passed", `fixture-probe.json` pollution EXISTS in the external root); guarded arm (real `tests/conftest.py` copied in) proves isolation (rc 0, external root contains ONLY the unchanged sentinel). Sentinel bytes asserted unchanged in BOTH arms. This satisfies the falsification conditions SOW-14 named.

## 3. Live exposing-condition run (this seat, this session)

- `uv run pytest tests/test_conftest_relay_root_guard.py tests/test_managed_relay.py tests/test_relay.py -v` from the owned checkout, inherited `ZEO_RELAY_ROOT=/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay` intact, no wrapper: **15/15 PASSED in 1.02s** — both control arms, all four managed-root refusal cases (missing/relative/public/symlink), and the previously-polluting `test_relay_is_not_sow_inbox`, under the LIVE root.
- Relied upon, not re-run: full gate18 (Principal-reported: 1167 Python + 1 documented skip, Go vet/race, umask 022, disposable-inherited-root external-unchanged assertion).

## 4. Live registry hygiene — VERIFIED, with one instrument note

- SHA-256 digest of every registry file taken BEFORE and AFTER my run. File set unchanged: six console records (master/sparring g2–g4) + one message. **NO synthetic fixture record exists** (probe for `stream-1|fixture|probe|synthetic` → none).
- Instrument note for the next reader: two digests differed across my run window — `zeoruntime-master-g4.json` and `zeoruntime-sparring-g4.json`. Bytes read and diagnosed: these are the two LIVE consoles' own records with freshly advanced `last_heartbeat` (`runtime: zeo-console`, real worktrees/branches, registered 10:54Z) — daemon heartbeat concurrent with the test window, NOT a test write. A test write would create a NEW file with fixture identity via `relay.register`; none exists. A/A-diagnosed before believing the red — a bare digest-diff over this registry will always flicker on live-console heartbeats.

## Non-blocking observation (carried, not a defect)

- N1: the guarded control arm copies the ENTIRE real `tests/conftest.py` into the nested suite — correct today (it tests the real guard, not a replica) and passing, but its fidelity couples the control to every future autouse fixture added to conftest; a later repo-state-asserting fixture could fail the nested arm for unrelated reasons. Maintenance note only.

## Verdict

**NO BLOCKERS FOUND** in `4bacf1a..7aed8f44`. The 62-line delta repairs the managed pre-push isolation defect exactly as SOW-14 charters: test-baseline clearing only, production routing and push protections byte-untouched, controls that reproduce the failure before proving the fix, and a live registry verified clean of synthetic records under the real inherited-root condition.

**Readiness:** READY for the Master-originated proposal at head `7aed8f4472f80abd663a68b1c5189a9acfb07701`. **HELD on the actual PR number.** On receipt: `git fetch origin refs/pull/N/head` (source-only, no colon refspec), verify the PR head is exactly `7aed8f44…` — any other head is a new surface and gets its own review — then file a NEW committed approval body and submit the head-bound guarded review under this seat's own identity if independently satisfied. Prior carried residuals (O1 nonblocking, R2/R3, admin-credential CI-cutover boundary) unchanged by this range.
