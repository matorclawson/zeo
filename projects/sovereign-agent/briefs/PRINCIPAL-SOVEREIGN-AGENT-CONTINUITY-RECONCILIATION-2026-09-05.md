**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `FINDING`

# Principal continuity reconciliation after the workflow pause

## Verdict

The durable corpus contains a substantive brief for every major Sovereign
Agent act executed by Principal `sap1` during the Master and Sparring workflow
pause. The implementation, book projection, release, and resources changes are
all present on their canonical remote trunks.

The prior briefs were not sufficient as a *current* handover when read in
isolation. Several correctly captured an open exact-head candidate and retained
`HANDOVER` or `HELD` after the candidate merged. One site candidate acquired a
later merge-from-main commit before approval. A returning seat could therefore
resume completed work or review the wrong site head. This append-only brief
reconciles those historical snapshots with the terminal remote state. It does
not rewrite the earlier records.

## Audit boundary and method

The audited execution window begins with the Operator's Principal-only work
direction on 2026-09-04 and ends at this filing. Ground was re-derived from
fresh clones of:

- `rodriveracom/org-zeroemployeeorg` at
  `767637a8d433f13161cd72d2304d0bae90ffc932`;
- `profrodai/sovereign-agent` at
  `ce90dd6d9075d421a61ec764dd8f53d55dcfba23`;
- `rodriveracom/profrod-site` at
  `5b5f47e313953b97199dbb8f5a9c5fbb8b39345b`; and
- `profrodai/sovereign-agent-resources` at
  `f2d02a375b12169a22738b98039eadf2795f33e0`.

Git ancestry, repository trees, PR review/check objects, release/tag objects,
PyPI JSON, and current behavioral gates were checked independently. The shared
org checkout was not used: it was dirty and its environment carried a stale
DuckTyper instance binding. No shared untracked file was modified or cleaned.

## Terminal delivery ledger

| Act | Exact work head | Merge commit | Durable briefing |
| --- | --- | --- | --- |
| Course-grounded manuscript deepening, Sovereign Agent PR #80 | `1750c44bf0c483b607baa58df3e64fb1174a063f` | `6eaf3256f5437c74c20eb018c72f835be993f4ff` | course integration handover and gate receipt, org PR #454 / super PR #451 |
| Exact-SHA site import, profrod-site PR #27 | `9606d848b5aded57f6a49550db093aade611a250` | `7b23f1e8ebf586feebded028cb1433c58a170d11` | same course integration handover and receipt |
| Six-month Hermes/OpenClaw/NemoClaw/NanoClaw recon | org commit `c36219e1f972704f39f8f869edccc29342472125` | org PR #463 merge `cbb81b5d026effa107f341c818e6842f9be2465a` | six-month agent-landscape recon |
| Six teaching mechanisms, Sovereign Agent PR #81 | `a81211e925e510e178af6c22f2554780933946b2` | `7153f4611e6a2487c328648af249e22d724d9c56` | six-mechanisms implementation handover, org PR #467 |
| Mechanisms integrated into the executable book, Sovereign Agent PR #82 | `93d01d238d724560c23f41463f25369178f58b36` | `a118dd90eda4c93fb5a3639f3e7a4809d2e5de9d` | six-mechanisms book handover, org PR #469 |
| Mechanism book projection, profrod-site PR #36 | `3f2393f935b5cc0aa77469327e6036082b3b18a4` | `9127c8d0f25200117add97631248c148dcd59f0c` | same six-mechanisms book handover, with the head correction below |
| Sovereign Agent 1.3.0 release packet, PR #83 | `5b102c048203b1cf9bb077a873878bcc1e5ee280` | `ce90dd6d9075d421a61ec764dd8f53d55dcfba23` | 1.3.0 release handover, org PR #473 |
| Resources catalog migration, PR #9 | `1adac124cda4d0051eb394248b122a5fa78f0ba9` | `68de42c75b4ceb5273c826cd7d4a559921c1cc22` | resources handover, org PR #476 |
| Six offline companion resources, PR #10 | `07d34cf6811deae478b0dcdc37c154c34edb8489` | `f2d02a375b12169a22738b98039eadf2795f33e0` | resources handover plus closeout, org PRs #476 and #485 |

All eight work heads above are ancestors of their named remote trunks. Every
work PR is `MERGED`, carried an `APPROVED` review decision, and passed its
required GitHub Actions checks. The three work repositories have zero open PRs.

### profrod-site PR #36 exact-head correction

The book-integration handover records site candidate
`5e335f12018fcb9cfafd0d33a332e89b1781f932`. Before review, `main` was merged
into its branch and the reviewed PR head became
`3f2393f935b5cc0aa77469327e6036082b3b18a4`. The three intervening commits add
the already-merged PR #35 deployment-script repair; comparison reports only
`scripts/deploy-release.mjs` as changed. The derived book bytes remain those of
the candidate, final PR #36 `verify` and `zeo` passed, Vercel deployed, and the
PR was approved. Use `3f2393f...`, not `5e335f...`, for final exact-head review
history.

## Current executable state

### Sovereign Agent

Current `main` is version 1.3.0. It contains the six mechanisms in
`isolation.py`, `automation.py`, `context.py`, `coordination.py`, `tools.py`,
and `memory.py`; the offline `mechanisms` command; five advanced chapter
exercises; their adversarial tests; changelog; and release notes.

A fresh-clone `make verify` on current `main` passed:

- Ruff and mypy;
- 468 tests, with 10 deliberately deselected;
- runtime dependency exactly `pydantic`;
- 35/40 modules, 7,202/7,250 nonblank source lines, 7/30 root exports;
- 13 chapters and primary exercises;
- 102 executable Python snippets and 92 byte-matched outputs;
- all 13 companion labs deterministic twice; and
- clean archive onboarding with 463 passed, 5 Git-only skips, and 10
  deselected, including hostile-PATH execution.

