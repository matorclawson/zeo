---
sow: zeoconnect-tools
project: zeoconnect
n: 1
rev: 2
schema_rev: 17
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: 2026-10-17
updated: 2026-10-17
supersedes: "rev 1, runtime mint matorclawson/org-zeroemployeeorg@d72aba45ac75f20d302295352dd50f3572894ffb, same path"
requested_by: "operator directive 2026-10-17 to execute CHARTER-zeoconnect-tools-v1.md First hour; exclusive runtime mint ans_107dd2751e9d221f"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
branch: records/zeoconnect-tools
last_host: Mac-mini.local
last_head_sow_repo: a1bf73fe468b360490cfd3c732aac26c66017702
last_head_work_repo: a1bf73fe468b360490cfd3c732aac26c66017702
issue_first: true
restaufwand: 1
restaufwand_unit: inventory_shape_and_independent_review_stages
done_when: "zeo --commit-check projects/zeoconnect/sow/zeoconnect-tools/zeoconnect-tools-SOW-01-broker-integration-request-map-and.md returns zero failures; evidence SHA256SUMS verifies; council returns explicit design verdict bound to the pushed record head"
next_three_acts:
  - "ZMAIL_INSTANCE=zeoconnect-tools zmsg inbox; read owner, ledger and zeocore replies before further work"
  - "Once ledger installs the ruled lane, obtain its D2 result on the exact pushed records/zeoconnect-tools head; do not widen the lane locally"
  - "After passing D2, request council review of the same head through zeo-ledger; incorporate findings in the next revision before requesting any implementation SOW"
open_questions:
  - id: record-lane
    q: "Architect and ledger: install the zeoconnect-tools records D2 lane and qualify this exact head before routing to council."
    status: OPEN
  - id: canonical-abi
    q: "zeocore: name the canonical tool/component schemas and Broker execution ABI; package owner confirms these are not implemented in the new package repository."
    status: OPEN
  - id: council-design
    q: "Council: review loader trust boundary, component capability/bounds/failure semantics, and maintainer-selected stdio MCP boundary plus SDK/protocol choice."
    status: OPEN
ledger:
  - claim: fixed-source-map-and-original-delivery
    state: FINDING
    commit: 28ea5b6e7e3c4ee3e6fee47e354cd31348d58b48
    check: "cd projects/zeoconnect/evidence/zeoconnect-tools/zeoconnect-tools-SOW-01 && shasum -a 256 -c SHA256SUMS verifies the preserved source-map artifact; ZMAIL_INSTANCE=zeoconnect-tools zmsg show msg-zeoconnect-tools-first-hour-request-flow-map-20261017 reads its Architect delivery. This is a documentary finding, not a runtime behaviour proof."
  - claim: maintainer-seam-rulings-incorporated-in-design-v3
    state: FINDING
    commit: a1bf73fe468b360490cfd3c732aac26c66017702
    check: "git show a1bf73fe:projects/zeoconnect/evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/loader-components-mcp-design-v3.md compared with ZMAIL_INSTANCE=zeoconnect-tools zmsg show ans_8de93568daa08595; documentary review records composition-only loading, startup refusal, declared component capability and shared-service/stdin-out MCP requirements. No implementation claim."
  - claim: independent-design-verdict
    state: HELD
    commit: a1bf73fe468b360490cfd3c732aac26c66017702
    check: "none — D2 lane and council verdict are pending; no independent approval is asserted"
---

# Broker request map and integration design first hour

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on D2 lane and council review.

Stream: zeoconnect-tools. Execution model: AGENT. This is the seat's sole active task. Runtime exclusively minted `zeoconnect-tools-SOW-01` in `ans_107dd2751e9d221f`; the original mint is preserved byte-for-byte in the evidence folder. The first-hour map and design are prepared and delivered for routing. The minted completion condition includes independent council review, which remains outstanding. No later implementation is charged to this records-only SOW.

## First hour acts and source findings

Read `/Volumes/ZeoWork/zeoconnect-tools/CHARTER-zeoconnect-tools-v1.md` in full, the work repository AGENTS/CONTRIBUTING instructions, the messenger skill, and org authoring instructions. Fetched work-repository `upstream` and created `zeoconnect-tools/first-hour-design-20261017` from `upstream/main`, `88e8311a24efa0a485efd0d9eb3c822dd57ef905`. That checkout remains clean. Requested the runtime mint rather than choosing an identity.

The [request-flow map](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/veyrax-broker-map.md) compares VeyraX agent discovery/request, caller auth, OAuth/custody, provider dispatch, consent/approval, records/replay, component response and MCP with the Broker at that source head. It was delivered to the Architect as `msg-zeoconnect-tools-first-hour-request-flow-map-20261017`. The map's pending-mint line is preserved as part of the exact original delivery; the assigned identity is the one above.

The map pins VeyraX `1cdddde9d5d76b9891896ca78a95e069647e81df` and zeocore `2e7cb11fa9aaf133876c02c1eea8f1ccd94bba04`. Thirty-six named source files matched their committed bytes. VeyraX has a useful common catalogue and data/component response, but the inspected component handler and renderer carry/compile JSX. Its actual advertised MCP server implementation is outside this checkout; native calls to external MCP tools are forwarded to a configured service. ZEOconnect's operation admission, custody, exact approval and journal must remain the execution boundary.

