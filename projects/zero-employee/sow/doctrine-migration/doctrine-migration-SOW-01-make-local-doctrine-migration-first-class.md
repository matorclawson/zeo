---
sow: doctrine-migration
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: 2026-08-09
updated: 2026-08-09
genre: sow
done_when: "installed zeo can migrate stale locally authored skill and boot doctrine to current canonical, refuses inherited doctrine into the local path, and its single-document currency grader works"
restaufwand: 6
sow_repo: zeroemployeeorg/org
work_repo: same-as-sow-repo
requested_by: operator - profrodai local doctrine migration defect
issue_first: true
next_three_acts:
  - "reproduce the profrodai local Rev-16 doctrine failure with synthetic fixtures and read the existing migrate, resync, and skill-sync history"
  - "design and implement first-class semantic migration for locally authored governance doctrine without weakening inherited resync"
  - "prove single-file and batch migration, narrow skill grading, idempotence, refusal paths, and installed-package behavior"
---

# SOW-01: make local doctrine migration first class

## Objective

Make stale locally authored governance doctrine a first-class migration target of ZEO.

ZEO already detects stale local skills and boot documents, and inherited resync correctly skips
locally authored files. The missing capability is the bounded path by which an intentionally local
governance instrument becomes current without hand-editing.

The target is not a blind revision-string replacement. Local doctrine migration is semantic
reconciliation against the canonical delta, followed by a deterministic ZEO currency gate.

## Paid reproduction: profrodai

The defect was reproduced in `profrodai/org` at canonical Rev 17.

Inherited instruments that grade current include:

- `authoring/learnings-authoring-SKILL.md`
- `authoring/ruling-authoring-SKILL.md`
- `authoring/sow-authoring-SKILL.md`
- `authoring/stream-instruments-SKILL.md`
- `roles/BOOT-MASTER.md`
- `roles/BOOT-SUBAGENT.md`

Five intentionally local instruments still declare Rev 16 and trigger `skill-stale` warnings:

- `authoring/article-authoring-SKILL.md`
- `authoring/thought-authoring-SKILL.md`
- `roles/BOOT-PROFROD-MASTER.md`
- `roles/BOOT-SPARRING.md`
- `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`

`zeo --resync-check` classifies those local instruments as `SKIP`. That is correct inherited-resync
behavior. The defect is that ZEO provides no corresponding local-doctrine migration operation.

## Three distinct migration systems

ZEO must keep these separate.

### Work-artifact schema migration

Existing:

`zeo --migrate FILE`
`zeo --migrate-check FILE`

This handles pre-schema work artifacts.

### Inherited doctrine resync

Existing:

`zeo --resync-check UPSTREAM TARGET`
`zeo --resync-apply UPSTREAM TARGET`

This deterministically re-derives inherited files and intentionally skips local files.

### Local doctrine semantic migration

Missing and owned by this stream.

It must reconcile a locally authored governance instrument from its declared canonical revision to
the current canonical revision while preserving local provenance and local rules.

## Classification before mutation

Before changing a selected governance instrument, ZEO must distinguish:

- inherited current;
- inherited stale;
- local current;
- local stale;
- cannot grade.

Only local stale is eligible for the new migration path.

Inherited stale doctrine must be refused and directed to inherited resync. Local current doctrine
must be a byte-preserving no-op. Cannot-grade must fail without manufacturing a current revision
marker.

## Semantic migration contract

For a stale local instrument, ZEO must:

1. read the complete local document;
2. determine the canonical revision it declares;
3. determine the current canonical revision;
4. recover the relevant canonical delta;
5. preserve evidence that the document is locally authored;
6. reconcile local statements affected by that delta;
7. preserve unrelated local/project doctrine;
8. update the currency declaration only as part of that reconciliation;
9. run the deterministic governance currency gate;
10. report success only if the resulting artifact grades current.

A blind `Rev 16` to `Rev 17` substitution is explicitly insufficient.

The profrodai reproduction demonstrates why: local boot documents can also contain old worktree
paths, project names, tool behavior, board behavior, and corpus-specific interpretations that may
need reconciliation.

## Claimant and gate

Semantic migration may require a model claimant.

If a model is used:

