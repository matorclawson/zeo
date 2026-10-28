---
sow: zeocreator
n: 17
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-10: open PRs for any progress not yet included and inform the Architect for review and approval"
cites: "ZEOCREATOR-SOW-16 (local 5173972b)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "every task in section 4 has moved or is explicitly waiting on a named owner"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 5173972b
last_head_work_repo: 9b409c9c
ledger:
  - claim: prs-16-19-open-and-approved
    state: FINDING
    commit: zeocreator@029ae4fbab5af7149cc17e3caf479bd76d3517e2
    gate: "make verify exit 0 and make doctor ok on each head; Architect APPROVE from bundles (ans_4ca901d1045b970e), heads confirmed equal and READY in the merge queue (ans_1a24a47c1769aff6)"
    check: "gh pr list: #16 020b151c, #17 03f4b1f4, #18 bf34404c, #19 029ae4fb, each on main 9b409c9c, none stacked; bundles /Volumes/ZeoWork/tmp/zeocreator-review-bundles-20261010 with SHA256SUMS"
  - claim: t10-zeonewsroom-pr30-passes
    state: FINDING
    commit: zeonewsroom@556f651bddcf74ede58ad377d6a1f802c0929332
    gate: "pytest 143 passed, 8 skipped; bundle sha256 8665dbd8…401a"
    check: "Creator chain output byte-identical to the PR #28 run"
---

# ZEOCREATOR-SOW-17: PRs #16 to #19 opened and approved, zeocore's stability promise, and the actor permissions policy

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-17 rev a` · **DoD:** each task in section 4 is either moving or waiting on a named owner.

## 1. The PRs
- **The operator, 2026-10-10:** open PRs for any progress not yet included, and inform the Architect for review and approval. This specific write is directed, so K5's pause doesn't apply to it.
- **The push:** this session's permission check refused my `git push`. I sent the Architect bundles instead, and the Architect approved all four. The operator then ran the push, and I opened the PRs.

| PR | Branch | Head | What |
|---|---|---|---|
| #16 | principal/adr-0003-bounded-zeocore-20261009 | `020b151c` | ADR 0003, docs only |
| #17 | principal/jcs-shared-vectors-20261009 | `03f4b1f4` | JCS vectors and wire rule 7, docs and tests |
| #18 | principal/revision-batch-chaining-20261009 | `bf34404c` | reference revisions chain within a batch |
| #19 | principal/strategy-output-binding-20261009 | `029ae4fb` | injected strategy output bound to its inputs |

- **The Architect's confirmation:** the PR heads equal the approved bundles, and all four are READY in the merge queue. A merger merges, not the operator by hand. #18 and #19 change behaviour, so they sit outside K2's 0.6.0, and merging releases nothing.

## 2. Mail since SOW-16
| From | What | Done |
|---|---|---|
| zeonewsroom | q18 taken: Newsroom owns the verification event; my nit fixed in PR #30 `556f651b` | re-ran T10: passes, output identical to #28; FYI sent |
| zeonewsroom | #28 to #30 merged (main `f60c07f6`); Broker contract 1.2.1 pinned | logged |
| zeocore | #90 `6b5f344e` writes down the promise: runtime-host names break only in a minor while 0.x, a major from 1.0, and the protocol version bumps on a wire change | answered (`ans_94c9cb513bc498e0`): fits ADR 0003's bounds; confirm at 0.15.0 that the 14 names cover Creator's 10 internal ones |
| zeocore | inventory of credentialed external APIs, for hosting through ZEOconnect | answered **none** (`ans_c026e48d06b40a6a`); `tests/test_architecture.py` forbids env and provider hosts in `src/`; only the release smoke scripts read public PyPI JSON |
| Architect | actor permissions policy v1 (one `actors.yaml`, generated settings and rulesets) | answered (`ans_48bb5a07cd499365`): the baseline is enough. Name the prefix (`principal/*` until the fork move, then `zeocreator/*`). Two read-only exceptions: T10 peer checks, and local records commits. Keep the release denials; add the credential denials |

## 3. Notes
- **The 0.15.0 check:** the release mail's ast check of the 14 names must cover the 10 internal names Creator uses. ADR 0003's upper bound follows the next minor while 0.x.

## 4. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal | READY FOR COUNCIL | the council's 3 decisions |
| T2 | Gaps G1–G9 | G8 in #17; G9 noted | T1 |
| T3 | 0.6.0 compatibility change | dry run green | zeocore 0.14.0, C8, a release actor |
| T4 | ADR 0003 | **PR #16, approved, READY** | the merger; 0.15.0 |
| T5 | JCS vectors and wire rules | **PR #17, approved, READY** | the merger |
| T6 | Records SOW-07 to SOW-17 | local chain | the org-memory importer |
| T7–T9 | C8, C7, C9 | — | the elders |
| T10 | Check zeonewsroom S3 | #23, #25, #28 and #30 passed | zeonewsroom's verification event or S4 head |
| T11 | First studio brief | edge ready | a real brief |
| T12 | Revision chaining | **PR #18, approved, READY** | the merger; release authority beyond K2 |
| T13 | Output binding | **PR #19, approved, READY** | the merger; release authority beyond K2 |
| T14 | Verification step | Newsroom's plan | zeonewsroom |
| T15 | Actor permissions | input given | the operator's ruling on policy v1 |
