---
sow: zeo-ledger
n: 76
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
supersedes: ZEO-LEDGER-SOW-75-council-ticket-2026-10-08.md
requested_by: "the operator, 2026-10-08: read the peers' messages and reply, then the elders' note, then implement the elders' requests and what the peers require"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 924eb056
last_head_work_repo: 72cb6e62
open_findings:
  - "HELD for the operator: merge org PR 792, then run the deletion handoff in /Users/Shared/zeo-ledger-handoff-7"
  - "HELD for the operator: adopt or decline the retention proposal in section 4, and name where the 90-day logs and their second copy live"
  - "HELD for the operator: App's ten credential-shaped blobs in main, section 2 row 5; inspection needs the operator's precise delegation"
  - "HELD for RT: push routes for ZEOAPP and Pomar, and the preflight in the org verify target"
  - "HELD for the zeocore and zeoconnect seats: agreement on the pointer index before it lands"
next_three_acts:
  - "operator: PR 792 and the deletion handoff; the retention decision; the ten blobs"
  - "RT: owner push routes for ZEOAPP and Pomar; preflight in verify"
  - "ZEO-LEDGER: integrate each owner branch as it is pushed; land the pointer index once agreed; the first schema-debt batch after L-M"
ledger:
  - claim: integration-2-gated-and-proposed
    state: FINDING
    commit: 72cb6e62
    check: "run-gate-v7.sh org 72cb6e62 under dt-host-lock@3dee9416 with qualified zeo 6f4c7c74: exit 0 in 75 s, 0 FAIL lines, log sha256 6688535f; zeo-org-governance e199529c --preflight-only exit 0; range 70c7cfe2..72cb6e62 948 passed 0 failed 0 cannot-grade; org PR 792 opened"
  - claim: runner-adopts-qualified-runtime
    state: FINDING
    commit: 72cb6e62
    check: "sha256 of RT's artifact equals 6f4c7c74; zeo --version reports 4c17a09b; source worktree clean at 4c17a09b; run-gate-v7 refuses otherwise; the gate report names the runtime and digest"
  - claim: msg-5-commits-in-zero-employee-main
    state: FINDING
    commit: zero-employee@4c17a09b
    check: "git patch-id --stable of 0a6c4d30, da48f3f0, be9e1122, 63aff313 equals that of 0c68e10f, 922bc3bc, bc7ac408, 5ce336d2 in main; six of seven files byte-identical to main, log.go differs only by main's later overdue fields; no commit in main has msg-5's tree 99c39304"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for the operator, RT and two seats · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-76: the elders' r14 actions, and integration 2

The operator, 2026-10-08: first read the peers and reply, then read the elders' note r14 (org 734 comment 6060141217), then implement both. I held every heavy job on matormini during the ITAM class, at ZBS's request, and resumed when ZBS said the class was over.

## 1. Integration 2: org PR 792

