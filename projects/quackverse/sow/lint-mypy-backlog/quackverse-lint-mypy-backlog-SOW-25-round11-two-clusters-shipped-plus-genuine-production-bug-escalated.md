---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 21
n: 25
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 24
status: RULING-REQUESTED
resolved_by: "ruling: 236"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "round10's own SOW-24 s4 resume pointer (llms/service/integration.py:53
  named as a possible genuine bug deserving a focused look) + this round's spawn
  brief's own explicit instruction to escalate rather than fix silently if that
  investigation turned up a real production defect"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round11-strict
branch: quackverse-lint-mypy-backlog/round11-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: d341314c
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round11-strict && \
  make typecheck 2>&1 | tail -3 | grep -qx "Found 643 errors in 121 files (checked 413 source files)" && \
  make lint 2>&1 | grep -q "All checks passed!" && \
  make test-fast 2>&1 | grep -q "1209 passed, 4 skipped" && \
  echo "DONE_WHEN: PASS (735 -> 643 across two clusters, lint and test-fast unregressed)"
  # NOT YET MET: the stream's own eventual target (0 errors) is unchanged. This
  # round's own additional question -- the integration.py:53 bug -- is EXPLICITLY
  # NOT closed by this done_when; see status: RULING-REQUESTED above and s2 below.
restaufwand: |
  643 mypy strict errors remain (down from 735 at round start), across 121 files.
  Fresh cluster breakdown, live-measured at HEAD d341314c:
    arg-type 82, assignment 79, operator 77, union-attr 69, index 66,
    attr-defined 64, no-any-return 41, var-annotated 25, method-assign 24,
    call-arg 22, dict-item 21, return-value 19, import-untyped 14, misc 11,
    override 6, abstract 6 (plus a short tail below 6 not enumerated here --
    re-run --statistics fresh at pickup).
  By directory (top hitters, live-measured): quack-core/tests/test_integrations/
  llms/mocks (51), quack-core/tests/test_integrations/pandoc (46),
  quack-core/src/quack_core/integrations/pandoc/operations (43), examples/ (43),
  quack-core/tests/test_integrations/google/drive/operations (41),
  quack-core/tests/test_integrations/google/drive/mocks (39),
  quack-core/tests/test_integrations/llms (31),
  quack-core/tests/test_integrations/llms/clients (30),
  quack-core/tests/test_integrations/google/drive (30),
  quack-core/src/quack_core/integrations/llms/clients (30),
  quack-core/tests/test_integrations/github (27),
  quack-core/src/quack_core/integrations/pandoc (25).
  NAMED, NOT SHIPPED: the llms/service/integration.py:53 positional-argument bug
  (see s2) is fully investigated, verified live, and reported -- but the FIX is
  explicitly withheld pending RULING-REQUESTED disposition (this SOW's own
  status). Do not fix it on the next pickup without first reading whether a
  ruling landed; if RULING-REQUESTED is still open, that direction stays fenced
  (CLAUDE.md s5) but every other cluster is open ground.
genre: sow
---

# SOW — lint-mypy-backlog — Rev 21 (n:25) — round 11: two clusters SHIPPED (735 to 643) + a genuine production bug found and ESCALATED, not fixed

**Created:** 2026-08-16 — **Status:** RULING-REQUESTED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 20 (n:24, `quackverse-lint-mypy-backlog-SOW-24-round10-mypy-strict-plugin-and-llms-service-clusters-shipped.md`)

## Summary for a fresh Claude with zero memory of this session

