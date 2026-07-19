---
sow: docs-sort
project: governance-layer
rev: 74
n: 74
schema_rev: 13
created: 2026-07-18
updated: 2026-07-18
supersedes: 73
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: f1f3b00
last_head_work_repo: dd71fd0
issue_first: true
requested_by: operator directive 2026-07-18
ledger:
  - claim: diagnosed-WHY-the-inbox-over-reports-21-when-only-2-are-open
    state: FINDING
    commit: dd71fd0
    check: "awaiting_ruling (core.py 851-855) DELIBERATELY does not suppress a RULING-REQUESTED SOW when a later SOW exists in its stream - the CLOSURE RULE: a request is closed by a RULING, never by the stream filing a later SOW (it was coded this session to fix SOW-63/66 being hidden behind SOW-67). So the tool is CORRECT to show 21: it has no ruling-proof of closure. The 19 that SOW-73 found closed were closed by implementation/doctrine/broken-requested_by - none of which the tool reads. The over-report is the tool being HONEST that the proof is not in a machine-readable form, NOT a bug. Confirmed: docs-sort max n=73, SOW-14 is RULING-REQUESTED, shows OPEN by design (DS5-DIAG-269)."
  - claim: SOW-73-was-a-prose-FINDING-the-tool-cannot-read-the-wrong-artifact
    state: FINDING
    commit: f1f3b00
    check: "SOW-73 recorded 2-open-19-closed in PROSE. The inbox still shows 21 because nothing wrote the resolutions where awaiting_ruling looks. This is the doctrine failure the fleet warns against: a finding a human must read instead of a gate the tool enforces. A booting Claude on ANY stream runs --inbox, sees a wall of OPEN, and either panics or re-litigates settled work - the exact false-alarm the inbox was built to prevent. The fix is not prose; it is a field the tool reads."
---

# DOCS-SORT SOW-74 - RULING-REQUEST: resolved_by, a gated field that lets the inbox tell the truth

The operator asked: SOW-73 said 19 of 21 are closed, so why does the inbox still show 21, and how
do we handle this CONSISTENTLY so a new Claude on any stream does not panic? Diagnosed (ledger 1/2):
the tool is honest, not broken - it has no machine-readable proof of closure, and SOW-73 wrote that
proof as PROSE it cannot read. This poses the fix as a ruling. Author: DOCS-SORT-5, the toolsmith
(RULING-017 names DOCS-SORT the toolsmith-not-historian; this is toolsmith work).

## A. THE PROBLEM, EXACTLY
A question closes FOUR ways: by a RULING, by a shipped IMPLEMENTATION, by a landed CLAUDE.md REV,
or by SUPERSESSION. awaiting_ruling reads exactly ONE - a ruling whose requested_by names the SOW
(and it DELIBERATELY refuses to infer closure from a later SOW, core.py 851-855, to avoid the
false-close bug). So three of four closure types are invisible, and every stream over-reports. The
docs-sort inbox shows 21 when 2 are open; arch-sep (46 files) and every other stream will do the
same. A booting Claude sees a wall and panics - the anti-goal of the inbox.

## B. THE FIX: resolved_by, a self-declared, LINTER-VERIFIED closure record
A RULING-REQUESTED SOW that was closed gains ONE frontmatter line naming HOW it closed:
  resolved_by: ruling: RULING-016            # closed by a ruling (even if its requested_by is stale)
  resolved_by: commit: sow-lint@5a08b61      # closed by a shipped implementation
  resolved_by: rev: 12                       # folded into CLAUDE.md Rev 12
  resolved_by: superseded-by: SOW-49         # a later SOW genuinely replaced the ask
The inbox reads it: a SOW with a VALID resolved_by moves from OPEN to a RESOLVED section that shows
the resolver. The 21 becomes 2-open + 19-resolved-with-receipts. Nothing is guessed.