These are source findings. A single public WEB release-header read attempt returned HTTP 403; it was not retried and no live release/admission fact was inferred. No provider request, application import, VeyraX quickstart or integration test was run. Runtime behaviour and production admission remain unverified by this map.

## Design and maintainer review

The [current design is revision 3](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/loader-components-mcp-design-v3.md). It orders the work as loader, component results, then MCP. Revision 2 remains in evidence. The initial mail-only submission `msg-zeoconnect-tools-first-hour-council-design-20261017` was not routed by ledger; it was a draft, not a council filing or verdict (`ans_d2b5fed725af8f8f`). This pushed record is the concrete replacement for routing.

The maintainer accepted the order and trust boundary in `ans_8de93568daa08595`, with these requirements now incorporated:

1. The release inventory pins distribution/artifact; connector revisions are composed by hand in a separate maintainer-reviewed seam PR. Packages load only during composition, never at Broker module import time, and a failed selected entry refuses startup. Discovery never admits an operation or extends the owner-allowable list.
2. Credentials enter a reviewed adapter only inside the existing per-call custody callback. Packages do not read credentials from files/environment, own a store, refresh/retry a provider 401, or accept caller-selected origins. Installed Python is trusted Broker code; conformance is not a sandbox claim.
3. Components use zeocore's canonical data-only schema and a new declared capability. Clients without that capability get exactly today's bytes. Persist the component for replay; presentation failure cannot turn a confirmed effect into failed_safe. Proposed bounds and the canonical schema still need review.
4. The first MCP boundary is a credential-free stdio facade over the existing hosted member client. A separate behaviour-preserving shared application service refactor, owned or approved by the maintainer, waits for invocation recording and centralises admit, record and invoke. MCP cannot duplicate or bypass that policy. A remote endpoint needs a separate authorization-binding ruling; SDK/protocol adoption also needs a named ruling.

The design includes qualification for installed entry-point discovery, duplicate/pin/ABI refusal, grant/resource/tenant isolation, controls and expected-binding at dispatch, secret canaries, provider 401 without retry, stored component replay, exact write approval/resumption and REST/MCP parity. These are proposed future checks, not tests reported as passed this hour.

## Owner coordination and sequencing

`ans_fe622c788eafd445` confirms D1 #151 is OPEN at `85f29af9`; #150 merged at 11:52Z. The maintainer's queue is D1, subject guard, create-organisation, members, invocation record, then the Rasa move request, then UI/integrations; this seat follows them unless the Architect resequences. New write support waits for D1's actual merge. MCP waits for the invocation recorder and shared-service refactor. Freeze and pinned zeocore remain in force until their owners rule otherwise.

The package owner cites zeocore-SOW-36 rev 5 at org fork `0f2bf62e2` in `ans_6d2c864b07ccc9a4`: unchanged `zeo_core.integrations` names, one Google distribution for six names and metadata-only manifest direction. No implemented canonical machine schema or safe credentialed fixture exists in the empty new repository yet. Its ffmpeg pilot proves discovery only. `ans_9cf5927651dfd07e` accepts leaving serialization/execution/component ABI pending joint design and using an admitted synthetic operation for future credentialed proof. Existing Gmail/newsletter work stays with zeoconnect-integrations; `msg-zeoconnect-tools-first-hour-boundary-20261017` requests its seam, with no answer yet at filing. `msg-zeoconnect-tools-first-hour-component-contract-20261017` requests zeocore's canonical schemas/ABI.

The runtime mint's record_ref is `matorclawson/org-zeroemployeeorg@d72aba45ac75f20d302295352dd50f3572894ffb:projects/zeoconnect/sow/zeoconnect-tools/zeoconnect-tools-SOW-01-broker-integration-request-map-and.md`. Implementation in rodriveracom/zeoconnect requires a separate runtime-minted SOW after design review and sequencing.

## Evidence and filing limits

[SHA256SUMS](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/SHA256SUMS) lists exactly the other evidence files, all under 1 MB. [source-evidence.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/source-evidence.json) records source revisions/digests and original deliveries. Evidence hashes and `git diff --check` pass. Canonical SOW lint is run through the installed `zeo --commit-check` command; the older bare `sow-lint FILE` form routes to an unknown command on this installation. No ZEOconnect code changed, so no code-suite or provider-runtime result is claimed.

Ledger `ans_feaf06c631c7495c` and `ans_d2b5fed725af8f8f` require the exact pushed record head and passing D2 before council routing. This seat currently has no D2 lane; ledger has raised it with the Architect. Council review is reported unavailable until 2026-10-21 at 08:00 Europe/London. The absence of the lane is recorded and escalated through the existing owner route, not bypassed. Normal fork records push is within standing clearance; no gold push, merge, deploy, live admission/control change, new dependency installation or secret access is authorized here.

## Resume pointer

Read this SOW and the revision 3 design, then inspect this seat's mailbox. Obtain the ledger's D2 result after its lane ruling and submit this exact pushed head once for council review. Preserve all pending contract/ABI questions; an owner shape acceptance is not a council verdict or permission to code. After the verdict, answer findings in a new record revision; request a separate implementation SOW only when the queue and predecessor merges permit it.

All decisions/ruling-requests this session are filed in the SOW chain: yes. The outstanding work is independent qualification and review, not missing implementation within this first-hour task.