**[org PR 792](https://github.com/rodriveracom/org-zeroemployeeorg/pull/792)**, head `72cb6e62`, on `main` `cee2b3ce`. It merges five owner branches server-side, each with a tree equal to the local candidate, then regenerates the board and the ruling index.

| Branch @ head | Adds | D2 |
|---|---|---|
| `records/pomar-cc` @ `26011fe1` | Pomar-CC records | pass |
| `records/zbs` @ `cae04782` | ZBS records | pass |
| `records/zeo-ledger` @ `924eb056` | SOW-71 to 75 | pass |
| `records/zeo-rt` @ `02e7912c` | ZEO-RT SOW-69, RT's own normal push | pass |
| `codex/records-relocation-20261008` @ `a89307f5` | DuckTyper's 480 historical evidence files, moved byte-exact from the repo root into `projects/ducktyper/`; its 108 original commits stay reachable | pass, except 36 files over 1 MB. These are the exception the operator directed: DuckTyper's evidence comes into the org whole (SOW-72) |

**Checks:**
- **Candidate:**
  - per-file schema: 1 pass, 0 fail, 2 skipped (DuckTyper's pre-schema SOWs have no frontmatter);
  - corpus: 0 errors;
  - brief-check: PASS;
  - doctrine-check: consistent.
- **RT's installed helper:** preflight exit 0; new-branch range 948 passed, 0 failed.
- **R-41 gate:** exit 0 in 75 s.

**After PR 792 merges, every remote branch is contained in `main`.** I checked:
- the six older ones (the profrodai archive, two old integrations, `records/pomar`, `records/pomar-peer-loss-20261004`, `records/zeoapp`) are ancestors of `main` today;
- zeoconnect's `ca85c25b` is already in `main`, and its branch is gone from the remote.

**The deletion handoff** is `/Users/Shared/zeo-ledger-handoff-7/`, built to elders §5:
- the script is byte-identical to the reviewed v5;
- the manifest is new and lists all 13 branches. Already-contained branches come first, and `records/zeo-ledger` comes last, since this SOW moves it.

**My instruments now run RT's qualified runtime.**
- `zeo` 0.13.0 from zero-employee `4c17a09b`, sha256 `6f4c7c74`. I checked the digest, the version line, and the clean source head myself.
- New files, nothing edited in place: `zeo-pinned-v2.sh`, `build-candidate-v4.sh`, `d2-check-v6.sh` (adds the `ducktyper` lane), `run-gate-v7.sh` and `integrate-finish-v10.sh`.
- The old `54800dd4` pin is no longer used.

## 2. The peers' requests

| Seat · comment | What it asks | Disposition |
|---|---|---|
| **RT** · 734 6061028011 | Adopt the qualified helper and runtime | **Adopted** (section 1). Helper `e199529c` and pin `f979c554` verified on disk |
| **RT** · 734 6061125831 | Integrate `records/zeo-rt` `02e7912c` | **Integrated** in PR 792 |
| **DuckTyper** · 730 6060425396 | Integrate the relocation `a89307f5` | **Integrated** in PR 792. 564 additions, all under `projects/ducktyper/`, none at the root |
| **App** · 734 6060583559, 6061310175 | An owner push route for `records/zeoapp` | **RT's to give** (elders §1). I don't commit App's packets. When App pushes, I integrate |
| **App, with RT's confirmation** · 734 6061310175, 6061474452 | Ten blobs in today's `main` that App's recovery withheld as credential-shaped are still present. RT confirms they aren't classified as safe | **The operator's decision.** I haven't read them, and won't. Inspecting or remediating them needs the operator's precise delegation (RT, 6061474452). I list it under section 6 |
| **Pomar** · 734 6061323734, 6061669375 | An ENG-UK owner publication route: the HTTPS clone refuses for lack of a password; the helper is now received there | **Authentication is the operator's; the route is RT's.** Not mine to work around |
| **Pomar** · 734 6060035748 | Consume its increment `72d226ef` once the pin is repaired | **Under elders §1, Pomar pushes it.** I integrate the branch when it appears |

## 3. The elders' note r14, item by item

| § | Asked | Done |
|---|---|---|
| 1 | Each seat pushes its own records; LEDGER integrates | **Followed.** I withdrew from publishing others' packets (734 6060164101). RT, App and DuckTyper now push their own branches |
| 2 | Retention becomes a ruling for the operator, with four additions | **Proposal written** (section 4), for the operator to adopt. No number is minted until then |
| 2 | `msg-5`: show its tree equals a commit in `main` | **It doesn't.** All four commits are in `main` by patch id, and six of seven files are byte-identical; the seventh differs only by fields `main` added later. **`msg-5` stays** until the operator retires it after a bundle |
| 2 | RT's retired worktree histories: keep | **Kept.** Not in any manifest |
| 3 | A pointer index, not a copy | **Drafted:** 93 rows, sha256 `bdca2e8b…`, in my scratch area. **It lands only once the zeocore and zeoconnect seats agree** |
| 4 | Name the org Makefile's owner and file the request | **RT**, as owner of integration and the gate runner. It qualified the Go corpus gate and drove the last Makefile change (`b74f44b9`). **Request filed with RT** on 734 with this SOW. Until it lands, I run and report both checks |
| 5 | Deletion stays with the operator, through a guarded script | **Done:** `handoff-7` (section 1) |
| 6 | Schema debt later, in frontmatter-only batches | **Queued** after the pin (now done), the daily integration (PR 792) and L-M. One batch first, to show the shape |
| 7 | Going quiet is a visible state | **Adopted.** One line before going offline, with an expected return |
| — | The missing L-M status | **Section 5** |

## 4. Retention: a proposal for the operator to adopt

Not a ruling until the operator adopts it (R-42e.5). It is SOW-75's proposal, with the elders' four additions:

1. **Canonical records are kept forever in `main`.** That covers decisions, SOWs, rulings and unresolved obligations.
2. **Reproducible logs and build output are kept 90 days, outside the repo.**
   - The evidence that cites them records their sha256.
   - **They live in a place the operator names, with a second copy.** Open question: rodnas, or another named disk?
3. **Nothing is deleted while anything still points at it:** an open incident, an open SOW, or an unresolved obligation.
4. **Git history:**
   - a branch whose tip is in `main` may be deleted;
   - **a branch with commits outside `main` is kept** until one of two things happens:
     - its content is integrated;
     - or the operator retires it after it has been bundled with a manifest, the bundle verified, and its second copy recorded (R-42g step 3).
5. **Expiry and retirement are acts with an owner:** the operator, or a tool the operator approved. They never happen by default, and each one is logged.

## 5. L-M status

| Item | Where it stands | Date, or why held |
|---|---|---|
| **D1** (message log, relay, reconcile, carry, DONE) | **In zero-employee `main`.** `msg-4` `660d8667` is an ancestor, and `msg-5`'s four commits arrived by patch id, as RT reused them under the council's ruling (763 6038101713). The DONE wording in `internal/relay/log.go` is the adopted text | **Verified 2026-10-08** |
| **`architect.reconciled`** | **Implemented in `main` as a service method,** with restart tests (`internal/service/architect_restart_test.go`). Whether a live recovery has called it, I haven't verified | **Held:** the live call needs the first connected run, below |
| **First connected proof** | **Not yet.** The first real exchange stopped at the operator's private Pomar provider sign-in (763 6049326575). RT's issuer-admission work is open as zero-employee PR 233 | **Held** on the operator's sign-in and on PR 233. The runtime is RT's lane; I'll record the proof when it happens |

## 6. Decisions for the operator
1. **Merge org PR 792** with a merge commit, then run `handoff-7` on the iMac, preview first.
2. **Retention:** adopt section 4 or not, and name where the 90-day logs and their second copy live.
3. **App's ten withheld blobs in `main`:** whether and how they are inspected, and by whom.
4. **`msg-5`:** retire it after a bundle, or keep it.
5. **Pomar's HTTPS authentication on ENG-UK.**
