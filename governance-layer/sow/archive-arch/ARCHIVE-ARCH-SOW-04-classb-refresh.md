---
sow: archive-arch
project: governance-layer
rev: 1
n: 4
schema_rev: 14
seat: VERIFIER
created: 2026-07-20
updated: 2026-07-20
supersedes:
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 98d6468
last_head_work_repo: 98d6468
issue_first: true
requested_by: governance-layer/ruling/RULING-037-sow01-byte-review.md
ledger:
  - claim: classb-invisible-refresh-supersedes-DS5-DIAG-302
    state: FINDING
    commit: 98d6468
    check: "bash /tmp/aa/classb-refresh-v1.sh (sha256 3d19f06ab08bdb52719816e081597c27cfaa60c48aa028a55a1030ceed6ecb87) over ducktyper/sow/{speechbubble,llmals,arch-sep,editorial-recon} → invisible/total: 58/62, 38/53, 20/46, 19/21; Class-B 135 invisible / 47 visible / 182 total. Discriminator = no parseable frontmatter block; A/A-validated against sow-lint 0.10.0 own 'skipped (no frontmatter)' boundary (AA-VER-09: visible file grades, invisible file skips). Falsifiable: re-run the sha-pinned script; re-run sow-lint on any listed file."
  - claim: llmals-delta-plus-one-vs-stale-unattributable-to-file
    state: FINDING
    commit: 98d6468
    check: "none — llmals refreshed 38 invisible vs DS5-DIAG-302's 37 (total 53 unchanged, so no set drift). Which file differs is unresolvable: DS5-DIAG-302's per-file list is not in-corpus, only its aggregate. Reported as a reproducible count superseding an unreproducible one, not as a corrected error. Falsifiable if DS5's per-file list surfaces."
  - claim: subset-of-classb-visible-files-are-visible-but-nonconformant
    state: FINDING
    commit: 98d6468
    check: "sow-lint ducktyper/sow/speechbubble/sb-SOW-13-motion-recon-charter.md → '0 passed · 1 failed' [project-missing + schema_rev:13<14 STALE-SCHEMA] (AA-VER-09). Datum only: a distinct state from invisible (skipped) and clean (passed). Not archive-arch's to fix — circle of control, speechbubble's chain. Falsifiable: re-run sow-lint on the file."
---
# ARCHIVE-ARCH SOW-04 — Class-B refresh (VERIFIER, first FINDING)
> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** `FINDING` (lifecycle `RECON`)
> **Seat: VERIFIER** (charter A1, second incarnation). First FINDING of the verifier seat.

This is the archive-arch VERIFIER's first filing and executes queue item 1 of RULING-037 §4:
the Class-B refresh, superseding DS5-DIAG-302's stale counts with a first-party, reproducible
measurement on the current board (sow-lint 0.10.0). No `--migrate` write — the RUN stays HELD
behind the `--promote` backfill (RULING-026 §2, unlanded at `98d6468`); this is measurement in
the verifier's lane (RULING-017 §2), which the hold does not gate (charter A1 §2.1: writes only).

## The refreshed count (supersedes DS5-DIAG-302)
| stream | DS5-DIAG-302 (stale) | this refresh | delta |
|---|---|---|---|
| speechbubble | 58/62 | 58/62 | 0 |
| llmals | 37/53 | 38/53 | +1 invisible (see ledger 2) |
| arch-sep | 20/46 | 20/46 | 0 |
| editorial-recon | ~21 near-0 | 19/21 (2 visible) | pins "near-0" to exactly 2 |

Denominators are byte-identical to DS5-DIAG-302 (AA-VER-06), so invisible-deltas are clean:
no file was added or removed since the prior session. Three of four counts reproduce exactly;
the method is sound. "Invisible" strictly means NOT board-gradeable (no parseable frontmatter) —
validated as the tool's own `skipped (no frontmatter)` boundary, not a should-have-frontmatter
judgment.

## Honesty scope (what "verified" covers, and what it does not)
The A/A-diagnosis (AA-VER-09) proves the DISCRIMINATOR matches sow-lint's visibility boundary;
it does not independently re-grade all 182 files. The guarantee filed here is: a sha-pinned,
reproducible instrument whose per-file visible-list is auditable, replacing an unreproducible
aggregate. That is stronger than the input it supersedes and is the honest bound of the claim.

## Method scar, banked not hidden
AA-VER-08 (a first validation attempt) was VOID: `sed -n '1,4p'` clipped output to the
always-identical governance preamble, and `rc=$?` read through a pipe (sed's exit, not
sow-lint's) — both are live CLAUDE.md §2 traps. Caught at read-time before any number was filed;
AA-VER-09 redid the validation correctly. Filed as a learnings/ recurrence count against §2
(existing rule, not new doctrine).

## Carry-forward (banked, none actioned — circle of control)
- Class-B RUN order (charter §2.2) is unchanged; these are refreshed inputs to it, not an
  activation. The gate still holds the RUN.
- Visible-but-nonconformant Class-B files (ledger 3) are a docs-conformance matter for those
  streams, surfaced here as a verifier datum.
- SOW-numbering: filed as `n: 4` continuing the one archive-arch chain with `seat: VERIFIER`
  recorded (charter A1 implies one chain, seat-per-SOW; RULING-040 §2's "new number" is the
  ruling layer, not the SOW counter). Master's to override if a distinct verifier chain is wanted.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes.

## Reception
This FINDING cites RULING-040 alongside RULING-037 — that citation is RULING-040's receipt and
the VERIFIER seat's reception in one filing (RULING-040 §3). Also cites RULING-017 (§2 the
author/verifier separation), RULING-023 (A1.1 the sampling rule), RULING-026 (§2 the hold),
and ARCHIVE-ARCH-CHARTER-01.

## Resume pointer
archive-arch VERIFIER SOW-04 filed: Class-B refresh done, 135/47/182, superseding DS5-DIAG-302,
instrument A/A-validated (AA-VER-09). NEXT queue item (RULING-037 §4.2): sample SOW-01's inherited
Class-A counts per RULING-023 A1.1 — sampled at rest now, mandatory before any count drives a RUN.
The --migrate RUN stays HELD (RULING-026 §2 unlanded at `98d6468`); verifier samples, does not run.
ARCHIVE-ARCH-SOW-04-CLASSB-REFRESH-AA-VER-10
