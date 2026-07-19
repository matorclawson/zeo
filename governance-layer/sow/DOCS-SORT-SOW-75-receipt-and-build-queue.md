---
sow: docs-sort
project: governance-layer
rev: 75
n: 75
schema_rev: 14
created: 2026-07-18
updated: 2026-07-18
supersedes: 74
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 02a9572
last_head_work_repo: dd71fd0
issue_first: true
requested_by: ducktyper/ruling/RULING-020-governance-round-71-72-74.md, ducktyper/ruling/RULING-021-the-full-ruling-lifecycle.md
ledger:
  - claim: RECEIPT-cite-RULING-020-and-021-the-reception-mechanism-021-itself-defines
    state: SHIPPED
    commit: 02a9572
    check: "RULING-020 ruled SOW-71 (->CLAUDE.md Rev 14), SOW-72 (ID scheme + 3 zoom levels + org-scope home forward-only), SOW-74 (resolved_by APPROVED, 3 forks per my leans + 2 binding Sparring additions: operator: resolver, RESOLVED-BY-SUPERSESSION audit section). RULING-021 made a ruling a five-state CYCLE (FILED/COSIGNED/DELIVERED/RECEIVED/CLOSED), reception = a bound stream citing RULING-NNN. This SOW IS my citation of both, in claim context per 021 s2d (not a bare list) - the RECEIVED state for docs-sort, which 021 binds. RULING-016 A1 central closure-map SUPERSEDED by resolved_by (020 s8, my F2 lean). Read to EOF: 020 (02a9572), 021 (this turn), the cosign (0d7606b)."
  - claim: gate-bug-diagnosed-to-bytes-the-DS-credit-in-RULING-021-s4
    state: FINDING
    commit: dd71fd0
    check: "RULING-021 s4 credits DS to diagnose the check_requested_by ghost-WARN-on-RULING-020 bug. Diagnosed (DS5-DIAG-274/275/276): NOT extraction - the parse is clean, all 3 stems match iter_sow_files corpus (DIAG-274 proved the corpus contains them; DIAG-275 proved bare_path.match + stem extraction correct). The bug is at the CALL SITE core.py 361-369: on a SINGLE-FILE lint, _stems is built from iter_sow_files(root) but root for sow-lint <one-file> is not the sows repo, so the corpus is empty/partial and every requested_by stem reads ghost. The board (check_answered, whole-repo walk) resolves them correctly - hence the two-checkers-opposite-verdicts 021 s4 names. Master root-caused it identically (root-relative vs cwd split). FIX: single-file lint must discover the repo root (the claude-md/CLAUDE.md walk already added for --inbox 0.7.3) so the gate always compares against the full corpus. Per 021 s4 the fix RIDES the (a)/(b) build - not shipped standalone."
---

# DOCS-SORT SOW-75 - DECISION-RECORD: receipt for RULING-020 + 021, the gate-bug diagnosis, and my ruled build queue

RULING-020 and RULING-021 landed this session and both bind docs-sort. This SOW is my RECEIVED-state
citation of both (RULING-021 s2b: the citation IS the receipt), records the gate-bug diagnosis
RULING-021 s4 chartered to me, and locks my build queue to the sequence three rulings fix - NOT mine
to reorder. Author: DOCS-SORT-5, the toolsmith. This records decisions; it opens no new fork except
the one interim question in section D, which I POSE, not decide.

## A. WHAT LANDED (nearly everything posed this session is now ruled)
- **SOW-71 -> CLAUDE.md Rev 14** (RULING-020 s1): all three deltas folded (identity line, roles
  pointer, routing table). schema_rev bumps to 14; this SOW is the first authored against it.
- **SOW-72 ruled** (s2/s3/s4): mnemonic-stable ID scheme + ownership (Sharpening 1 binding); three
  zoom levels with REQUIRED scope arg (Sharpening 2); org-scope home ruled (a)+(b) FORWARD-ONLY -
  new org rulings go top-level, landed ones stay at their paths (016 s5 governs). Per-stream view
  BLOCKED on backfill, as I filed and Master ruled.
- **SOW-74 resolved_by APPROVED** (s7): all three forks per my leans, PLUS two binding Sparring
  additions - a fifth resolver operator: <sow-path> (gate checks the SOW exists, semantic half
  human), and superseded-by closures render in their own RESOLVED-BY-SUPERSESSION inbox section for
  sampled audit (the one self-serving resolver stays visible).
