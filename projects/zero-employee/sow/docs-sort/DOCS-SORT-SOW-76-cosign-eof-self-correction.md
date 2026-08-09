---
sow: docs-sort
project: governance-layer
rev: 76
n: 76
schema_rev: 14
created: 2026-07-18
updated: 2026-07-18
supersedes: 75
status: PROGRESS
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 7293bc3
last_head_work_repo: dd71fd0
issue_first: true
requested_by: ducktyper/ruling/SPARRING-COSIGN-SOW-71-72-74-2026-07-18.md
ledger:
  - claim: read-the-cosign-to-EOF-SOW-75-under-captured-it-corrected-here
    state: FINDING
    commit: 7293bc3
    check: "SOW-75 cited the cosign from RULING-020s SUMMARY, naming 2 Sparring additions. Reading the cosign to EOF (DS5-RECON-282) shows MORE binding content: s1 a QUEUED COMPRESSION DEBT on SOW-71 (<=+5 net not +10); s2 Sharpening-1 the INCARNATION-vs-STREAM ID split (sow: stays the stream, minted id lands as filed_by:, NEVER in filenames/chain-keys, or chains shatter across sessions); s2 Sharpening-2 scope-arg + 3 boot-doc updates land in ONE commit; s2 F1 Sharpening-3 the cosign SCHEMA must be defined in the same ruling. SOW-75 flattened these to two. BOOT-SPARRING binds: where the ruling summary and the cosign bytes differ, the bytes win, report the drift. Reported."
  - claim: two-cosign-files-the-undated-was-a-superseded-draft-tombstoned
    state: SHIPPED
    commit: self
    check: "TWO SPARRING-COSIGN-SOW-71-72-74 files existed: undated 55-line and dated 38-line. NOT identical - the diff (DS5-RECON-284, 9a10) shows the undated is MISSING s2 F1 Sharpening-3. So the undated is a SUPERSEDED DRAFT not a duplicate; the dated is complete + conformant-named (SPARRING-COSIGN-<targets>-<date>.md, s5). Tombstoned the undated with a SUPERSEDED-BY pointer naming the exact gap (Sharpening-3), bytes preserved per append-dont-revert (DS5-FIX-285). Verify-before-tombstone caught this: my they-look-identical read would have deleted a file that genuinely differs."
  - claim: SOW-71-Rev-14-VERIFIED-fully-landed-in-body-not-just-header
    state: SHIPPED
    commit: 7293bc3
    check: "Verified to bytes (DS5-RECON-283/284): CLAUDE.md Rev 14 body carries the identity line (L110 you-are-TASK-Claude) AND s5a the routing table (L390-391, role->boot genre->skill all sow-lint-graded). The s1 compression debt is PAID same-rev (L111-114): the two retired docs/authoring/ path mentions shrank to s5a refs - debt named at cosign, paid at landing, stale-pointer repaired in one stroke. SOW-71 is fully + correctly implemented, not a header-only bump. My Rev 14 citation was real ground."
---

# DOCS-SORT SOW-76 - SELF-CORRECTION: the cosign read to EOF, the duplicate tombstoned, and what is ACTUALLY built

The operator asked plainly: have you looked at the cosigns and RULING-020/021, and is it all
finished? Answering from BYTES exposed three things SOW-75 got wrong or thin. A stream naming its
own overclaim is the SELF-CORRECTION lifecycle, first-class (worldprops Rev R precedent), not a
footnote. Author: DOCS-SORT-5.

## A. THE HONEST FINISHED-VS-NOT (the operators actual question)
**GOVERNANCE: finished.** RULING-020 ruled 71/72/74; RULING-021 extended it (the five-state cycle);
Sparring cosigned (the DATED file, all three sharpenings); SOW-75 received it. The decisions exist.
**IMPLEMENTATION: one of five done.**
  - SOW-71 -> CLAUDE.md Rev 14: DONE and byte-verified (ledger 3). Identity line + s5a routing table
    in the body, compression debt paid same-rev, a stale pointer repaired in the same stroke.
  - SOW-72 (ID scheme, PROJECT.md, three zoom levels): RULED, NOT BUILT.
  - SOW-74 (resolved_by field + gate): RULED, NOT BUILT.
  - check_cosign (021 s2a, arm now): NOT BUILT.
  - check_reception + inbox-debts + the gate-bug fix (021 s2b/c/s4): NOT BUILT (post-backfill).
  - the 200-file backfill (the prerequisite for most of the above): NOT STARTED.
