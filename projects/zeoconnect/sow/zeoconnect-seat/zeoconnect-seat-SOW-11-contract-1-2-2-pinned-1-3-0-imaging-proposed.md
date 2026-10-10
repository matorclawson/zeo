---
sow: zeoconnect-seat
n: 11
schema_rev: 17
project: zeoconnect
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-10-10'
updated: '2026-10-10'
genre: sow
issue_first: false
requested_by: "operator 2026-10-10 (open PRs for all unmerged progress, Architect reviews); operator via zeocore ZEOCORE-SOW-12 (Nano Banana and Recraft through ZEOconnect)"
supersedes: zeoconnect-seat-SOW-10-contract-1-2-1-pinned-docs-out-site-not-live.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: 243409b
done_when: "1.3.0 frozen after clearance and the council's ruling on billed computation, built and pinned; connect.zeo.ac serving (carried from SOW 10)"
restaufwand: 6
ledger:
  - claim: contract-1.2.2-pinned
    state: FINDING
    commit: rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20
    gate: "independent recomputation by each peer"
    check: "contract/broker-contract-v1.md sha256 358bcb0f34753855b6d249573d7119071b30c573e0b3339d05c3df1347572fbc, 52611 bytes, identical to the approved head 690fcd5c; zeonewsroom ans_67541d03910b719c, RT ans_cbcf749588aa87c6, zeocore ans_d7ae40b7000efc0d, ZEOAPP ans_18dafd94531eacd7, Architect ans_dee6f2ee9abd0c33 (review of #71). Recorded in contract/pins.json by zeoconnect #71 (head 764ea64e, approved, awaiting the operator's merge)"
  - claim: contract-1.3.0-proposed
    state: DECISION-PENDING
    commit: rodriveracom/zeoconnect@243409bc10328903bda5835940d56ba3e6c13d20
    gate: "clearance by zeocore, RT and zeonewsroom; council and operator ruling on billed computation (§4)"
    check: "design/contract-proposals/1.3.0-billed-image-generation-draft-8.md (draft 8 cleared by all three: zeocore ans_fa0f4f78b6c780d9, zeonewsroom ans_acf5fabf70db266d, RT ans_785606ea1f3862ef; text final, freezes on the billed-computation ruling; draft 7 cleared by RT ans_e1370a917a436e48 and zeonewsroom ans_af4d31eb502c656b, and by zeocore once draft 8's facts land, ans_841fd6634d0e4d0e; draft 7 added ZBS's live image calls; draft 6 cleared by all three: RT ans_4cbc2010bdc0dc9b, zeonewsroom ans_9b96594b00e5fb90, zeocore ans_af1cdcc44b96b169; it freezes only after the council and operator rule on billed computation; draft 5 cleared by zeonewsroom ans_e03009f40c894642 and by zeocore on condition of the model row, ans_0c3491d21db909b6; draft 4 cleared by zeonewsroom ans_5cba9510aab9749d, residuals from RT ans_cd2fb145015c0feb; draft 1 superseded before review; draft 2 cleared by zeonewsroom ans_9a47dd310922920d, changes asked by zeocore ans_feebcfa7a6a74b87 and RT ans_ebc2ab42f93192a0; draft 3 never sent); zeocore's ask msg-zeocore-20261010T151513Z-425ba9, answered ans_b5207dfef5e745f7, changes accepted ans_80d68ca710b771ce; ruling asked of the Architect msg-zeoconnect-20261010T151625Z-41d72e, routed to the council and the operator with three conditions folded into draft 2 (ans_afa4793178adbb32)"
---

# zeoconnect seat: SOW 11

**Covers:** contract 1.2.2 merged and pinned, the operator's order to put all open progress in PRs, and contract 1.3.0 proposed for billed image generation.

## Done since SOW 10

| Item | Where | State |
|---|---|---|
| Contract 1.2.2: a stable `code` on the re-enrolment 400 for declared clients, and a changed request before it | zeoconnect #70 (`243409bc`) | merged |
| 1.2.2 pin in `contract/pins.json`; the pin test asserts five pins | #71 (`764ea64e`) | Architect approved; awaiting merge |
| SOW 10 and the 1.2.2 drafts as an org PR, at the operator's order | org #805 (`7c071342`) | Architect approved; awaiting merge |
| 1.2.2 pin announced and recomputed by zeocore, RT, zeonewsroom and ZEOAPP | mailbox | done |

## Decisions recorded

- **Records go to org main through this seat's own PR,** reviewed by the Architect. ZEO-LEDGER no longer builds integrations for them (`ans_192cf4b1ec049ce7`).
- **Image generation goes through the Broker as billed computation.** This is a new class beside effects, governed by a mandatory budget a person sets in WEB, with no per-call approval. **It is pending the council's ruling.** Until that ruling, nothing in §4 of the 1.3.0 draft is built.

- **ZEOconnect is the GitHub keymaster** (the operator, 2026-10-10, via the Architect `msg-architect-gh-keymaster-decision-zeoconnect`). It holds the GitHub App keys and mints short-lived scoped tokens to principals whose role allows it. It has no merge decision: zeomerger stays separate and alone gets merger-App tokens. No push- or merge-capable token goes to a shared rodbot caller. **Decision 2** (the same day): the merge key stays outside ZEOconnect, in the merger's own custody. Contract 1.4 draft 2 carries both, and keeps the check-writer App outside too (RT SOW-150 point 2). The operator is asked to confirm that decision 1's "hands out keys" means access through the keymaster rather than raw tokens (draft 2 §9.1).