- **RULING-016 A1 central closure-map SUPERSEDED by resolved_by** (s8 / 016 A2): my F2 lean adopted -
  one verified per-SOW field, not a separate map. A1s forward-binding (0.6.0 requested_by gate) STANDS.
- **RULING-021: a ruling is a five-state CYCLE** - FILED / COSIGNED (org-scope: Sparring RATIFY|VETO|
  MODIFY, or Master waiver) / DELIVERED / RECEIVED (a bound stream cites it) / CLOSED (cosigned AND
  received). Reception is now byte-enforced, not doctrine.

## B. THE GATE BUG (RULING-021 s4, diagnosed - ledger 2 carries the bytes)
check_requested_by ghost-WARNed RULING-020s three CORRECT paths while the board resolved them
ANSWERED - two checkers, opposite verdicts. Root cause: the CALL SITE (core.py 361-369) builds the
stem corpus from a single-file lints root, which is not the sows repo, so the corpus is empty and
every stem reads ghost. The board walks the whole repo and is right. Master root-caused it
identically. The fix is the SAME repo-root discovery already shipped for --inbox (0.7.3): a
single-file lint must find the repo before building the corpus. Per s4 it RIDES the (a)/(b) build.
Interim: a requested_by-ghost WARN on a board-resolved path is KNOWN-FALSE-POSITIVE (021 s4, ruled).

## C. MY BUILD QUEUE, FIXED BY RULING (017 s3 + 020 s3 + 021 s5 - I do NOT reorder this)
1. **The 200-file project: backfill FIRST** (RULING-017 s3, armed; 020 s3 confirms the per-stream
   view is blocked on it). Mechanical field-write; hands every later build a gradeable corpus.
2. **Arm check_cosign** (021 s2a) - built in 020 s5, ARMED by 021s ratification. Org-scope ACTIVE +
   no landed cosign + no waiver -> gate. Verdict enum RATIFY|VETO|MODIFY. This may proceed now.
3. **AFTER backfill, as ONE build** (021 s5, layer 5): the gate-bug fix (s4) + check_reception (s2b:
   grep each bound streams post-created SOWs for RULING-NNN; absent -> IN-FORCE-UNRECEIVED per
   stream) + inbox opens with a streams UNRECEIVED rulings (s2c: debts-first at boot). resolved_by
   (020 s7) builds here too - same corpus-aware pass. The 13 ANSWERED-maybe-unread rows + the 19
   SOW-73 dispositions are the first backfill corpora.

## D. THE ONE INTERIM QUESTION I POSE (not decide)
RULING-021 s4 rules the ghost-WARN KNOWN-FALSE-POSITIVE *until fixed*, and sequences the fix into the
post-backfill build. So every org-scope ruling filed in the interim gets a false ghost-WARN. It is
classified-harmless, but a standing false-WARN is the cried-wolf risk (a checker readers learn to
ignore). OPTION: pull JUST the root-discovery fix forward now (small, isolated, the --inbox walk
already exists - it only needs wiring into the single-file lint path), leaving check_reception for
after the backfill as ruled. This does NOT reorder the reception build; it de-risks the interim. But
it IS a deviation from s4s "rides the (a)/(b) build," so it is Master s / operator s call, not mine.
My lean: pull the root-fix forward - it stops false WARNs on every ruling filed before the backfill
completes, and it is the exact code already written for --inbox. But I hold pending the ruling.

## E. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-75 (PROGRESS / DECISION-RECORD). RULING-020 + 021 received (this SOW is the citation).
Nearly everything posed this session is ruled: SOW-71 (Rev 14), SOW-72 (ID/zoom/org-home), SOW-74
(resolved_by + 2 Sparring additions), 016 A1 superseded by resolved_by. Build queue FIXED by ruling:
(1) backfill FIRST, (2) arm check_cosign [may proceed now], (3) post-backfill ONE build = gate-fix +
check_reception + inbox-debts + resolved_by. OPEN interim question (section D): pull the root-
discovery fix forward to kill interim false-WARNs? My lean yes; HELD for Master/operator. NEXT: arm
check_cosign (allowed now), then the backfill. Chain 30->75 contiguous, dated, every rev self-linted.

DS5-SOW-75-RECEIPT-AND-BUILD-QUEUE-FILE-87
