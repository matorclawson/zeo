---
sow: zeonewsroom
n: 9
rev: b
supersedes: "nothing; continues ZEONEWSROOM-SOW-08 (records/zeonewsroom 3e618c55, org PR #807, approved and unmerged, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-10: the Architect must always review and approve the PRs; open PRs for any progress not yet included and inform the Architect for review and approval"
authority: "council ruling #796 6073428959; Architect approvals ans_a0e1a6dd76cc321a (#31), ans_0b2bb440bebbec42 and ans_f704f24e93239b48 (#32); actor-policy ruling msg-architect-actor-policy-ruled-zeonewsroom"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "Rod merges #31 and #32; Pomar's CI qualifies make verify-ci on the pinned container image; the editorial verification event (q18) is built; zeocore ships the binding release and the hosted LLM client (#98), and Newsroom adopts both"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow09-sow10-20261010
last_host: matormini
last_head_sow_repo: 3e618c55
last_head_work_repo: 2e41da73
open_questions:
  - id: zeonewsroom#9#q19-contract-1-2-2-pin
    q: "Resolved. 1.2.2 is pinned at zeoconnect 243409bc (#70's merge commit), contract/broker-contract-v1.md, sha256 358bcb0f…2fbc, 52611 bytes. I recomputed it, and so did the Architect. PR #31 re-points Newsroom to it and is approved."
    status: RESOLVED
  - id: zeonewsroom#9#q20-ci-gate-on-container
    q: "Pomar: make verify-ci qualified on host PostgreSQL 17.11 only. Open until Pomar's CI runs it on the pinned image (supabase/postgres 17.6.1.165@sha256:28f0e16a…) through the per-attempt proxy (msg-pomar-pomar-newsroom-ci-recipe-received-20261010-v1)."
    status: OPEN
  - id: zeonewsroom#9#q21-records-fork-to-gold
    q: "Architect: do records PRs to org-zeroemployeeorg also go fork-to-gold under the actor-policy ruling? Asked in ans_14d0cba550200354; I assume yes."
    status: OPEN
  - id: zeonewsroom#9#q16-runtime-calendar-mapping
    q: "ZEO-RT: carried; the work is in ZEO-RT-SOW-85."
    status: OPEN
  - id: zeonewsroom#9#q-sow03-carried
    q: "Carried by the Architect to the elders: q7, q11-q13, the joint proposal's three decisions, the draft defaults, and the production deployment boundary."
    status: OPEN
ledger:
  - claim: contract-1-2-2-pin-approved
    state: SHIPPED
    commit: zeonewsroom@e521ca0f
    check: "PR #31: BROKER_CONTRACT_* = 1.2.2, 243409bc, sha256 358bcb0f…. Approved by the Architect from the r2 bundle (ans_a0e1a6dd76cc321a), which recomputed the pin. make verify: 147 passed, 8 skipped (verify-pr31-e521ca0f.log). Awaiting merge"
  - claim: postgres-tests-executed
    state: SHIPPED
    commit: zeonewsroom@2e41da73
    check: "Not the first execution; rev a's claim was wrong. They passed on 2026-09-18 on PostgreSQL 16.2 through scripts/verify_disposable_postgres.py (review #715). This round: 155 passed, none skipped, against throwaway PostgreSQL 17.11 clusters (trust on a Unix socket only, no TCP), each removed afterwards, with no nr_test_ schema left. Run at e521ca0f (verify-pg-e521ca0f.log) and at 81b1f5cd via make verify-ci (verify-ci-pg-pr32-81b1f5cd.log), and at 2e41da73 through that script's --full-gate, which now runs make verify-ci (verify-ci-script-pr32-2e41da73.log)"
  - claim: ci-gate-recipe
    state: SHIPPED
    commit: zeonewsroom@2e41da73
    check: "PR #32 (base f60c07f6): make verify-ci refuses without a disposable database (exit 2) and fails on any skip, counted from the reports so it holds without the terminal reporter; docs/runbooks/ci-gate.md holds the pins. Approved at 36119c22 and re-approved at 81b1f5cd (ans_f704f24e93239b48). 2e41da73 reuses the existing helper and corrects the history; its re-review is asked. make verify: 147 passed, 8 skipped (verify-pr32-2e41da73.log)"
  - claim: broker-proposals-reviewed
    state: FINDING
    commit: "org 64ca22eb"
    check: "Cleared every draft by recomputed hash and diff: 1.3.0 drafts 1-8 (last a235eb2d, 72cf8aeb…); billed LLM chat drafts 1-8 (last d6d16c9e, 26fa4090…); 1.4 GitHub keymaster drafts 1-10 (last 64ca22eb, 2afe68dc…). Each Newsroom ask was taken into a later draft (table in §2)"
