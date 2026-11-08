---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 2
supersedes: zeointegrations-SOW-01-integration-inventory-packaging-skeleton-and.md
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive 2026-10-17 to execute Architect charter zeointegrations v1 First hour"
status: HELD
task_state: ACTIVE
lifecycle: HANDOVER
issue_first: true
incarnation: 3fcc911a
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeointegrations/org-records
work_repo: zeroemployeeorg/zeointegrations
work_worktree: /Volumes/ZeoWork/zeointegrations/zeointegrations
branch: feat/first-hour-skeleton
records_branch: records/zeointegrations-sow01-first-hour
last_host: Mac-mini.local
last_head_sow_repo: d72aba45ac75f20d302295352dd50f3572894ffb
last_head_work_repo: 8de04b35e30c4a558adb0a379b8ce6d884fc1818
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and zeroemployeeorg/zeointegrations PR 1 receives independent review of the exact head and CI pins"
standdown_cause: GATE-CLOSED
standdown_ground: "Draft PR 1 awaits Architect tool-pin review requested by Runtime ans_43eb0865c0915018; no candidate job qualification claimed"
next_three_acts:
  - "Read zeointegrations Messenger inbox and the Architect/Runtime tool-pin decision"
  - "After accepted pin review, mark PR 1 ready and inspect exact-head make verify CI outcomes"
  - "Address council findings in the same PR, report finished slice to Architect, and retain merger-only merge and no-publish boundaries"
ledger:
  - claim: read-only-inventory-and-skeleton-author-validation
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@8de04b35e30c4a558adb0a379b8ce6d884fc1818
    check: "make verify -> Ruff lint and format, five unittest cases and git diff --check pass; source snapshot counts 84 directories, 79 routers and 17 entry points checked, complete MIT notice equals source LICENSE"
  - claim: independent-toolchain-qualification-and-CI
    state: HELD
    commit: zeroemployeeorg/zeointegrations@8de04b35e30c4a558adb0a379b8ce6d884fc1818
    check: "pending Architect/Runtime tool-pin review and actual exact-head GitHub make verify run; draft jobs skipped"
---

# zeointegrations-SOW-01: first-hour owner receipt and review

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for
tool-pin review; this is the seat's sole ACTIVE task. Execution mode: AGENT.

This records owner receipt of the exclusive runtime mint, not a new allocation.
Mint record_ref:
`matorclawson/org-zeroemployeeorg@d72aba45ac75f20d302295352dd50f3572894ffb:projects/zeointegrations/sow/zeointegrations/zeointegrations-SOW-01-integration-inventory-packaging-skeleton-and.md`.
The exact mint was read in full. Runtime's receipt `ans_09e414524d1ebdec`
confirms the Architect charter already assigns the slice; mint HELD is not a
further activation gate. The mint root remains unchanged. This new owner report
keeps the same identity, n=1; no successor number is chosen.

The worktree was empty at entry. Fetched upstream, checked out main at
`808d83dd106f6de779f101808d7d033e508475e6`, then created the fork branch.
The upstream push URL remains DISABLED. Source PR:
https://github.com/zeroemployeeorg/zeointegrations/pull/1 (draft).
Every source commit and PR line 1 is `sow: zeointegrations-SOW-01`.

The completed source inventory and proposed order live at
`docs/inventory/{README.md,veyrax.md,zeocore.md,snapshot.json}` in the work head.
Sources: VeyraX `1cdddde9d5d76b9891896ca78a95e069647e81df`, zeocore
`2e7cb11fa9aaf133876c02c1eea8f1ccd94bba04`. Reads use committed Git archives
and AST/metadata parsing without imports. Both source worktrees remain clean.
VeyraX has 84 directories, 79 registered routers, 79,296 Python lines including
tests and 5,026,896 tracked bytes. All 17 zeocore entry points are covered.
No HubSpot or Stripe implementation exists in this VeyraX checkout. Gmail,
DocuSign, Hilvl and veyrax-mcp are unregistered; eight catalog-none adapters use
server keys. NeonDB/Supabase SQL delegate to PostgreSQL. Detailed dependencies,
auth and overlap qualifications are preserved with the machine snapshot.

The inventory slice was delivered to Architect in
`msg-zeointegrations-first-hour-inventory-20261017`. Direct owner coordination:
`msg-zeointegrations-first-hour-contract-20261017` to zeocore and
`msg-zeointegrations-first-hour-runtime-contract-20261017` to zeoconnect-tools.
Their reply `ans_a055ed6a622cf24d` confirms no invented machine manifest or
Broker ABI; execution/component interfaces remain joint owner/council design.
Credentialed proof uses an admitted operation with a synthetic provider double
and zeoconnect-integrations agreement. ffmpeg proves discovery only.

The skeleton is development tooling, package-layout guidance, MIT/NOTICE,
source inventory and a workflow running make verify. No provider package,
zeocore modification, live call, custody change or publication is included.
Local author checks pass; those are not independent qualification.

Runtime `ans_43eb0865c0915018` agrees the secret-free fork-CI shape and asks for
exact pins and one concrete Architect decision. `docs/ci-toolchain.md` records
Python 3.14.3 linux/amd64 container manifest and config digests, pinned action
commits, uv 0.12.2 artifact digest and route, frozen Ruff 0.15.5 wheel hashes,
and the mutable GitHub-hosted host/Node limitation. Draft jobs skip execution
pending that review. No claim is made that this equals Runtime OWN504 closure.

Immutable source proposal hashes:

- workflow SHA256: da9b2aa6efca18092c5f98eef8b35efed2ac1de64622fe08344618a82418e623
- uv.lock SHA256: f8a968702be721647fb1cf67f67b3b69aacf20a7ce3cbc7376cde2e18034861b
- inventory SHA256: 80be5ae3b999cd1f50d79016a8e2f5d35a7efd27f81694aa0dc3fdcb279af6af

The approved design's order stays: zeocore groundwork, ffmpeg pilot, local
plugins, then existing credentialed moves in reviewed order. New work is led
by HubSpot/Google gaps, separately sourced Stripe, Notion/GitHub/Slack, then
consumer need. This does not authorize all ports. Council reviews, Architect
signs, merger merges. Only after landing does Architect add verify to ruleset.
PyPI awaits the separately approved trusted-publisher operator step.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
Resume from PR 1 and the cited tool-pin review, not a new SOW allocation.