Round 10 (SOW-24) shipped two clusters (842 -> 735) on its own branch,
`quackverse-lint-mypy-backlog/round10-strict`, pushed but **not merged to
`origin/main`** — confirmed this round: a fresh worktree off `origin/main` showed
842 errors (round 10's own starting count), not 735, proving round 10's fixes never
landed on trunk. Fast-forward-merged round 10's branch into this round's fresh
worktree (both based on the same `98f50ed5`, a clean ff) before doing any new work,
so this round builds forward from round 10's verified tip rather than duplicating
it or leaving it stranded. **This is not this stream's call to make unilaterally
long-term** — Master still owns actually merging to `main` — but building this
round's own work on an unmerged sibling branch of the SAME stream is a normal
continuation, not a boundary violation.

Round 10's resume pointer named two specific next-pickup items: (1) a possible
genuine production bug at `llms/service/integration.py:53`, and (2) a pre-existing
uncollected-pytest-class gap in `test_plugins/test_protocols.py`. Both were
investigated first, per this round's spawn brief. (2) is confirmed unchanged and
carried forward again (s4) — still out of this stream's charter, still not this
stream's fix. (1) turned out to be a **real, live, verified production bug with
behavioral consequences** — see s2 — and per the spawn brief's own explicit
branching instruction, it is escalated (`status: RULING-REQUESTED`) rather than
silently fixed, because fixing it crosses from "lint fix" into "behavior change."

**Shipped, 2 commits on `quackverse-lint-mypy-backlog/round11-strict` @
`d341314c`, pushed to origin:**

1. `1617961d` — **test_fs cluster** (56 errors, `735 -> 679`): all five files under
   `quack-core/tests/test_fs/`. Three patterns: (a) None-narrowing gaps on
   correctly-optional Result fields (`.error`/`.content`/`.data`/`.path`/`.size`,
   `ErrorInfo.hint`) — `assert x is not None` before each use; (b) deliberate
   invalid-input tests (the whole of `test_suite.py`, whose own module docstring
   says "no-raise contract," plus two sites in `test_path_utils.py`) — scoped
   `# type: ignore[arg-type]` with a reasoned comment per site, same precedent as
   round 10's `InvalidPlugin`; (c) `ReadResult`/`DataResult` are pydantic
   `Generic[T]` constructed without a type param — fixed via explicit
   `ReadResult[str](...)` / `DataResult[dict](...)` subscripts. Plus
   `test_utils.py`'s `_Host(PathOperationsMixin)`, a deliberate minimal test
   double the module's own comment explains (`join_path` never touches
   `operations`/`_map_error`) — three scoped ignores tied to that existing
   reasoning, not new suppressions.

2. `d341314c` — **test_integrations/core cluster** (36 errors, `679 -> 643`): nine
   files under `quack-core/tests/test_integrations/core/`. Same None-narrowing and
   `Generic[T]`-subscript patterns as cluster 1, plus two more: two
   `InvalidProvider` classes (`test_config_provider.py`, `test_auth_provider.py`)
   deliberately omit their base classes' abstract methods inside
   `pytest.raises(TypeError)` — scoped `type: ignore[abstract]`, same
   `InvalidPlugin` precedent. **A real near-miss here, disclosed in full in s3**:
   the first attempt at `MockIntegration`'s missing `integration_id` broke 3 real
   tests by silently changing which registry code path they exercised — caught by
   `make test-fast`, not mypy, reverted, and fixed the honest way instead (scoped
   ignores + a comment explaining why the mock deliberately omits the member).

**Verification, both commits:** `make lint` 0 (unchanged), `make typecheck` 643
errors/121 files (was 735/135 at round start), disposable-git-worktree
`(file, message)` set-diff against each commit's own immediate predecessor
confirms **zero new errors introduced anywhere** in either commit and that every
removed error is inside that cluster's own directory, `make test-fast` 1209
passed/4 skipped (byte-identical) after both commits — including AFTER the s3
near-miss was caught and reverted; the broken intermediate state was never
committed.

## s1 — fresh recon: round 10's branch was unmerged, not a drift

Provisioned `quackverse-lint-mypy-backlog/round11-strict` off `origin/main`
(verified base hash `98f50ed5`, matching round 10's `last_head_work_repo`). Fresh
`make typecheck` on this bare base: **842 errors in 141 files** — round 10's OWN
starting count, not its shipped 735. This is not sibling-stream churn or drift; it
is confirmation that round 10's branch (`quackverse-lint-mypy-backlog/round10-strict`
@ `132cbced`) was pushed per standing clearance but never merged to `main` by
Master. `git merge-base --is-ancestor 132cbced HEAD` on the fresh base returned
false, confirming this directly rather than inferring it from the error count
alone. Fast-forward-merged (`git merge --ff-only quackverse-lint-mypy-backlog/
round10-strict`) — a clean ff since both branches share the same `98f50ed5` base —
landing this round on round 10's verified tip. Re-ran all three gates immediately
after the ff-merge to confirm the inherited state was exactly what round 10
claimed: typecheck 735/135, lint 0, test-fast 1209/4/0 — all matched.

## s2 — the escalation: `llms/service/integration.py:53` is a REAL bug, verified live

