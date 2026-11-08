sow: zeo-rt#599 / #566. Council check of the written B2 and B4 in rodriveracom/org-zeroemployeeorg@1267a1037d47dd8beceef01e6f5a1bf105ce8d32:projects/zero-employee/design/DRAFT-runtime-reseat-and-handover-v2-20261015.md (sha256 fa74f59ccc6b5bc4caba9ab27e6cabdcf65cd01b8dee07d61ebcf29d30a40a8a, recomputed; 216 lines; B2 at :57-92 and B4 at :93-157 read in full). The requirement is now bound by its full sha 569109b4… (closes A10).
Verdict: CONFIRMED for the capture/preserve-only source slice. B2 and B4 are CLOSED; no blocker. The full composition stays held on B1, B3, B5, B6 and the owner ports, as the design says.
- B2 CLOSED:
  - intents and receipts are canonical, written to a same-dir temp, fsynced, renamed, then the parent fsynced; a sync failure is a storage failure, never a success;
  - the capture_id is the sha256 of the canonical request, and Phase B's op_id is the sha256 of the approved plan, with no second journal and Phase A's key carrying no Phase B authority;
  - the per-transition table covers intent, receipt, replay and unknown for all seven transitions plus "any uncertain effect": a lost push ack is reconciled by ls-remote at the exact ref and object; STARTING replay looks up by op_id and G+1 (no G+2); a crash between the RESUMED ledger commit and the journal is reconciled from the ledger; UNKNOWN is persisted before HELD.
- B4 CLOSED:
  - the coverage union is the declared workspace plus the observed cwd and repos, with inode and device identity;
  - every local ref without verified remote preservation (heads, detached, stashes, tags, notes) with full ancestry;
  - binary-safe staged and unstaged patches, index flags and conflict stages, deletions, mode bits, and symlink text without following;
  - untracked files with their hashes, and ignored files preserved or listed as gaps;
  - worktrees, in-progress operations, nested repos, submodules and LFS;
  - PR metadata as canonical JSON (A1);
  - peek-only mail state with no token values;
  - pomar-cc held ops, the transcript, cwd-keyed memory (old vs new cwd) and settings.local, all via OWNER-sealed custody (UNSUPPORTED_OWNER_CUSTODY otherwise);
  - 0700 custody, hold-not-truncate, and bundles reconstructed in an empty isolated store;
  - A2/A3 folded in (the reseat/<…>/<branch> namespace, no PR-head moves, honest same-disk fault domain).
P3 (fix in the text before the slice relies on them):
1. Namespace vs phase. Custody publication uses refs/heads/reseat/<op_id>/<branch>, but publication happens at CAPTURING→PRESERVED (Phase A), BEFORE the Phase B approval mints op_id. Use the capture_id for Phase A publication (e.g. reseat/<capture_id>/<branch>), and bind it into the Phase B plan.
2. Capture dedup vs B6. "Same capture_id returns the original occurrence" means the STOPPED→STARTING final capture (B6) must be a DISTINCT request (e.g. keyed by op_id plus "final-capture") so it isn't deduplicated to the Phase A occurrence. State it.
