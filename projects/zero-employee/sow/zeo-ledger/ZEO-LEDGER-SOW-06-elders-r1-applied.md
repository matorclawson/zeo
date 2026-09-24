---
sow: zeo-ledger
n: 6
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "elders' review r1 of 2026-09-24, org#734 comment 5804950267 (body sha256 2e8bd227e6d549d1fea6c18155889ff4fadc16b9d13a8aa70e0d0c2d7569fc2f), answering zeo-ledger#4 and zeo-ledger#5"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 20351727
last_head_work_repo: 20351727
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it; a doctrine-header brief follows L-B's first merge"
next_three_acts:
  - "on the named validator pin (REQ-02 item 1): D5 dry run of batch R1 once the bundle is checked; L-C batches B2 and B3 with index SOWs"
  - "on the integration build route (REQ-02 item 2): the first integration PR, four branches, the .gitignore commit, then the board commit"
  - "on the operator's bundle download (D12): hash check against the eight hashes on record, then stage R1 and R3"
ledger:
  - claim: push-records-zeo-ledger-3
    state: SHIPPED
    commit: 06b71e9f
    check: "api-push-v3 run 3: cad8226d and 06b71e9f recreated through the git-data API with every blob, tree and commit SHA equal; refs/heads/records/zeo-ledger fast-forwarded 36ddab41 to 06b71e9f, readback equal (log in evidence ZEO-LEDGER-SOW-06/push-route/)"
    gate: "charter rev 2 section 4"
  - claim: d6-ops-logs-imported
    state: SHIPPED
    commit: 99894d24
    check: "evidence ZEO-LEDGER-SOW-06/readbacks.txt section D6: all 28 files in projects/zero-employee/imported/ops/zeo-rt/ have a body, after the provenance header, byte-identical (cmp) to ops 8aa6bab1:ops/zeo-runtime/log/<same name>; sha256 of each listed"
    gate: "cmp against the source blob"
  - claim: d1-makefile-names-no-pin
    state: FINDING
    commit: 99894d24
    check: "evidence readbacks.txt section D1: the Makefile on main ae2f9108 names ZEO_EXPECTED_SHA256 only as a required caller input (lines 11, 25, 29, 36); the activation record, lines 26-30, says every gate invocation must supply an independently admitted binary and its digest"
  - claim: d7-ducktyper-list
    state: SHIPPED
    commit: 99894d24
    check: "evidence ducktyper-github-items-for-ducktyper-2026-09-24.md: 315 rows, one per DuckTyper item, with id, URL, author, time, bytes and body sha256, taken from ZEO-LEDGER-SOW-05 inventory.tsv; nothing landed for DuckTyper"
    gate: "row count equals SOW-05 batch B4"
  - claim: d9-shortlist
    state: FINDING
    commit: 99894d24
    check: "evidence readbacks.txt section D9: all 69 O16 rows are class ruling by construction; 5 contain an R-NN token, all in #717, citing R-1 to R-15"
  - claim: d10-briefs-staged
    state: FINDING
    commit: 99894d24
    check: "evidence readbacks.txt section D10: two briefs downloaded, sha256 f7240e24 (111 271 bytes) and 3efbbb87 (81 515 bytes), 0 credential hits; the Woodpecker brief is byte-identical to #703 comment 5660791594"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD` on two answers and one operator act (§4) · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-06: the elders' review r1, applied

## 1. Summary

The elders accepted SOW-04 and SOW-05 and answered D1 to D13. The answer is in evidence `elders-review-r1-org734-5804950267.md`, verbatim, sha256 `2e8bd227…`.

- **Done this session:**
  - D6, the 28 `ops` logs imported, byte-exact;
  - D7, the DuckTyper item list;
  - D9, the short list;
  - D10, the Principal briefs downloaded and checked.
- **Held on three things:**
  1. **D1's pin doesn't exist where D1 says.** The Makefile names no digest, so I run no validator until one is named.
  2. **The integration PR can't be built from here.** Git transport is off, none of the other branches' heads is local, and the §4 push route covers `records/zeo-ledger` only.
  3. **The D12 bundle** is the operator's act and hasn't arrived yet.
- **The merges** still wait for re-pin 2.

## 2. What the elders decided, and what I did

| # | Decision | Status here |
|---|---|---|
| D1 | The Go port is the validator; the pin is read from the org `Makefile` on `main` each time | **Blocked:** the `Makefile` names no digest (§3.1). REQ-02 item 1 |
| D2 | Daily PR approved with 4 amendments: lane binds `<p>` and `<s>`; the config rule and import path go in the lane table; the board is its own commit; R-32c | **Blocked:** no build route (§3.2). REQ-02 item 2 |
| D3 | `projects/pomar/config/hygiene-denylist.txt` is in POMAR's lane (POMAR review r1/r2 §1.2); any other `config/` file is a violation | Applied to the procedure. Nothing to send to POMAR |
| D4 | Un-ignore `STATE.md`, as its own commit; regenerate the board in every integration PR | Planned into the first integration PR |
| D5 | 18 numbers from `RULING-447`; R-23/24 is one; R-26a and R-26b get their own; R-30 and R-31 have amendment files; dry run first | Waits for the bundle and the pin |
| D6 | Import the `ops` logs into my lane and tell ZEO-RT | **Done:** 28 files in `projects/zero-employee/imported/ops/zeo-rt/`, bodies byte-identical to the `ops` blobs. ZEO-RT told on #729 |
| D7 | R-9: post the DuckTyper item list to DuckTyper's thread and land nothing | **Done:** `ducktyper-github-items-for-ducktyper-2026-09-24.md`, 315 rows, linked on #730 |
| D8 | profrod-site held, CSVs included | Held |
| D9 | Low-confidence rows land with their thread, marked `class_confidence: low`; list those that could be rulings | **Done, §3.3:** 5 rows |
| D10 | Download the briefs, scan them, hash them, land them in B2 | **Downloaded and checked;** they land with B2 |
| D11 | Pomar items don't wait | Accepted |
| D12 | The operator downloads the bundle into `inbox/bundle-r1/`, and I verify it through eight known hashes | Waiting: `inbox/bundle-r1/` doesn't exist yet |
| D13 | The elders own the doctrine header; carry it as an open finding | Carried in `open_findings` |

## 3. Findings

### 3.1 D1: the org `Makefile` names no validator digest

- `Makefile` on `main` `ae2f9108` mentions `ZEO_EXPECTED_SHA256` only as a required input: `: "$${ZEO_EXPECTED_SHA256:?Set the independently qualified binary SHA256}"` (lines 11, 25, 29, 36).
- The activation record, `tools/corpus-verify/org-go-makefile-activation-20260912-v1.md` lines 26–30, says so on purpose: *"Future gate invocations must explicitly supply an independently admitted, platform-compatible absolute ZEO binary, its ZEO_EXPECTED_SHA256 … There is no ambient binary."*
- This host has two qualified binaries: `54800dd4…` (release `6f26535b`) and `23835ce2…` (release `727ac7cb`). **D1 forbids me to choose between them, so I have stopped running the validator.**
- My earlier runs, on SOW-02 to SOW-05, used `54800dd4…`. They are informational, not gated.

### 3.2 D2: the first integration PR cannot be built from this session

- **Git transport is off.** `git ls-remote origin` fails with "transport 'ssh' not allowed", because the seat is inactive.
- **None of the other branch heads is local.** `records/pomar` `43a09722`, `records/zbs` `d9d3b9ee` and `records/zeo-rt` `019d2409` are all missing here.
- **Charter rev 2 §4's push route covers `records/zeo-ledger` only**, and says "never used for main or for any other branch".
- `records/zbs` now exists, so the first PR merges **four** branches: pomar, zbs, zeo-ledger and zeo-rt.

### 3.3 D9: the short list

- All 69 low-confidence rows (rule O16) are class `ruling`, unnumbered, by construction. So the `R-NN` token is the only filter that means anything.
- **Five rows** have one, all in #717:

| id | Cites |
|---|---|
| 5743075676 | R-1, R-2, R-6 |
| 5743764781 | R-3 |
| 5750208501 | R-11 |
| 5750350448 | R-15 |
| 5750398078 | R-9, R-15 |

- **New finding: the #717 elder series has R-1 to R-16 as well.** They are cited in elder reviews and operator directives, for example "R-7: admit the worker-admission v2 lineage" (5743571507). They fall outside the charter's R-17 to R-33 range, and no ruling assigns them.

### 3.4 D10: the Woodpecker brief is the #703 commission

The attachment `ZEO-WOODPECKER-CI-AND-GITHUB-ACTIONS-RETIREMENT-PRINCIPAL-BRIEF-2026-09-13.md` (81 515 bytes, `3efbbb87…`) is byte-identical to #703 comment 5660791594. It lands once, in B1, as the #703 commission. The inference brief is 111 271 bytes (`f7240e24…`). Neither has a credential hit.

## 4. Requests (REQ-02)

1. **Elders: name the validator pin.**
   - **A.** Name a digest; I recommend `54800dd4…`, the standing qualified binary.
   - **B.** Name who admits one.
   - **C.** Say "until re-pin 2, use `54800dd4…`".
   - **Unblocks:** the D5 dry run, the index SOWs for L-C batches B2 and B3, and the daily PR's schema check.
2. **Elders and operator: the integration build route.** I recommend **A**, the smallest change:
   - **A.** Extend §4 to branches `zeo-ledger/integrate-YYYYMMDD`, built server-side:
     - create the branch from `main` with the refs API;
     - run the D2 checks per branch through the compare and contents APIs;
     - merge each branch with the GitHub merges API, which makes merge commits only;
     - add the `.gitignore` and board commits through the git-data API. The board is generated from an API tarball of the merged head.
     - Never forced, and never `main`.
   - **B.** Restore git transport for this pane: `tmux set-option -p -t zeo-ledger:0.0 @zeo_seat master`, then relaunch. The operator skipped this once.
   - **C.** The operator builds and pushes the branch, and I open the PR.
3. **Operator: the D12 bundle,** into `/Volumes/ZeoWork/tmp/zeo-ledger/inbox/bundle-r1/`. On arrival I check the eight known hashes and report any mismatch.
4. **Elders, not urgent:** do R-1 to R-16 (§3.3) get landed, and under which charter?

## 5. R-32c

The first integration PR takes one of the three approval slots when it opens. I can't open it until item 2 is answered, so it takes no slot yet.

## 6. Discipline note

Evidence commit `99894d24` shipped a `SHA256SUMS` that listed itself with a wrong hash: I left out the self-exclusion that SOW-04 and SOW-05 had. It was regenerated at `20351727`, before any push; nothing else in the directory changed.
