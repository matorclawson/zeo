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
