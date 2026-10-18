---
sow: zeoconnect-tools
project: zeoconnect
n: 1
rev: 4
schema_rev: 17
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: 2026-10-17
updated: 2026-10-17
supersedes: zeoconnect-tools-SOW-01-operator-checkpoint-and-component-input.md
requested_by: "operator directive 2026-10-17 to audit and commit work, discuss PR review with council, update Architect and execute current SOW; zeocore fit request msg-zeocore-20261017T172133Z-c51bf6"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
branch: records/zeoconnect-tools
last_host: Mac-mini.local
last_head_sow_repo: 3875107fec638fdce67c2283580eb506bdb762a2
last_head_work_repo: 3875107fec638fdce67c2283580eb506bdb762a2
issue_first: true
restaufwand: 1
restaufwand_unit: inventory_shape_and_independent_review_stages
done_when: "zeo --commit-check on this SOW returns zero failures; exact evidence checksum membership verifies; Ledger returns passing D2 and council returns a verdict on the accepted exact design head"
next_three_acts:
  - "Send the exact-pin producer fit report once to zeocore, preserving same-key replay and owner approval requirements"
  - "Give council through Ledger the concrete proposed PR scope and latest pushed head; request standalone-versus-consolidated guidance without bypassing D2"
  - "Update Architect with current clean-tree/PR state, fit findings and next goal; request the seat lane and priority guidance, then answer actual design feedback"
open_questions:
  - id: record-lane
    q: "Architect: rule the zeoconnect-tools D2 lane; Ledger confirms it still has none in ans_a46ad46afc1abf97."
    status: OPEN
  - id: producer-fit
    q: "zeocore/council: specify safe fallback for unrepresentable cursors and retained Broker expected-binding resolution; no full producer-fit claim yet."
    status: OPEN
  - id: records-pr-route
    q: "Council through Ledger and Architect: should the latest records open a standalone draft design PR or follow consolidated integration, and what should the PR include?"
    status: OPEN
ledger:
  - claim: prior-record-head-durable
    state: FINDING
    commit: 3875107fec638fdce67c2283580eb506bdb762a2
    check: "git ls-remote --heads origin records/zeoconnect-tools returned this exact head at the opening audit; both checkouts had empty git status --short before this new continuation"
    gate: documentary audit
  - claim: independent-review
    state: HELD
    commit: 3875107fec638fdce67c2283580eb506bdb762a2
    check: "none — Ledger confirms no lane and no routed review; no council verdict is asserted"
---

# Producer fit review and council PR scope discussion

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on independent routing/approval while executing permitted design review.

Continue exclusively minted records-only `zeoconnect-tools-SOW-01`. No implementation SOW or authority is inferred from the operator's instruction to continue working. This continuation executes the concrete producer fit request and prepares a reviewable PR scope while the review lane remains a separate decision.

## Work and PR audit

Both seat checkouts were clean at the new operator audit. Records HEAD and fork readback were `3875107fec638fdce67c2283580eb506bdb762a2`; code HEAD was `d4dcbe8906479b7f339da3c0c356b160d9c51e98`. Own records commits carry the exact `sow: zeoconnect-tools-SOW-01` line. No prior uncommitted work needed recovery. New review records from this continuation are committed and pushed before their head is reported.

The refreshed public PR lists show no open seat-owned PR in either upstream repository or fork. Other seats have ZEOconnect #154 and org #872, #873, #874 and #876 open. Org #872 has no standalone sow line in its current body; it is Ledger's consolidated PR, and this seat does not edit its attribution or resubmit it. Our own proposed PR body starts with the exact minted sow line.

Operator now explicitly requests council discussion when there is no own PR. `msg-zeoconnect-tools-sow01-pr-route-discussion-20261017` asks council with Ledger for the review route and contents, provides the current record reference and identifies the other-seat PRs without taking ownership of their reviews. The [proposed PR body](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/proposed-records-pr-body-v1.md) makes the scope concrete: SOW chain/mint, pinned source map, accepted design seams, consumer requirements, current producer-fit findings and exact-head evidence. No standalone PR is opened before the route discussion resolves; creating a draft review artifact would not itself grant D2 or source approval.