- ZEO selects and bounds the evidence;
- the claimant proposes reconciled bytes;
- the claimant never declares its own output current;
- ZEO's deterministic governance grader is the exit gate;
- unsafe or unprovable migration exits non-zero.

Reuse existing model-selection machinery where appropriate rather than creating a parallel claimant
system.

## Single-file and batch operation

The new capability must accept at least:

- one local `*SKILL.md`;
- one local `BOOT-*.md`;
- a directory, project, or corpus containing multiple governance instruments.

Batch mode must discover and classify the whole selected set, mutate only local stale instruments,
list all writes and skips, and return non-zero if selected stale local doctrine remains unresolved.

A partial migration must call itself partial.

## The advertised skill grader must work

The installed CLI advertises a narrow skill/boot currency grader.

In the profrodai reproduction, invoking the documented single-file skill grading path fell through
to generic CLI help instead of returning a verdict for the requested document.

This stream owns recon and repair of that behavior because local migration needs a deterministic
single-document exit gate.

Acceptance requires a command against one skill or boot document to return that document's narrow
currency verdict rather than generic help.

## Prior-art recon

Before choosing CLI syntax or implementation architecture, read the existing migration and resync
history, including at least:

- `projects/zero-employee/sow/ds-6/ds-6-SOW-02-migrate-shipped.md`
- `projects/zero-employee/sow/ds-6/ds-6-SOW-12-resync-check-directory-aware-shipped.md`
- `projects/zero-employee/sow/ds-6/ds-6-SOW-24-tools-resync-upgrade.md`
- `projects/zero-employee/sow/docs-sort/DOCS-SORT-SOW-25-skill-sync.md`
- `projects/zero-employee/sow/docs-sort/DOCS-SORT-SOW-36-push-and-skill-stale.md`
- `projects/zero-employee/sow/docs-sort/DOCS-SORT-SOW-61-skill-sync-rev13.md`
- `projects/zero-employee/sow/docs-sort/DOCS-SORT-SOW-62-ruling-skill-and-drift.md`

Then read current implementation bytes. Current code outranks historical design where they disagree.

## Required tests

Synthetic fixtures must prove:

1. stale local skill migrates and remains local;
2. stale local boot migrates and remains local;
3. inherited stale doctrine is refused by the local path and remains byte-identical;
4. current local doctrine is a no-op;
5. a canonical semantic change cannot pass through a header-only revision bump;
6. insufficient evidence fails without creating false currency;
7. a mixed batch mutates only stale local instruments;
8. a second migration run produces zero diff;
9. the narrow skill/boot grader returns the requested file's currency verdict;
10. the installed package behaves like the source implementation.

Automated tests must not mutate the operator's live profrodai checkout.

## External acceptance

After synthetic tests pass, use a disposable or explicitly operator-approved profrodai worktree as
the external acceptance fixture.

Before migration, five local Rev-16 instruments are stale.

After migration:

- every successfully migrated document grades current;
- relevant semantics are reconciled;
- local provenance survives;
- no local document gains inherited provenance;
- inherited current files remain byte-identical;
- normal SOW lint loses the corresponding stale warnings;
- unresolved instruments remain visibly stale with a specific reason.

## Non-goals

This stream does not:

- manually fix the five profrodai files;
- solve the case with a surgical heredoc;
- turn local doctrine into inherited doctrine;
- weaken the currency-enforcer;
- define migration as revision-string replacement;
- allow claimant output to self-attest;
- change canonical Rev 17;
- commit or push a target corpus.

Migration tooling writes files and leaves commit and push to the operator.

## Done

Done means:

1. stale local skill and boot doctrine has a first-class ZEO migration path;
2. the path performs semantic reconciliation;
3. inherited doctrine remains fenced to inherited resync;
4. current local doctrine is idempotent;
5. unsafe migrations fail honestly;
6. batch migration works;
7. the narrow single-document currency grader works;
8. CLI help clearly separates schema migration, inherited resync, and local doctrine migration;
9. installed-package behavior is tested;
10. the originating profrodai failure can be resolved through ZEO without hand-editing.

The product invariant is:

If ZEO can identify a governance instrument as stale, it must provide the bounded migration
mechanism appropriate to that instrument's provenance, or state why it cannot safely migrate it.
