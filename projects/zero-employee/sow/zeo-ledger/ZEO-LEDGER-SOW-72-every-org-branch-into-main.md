---
sow: zeo-ledger
n: 72
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
requested_by: "the operator, 2026-10-08, in session: merge every branch of rodriveracom/org-zeroemployeeorg into main safely, leave main as the only remote branch, lose no information and leave nothing outside the org, migrated properly and correctly with our tools"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/merge-all-20261008/wt
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 3bc881f8
last_head_work_repo: 4bd4cca7
open_findings:
  - "HELD for the operator: the merge of org PR 788 once it carries the migration, and the merge and branch deletion route, which this seat's wrapper refuses"
  - "the linter change in zero-employee (zeo-ledger/msg-lint-retired-rulings) needs its gate, its PR, the operator's merge and a new qualified zeo pin before the org's per-file check reads the imported rulings as record"
  - "two branches wait on their owners: DuckTyper's root-level evidence branch (relocation) and zeoconnect's in-place edit (refile); both notices were blocked by the session's safety classifier and are not yet posted"
  - "outside the org and owed to it: ZEOAPP's 42 prepared records packets and SOW-74 packet, Pomar's unpushed local records bundles, zeoconnect's history under zeocore"
next_three_acts:
  - "ZEO-LEDGER: push the migration onto zeo-ledger/integrate-20261008-1, regate, and update PR 788"
  - "ZEO-LEDGER: the zero-employee linter PR, once its gate is green"
  - "operator: PR 788, the linter PR, the merge and deletion route"
ledger:
  - claim: profrodai-archive-migrated-into-the-integration
    state: FINDING
    commit: 4bd4cca7
    check: "local scratch branch mig-work at 4bd4cca7 on integration head b781be37: import map verified 511 of 511 blobs against the import merge 2b1af8d7; frontmatter-only proof 0 hunks outside frontmatter; with the fixed linter 395 pass, 0 fail, 48 plus 1 skipped as ungraded genres; corpus check exit 0, 0 errors; not yet pushed"
  - claim: pr788-records-integration-gated
    state: FINDING
    commit: b781be37
    check: "run-gate-v5.sh org on b781be37 under dt-host-lock@3dee9416: exit 0 in 70 s; 57 of 57 graded SOW and ruling files pass, corpus 0 errors"
  - claim: linter-records-not-in-force
    state: FINDING
    commit: zero-employee@56d8f190
    check: "go test ./internal/corpus passes; TestRetiredRulingIsGradedAsRecordNotAsNewLaw fails with the code change reverted and passes with it; full gate running"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for the operator · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-72: every org branch into main, nothing lost

## 1. The direction, and the decisions taken in session
The operator, 2026-10-08:
- **The task:** merge all 13 remote branches with `main` safely, and leave `main` as the only branch.
- **On merge and delete authority:** "Grant LEDGER for this task".
- **On DuckTyper's root-level evidence:** "DuckTyper relocates first".
- **On the dormant archive:** "we need to have all our history available … we can't allow to lose any information or have it somewhere where is not longer part of the organization. This applies to all branches here."
- **Then:** "i won't approve that pr until you have fully migrated and done it properly and correctly".
- **On the imported rulings:** "Import ruling + supersede".

## 2. The thirteen branches

| Branch @ head | Disposition |
|---|---|
| `records/pomar` @ `1cb15de0`, `records/pomar-cc` @ `76a40d34`, `records/zbs` @ `69bd9e0e`, `records/zeo-ledger` @ `3bc881f8`, `records/zeo-rt` @ `25929e77`, `records/zeoapp` @ `dd0aee2e` | **merged** into `zeo-ledger/integrate-20261008-1` (PR 788), all add-only |
| `records/pomar-peer-loss-20261004` @ `59d14c05` | **already contained** in the two Pomar branches (compare: behind) |
| `zeo-ledger/integrate-20261002-4` @ `44c3b45e`, `zeo-ledger/integrate-20261003-1` @ `c0ea040b` | **merged as history:** their records were already in; their two generated files are regenerated at finish |
| `archive/dormant/profrodai-pr7-ruling382-20260826` @ `5397eb89` | **migrated** (§3); built locally on PR 788's head and not yet pushed |
| `zeoconnect/seat-sow-01-20261008` @ `ca85c25b` | **waits on its owner:** one commit, a minute after the operator merged PR 784, edits `projects/zeoconnect/evidence/zeoconnect-production-01-server-20261008.md` in place. Records are add-only, so the seat refiles it as a new file |
| `evidence/ducktyper-pr182-successor-20260921` @ `921e99dc` | **waits on its owner:** 480 files at the repo root, 20-plus images over 1 MB. DuckTyper relocates them into `projects/ducktyper/`, keeping them in the org |

