**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

# Sovereign Agent Resources 1.3.0 examples handover

## Purpose and authority

This Principal continuity record covers the `profrodai/sovereign-agent-resources`
update performed while Master and Sparring workflows are paused. It records
release closure, repository inventory, the merged catalog migration, the open
resource diff, gates, and the remaining review/merge act. It is not a review or
merge authorization.

## Sovereign Agent 1.3.0 release closure

- GitHub release: `v1.3.0`
- Tag target: `ce90dd6d9075d421a61ec764dd8f53d55dcfba23`
- PyPI current version: `1.3.0`
- Wheel SHA-256:
  `9291d244d0005f00081c63acac116c361a4bb1eddc78d3bfbb207772ad5786aa`
- Source distribution SHA-256:
  `5ba472a452369ecfc12cccf9d5246f2899cff2b59c5f6162cef6f141efbd9379`
- Separate clean Python 3.14 environments installed the actual PyPI wheel and
  source distribution. Both reported `sovereign-agent 1.3.0`, passed `doctor`,
  and ran `mechanisms`.

Workflow run `33944096206` attempt 1 succeeded and uploaded both artifacts at
04:20Z. Attempt 2 was manually rerun after publication and failed with PyPI's
immutable-file `400 File already exists`. The red aggregate run conclusion is
therefore a failed duplicate retry, not a failed release. PyPI timestamps and
digests above are the ground.

## Repository inventory

Fresh-clone base at start: `4c2e351` on `main`, 18 commits, zero open issues.
The catalog had five maintained projects, one Sovereign Agent example, shared
root pins, and stdlib-only discovery/lint/migration tooling. `make validate`
checks metadata, exact pin drift, lockfile presence and path leaks;
`make check-all` installs every project, verifies installed versions, and runs
declared smoke commands.

The repository contract requires catalog migrations and one-resource changes
to be separate reviewable diffs. This work followed that split.

The `zeo-cold-start` skill ran the five mechanically supported inventory items
(identity, CI presence, documentation, marker/issues census, and basic secret
surface). It could not file a new canonical finding: the generator always
emitted the already-existing `sovereign-agent/cold-start` SOW-01 and retained
`sow_repo: example-org/org`; passing the project SOW directory also doubled the
canonical path. No malformed or colliding SOW was filed or committed. This
brief preserves the useful inventory without overwriting the prior SOW.

## Merged catalog migration

- Resources PR: `#9`
- Exact reviewed head: `1adac124cda4d0051eb394248b122a5fa78f0ba9`
- Merge commit: `68de42c75b4ceb5273c826cd7d4a559921c1cc22`
- Result: root pin and live demo moved from `1.2.0` to `1.3.0`; live-demo
  lockfile resolves the published hashes; stale `Verified with: 1.1.1`
  metadata was corrected to the version actually exercised.
- Gates: `make ci KEEP_GOING=1 STRICT=1` PASS; five maintained projects
  installed and checked; final hosted offline/install/zeo checks PASS.

## Open advanced-patterns resource

- Resources PR: `#10`
- Base: merged `main` after PR #9
- Exact head: `07d34cf6811deae478b0dcdc37c154c34edb8489`
- State at filing: OPEN, REVIEW_REQUIRED, all hosted checks PASS
- Resource path: `examples/sovereign-agent-advanced-patterns/`

The single resource contains six standalone offline programs:

1. application-level isolation planes and deny precedence;
2. durable condition automation with a no-fire and one successful due slot;
3. recoverable context compaction that retains every source row;
4. host leases, session incarnations, stale-completion fencing and delivery
   attempt persistence;
5. bounded tool discovery followed by independent authorization;
6. access-filtered hybrid memory with semantic contribution and score
   provenance.

Each lesson asserts its state/refusal invariant before printing. A separate
smoke harness executes each lesson in a fresh process and checks twelve named
reader-visible observations. The README contains captured output, break-it
experiments, fixed-clock/disposable-root rationale, and explicit non-claims.

## Verification at PR #10 head

- exact installed dependency: `sovereign-agent==1.3.0`
- `uv run python src/run_all.py`: all six observations reproduced
- `uv run python check_examples.py`: six PASS, twelve output invariants
- Ruff format/check on all eight Python files: PASS
- `make validate STRICT=1`: 11 tooling tests PASS, zero errors, zero warnings,
  six projects, zero drift
- `make check-all KEEP_GOING=1`: all six maintained projects PASS
- hosted `offline gate`, `install every project`, and `zeo`: PASS
- new-resource placeholder census: zero TODO, FIXME or XXX markers
- GitHub PR file census: exactly the new resource's 11 files plus one row in
  root README and one row in examples README

## Honest boundaries

The resource uses no model, network, credential, account, daemon, external
database or OS sandbox. It does not claim distributed scheduling, consensus,
exactly-once external effects, generated embedding quality, safe tool execution
or production readiness. Its purpose is to make real package semantics small
enough to inspect and falsify.

## Resume point

Resume at resources PR #10. Re-read its exact head before review. If it differs
from `07d34cf6811deae478b0dcdc37c154c34edb8489`, repeat affected gates. If
approved and merged, verify merged `main` from a fresh clone with
`make validate STRICT=1` and `make check-all KEEP_GOING=1`, then update this
record append-only with a closeout receipt. Do not infer approval from green CI.