### Book projection

The tracked profrod-site book is stamped to Sovereign Agent source
`93d01d238d724560c23f41463f25369178f58b36`. Re-derivation from a fresh
Sovereign Agent clone at that explicit SHA passed:

- 13/13 chapters at 90 or above;
- average 93, minimum 90, maximum 97;
- one coherent source/lineage/navigation chain;
- all cross-links resolved; and
- all 38 Mermaid diagrams parsed.

The score is a deterministic revision instrument, not evidence of acceptance
by Manning, O'Reilly, or another publisher.

### Release

- GitHub release `v1.3.0` is public and is neither draft nor prerelease.
- Annotated tag object `13e599dc80199d40982755a6343f19d1324919c0`
  peels to exact release merge
  `ce90dd6d9075d421a61ec764dd8f53d55dcfba23`.
- PyPI reports 1.3.0. Wheel SHA-256 is
  `9291d244d0005f00081c63acac116c361a4bb1eddc78d3bfbb207772ad5786aa`;
  source-distribution SHA-256 is
  `5ba472a452369ecfc12cccf9d5246f2899cff2b59c5f6162cef6f141efbd9379`.
- Workflow run `33944096206` attempt 1 published both immutable artifacts.
  The later manual rerun failed with PyPI's `400 File already exists`; that is
  a duplicate-publication refusal, not a failed release.

### Companion resources

The resources trunk pins Sovereign Agent 1.3.0 with the real PyPI hashes and
contains `examples/sovereign-agent-advanced-patterns/`. Current-trunk
verification passed 11 catalog-tooling tests, zero errors/warnings across six
maintained projects, and every install/smoke check. The new resource exercises
all six mechanisms in separate child processes and checks twelve stable output
invariants.

## Documentation reconciliation

Interpret the existing records as follows:

1. `PRINCIPAL-SOVEREIGN-AGENT-BOOK-COURSE-INTEGRATION-2026-09-05.md` and its
   gate receipt remain the exact-time implementation and verification record;
   PRs #80 and #27 are now merged.
2. `PRINCIPAL-SOVEREIGN-AGENT-SIX-MECHANISMS-IMPLEMENTATION-HANDOVER-2026-09-05.md`
   remains the detailed implementation map; PR #81 is now merged.
3. `PRINCIPAL-SOVEREIGN-AGENT-SIX-MECHANISMS-BOOK-INTEGRATION-HANDOVER-2026-09-05.md`
   remains the detailed pedagogy map; PRs #82 and #36 are now merged, subject
   to the final-head correction above.
4. `PRINCIPAL-SOVEREIGN-AGENT-RELEASE-1.3.0-HANDOVER-2026-09-05.md` remains the
   pre-publication gate record; its held sequence is complete and the release
   receipts are consolidated here and in the resources handover.
5. `PRINCIPAL-SOVEREIGN-AGENT-RESOURCES-1.3.0-EXAMPLES-HANDOVER-2026-09-05.md`
   is closed by its named append-only closeout. Org PR #485 is merged at head
   `6026e93d1194da85c8fe0050cde356b1d0a6a461`, merge
   `1b4ff8eace9ae4e1cd02a4d37ce010e3447cfce3`.
6. `SOVEREIGN-AGENT-PRINCIPAL-HANDOVER.md` is explicitly a 2026-08-31
   historical snapshot. It is valuable chronology but not current project
   state; this reconciliation is the current continuity entry point.

## Findings that remain open

Two implementation/prose divergences were already machine-recorded in
`book/coverage_manifest.json` and remain honest, bounded follow-up candidates:

1. `files.py` `atomic_write` has no direct behavioral test.
2. The Chapter 9 reservation-aware sale contract is deliberately stronger than
   production `record_sale`, which currently reads only `on_hand` and
   `reorder_point`.

This audit also found a bridge-instrument hazard. profrod-site's
`check-book-ready` target is mutating: it runs the same derivation as
`sync-book`. Its defaults take source bytes and `BOOK_SOURCE_SHA` from
`$HOME/code/zeroemployeeorg/sovereign-agent`. If that checkout is stale, a
command named `check` rewrites all generated chapters and the score report to
the stale source before failing the 90 threshold. This was reproduced in a
disposable fresh site clone against local Sovereign Agent head
`407a4306ab068c0b4795934a2e7e293df29faf06`; the experiment produced 4/13 at
target. Re-running with an explicit fresh source and
`BOOK_SOURCE_SHA=93d01d...` restored byte-clean state and 13/13.

Until that instrument is separately repaired, returning seats must pass both
`SOVEREIGN_AGENT_SRC=<fresh clone>` and the full intended `BOOK_SOURCE_SHA` to
book derivation commands, inspect `git status` after the command, and never
treat a default-path run as proof.

`npm ci` on current profrod-site also reported 41 dependency-audit findings
(2 low, 12 moderate, 26 high, 1 critical). They were not introduced or
adjudicated by the Sovereign Agent book diffs; this project-scoped brief makes
no remediation or site-security conclusion from that aggregate signal.

## Resume instructions for Master and Sparring

There is no open Sovereign Agent implementation, book-sync, release, or
resources PR to resume. Begin with this reconciliation, then descend into the
named detailed handover for the subsystem under review. Treat their open-PR
language as historical state.

The next legitimate Sovereign Agent work is a newly chartered, bounded packet:
either repair one of the two manifest-known gaps, harden the profrod-site
bridge instrument with that repository's owners, or perform human technical
and developmental editing beyond the 90-point mechanical floor. Do not reopen
or replay the completed 1.3.0 release sequence.