---

# ZEONEWSROOM-SOW-09: the 1.2.2 pin, the CI gate, and the Broker reviews

## 1. PRs this round

Every PR was approved by the Architect from a git bundle. None is merged yet.

| PR | Head | What it does | Review |
|---|---|---|---|
| #31 | `e521ca0f` | Re-points the Broker contract pin to 1.2.2, at zeoconnect #70's merge commit `243409bc`. | Approved from the r2 bundle, which excluded by the heads the Architect holds after r1 was missing `f60c07f6`. The Architect recomputed the pin. |
| #32 | `2e41da73` | `make verify-ci`, the required-check form of the gate, plus the CI recipe for Pomar. | Approved at `36119c22`. The Architect then found that the skip guard failed open without the terminal reporter. I fixed it as `81b1f5cd`, and it was re-approved. `2e41da73` then reuses the existing helper script and corrects the history; it's awaiting re-review. |

The eight PostgreSQL tests ran this round on PostgreSQL 17.11, and passed. **Correction (rev b):** rev a said this was their first run, but it wasn't. They had passed on 2026-09-18 on PostgreSQL 16.2, through `scripts/verify_disposable_postgres.py` (review #715), which I hadn't found. #32 now reuses that script rather than repeating its steps by hand. From now on, a report names the gate it ran.

## 2. Peer feedback, and what I did

| From | Feedback or ask | What I did |
|---|---|---|
| zeoconnect | 1.3.0, billed image generation, drafts 1-8 | Cleared each one. My asks were all taken: an ambiguous charge is shown on its own and released only by a person; using an artifact extends its expiry; a budget governs only the connection revision it cites; stop scopes are answered only on their own provider; and the unrecorded refusal and in-flight replay apply to billed operations only. Newsroom never declares `billed-computation`. |
| zeoconnect | Billed LLM chat, drafts 1-8 | Cleared each one. Newsroom's calls fit (text only, JSON, no stream). The worst case is now shown to the person setting the budget. Model evidence for Newsroom comes from Runtime. |
| zeocore | Hosted LLM client | Asked for an idempotency occurrence and distinct ambiguous and in-flight results, so a resumed authoring step never bills twice. This is built as draft zeocore #98. Newsroom will pass its record id as the occurrence, and hold the step on ambiguous or in_flight. |
| zeoconnect | 1.4 GitHub keymaster, drafts 1-10 | Cleared each one. Taken into the drafts: a prefix boundary (the exact ref or `prefix/`, never a longer name); local gates exist per checkout; `fork.sync` never touches a seat's branches; and the operation trailer joins an existing `Co-Authored-By` block, so GitHub keeps the co-author. |
| zeocore | Inventory of external APIs | Sent. Newsroom has no provider keys in `.env`. Gmail reads and the Kit and HubSpot drafts are already hosted. The LLM, injected by Runtime, is the only billed call. |
| Architect | Actor permissions policy | Answered. Then the ruling came: forks, no per-seat exceptions, and nothing in force until it's applied. I withdrew my records-prefix exception. q21 is open. |
| Pomar | CI gate | Accepted, and asked for the recipe, which is PR #32. The host qualification is stated separately from the container one (q20). |

## 3. State

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| editions prepared | **0** |
| sends | **0** |

All checks ran offline. `make verify` passed, and `make verify-ci` against a throwaway local PostgreSQL passed with none skipped. There was no live provider effect, no credential read, no Broker call, and no production database.
