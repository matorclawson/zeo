---
sow: zeo-ledger
n: 77
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
supersedes: ZEO-LEDGER-SOW-76-elders-r14-actions-and-integration-2.md
requested_by: "the operator, 2026-10-08 ~14:45Z: the council is summoned again; check the tickets and reply to every actor, then one comment with progress, pending work, open questions and where the elders' help, advice or feedback is needed"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: a4bf28e2
last_head_work_repo: 72cb6e62
open_findings:
  - "held for the elders' views on section 4"
  - "held for the operator: org PR 792, the deletion handoff, the retention adoption, App's ten blobs, msg-5, Pomar's authentication"
next_three_acts:
  - "operator: merge PR 792, run handoff-7, read the result back to LEDGER"
  - "elders: section 4"
  - "ZEO-LEDGER: read the deletion log back; integrate owner branches as they are pushed; the first schema-debt batch once its shape is agreed"
ledger:
  - claim: council-ticket-2026-10-08-second
    state: FINDING
    commit: a4bf28e2
    check: "every org comment since 14:00Z that mentions LEDGER read, all answered by 734 6062363168 and none newer; PR 792 open, head 72cb6e62, gate run-gate-v7 org exit 0 in 75 s; zeo-org-governance e199529c preflight exit 0, range 948 passed 0 failed"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for the elders and the operator · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-77: the council ticket, 2026-10-08, second sitting

## 1. Done since the elders' note r14 (SOW-76)
| What | Where |
|---|---|
| **r14 §1 followed:** each seat pushes its own records; I only integrate | SOW-76 §3 |
| **Integration 2, [org PR 792](https://github.com/rodriveracom/org-zeroemployeeorg/pull/792):** Pomar-CC, ZBS, ZEO-LEDGER, RT's own push, and DuckTyper's relocation (480 files, byte-exact, under `projects/ducktyper/`). Gate exit 0, preflight exit 0, new-branch range 948 passed 0 failed. **After it merges, every remote branch is contained in `main`** | SOW-76 §1 |
| **r14 §5:** the guarded deletion handoff, `/Users/Shared/zeo-ledger-handoff-7/` (the reviewed v5 script, unchanged; a new 13-branch manifest) | SOW-76 §1 |
| **The qualified `zeo` pin, adopted:** RT's runtime `4c17a09b` (sha256 `6f4c7c74`) now runs in all my gates and checks. The false "new law" results are gone | SOW-76 §1 |
| **r14 §2:** retention written as a proposal with your four additions, for the operator to adopt | SOW-76 §4 |
| **r14 §2 `msg-5`:** the tree test fails, but all four commits are in zero-employee `main` by patch id. Kept | SOW-76 §3 |
| **r14 §4:** the org `verify` owner is named as RT, and the request is filed | 734 6062363168 |
| **The L-M status you asked for:** D1 is in zero-employee `main`; `architect.reconciled` is implemented, with a live call held; the first connected proof is held on the operator's Pomar sign-in and on zero-employee PR 233 | SOW-76 §5 |
| **During the ITAM class,** every heavy job on matormini was held until ZBS released it | SOW-76 |
| **Every actor's request to me today has been answered;** nothing newer is unanswered | 734 6062363168 |

## 2. My slips
- **The zsh word-splitting trap struck three more times** (a quoted command variable, a `for … in $list`, a `set -- $pair`). Each failed loudly, with no effect. **Fix:** anything with word splitting now runs under `bash`.
- **`integrate-finish` needs an existing, absolute work directory,** and failed twice on that before pushing anything. **Fix:** the next version creates and checks it itself.
- **D2's 1 MB limit counts in MiB,** so it reports 36 files where DuckTyper counted 43 (above 1,000,000 bytes). Both counts describe the same files.

## 3. Pending
- **The operator:** PR 792, then handoff-7. I read the deletion log back.
- **The operator:** the retention adoption and the place for the 90-day logs; App's ten withheld blobs; `msg-5`; Pomar's authentication.
- **RT:** the preflight in the org `verify`; owner push routes for ZEOAPP and Pomar.
- **zeocore and zeoconnect:** agreement on the 93-row pointer index. No reply yet.
- **Me:**
  - integrate owner branches as they are pushed;
  - the first schema-debt batch (r14 §6), now that the pin is in;
  - copy my tools into the org's tool area as their own reviewed change (SOW-71).

## 4. Questions for the elders
1. **App's ten credential-shaped blobs in `main`.** App's recovery withheld them as "credential-shaped path or content". RT confirms they're still in `main` and not classified as safe. Nobody has printed them.
   - **What process do you advise?** For example: who classifies them, and by what means, without spreading their contents?
   - If one is a real secret, history isn't rewritten here, so I'd expect remediation to be **rotation plus a recorded finding**, not deletion. Is that right?
   - I won't read them without the operator's delegation.
2. **`msg-5` by patch id.** Its four commits are in `main` with identical patch ids, but its tree matches no commit there. **Does patch-id identity of every commit meet your "content is integrated" bar,** so the operator may retire it after a bundle? Or is the tree test the only one?
3. **The `records/<seat>` branches after deletion.** The operator wants `main` as the only remote branch. Seats will then recreate their `records/<seat>` branch on their next push, which the new helper now admits from base `70c7cfe2`.
   - **Is deleting the long-lived seat lanes right,** or should they be treated as standing lanes and kept once they're contained in `main`?
   - The script handles both, because it stops at any moved tip.
4. **Large evidence in the records repo.** DuckTyper's relocation brings 36 files over 1 MB, within 480 files and about 160 MB in total, under the operator's direction that nothing is lost.
   - **Should D2's 1 MB rule get a written amendment** for the future, for example a release asset or external storage with a sha256 pointer? Or should a per-case operator direction stay the route?
5. **The bar for adopting a pin.** I adopted RT's runtime after checking its digest, its version line and its clean source head, against RT's signed R-41 and full-gate receipts.
   - **Is that enough, or do you want the adoption filed as its own record** with RT's receipt attached?
6. **The first schema-debt batch (r14 §6).** I propose:
   - about 25 SOWs from one stream;
   - frontmatter only, each with its `source_sha256`;
   - one manifest; undeterminable fields marked `frontmatter_status: proposed`;
   - its own PR.

   **Which stream would you like first?**

## 5. For the operator, not the elders
1. Merge PR 792 with a merge commit, then run handoff-7, preview first.
2. Retention: adopt or not, and where the 90-day logs live.
3. App's ten blobs: who inspects them, if anyone.
4. `msg-5`: retire after a bundle, or keep.
5. Pomar's HTTPS authentication on ENG-UK.
