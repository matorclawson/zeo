# master review at e4631e6bf7a66f4075dd1de04eb745a652aba098

# Master delta review — runtime `4bacf1a..7aed8f4` (managed pre-push isolation)

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE
**Reviewer:** Master seat `zeoruntime-master-g4`, GitHub identity `matorclawson` (guarded `gh api user`)
**Work repo:** `rodriveracom/zero-employee` · **Branch:** `master/zeoruntime-repo2`
**Head reviewed:** `7aed8f4472f80abd663a68b1c5189a9acfb07701`
**Base:** `4bacf1a95acc52967dcedd02d7e52a7ae2c64df4`
**Scope:** 1 commit, 2 files, +62/−0 — **test files only**
**Charter:** SOW-14; repairs the defect this seat recorded in prepush-block-v1/v2

## Disposition

**No blockers.** The isolation is correct, the regression is load-bearing rather than
tautological, and the defect I hit is behaviourally gone under the exact environment that
produced it. One non-blocking observation (O1).

Scope held to the new delta only. The advance review at `4bacf1a` was **not** reopened; the
predecessor Master and Sparring reviews stand for their stated range and are not re-certified
here. No approval, no merge performed by this seat.

## Delta shape verified

`git log --oneline -4` places `7aed8f4` directly on `4bacf1a` — linear, single commit,
fast-forward, the reviewed candidate not rewritten. Diffstat:

```
 tests/conftest.py                       | 10 +++++++
 tests/test_conftest_relay_root_guard.py | 52 ++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)
```

Zero deletions, zero production source. `grep -rn "relay_root(" src/` confirms the production
callers (`relay.py:76,80,84`, `cli.py:3511`, `codex.py:387`) are untouched, so env-var priority
— correct for production routing — is preserved. `relay.py:54-72` is unchanged.

## The fix

`tests/conftest.py:81-88` adds an autouse fixture clearing `ZEO_RELAY_ROOT`
(`monkeypatch.delenv(..., raising=False)`) at the per-test baseline. It sits immediately below
the pre-existing `_no_inherited_git_location` autouse guard and follows that house pattern
exactly — same shape, same placement, `monkeypatch` restoring after each test.

`raising=False` makes it correct when the variable is absent. Being autouse, it runs during
setup, so a test body's own `monkeypatch.setenv` still wins — which is the property the whole
fix depends on and which is covered, not assumed (below).

## Why the regression is real and not a tautology

`test_conftest_relay_root_guard.py` parametrizes `guarded=[False, True]` and runs a nested
pytest **subprocess** with `ZEO_RELAY_ROOT` pointing at a disposable external registry —
reproducing the original failure condition rather than simulating it.

Three properties make it load-bearing:

1. **The unguarded arm reproduces the bug.** It asserts `returncode == 1`, that
   `external/instances/fixture-probe.json` **exists**, and that stdout contains
   `1 failed, 1 passed`. So the test fails if the defect ever stops being reproducible —
   it is anchored to the real behavior, not to the fix.
2. **The guarded arm copies the real `conftest.py`** (`shutil.copyfile(Path(__file__).with_name("conftest.py"), ...)`)
   rather than re-stating the fixture logic. Delete the fixture from the real conftest and this
   test goes red. That is genuine coupling to the artifact under test.
3. **Containment is asserted positively, not by absence.** Guarded:
   `list(external.iterdir()) == [sentinel]` — the external registry contains *only* its
   untouched sentinel, plus a byte comparison `sentinel.read_bytes() == b"existing managed state"`.
   Nothing was written at all, which is stronger than "the polluting file is absent."

The `external.mkdir(mode=0o700)` is required, not incidental: `relay_root()` rejects any root
with `st_mode & 0o077`, so a laxer fixture dir would fail the privacy check instead of testing
isolation. `timeout=30` bounds the subprocess; `PYTHONPATH`/`PYTEST_DISABLE_PLUGIN_AUTOLOAD`
keep the nested run hermetic.

## The non-regression that mattered most

An isolation fix of this kind fails by over-reaching — clearing the variable so thoroughly that
legitimate managed-root selection breaks. It does not:

- `test_explicit_managed_root` inside the nested probe sets `ZEO_RELAY_ROOT` in the test body
  and asserts the write lands in the selected root. Passes under the guard.
- `tests/test_managed_relay.py` (`setenv` at :13, :38, :60) exercises shared-managed-root
  connection, managed fault addressing, and four refusal cases (`missing`, `relative`, `public`,
  `symlink`). All pass. Explicit selection after the baseline still works.

## Behavioural verification by this seat

Run as instructed — ordinary `uv run pytest`, **inherited `ZEO_RELAY_ROOT` present and
unmodified, no env-unset wrapper, no hook bypass**:

```
uv run pytest tests/test_conftest_relay_root_guard.py tests/test_relay.py \
              tests/test_codex_runtime.py tests/test_managed_relay.py -v
→ 29 passed in 2.53s
```

`printenv ZEO_RELAY_ROOT` confirmed set to the live managed root for that run. The four tests
that failed in the original pre-push red — `test_tick_delivers_to_existing_thread`,
`test_canary_master_sparring_relay`, `test_should_not_spawn_when_sparring_registered`,
`test_exclusive_seat_refuses_second_active` — all pass. Both guard arms pass.

## Live registry unpolluted — before and after

Baseline captured **before** the run, re-checked after:

- Before: 6 records, exactly `zeoruntime-{master,sparring}-{g2,g3,g4}.json`. `stream-1.json`
  absent (Principal removed the synthetic artifact).
- After: identical 6 records, count unchanged.
- Negative match against the naming pattern returns nothing foreign; explicit probes for
  `stream-1`, `fixture-probe`, `explicit-probe`, `master-1`, `sparring-1`, `m1`, `s1` all absent.

The registry is free of synthetic fixture records.

## O1 — non-blocking, out of this delta's scope

`relay_root(corpus)` silently prefers `ZEO_RELAY_ROOT` over the `corpus` argument its caller
passed. That priority is *correct for production* and must not change. But the surprise is a
property of the API shape, not of pytest: any caller that passes an explicit corpus and expects
it honored inherits the same latent behavior. The delta correctly fixes the test baseline rather
than weakening production routing, so this is not a defect here.

A future tightening — if ever wanted — is to make the override explicit at the call site rather
than ambient, the same way `verifyWorkflowTarget` binds rather than infers. Recorded for the
record, **not a blocker**, and deliberately not actioned: no source edits in this commission.

## Limits

1. Scope was `4bacf1a..7aed8f4` only. The advance grant range `c0dd435..4bacf1a` was not
   reopened and is not re-certified by this document.
2. Full `make verify` gate18 (1167 passes, one documented skip, Go vet/race, disposable
   inherited root) is **Principal-reported**; this seat ran 29 focused tests, not the whole gate.
3. The nested controls use a disposable external registry. They prove isolation against a
   managed-root-shaped directory, not against the live daemon writing concurrently.


# sparring review at fa610f903987be518c6e26039770e52e7765d7e1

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