`LLMIntegration.__init__` (in `quack_core/integrations/llms/service/integration.py`,
a distinct, separately-importable class from the same-named
`quack_core.integrations.llms.service.LLMIntegration` in `service/__init__.py` —
confirmed both are live and reachable: the `__init__.py` version is what
`create_integration()`'s factory and `test_service.py` use; the `integration.py`
version has its own dedicated test file, `test_integration.py`, and is actively
maintained — most recent touch `8fa13376`, an E501 lint pass today) calls:

```python
super().__init__(config_provider, None, config_path, str(log_level))
```

`BaseIntegrationService.__init__`'s real signature (`integrations/core/base.py:262`)
is `(config_provider, auth_provider, config: dict[str, Any] | None, config_path:
str | None, log_level: int)`. The call above is positionally shifted by one slot
starting at the third argument: `config_path` (the caller's config FILE PATH, a
`str | None`) lands in the `config` slot (expects a `dict[str, Any] | None`), and
`str(log_level)` (e.g. `"20"`) lands in the `config_path` slot. Reproduced live,
twice:

```
>>> LLMIntegration(provider='openai', config_path='some/config.yaml')
self.config = 'some/config.yaml'          # should be None (a dict field holding a string)
self.config_path = '.../20'               # should be 'some/config.yaml' (bogus, log-level-derived)
>>> .initialize()
error: Invalid LLM configuration: ... argument after ** must be a mapping, not str
```

