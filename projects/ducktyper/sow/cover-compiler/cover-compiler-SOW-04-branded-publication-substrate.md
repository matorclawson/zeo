---
sow: cover-compiler
project: ducktyper
n: 4
rev: d
schema_rev: 17
incarnation: dtp1-cover-compiler-20260901
created: '2026-09-01'
updated: '2026-09-01'
requested_by: "operator directive 2026-09-01"
status: HELD
lifecycle: DECISION-RECORD
genre: sow
predecessor: cover-compiler-SOW-03-hero-story-capability-seam.md
supersedes: 3
issue_first: true
restaufwand: 1
done_when: "DuckTyper PR #88 passes independent exact-head review and reaches trunk without changing the packages/covers containment surface"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-cover-brand-path-sow-20260901
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-cover-brand-path-20260901
branch: principal/dtp1/cover-brand-path-sow-20260901
last_host: rodbot
last_head_sow_repo: b826f214ecd5364756f2f09308be16a82889c6ce
last_head_work_repo: 27388ebea12f18221d75ad33ce56f19e71a579b3
next_three_acts:
  - "Sparring reviews DuckTyper PR #88 at exact head 27388ebea12f18221d75ad33ce56f19e71a579b3."
  - "Master sequences PR #88 after checking the containment packet merge seam and confirms packages/covers remains unmodified."
  - "A successor packet adds receipts and remaining writer adapters only after their ownership and acceptance predicates are separately declared."
ledger:
  - claim: branded-cover-publication-substrate-is-reviewable
    state: HELD
    commit: ducktyper@27388ebea12f18221d75ad33ce56f19e71a579b3
    check: "make verify exited 0 at the exact head; the independent pre-push gate also exited 0; focused @sa/render-cli tests passed 7 files and 83 tests and @ducktyper/cli passed 9 files and 50 tests"
    gate: "Independent exact-head review and merge remain outstanding"
  - claim: cover-publication-path-is-brand-explicit-and-single-owned
    state: HELD
    commit: ducktyper@27388ebea12f18221d75ad33ce56f19e71a579b3
    check: "The production CLI refuses a missing brand and caller-owned --out, scratch requires --out, and path tests reject unsafe identity segments and undeclared extensions"
    gate: "Canonical path contract is $SA_MEDIA_ROOT/renders/<brand>/covers/<dialect>/<source>/<target>/<run>/cover.<ext>"
---

# Cover compiler SOW-04 — branded publication substrate at one typed front door

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** HELD ·
**Supersedes:** SOW-03, whose capability/legality/preference separation remains
owned by Master's containment packet

## Outcome

DuckTyper PR #88 makes the publication identity of a protocol cover explicit
without entering Master's occupied `packages/covers/**` surface. Production
cover output now has one canonical path constructor:

```text
$SA_MEDIA_ROOT/renders/<brand>/covers/<dialect>/<source>/<target>/<run>/cover.<ext>
```

The path preserves the five identities that a later receipt must bind: brand,
cover dialect, source, target and run. Each is validated as one path segment;
path traversal, empty identity, ambiguous media root and undeclared extension
fail closed before rendering.

## Algorithmic boundary

This packet separates four concerns instead of treating every cover renderer as
an equivalent publication front door:

```text
REQUEST
  -> MODE CLASSIFIER        publish | scratch
  -> IDENTITY VALIDATOR     brand + dialect + source + target + run
  -> CANONICAL PATH         render-cli owns destination arithmetic
  -> EXISTING RENDERER      @sa/image renders the already-selected design
```

`publish` requires an explicit `--brand` and forbids `--out`; its destination
is derived from typed identity. `scratch` requires an explicit `--out` and is
therefore mechanically distinguishable from a publishable artifact. The Make
targets delegate to this `dt` front door and no longer construct the parallel
`$SA_MEDIA_ROOT/generated/covers` tree.

Brand identity is pinned into `SA_ACTIVE_BRAND` for both bundle construction
and rendering. This prevents a command that names one brand from compiling or
rendering through an unrelated ambient brand default.

## Proof at the proposed head

At DuckTyper `27388ebea12f18221d75ad33ce56f19e71a579b3`:

- `make verify` exited zero through lint, typecheck, all workspace tests,
  browser-backed composition smoke, discovery audit and variant coverage;
- the pre-push gate independently reran lint, typecheck and workspace tests and
  exited zero;
- `@sa/render-cli` passed 7 files / 83 tests, including seven canonical-path
  cases;
- `@ducktyper/cli` passed 9 files / 50 tests, including the publish/scratch
  refusal contract; and
- the diff changes no path below `packages/covers/**`.

The dry-run production route resolves to
`.../renders/zero-employee/covers/protocol-poster/001-memory-architecture/instagram-story/<run>/cover.png`.
The same command without `--brand` exits 2. Scratch mode routes only to its
explicit caller-owned output.

## What this does not claim

This is the publication substrate, not the completion of the whole cover
compiler program. It does not claim:

- Master's containment packet or Hero Story geometry is merged;
- every legacy thumbnail writer has migrated;
- a publication receipt is emitted;
- every cover dialect has an adapter into the compiler nucleus; or
- any candidate has passed Operator eyes on a mobile device.

Those are separate predicates. In particular, a file at the canonical path is
not yet a receipt, and mechanical legality is not mobile publishability.

## Carry-forward

After PR #88 and the containment packet land, the next bounded packet should
census remaining production writers against this path contract, classify each
as adapter, legacy-held or scratch-only, and migrate them without adding another
destination builder. Receipt emission follows once its exact schema and
atomicity gate are named. Operator eyes remain the final verdict for the
combined nine-cell fixture.

## Channel audit

All decisions, occupancy declarations and review requests from this packet are
filed in this SOW chain or as linted envelopes on org issue #249. The
containment boundary and acknowledgement are on org issue #176. Chat contains
only Operator-addressed status.