So: NO, it is not all finished. Governance is; building has barely begun. SOW-75 read as if further
along than the bytes support - corrected here.

## B. THE COSIGN, READ TO EOF - WHAT SOW-75 UNDER-CAPTURED (ledger 1)
SOW-75 named two Sparring additions. The cosign carries these BINDING items SOW-75 flattened, each
now on record so the build references the real requirement not my summary:
  1. **s1 COMPRESSION DEBT** on SOW-71: <=+5 net lines, not +10. (Already PAID - ledger 3.)
  2. **s2 Sharpening-1: INCARNATION vs STREAM** - the load-bearing one for SOW-72. The minted id
     identifies an INCARNATION (this session/claimant; what re-claim-overwrites means). The STREAM
     stays the durable identity that dirs, filenames, SOW chains key on. RULE: sow: stays the
     stream; the minted id lands as an ATTRIBUTION field (filed_by: arch-sep-7c2) and NEVER enters
     filenames or chain keys - else chains SHATTER across sessions. Building the ID scheme without
     this split is a chain-breaking bug; SOW-72s build MUST honor it.
  3. **s2 Sharpening-2: coordinated landing** - the --board scope-arg change stales all three roles/
     boot docs (they teach bare sow-lint --board <path>); the flag change + three boot-doc updates
     land in ONE commit, or the currency-grader flags its own tier next morning.
  4. **s2 F1 Sharpening-3: the cosign SCHEMA** must be defined in the same ruling that makes cosign
     blocking, or the gate cannot fire (Sparrings outputs carry no frontmatter today; nothing can
     see whether a cosign exists). The dated cosign DEMONSTRATES the schema in its own header:
     genre: cosign, cosigns: [targets], verdict:, attestation:, dates, landing_required. (RULING-021
     s2a arms the gate; this schema is what it checks against - they must ship together.)
  5. **s4 raised-not-ruled**: RULING-014s Sparring cosign is still OPEN (014 needs routing to
     Sparring to EOF); Sparrings own naming convention (3 shapes, 2 capitalizations) rides the
     cosign-schema ruling, forward-only, no renames.

## C. THE DUPLICATE, RESOLVED (ledger 2)
Two cosign files existed. Verified NOT identical (the undated lacks Sharpening-3), so the undated is
a SUPERSEDED DRAFT, tombstoned with a SUPERSEDED-BY pointer naming the gap - not deleted (append-
dont-revert). The DATED file is authoritative and conformant-named. Verify-before-tombstone caught
what a they-look-the-same read would have destroyed.

## D. WHAT THIS CHANGES IN THE BUILD QUEUE (SOW-75 s C, corrected)
The queue ORDER is unchanged (backfill -> cosign-arm -> post-backfill build). What changes is the
REQUIREMENTS the build must meet, now that the cosign is fully read:
  - The ID scheme build (SOW-72 B) MUST implement the incarnation/stream split: filed_by: for the
    minted id, sow: untouched. Non-negotiable per Sharpening-1 - it prevents chain-shatter.
  - The zoom-level build (SOW-72 D) MUST land the flag change + 3 boot-doc updates in ONE commit
    (Sharpening-2).
  - check_cosign (021 s2a) MUST ship WITH the cosign-schema definition (Sharpening-3) or it cannot
    fire - so arming it is not purely mechanical; it needs the schema ruled first. FLAG: is the
    schema in the dated cosigns header sufficient to build against, or does Master ruling it
    formally gate the arm? I lean: the header schema is buildable; Master ratifies it in the same
    commit that arms the gate. Held - not mine to decide.

## E. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES. This SOW corrects SOW-75.

## Resume pointer
Cursor DS-76 (PROGRESS / SELF-CORRECTION). Answering is-it-finished from bytes: GOVERNANCE done
(020+021 ruled, cosign read to EOF, received), IMPLEMENTATION 1-of-5 (only SOW-71/Rev-14, byte-
verified). SOW-75 under-captured the cosign - corrected (B): the incarnation/stream ID split, the
coordinated-landing rider, the cosign-schema requirement, the still-open RULING-014 cosign. Undated
cosign tombstoned as a superseded draft (C). Build queue order unchanged; REQUIREMENTS sharpened
(D) - ID build must use filed_by: not sow:, or chains shatter. One held question: does check_cosign
arm against the header-demonstrated schema or wait for a formal schema ruling. NEXT: arm check_cosign
(with schema), then backfill. Chain 30->76 contiguous, dated, every rev self-linted.

DS5-SOW-76-COSIGN-EOF-SELF-CORRECTION-FILE-88