Two distinct, confirmed behavioral consequences: (1) **any caller who passes
`config_path` explicitly gets a guaranteed `initialize()` failure** —
`LLMConfig(**self.config)` tries to `**`-unpack a string; (2) **even the default
no-`config_path` case silently corrupts `self.config_path`** to the stringified
log level (e.g. `"20"`, resolved as a path), which is truthy, so
`BaseConfigProvider.load_config`'s `if not config_path: config_path =
self._find_config_file()` auto-discovery branch is skipped entirely in favor of a
bogus-path lookup — masked in practice only because that lookup fails and falls
through to `get_default_config()` inside a broad `except Exception`. The existing
test coverage does NOT catch this: `test_integration.py::test_init_custom`
(confirmed passing today, before and unrelated to any of this round's own edits)
mocks `resolve_path` to return a fixed value **regardless of what string is
passed to it**, so it cannot distinguish "resolved the caller's real path" from
"resolved the wrong, corrupted one" — a false-positive test, not evidence the
call is correct.

**Why this is RULING-REQUESTED rather than fixed inline**: the spawn brief's own
branch instruction says a genuine production bug with behavioral consequences may
cross from "lint fix" into "behavior change" territory warranting a second look.
This qualifies: fixing the positional-argument order changes what `self.config`
and `self.config_path` actually become on every construction where `config_path`
is passed (today: a guaranteed crash on `initialize()`; after a fix: the intended
config-file-loading behavior) — a real behavior change to a reachable, separately-
imported production class, not a type-annotation-only change. My lean: **fix it**
— matching the base class's real keyword-argument order (as `service/__init__.py`'s
own sibling `LLMIntegration.__init__` already correctly does, see below) is the
obviously-intended behavior, the current behavior is strictly worse (a guaranteed
crash path plus a masked auto-discovery bypass) than any plausible alternative
reading, and nothing in the codebase depends on the buggy behavior (confirmed: no
production caller passes `config_path` to this class — only its own test file
does, and that test's assertion is itself already wrong per the false-positive
finding above). But this is exactly the kind of call CLAUDE.md's checkpoints
reserve for a human/Master judgment, not a stream's unilateral read, so it is
escalated rather than shipped. Fix, if ruled: replace the positional call with
`super().__init__(config_provider=config_provider, auth_provider=None,
config_path=config_path, log_level=log_level)` — mirroring `service/__init__.py`'s
own correct call exactly — plus updating `test_integration.py::test_init_custom`'s
assertion to actually distinguish resolved-real-path from resolved-wrong-path
(the mock's current unconditional-return-value defeats its own purpose).

## s3 — a disclosed near-miss: a mypy-clean fix that broke real tests

Fixing `test_registry.py`'s `MockIntegration` (missing `integration_id`, a
required `IntegrationProtocol` member — a `type-var`/`arg-type` mypy error) by
adding the property (mirroring `BaseIntegrationService`'s own derivation)
initially looked correct and cleared the mypy errors cleanly. `make test-fast`
caught what mypy could not: `IntegrationRegistry.register()` has a documented
legacy fallback ("Prefer integration_id, fallback to name if missing") and every
assertion in `test_registry.py` was keyed on `.name`, not `integration_id`. Adding
the property silently switched the registry onto the `integration_id`-keyed path
instead of the `.name`-keyed path the tests actually verify, desyncing 3 tests
from their own assertions (`test_register_integration`,
`test_unregister_integration`, `test_registry_is_pure_container_no_discovery`, all
failed with a clean `AssertionError`, not a crash). This is disclosed per the
chain's self-correction norm and logged as a diary entry (see `learnings/` note
below): a mypy-strict fix that makes `make typecheck` green is NOT automatically
behavior-neutral when the touched code is a test double whose whole point is
exercising a fallback/legacy path — the type checker cannot see that a "missing"
protocol member is load-bearing for which branch gets taken at runtime. Reverted
the property; used scoped `type: ignore[arg-type]`/`[type-var]` at each
`register()`/`get_integration_by_type()` call site instead, with a comment on
`MockIntegration` itself naming why the member is deliberately absent and citing
which tests would break if it were added. The broken intermediate state was never
committed — caught, reverted, and fixed correctly within the same working session,
before any commit.

## s4 — named debt carried forward

- `repo-restructure` remains named, unspawned debt per RULING-111 s1 / RULING-232 /
  RULING-234 s1 — not touched, not reopened, exactly as bound.
- The `llms/service/integration.py:53` positional-argument bug (s2) — investigated,
  reproduced live, reported in full. NOT fixed pending this SOW's own
  RULING-REQUESTED disposition. Also carries a secondary, smaller finding:
  `test_integration.py::test_init_custom`'s `resolve_path` mock is a false
  positive (returns a fixed value regardless of input) and should be tightened
  alongside any fix to the production bug it currently fails to catch.
- The `test_protocols.py` uncollected-pytest-class gap (round 10's s3, re-checked
  this round: unchanged, still present, still out of charter) — not this stream's
  fix, named again for whoever next touches that file or owns test-collection
  hygiene (likely `quackverse-coverage-90`'s lane, per round 10's own read).
- Remaining 643 errors, unclustered beyond the by-code/by-directory breakdown in
  `restaufwand:` — next pickup's first act (besides reading whether this SOW's
  ruling landed) is a fresh cluster pass, same discipline. `llms/mocks` (51
  errors) is the single largest directory concentration and a reasonable next
  target.

## What this round does not do

- Does not touch `quack-core`'s directory name, package declarations, or import
  paths — RULING-111/RULING-232's boundary, unchanged.
- Does not add any blanket `# type: ignore` sweep — every scoped ignore added
  this round (arg-type on deliberate-invalid-input tests, abstract on
  deliberately-incomplete InvalidProvider classes, method-assign on a real
  runtime instance-method swap, misc on a genuinely dynamic base class,
  arg-type/type-var on MockIntegration's deliberate legacy-path exercise) is
  reasoned in place with a comment tying it to the specific test's own documented
  purpose, matching round 10's `InvalidPlugin` precedent.
- Does NOT fix the `llms/service/integration.py:53` bug — deliberately withheld,
  see s2, pending Master's read on whether this is in-scope for a unilateral
  stream fix or needs sign-off first.
- Does not touch the coverage gate — `quackverse-coverage-90`'s charter, per
  RULING-234 s3.
- Does not merge to `main`, rebase, or push to `main` — Master's acts only. This
  round's branch is pushed to its own remote branch per RULING-007 standing
  clearance. Round 10's branch was fast-forward-merged INTO this round's own
  branch (not into `main`) — a same-stream continuation, not a trunk mutation.

## Resume pointer

**If this SOW's RULING-REQUESTED has landed**: read the ruling first. If it directs
a fix, apply exactly the fix named in s2 (or the ruling's own instruction if it
differs) to `llms/service/integration.py:53`, including tightening
`test_init_custom`'s mock. If it directs otherwise (e.g. deprecate the
`integration.py` class instead, since `service/__init__.py`'s sibling already
works correctly and having two `LLMIntegration` implementations under one
package is itself a separate design question this SOW does not resolve), follow
that instead.

**Regardless of the ruling's disposition**: provision a fresh worktree off current
`origin/main` (verify base hash — Master merging either this round's or round 10's
branch is plausible between now and next pickup), re-run `make typecheck`, diff
the live count against this SOW's 643 snapshot, and continue clustering the
remaining errors. `llms/mocks` (51 errors, the single largest directory
concentration) is a reasonable next target; `examples/` (43 errors) is also large
and may cluster differently (production example scripts, not test doubles) so is
worth its own recon pass before assuming the same three patterns apply.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
