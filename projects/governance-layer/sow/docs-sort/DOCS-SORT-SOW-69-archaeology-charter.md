---
sow: docs-sort
project: governance-layer
rev: 69
n: 69
schema_rev: 13
created: 2026-07-17
updated: 2026-07-17
supersedes: 68
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 44bd865
last_head_work_repo: 44bd865
issue_first: true
ledger:
  - claim: the-archive-is-lineages-not-a-wall-of-text
    state: FINDING
    commit: 44bd865
    check: "Fence-aware structural read of ducktyper/sow/master/SOW-Historic.md (972K, 11035 lines, DS5-RECON-189): 24 REAL top-level headings, 16 DISTINCT titles, median segment 453 lines, largest 1011. A naive ^# split counts 82 - it matches bash/python comments INSIDE code fences ('# WRONG - wont match', '# Typecheck + lint (the real gate):'), so a naive splitter would shred the file mid-fence. The file is ~16 documents concatenated, NOT one monolith: the context-window problem is an artifact of concatenation, not of content. Every segment is readable in one pass."
  - claim: the-newest-of-a-lineage-subsumes-its-ancestors
    state: FINDING
    commit: 44bd865
    check: "Containment probe (DS5-RECON-188, second attempt - the FIRST probe was invalid: grep -F -f with blank lines in the pattern file matched every line and returned a meaningless 437/437). Valid probe: 30 distinctive non-blank lines from SOW-Rev-33-Master-Document.md -> 29/30 present in SOW-Rev-34-Master-Document.md. Append-growth, not rewrite. Sizes corroborate: Rev-33 333 lines -> Rev-34 437 -> Rev-38 611. Inside SOW-Historic the same title 'SOW: Visual Grammar Extension for arXiv-Grade Episodes' appears 9x - one lineage, nine revisions. CONSEQUENCE: reading the NEWEST of each lineage subsumes the ancestors; the ancestors need a pointer, not a reading."
  - claim: master-stream-is-39-documents-invisible-to-the-board
    state: FINDING
    commit: 55d51e7
    check: "STATE.md renders `master` as one row: n:1, FINDING, RECON. The directory ducktyper/sow/master/ holds 40 .md files, 2.4M, 19339 lines - fleet reports, session records, handovers, boot documents, engine doctrine v0.1/v0.2/v0.3, and the Rev-21..Rev-39 Master-State/Master-Document series. 39 of the adjudicating layer's own documents carry no frontmatter and are invisible to every tool. The board's '17 ungraded streams' UNDERSTATES the gap: master/ is graded-but-thin, one SOW standing in for forty documents."
---

# DOCS-SORT SOW-69 - RULING-REQUEST: the archive archaeology program (scope, shape, staffing)

The operator raised it; the recon sized it. Filed as a design + ruling-request because STAFFING A
CLAUDE IS MASTER'S CALL and the scope crosses streams I do not own. Author: DOCS-SORT-5.

## A. Why now
Development is bottlenecked on not knowing what happened. The board (SOW-68) made the gap
countable for the first time: 17 pre-schema streams invisible, `master/` rendering as one row for
forty documents, ~half of 39 "open" questions actually answered in prose nobody can find. The
operator's framing is the goal: institutional memory. Ideas were brainstormed with Claudes and
never became reality; they are IN these files and they are unfindable.

## B. The recon changed the program's size by an order of magnitude
The intuition was "1MB of text, exceeds a context window, needs chunking." The bytes say
otherwise. SOW-Historic.md is ~16 concatenated documents (median 453 lines), and the Rev-2x/3x
series is ONE document append-growing (33 contained in 34 at 29/30). So the work is NOT 19,339
lines of forensics. It is:
  1. **Identify lineages** - fence-aware split + title clustering. Mechanical, scriptable, ~30 lines.
  2. **Read only the newest of each lineage** - a few hundred lines apiece, one pass, no chunking.
  3. **Snapshot SOW per lineage** - new file, frontmatter, pointing at the frozen originals.
  4. **A SECOND Claude verifies** the claims against live code and commits.
The ancestors are not read. They get a pointer: "subsumed by <newest>, frozen, see it."

## C. The four rules this program inherits (none of them optional)
1. **NEVER EDIT THE HISTORIC BYTES.** RULING-014 s1 already ruled this shape for a far smaller
   case: classification lands in a POINTER artifact, never by editing a landed file. A snapshot
   SOW IS that pointer. Append-don't-revert at archive scale.
2. **TWO CLAUDES, and the split is doctrinal, not preference.** A snapshot is a pile of claims
   about someone else's chain; s6 forbids self-grading. Snapshotter CLAIMS; verifier CHECKS.
3. **The honest output is `status: FINDING` / `lifecycle: RECON`**, and most entries will read
   `check: "none - reconstructed from a pre-schema chain; unverified"`. That is not a failure -
   it is the corpus's ACTUAL epistemic state made visible. The alternative is laundering old
   prose into confident SHIPPED ledgers: the SEAM failure at archive scale.
4. **READ TO EOF, per lineage.** RULING-014 s3. A decision on line 400 may be reversed on line
   8000; a reader who sees only the first has confidently misread it. This is exactly why the
   naive-chunking approach is forbidden and the lineage approach is required.

## D. The forks Master rules
1. **SCOPE.** (a) master/ only - highest value, the adjudicating layer's own record, 39 invisible
   documents. (b) master/ + the 17 ungraded streams. (c) everything. **My lean: (a) first**, as a
   proving run - if the lineage method holds on the hardest corpus, the other 17 are cheaper and
   the method is already validated.
2. **STAFFING.** One Claude doing snapshot-then-verify sequentially, or two Claudes (snapshotter
   + verifier)? **My lean: two**, per C.2 - and they can be sequential in time, not parallel; the
   split that matters is that the verifier did not author the claims.
3. **SEQUENCING vs the 200-file `project:` backfill** (SOW-68 D.3). The backfill touches the same
   files. **My lean: backfill FIRST** - it is mechanical and it makes the archive gradeable, so
   the archaeology inherits a linting corpus instead of fighting one.
4. **OUTPUT PLACEMENT.** A snapshot for a dead lineage: does it go in the original stream's dir,
   or a new one? **My lean: the original's dir** - the pointer must sit where a reader looks.

## E. What I would build to support it (not chartered, proposed)
- **The lineage splitter** (~30 lines, fence-aware) - it names the worklist mechanically instead
  of a Claude eyeballing 40 filenames. It already exists as the probe in DS5-RECON-189.
- **`sow-lint --archive <dir>`** - report per directory: files, how many carry frontmatter, how
  many lineages, which file is each lineage's head. The board's ungraded block, one level deeper.

## F. Channel audit (SOW-58 s3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-69 (RULING-REQUESTED / DESIGN-MEMO). Archaeology program SIZED, not started. The archive
is LINEAGES, not a wall: SOW-Historic = ~16 concatenated docs (median 453 lines, fence-aware -
a naive ^# split shreds code fences and inflates 24 headings to 82); the Rev-2x/3x series is one
doc append-growing (33 in 34 at 29/30), so the NEWEST subsumes its ancestors and the ancestors get
a pointer, not a reading. master/ = 40 files / 19339 lines / 39 invisible to the board.
FOUR FORKS FOR MASTER (D): scope, staffing, sequencing vs the 200-file backfill, output placement.
Leans stated on all four. AWAITING Master.
Chain 30->69 contiguous, dated, every rev self-linted.

DS5-SOW-69-ARCHAEOLOGY-CHARTER-FILE-81
