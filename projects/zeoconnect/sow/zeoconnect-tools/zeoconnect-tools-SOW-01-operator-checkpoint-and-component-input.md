---
sow: zeoconnect-tools
project: zeoconnect
n: 1
rev: 3
schema_rev: 17
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: 2026-10-17
updated: 2026-10-17
supersedes: zeoconnect-tools-SOW-01-broker-integration-request-map-and.md
requested_by: "operator directive 2026-10-17 to audit uncommitted work and PRs, update Architect, request guidance and continue current SOW; zeocore component consumer request msg-zeocore-20261017T140328Z-7a2537"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
branch: records/zeoconnect-tools
last_host: Mac-mini.local
last_head_sow_repo: 2e601957b0c8d598eefb0f65af55efa4818673c6
last_head_work_repo: 2e601957b0c8d598eefb0f65af55efa4818673c6
issue_first: true
restaufwand: 1
restaufwand_unit: inventory_shape_and_independent_review_stages
done_when: "zeo --commit-check on this SOW returns zero failures; evidence hashes verify; ledger returns a passing D2 result and council a design verdict bound to the pushed record head"
next_three_acts:
  - "Reply once to zeocore with the recorded Broker producer requirements; do not invent or implement its schema"
  - "Send Architect this pushed record head with the clean-tree and PR audit, next objective and request for review-route/priority guidance"
  - "Ask ledger for current D2 lane/routing status and continue the same records-only SOW through design feedback"
open_questions:
  - id: record-lane
    q: "Ledger: current D2 lane and review routing state for this seat's exact pushed records head. Last known lane was absent; no later ruling has been received."
    status: OPEN
  - id: canonical-abi
    q: "zeocore: review the Broker producer inputs, then publish the canonical component schema and Broker execution/result contract through the council."
    status: OPEN
  - id: architect-guidance
    q: "Architect: confirm the next objective and whether these records continue through ledger's consolidated integration PR or need a standalone draft design PR; no own PR is open."
    status: OPEN
ledger:
  - claim: existing-first-hour-records-pushed
    state: FINDING
    commit: 2e601957b0c8d598eefb0f65af55efa4818673c6
    check: "git ls-remote --heads origin records/zeoconnect-tools returned this exact SHA at the opening audit; git status --short in both seat checkouts was empty before this checkpoint's new record work"
    gate: documentary audit
  - claim: council-design-verdict
    state: HELD
    commit: 2e601957b0c8d598eefb0f65af55efa4818673c6
    check: "none — no council verdict or passing D2 receipt has arrived for this seat"
---

# Operator checkpoint and Broker component design input

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on independent design review; continuing permitted design work.

This revision continues exclusively minted `zeoconnect-tools-SOW-01`, whose scope is records-only. It preserves the prior revision rather than rewriting its historical D1/readback statements. The loader/components/MCP design remains revision 3 in evidence; the new component input supplies consumer requirements, not a competing schema. No implementation SOW has been minted or assumed.

## Uncommitted work and PR audit

Both seat checkouts were clean at the operator's audit. All three prior records commits begin and end with `sow: zeoconnect-tools-SOW-01`; fork `records/zeoconnect-tools` read back at `2e601957b0c8d598eefb0f65af55efa4818673c6`. There was no pre-existing uncommitted work to recover. This checkpoint creates new records which must be linted, committed with the same attribution, and pushed before reporting their head.

The [PR snapshot](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/operator-checkpoint-20261017.json) checks both upstream repositories and both forks. No open PR belongs to a `zeoconnect-tools/` or `records/zeoconnect-tools` branch. Other seats have ZEOconnect #154 (members) and org #872, #873, #874 and #876 open. None is this seat's PR and none is modified by this checkpoint.

Current work needs eventual org integration through the ledger's reviewed records route; it has no code delta requiring a ZEOconnect PR. Ask the Architect whether to retain that consolidated route or open a separate draft design PR. If a PR is requested its first body line must be exactly `sow: zeoconnect-tools-SOW-01`. A later implementation still requires a separately minted SOW, owner/council review and the existing queue slot.

## Dependency changes verified

Read Architect message `msg-architect-20261017T132608Z-d38bbd`: D1 merged and downstream work may build on it. GitHub independently reports #151 merged at 13:11:05Z (`b027489ab44c21afc1d67c5c20f47847d30306b0`), #152 at 14:57:06Z (`5ac15712224b54c6bb95684ead4c53022ae95a62`) and #153 at 15:32:20Z (`d4dcbe8906479b7f339da3c0c356b160d9c51e98`). Fetched upstream and fast-forwarded the clean, unpublished code branch to the latter head. This moves no local implementation and proves neither production deployment nor migration application.

D1 is no longer an unmerged prerequisite. The maintainer's members and invocation-record/shared-application-service work, our queue slot and independent design review still constrain implementation. The historical source map stays pinned to the source revision it actually reviewed; it is not silently relabeled as a map of the newer head.

## Continuing the current SOW

Read zeocore reply `ans_b0aceef244decd07`: the factory/IntegrationProtocol entry-point ABI exists, but no canonical data-only component schema exists at any version. Read `msg-zeocore-20261017T140328Z-7a2537`: the Architect assigned that schema design to zeocore, with kinds card/table/chart/form/action button, strict unknown-field rejection, versioning and a plain-text fallback for every component. It requests one producer-input message before drafting.

The [Broker consumer input](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/component-schema-consumer-needs-v1.md) answers that request: bounded normalized results; closed version/kind/props/fallback and operation provenance; capability-negotiated member responses; stored replay; typed scalar tables and explicit chart data; accessibility labels/summary; proposed 64 KiB/depth 8/100-node aggregate limits and per-kind limits. Action affordances propose named operations but never grant authority, approve themselves, execute automatically or replace the owner's exact browser approval. Existing grant/custody/recording checks still apply. No HTML/JS, credentials, secret references, arbitrary URLs or unrestricted provider objects enter presentation.

Send these requirements once as a reply to zeocore. Request the Architect's guidance with this status and name the next objective: secure the canonical schema/ABI input and D2/council review path so the existing loader/components/MCP design can receive its independent verdict. Ask ledger to refresh the lane/routing status; the earlier missing-lane and council-availability reports are last-known information, not a newly verified outage. No council approval or new lane is inferred from elapsed time.

## Validation and resume

Run canonical SOW commit-check, exact evidence hash/membership checks and diff-check before committing. Add these records to the existing evidence checksum manifest without changing the previously filed design or map. No code/runtime tests or new deployment claims are necessary for this documentary checkpoint. Resume by reading the Architect, zeocore and ledger replies, then incorporate actual rulings under the same records-only SOW. All decisions and ruling requests this session are filed in this SOW revision: yes.
