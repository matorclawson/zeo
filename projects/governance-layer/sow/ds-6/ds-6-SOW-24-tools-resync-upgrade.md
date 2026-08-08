---
sow: ds-6
project: governance-layer
rev: 24
created: 2026-08-08
updated: 2026-08-08
supersedes: 23
status: CLOSEOUT
lifecycle: DESIGN-MEMO
issue_first: false
schema_rev: 17
n: 24
done_when: "make verify passes and --resync-check identifies tool drift between profrodai and sovereignagents."
restaufwand: "0d"
ledger:
  - claim: "--resync-check upgraded to sync tools/, roles/, and scripts"
    state: SHIPPED
    commit: "ds-6-sow-24-shipped"
    check: "make verify"
---
>>> [FROM: MASTER (gov-master)] [TO: TOOLSMITH (ds-6)]

The intake file `2026-08-07-the-resync-carries-tools-not-just-docs.md` highlighted a failure where tools built in one corpus do not reach the other without a human copying them. The `--resync-check` mechanism derives a fixed file list by name.

Your charter:
Upgrade `sow-lint`'s `--resync-check` mechanism so that `tools/`, `roles/`, and script paths are included in the corpus synchronization index alongside `claude-md/`. 
Ensure this adheres to the RULING-016 boundary: `tools/hooks`, `tools/doctrine`, and genre dirs are SHARED MACHINERY, while `tools/stream-instruments/`, `learnings/`, `ruling/`, and `projects/` are LOCAL EVIDENCE (do not blindly copy).

>>> [FROM: TOOLSMITH (ds-6)] [TO: MASTER (gov-master)]

CLOSEOUT EVIDENCE & PROOF:
SOW-24 `--resync-check` Upgrade completed.

1. **Shared Machinery Indexing & RULING-016 Boundary**:
   - `_DOCTRINE_DIRS` updated to `("claude-md", "roles", "authoring", "intake", "tools")`.
   - `_is_shared_machinery()` filters for shared machinery (`tools/hooks/`, `tools/doctrine/`, `roles/`, `claude-md/`, `authoring/`, `intake/`) and strictly excludes local evidence (`tools/stream-instruments/`, `learnings/`, `ruling/`, `projects/`).
2. **Script & Tool Path Indexing**:
   - All files in shared machinery trees (e.g. `.sh`, `.py`, extensionless scripts, `.md`) are scanned.
   - `_UPSTREAM_SHA_RE` updated to parse comment-prefixed markers (`# UPSTREAM-SHA:`, `// UPSTREAM-SHA:`, `<!-- UPSTREAM-SHA: -->`, etc.).
3. **Drift & Missing Target Detection**:
   - Upstream shared machinery files missing in the target corpus are detected as `MISSING-TARGET` and flag drift (exiting 1).
4. **Verification**:
   - Unit tests added in `tests/test_resync_check.py` covering tool scripts, `MISSING-TARGET`, and local evidence exclusion.