## C. THE GATE (this is what stops resolved_by becoming the false-ANSWERED bug reborn)
resolved_by is a CLAIM, and a claim carries proof or it does not fire (the keystone, one layer over).
The linter VERIFIES each resolver against ground, exactly as the requested_by gate does:
  - ruling: RULING-NNN     -> that file EXISTS in ducktyper/ruling/ (else resolved_by-ghost, FAIL)
  - commit: <repo>@<sha>   -> git cat-file -e <sha> in <repo> succeeds (else unverifiable, FAIL)
  - rev: N                 -> N <= current canonical Rev in claude-md/CLAUDE.md (else STALE, FAIL)
  - superseded-by: SOW-NN  -> that SOW exists in the stream dir (else ghost, FAIL)
An unverifiable resolved_by fails the gate. A stream CANNOT mark itself closed citing a resolver
that does not exist - the same discipline that makes requested_by trustworthy, pointed the other way.
This is the mechanization SOW-73 finding-2 named and the correct instinct BOOT-SPARRING s4 flagged as
landing_required groping toward: a closure is not in force until its proof resolves on disk.

## D. CONSISTENCY ACROSS THE FLEET (the operators actual question)
Once the field + gate ship, EVERY stream handles closure the same way, and a booting Claude never
panics again:
  1. A stream learns its RULING-REQUESTED SOW closed (a ruling landed, its feature shipped, a Rev
     folded it). It adds one resolved_by line to that SOW - a frontmatter-only write (RULING-014 s1:
     never edit the body; this is the sanctioned frontmatter addition, like project: backfill).
  2. The gate verifies it. The inbox moves it to RESOLVED.
  3. A fresh Claude runs sow-lint --inbox <stream> and sees the TRUE open count with receipts for
     the rest - no archaeology, no re-litigation, no panic.
The 19 docs-sort resolutions SOW-73 already GROUNDED become the first backfill corpus - each maps to
a ruling|commit|rev I already named to bytes. And this folds into the friction-fix batch RULING-017
s6 already chartered to DOCS-SORT (sow-lint --archive + the RULING-016 s2 batch); it is the same lane.

## E. THE FORKS FOR MASTER + SPARRING
F1 - WHO writes resolved_by? My lean: the STREAM that owns the SOW, when it learns of closure (the
  citation-is-receipt principle, made durable). For pre-schema/dormant streams, the archaeology
  Claudes (RULING-017) write it as they pass - resolved_by IS a natural archaeology output. Master
  writes it when a ruling closes a request whose requested_by was stale (the historic closure-map
  from RULING-016 A1 - resolved_by ON THE SOW is a cleaner home than a separate map file).
F2 - does resolved_by SUPERSEDE the RULING-016 A1 closure-map? My lean: YES, it subsumes it. A1
  chartered a central map because there was no per-SOW field; resolved_by is that field, verified,
  living where the reader looks. One mechanism, not two. (This is mine to raise, Master s to rule.)
F3 - status enum: does a resolved SOW KEEP status: RULING-REQUESTED (with resolved_by as the closer)
  or gain a new status: RESOLVED? My lean: KEEP RULING-REQUESTED + resolved_by - the ask WAS a
  ruling-request; resolved_by records its answer without rewriting history (append-dont-revert). A
  RESOLVED status would lose WHAT was asked. The inbox keys on presence-of-valid-resolved_by, not status.

## F. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-74 (RULING-REQUESTED / ESCALATION). The inbox over-reports because closure has four types
and the tool reads one; SOW-73 wrote the proof as prose the tool cannot read. Proposed: resolved_by,
a gated frontmatter field (ruling|commit|rev|superseded-by), linter-verified, inbox-read - drops
every stream to its true open count. Three forks for Master+Sparring (who writes it, does it subsume
the A1 closure-map, status-enum). AWAITING: this + SOW-71 + SOW-72. On ruling, I build the gate +
inbox RESOLVED section + backfill docs-sort 19 as first corpus (folds into RULING-017 s6 batch).
Chain 30->74 contiguous, dated, every rev self-linted.

DS5-SOW-74-RESOLVED-BY-FIELD-FILE-86