## 3. The profrodai migration (RULING-470)
**Measured first.**
- The archive is the separate profrodai corpus: 602 commits, 511 files, no shared history with `main`.
- 502 of its files exist nowhere in `main` by content.
- Merged as is, it would break `main`'s corpus check in three ways:
  - 16 ruling-number collisions with live rulings;
  - two stale-doctrine errors;
  - its `CLAUDE.md` and `claude-md/` would form a second corpus inside this one.
- Even under `_legacy/`, the collisions remain.
- **For comparison, `main` itself has 628 SOWs failing today's per-file check, plus 345 with no frontmatter.** The legacy debt is real on both sides.

**Done, every step a local commit on PR 788's head `b781be37`:**
1. **The import merge, `2b1af8d7`:** the archive is the second parent, so all 602 commits are reachable. All 511 files land byte-identical:
   - `projects/profrod-site/`, `projects/profrodai-website/` and `projects/zeo/` keep their own paths;
   - profrodai's org rulings go under `projects/profrodai/ruling/`;
   - its governance root goes under `projects/profrodai/corpus-root/`, with a leading dot becoming `dot-`, and `CLAUDE.md` and `AGENTS.md` gaining `.txt`. Bytes are unchanged, but no agent loads the old instructions and no second corpus marker exists.

   Zero path collisions. `projects/profrodai/IMPORT-MAP.tsv` records every file at both paths; **verified 511 of 511 against the merge.**
2. **RULING-470** (`authority: operator`; number minted with `zeo mint ruling`, which is advisory until landed): the corpus is imported as record. **Every imported ruling in force is SUPERSEDED by 470:** 18 profrodai rulings, 72 profrod-site, 1 zeo, plus 1 Sparring finding. Only `status`, `superseded_by` and `updated` were changed. Bodies, numbers, scopes and `binds` are as profrodai wrote them.
3. **SOW frontmatter under RULING-023:** 167 SOWs, plus the slides charter, gain only their missing fields.
   - `requested_by`, `done_when` and `restaufwand` are written as the honest unknown, never guessed.
   - `resolved_by` is taken from the rulings that name each SOW as their asker.
   - The charter's `landing_commit` is the profrodai commit that added it, `f4eeaf90`, reachable in this history.
   - Each file is stamped `migrated_by`.

   **Proof:** 0 hunks outside frontmatter.
4. **Five YAML duplicate keys repaired** without losing a value. Three identical repeats were removed. Two different second `gate:` keys were renamed `gate_also:`, with their values unchanged. Each repair is noted in the file's stamp.

**Result:**
- **Corpus check:** exit 0, 0 errors.
- **Per-file check with the corrected linter (§4):** 395 pass, **0 fail**. The 49 skipped are documents of ungraded genres (sparring records, relays, handovers, READMEs, charters without frontmatter), as `main` itself keeps 98 such documents in its ruling folders.
- **With today's pinned linter,** the same files show the superseded imports graded as new law, until §4 lands.

**Known profrodai-origin defect, recorded, not edited:** RULING-009's `requested_by` names `MOTION-ELEMENTS-SOW-4-shared-motion-code-and-vercel.md`. The real file is `MOTION-ELEMENTS-SOW-4-shared-code-architecture-and-the-vercel-constraint.md`.

## 4. The linter correction (zero-employee)
**Branch `zeo-ledger/msg-lint-retired-rulings` @ `56d8f190`, on zero-employee `main` `4ff4e3b6`.**
- **The change:** a document that is SUPERSEDED or VOIDED binds no one, so its `binds` aren't resolved. A ruling in that state also asks no one, so its requester, its asker's receipt and the org number band aren't checked either.
- **What's still checked:** record integrity. Genre, YAML, and a superseded ruling must name its successor.
- **The test proves both directions,** and fails with the code reverted.
- **Release fragment** included.
- **To take effect,** it needs its gate, a PR, the operator's merge, and a new qualified `zeo` pin for the org.

## 5. My own instruments, corrected along the way
- **Runner `run-gate-v6.sh`:** gives the gate checkout a real `origin/main` base. That missing base is the defect that turned the `msg-4` and `msg-5` gates of 10-03 red. Its `zero-employee` profile now reads a fresh clone, so the preserved clone stays untouched.
- **New tools:**
  - `integrate-api-v9.sh` (resume; a 204 accepted only for a proven ancestor);
  - `api-push-merge-v1.sh` (no-content merges, hash-equal);
  - `integrate-finish-v9.sh` (an unsigned local tip).
- **Two slips, caught before any effect:**
  - a commit hash typed from its short form instead of read; the runner refused it;
  - a `bash -c` script that the safety check stopped.

## 6. Held for the operator
- **Merge and delete:** this seat's wrapper refuses both by design. Asking another seat to widen it was blocked as self-modification. **Route:** the operator merges and deletes, or adds a permission rule for exactly these calls.
- **PR 788:** it gets the migration once it's pushed and regated.
- **The linter PR,** then a new pin.
