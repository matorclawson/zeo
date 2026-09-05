---
genre: principal-disposition
project: zero-employee
scope: "runtime:cold-start; authoring:append-only; distribution:claude-codex-skills"
created: 2026-09-05
updated: 2026-09-05
status: IMPLEMENTED_PENDING_REVIEW
authority: "Principal zep4 disposition and implementation receipt under Operator direction. It authorizes exact-head review only; it grants no integration, release, overwrite, full-survey, or unrelated recon authority."
correlation_id: corr_cold_start_admission_20260905
org_provider_main: 1c3d3b246ae4b70e4a7ded65d2cc63a79f715f91
work_provider_main: c09813e4936c3c3d97b8398f3c9da9f4214671e6
implementation_pr: "rodriveracom/zero-employee#64"
implementation_head: 26b6bb298355d5a798313129776e75b601044e4c
related: [RULING-278, brief-25, brief-46, zeo-app-playtest-recon-SOW-01]
---

# Principal disposition — cold-start admission and append-only recon repair

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `IMPLEMENTED_PENDING_REVIEW`

## Outcome

The Zeo App report reproduced a known defect, not a new design question. The current
`zeo cold-start` implementation always targets the first canonical filing, discovers an
existing chain only at exclusive-create time, and inherits placeholder repository provenance
from the general authoring scaffold.

The overwrite refusal is correct and remains. The repaired behavior is:

```text
no cold-start chain
  -> run the bounded partial survey
  -> write exactly SOW-01 with real repository provenance

existing cold-start chain
  -> ALREADY_COLD_STARTED
  -> exit successfully without rerunning the survey or writing a file
  -> cite the existing filing
  -> route project-specific recon to a new append-only brief/SOW

future full ten-item cold-start
  -> separate implementation and charter
  -> append a new ordinal
  -> explicitly supersede the partial survey
```

No actor may hand-edit the ordinal, overwrite SOW-01, or create another copy of today's same
five-item partial survey merely to obtain a fresh status report.

## 1. The defect was already paid for

Three durable records predate the latest report:

1. Brief 25, dated 2026-09-01, records that the existing zero-employee cold-start finding was
   partial, carried placeholder `sow_repo` provenance, and correctly refused overwrite.
2. Brief 46, dated 2026-09-02, records a separate `--sows-root` ambiguity that generated a
   doubly-prefixed untracked path before cleanup.
3. `zeo-app-playtest-recon-SOW-01`, dated 2026-09-02, records this same SOW-01 collision and the
   decision to preserve the existing file byte-identically while filing product recon under a
   unique name.

The 2026-09-05 Zeo App report therefore demonstrates propagation failure: the tool and installed
skill still allowed a peer to rediscover a three-day-old known limitation. A finding stored only
in prior narrative does not count as a repaired interface.

## 2. Exact hard-byte cause

At work main `c09813e4936c3c3d97b8398f3c9da9f4214671e6`:

- `write_ist_aufnahme_sow()` calls `canonical_name(..., 1, "ist-aufnahme")`; the ordinal is
  unconditionally `1`;
- `build_frontmatter()` defaults `sow_repo` to `example-org/org`;
- cold-start supplies only the target directory basename as `work_repo`;
- the CLI runs all five survey items before calling the exclusive-create path; and
- only `transactional_create()` finally reports the collision.

Consequently a repeat invocation spends recon time, constructs invalid provenance, enters the
validation path and only then learns what was knowable before the first probe: the chain already
exists.

RULING-278 says cold-start runs once per new repository. The generated partial filing also says a
future complete pass must supersede it. Those statements are compatible only if today's same
partial implementation is repeat-safe while a future complete implementation owns an explicit
revision transition.

## 3. Implemented repair

PR `rodriveracom/zero-employee#64` at exact head
`26b6bb298355d5a798313129776e75b601044e4c` adds:

- deterministic enumeration of an existing cold-start chain;
- an early CLI `ALREADY_COLD_STARTED` successful no-op before `run_partial_survey()`;
- the same typed refusal inside the writer as a concurrent-call fence;
- repository identity derived from HTTPS or SCP-style Git remotes;
- explicit `local:<absolute-path>` identity when a repository has no origin;
- no use of `example-org/org` or `example-org/<project>` in newly generated cold-start records;
- a patch release fragment; and
- packaged skill instructions for the repeat-safe route.

This org publication updates both `.claude` and `.codex` skill copies with the same bytes. The
runtime template ensures future equipped repositories receive the same instruction.

## 4. Mechanical proof

The implementation's direct suite passed 32 tests before the packaged-skill delta. After that
delta:

- the cold-start suite passed 28 tests;
- Ruff lint and format checks passed;
- the release-fragment gate classified the two public paths as patch-covered;
- the full pre-push Python suite passed 1,092 tests with one pre-existing, explicitly documented
  structural skip; and
- the earlier full `make verify` passed Python distribution coexistence and every Go package
  after 1,091 Python tests and the same documented skip.

A live repeat was then aimed at the existing zero-employee chain. It returned:

```text
ALREADY_COLD_STARTED: .../ZERO-EMPLOYEE-COLD-START-SOW-01-ist-aufnahme.md
no survey rerun and no file written
```

Both target and corpus worktree status were compared before and after and remained byte-identical.

New refusal probes prove:

1. the second writer cannot overwrite or append a duplicate;
2. the second CLI invocation detects the chain before the survey function can run;
3. HTTPS and GitHub SCP-style remotes normalize to real repository identities;
4. a local-only corpus says it is local rather than claiming the scaffold organization; and
5. the packaged skill teaches the exact no-op and append-only route.

## 5. What remains deliberately unimplemented

This repair does not pretend the full RULING-278 ten-item survey exists. The current implementation
still runs only items 1, 3, 8, 9 and 10. It does not auto-supersede the partial SOW, infer a new
ordinal for the same partial survey, convert a Zeo App product recon into cold-start, or edit prior
placeholder-bearing records.

The future complete survey needs a separately reviewed migration rule defining:

- how it proves the added five stack-dependent items actually ran;
- how it binds the prior partial filing by digest/path;
- how it chooses the next ordinal under concurrency; and
- how its new record marks the prior partial survey superseded without rewriting history.

## 6. Review and landing sequence

1. Review PR #64 at its exact current head, including the successful-no-op exit semantics.
2. Falsify repository identity parsing against non-GitHub remotes and local-only repositories.
3. Verify the repeat path performs no target or corpus write and never invokes the survey.
4. Integrate the runtime repair before publishing this skill update as fleet instruction.
5. After both are integrated, reinstall/equip one disposable repository and reproduce both the
   first-use write and second-use no-op from packaged bytes.

Until those gates land, the operative human rule is the same as the peer chose: preserve the
existing filing and continue project-specific recon under a unique append-only artifact.

## 7. Self-grade

This brief is a durable disposition and exact-head implementation receipt. It does not self-grade
the code or authorize integration. `zeo --commit-check` is expected to skip the ungraded
`principal-disposition` genre; the skip must be reported as a missing mechanical content floor,
not described as a passed brief.