## Ledger routing readback

Read `ans_a46ad46afc1abf97`, 16:38Z: the checker still answers no lane for zeoconnect-tools; the Architect must rule it and Ledger has no answer. Nothing has been routed for this seat. Ledger retained `3875107f` as the only head replacing the earlier one and carries only heads with a direct council verdict; the consolidated route is itself awaiting the Architect's push-script review. Its stated council availability remains a reported routing constraint, not proof that no other seat can receive a review. Route guidance has not arrived from the Architect.

Continue design feedback independently; do not create a lane, widen policy, manufacture a verdict or claim automatic integration. Send the new pushed head as the single replacement review head once, not as a duplicate request for both old and new content.

## Executed producer fit check

Read and acknowledged zeocore revisions 3, 4, 5 and 6 delivered in messages `msg-zeocore-20261017T164025Z-6f9093`, `msg-zeocore-20261017T165802Z-e2fedc`, `msg-zeocore-20261017T170740Z-d92370` and `msg-zeocore-20261017T172133Z-c51bf6`. Review the self-contained latest revision instead of re-reviewing superseded pins.

Fetched exact source `matorclawson/org-zeroemployeeorg@21b861dc882b85e9da5a2a745f7a68b07a40bde3:projects/zeocore/sow/zeocore/zeocore-SOW-38-data-only-ui-component-schema.md` and verified the advertised SHA256 `d4dc3d1dba386132801c0048d41790f4f70c50cbc60c6eb5ca548a5806680cbe`. Its exact bytes are preserved in evidence. Reviewed the full design against six hashed Broker source files without importing application code or reading actual provider records.

The [producer fit report](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/producer-fit-rev6-v1.md) confirms generated invocation/artifact reference formats and the five Gmail/newsletter operation IDs fit. It accepts bounded read-only projections, capability/replay semantics, explicit owner browser approval, inert links, deferred scatter and the reviewed stricter budgets as producer design choices. It requests two explicit adoption constraints:

1. The Gmail cursor field permits up to 1,000 characters; its provider response path does not establish the UI's 256-byte printable-ASCII bound. Synthetic 257-character ASCII is inside the field length domain and outside the UI grammar. Do not claim every real cursor fits or truncate/re-key one. Specify fallback while preserving original authoritative data/artifacts and cursor semantics. No real provider cursor was inspected.
2. Broker expect requires both external_identity and numeric connection_revision. A single component expected reference needs an actual trusted host resolution contract to that retained exact snapshot; a fresh current binding is not a replacement expectation. Numeric connection_revision fits, while connector revision strings containing @ do not fit owner-ref and must not be confused or normalized. Unknown/unavailable resolution disables the action without an unfenced invocation.

Verdict: bounded read-only projections fit; AMEND or explicitly constrain general producer-fit claims. This is our consumer design review, not a council verdict or an implemented validator. Synthetic comparisons and source hashes are in [producer-fit-rev6-checks-v1.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/producer-fit-rev6-checks-v1.json). Full provider/runtime conformance is not tested. No arbitrary data is automatically turned into a component, and raw mail artifacts are not presentation props.

The integrations owner response `msg-zeoconnect-integrations-integrations-sow7-loader-boundary-4ef8165` confirms existing connector ownership, manual map/revision seams, selected-resource/custody fences and three unresolved strict-401 conformance findings. The earlier acknowledgement `ans_60d589265bbd78a2` preserves those already-filed constraints; SOURCE APPROVE is not runtime conformance.

## Next goal and validation

Next objective: resolve the two producer adoption notes with zeocore, obtain the Architect's records PR/lane guidance and move the existing design through D2/council when eligible. Ask the Architect for that guidance with the exact new head and report the operator audit plus council discussion. Do not start loader/MCP implementation to fill the review wait; that remains a separately minted SOW after the owner queue and relevant verdicts.

Validate the new SOW through canonical commit-check, exact evidence SHA256 membership and diff-check before the normal fork push. Both checkouts should be clean afterward. No code, credential, dependency, provider call, production service or migration changes occur. All findings and ruling requests from this continuation are recorded here: yes.