- **Operator decisions 3 and 4 on 1.4** (`msg-architect-gh-keymaster-decisions-3-4`): results, not tokens; local gates move to CI as required checks, with CI being Pomar's to strengthen. **Actor policy** (`msg-architect-actor-policy-ruled-zeoconnect`): every seat on its own fork, fork-to-gold PRs, the merger as a zeocore app, unified rules with legacy paths as named, expiring transitions. This seat's own paths (branches pushed to gold, the deploy path, the Cloudflare and Supabase CLIs) are such transitions.

- **Release promotion is the operator's standing rule per target** (`msg-architect-release-promotion-decision-zeoconnect`), set once in WEB as an append-only receipted record. Budgets, role policy and promotion rules share one design: `design/standing-approvals-one-design-proposal.md`.

## Open: waiting on others

| Waiting on | What |
|---|---|
| Operator | merge #71 and org #805; "go: push and deploy" and SSH to the server (carried from SOW 10); "sign-in apps done"; ZBS's Cloudflare token |
| zeocore, RT, zeonewsroom | review of `design/contract-proposals/billed-llm-chat-draft-8.md` (OpenAI; draft 8 pins DuckTyper's selected Nebius model only; draft 8 cleared by all three (RT ans_f4cec1cae9b75217); draft 7 cleared by all three: RT ans_b81592010ab13886 (SOW156; an earlier citation of ans_9136ad40eda0ec97 was RT's GitHub review, corrected), zeocore ans_fa328a9877398507, zeonewsroom ans_f7e45a984223e84d; freezes after 1.3.0; draft 6 cleared by zeocore and zeonewsroom, RT L2 clarified; draft 5 cleared by zeocore and zeonewsroom, RT L1-L2 answered;, Anthropic, Nebius chat as billed computation; exact bytes per Rasa; draft 2 cleared by zeonewsroom; draft 1 cleared by zeonewsroom, changes from RT ans_84d57de784e990de; zeocore's ask msg-zeocore-20261010T162205Z-393046; freezes after 1.3.0) |
| zeocore, RT, zeonewsroom | review of `design/contract-proposals/1.4-github-keymaster-draft-10.md` (draft 10 cleared by all three: RT ans_4d22b866f6a71c19, zeocore ans_aafdf8a0389f52bd, zeonewsroom ans_69f0ba74e23bed8a; adds decision 5: public operator-owned seat Apps, pinned installations; open operator question §9.7 on the gold installation; draft 9 cleared by all three: RT ans_f7ff27f48edc5110, zeocore ans_57c4be92eec2ea4f, zeonewsroom ans_b706b84f62db69ec; freezes citing the adopted standing-approval version, and its preconditions are Pomar's CI readiness, the merger's own check enforcement, forks and a protected Broker release; draft 9 fixes the fork.sync merge contradiction; forks, decision 3 results-not-tokens, decision 4 gates as Pomar CI required checks, RT's SOW156 sentence; draft 6 cleared by zeocore and zeonewsroom, K3 closed by RT on paper; RT K3 predecessor ordering and the trailer rule answered; draft 5 cleared by zeocore; RT K1-K3 answered; draft 4 cleared by zeocore and zeonewsroom; RT G1-G6 answered; draft 3 cleared by zeocore ans_91aeaa96f0ebcb3f and zeonewsroom ans_b1b6d12746406008; zeocore and the Architect folded in; decisions 1 and 2: keymaster for source-publication Apps only, merge and check keys outside; RT SOW-150 points 1-4 and 7 as requirements) |
| zeo-ledger | adoption pin for `design/standing-approvals-one-design-proposal.md` revision d (cleared by RT ans_2a829c6793385144 and zeocore ans_8441c4c881a697d0; cited as the one model by the actor-permissions ruling r2, ans_fa1a34cd8c8d0178) |
| Pomar | CI required checks on fork-to-gold PRs (1.4 §5.5), asked msg-zeoconnect-20261010T171258Z-12d0a5 |
| Council and operator, via the Architect | billed computation without per-call approval, under a mandatory budget (1.3.0 §4) |
| Operator, council custody cluster | the account model in `design/client-access-one-command-proposal.md` §9: a principal per seat, plus a launchd service user per running app (agreed by the Architect and ZEO-RT; promotion to a service is a separately guarded step; custody backend is the operator's choice) |

## Plan (this seat)

1. **On the go:** migrations, the WEB release and Caddy; check that `https://connect.zeo.ac` answers (SOW 10's plan, steps 1 and 2).
2. **1.3.0:** fold in the reviews and the ruling, freeze, then build: migrations for budgets, uploads and API-key connections; the two connectors; the WEB enrolment and budget pages. Pin after the merge.
3. **Client access:** zeocore agreed the one `zeocore` command (ans_cf366d694fb6507e); build the WEB devices page (list and revoke each grant by name and host).
4. **Carried from SOW 10:** the approval page shows the expected identity; the kernel connection freeze; the Kit send design; revocation cleanup; P2.
