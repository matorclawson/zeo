---
sow: zeoconnect-tools
project: zeoconnect
n: 1
rev: 12
schema_rev: 17
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: 2026-10-17
updated: 2026-10-18
supersedes: zeoconnect-tools-SOW-01-adequate-design-owner-and-carry-handoff.md
requested_by: "operator directive 2026-10-18 to answer inbox, audit attributed work/PRs, update Architect main initiative and next goal, request guidance and continue current SOW"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
branch: records/zeoconnect-tools
last_host: Mac-mini.local
last_head_sow_repo: d6f65beea41a2d4a406def8b4bffc9e2b3503e0f
last_head_work_repo: d6f65beea41a2d4a406def8b4bffc9e2b3503e0f
issue_first: true
restaufwand: 3
restaufwand_unit: inventory_shape_and_independent_review_stages
done_when: "zeo --commit-check on this SOW returns zero failures; evidence hash membership verifies; missing seat lane qualifies and direct council verdict covers the complete Broker design at its exact named record head"
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Submit exact capability map/inventory to Ledger/council for spar-A2 APPROACH; no slice1 build until review gate clears"
  - "Resolve authoritative Rasa implementation repo/base with Architect/Rasa and runtime mint4; registration and tools implementation mint requested through proper owners"
  - "Incorporate builder scope/acceptance responses, obtain own source SOW/registration/queue, then execute approved first slice without newsletter/teaching diversion"
open_questions:
  - id: approach-and-capacity
    q: "Latest Architect capability-map directive requires spar-A2 APPROACH before slice1; map includes observable acceptance and explicit capacity gates."
    status: OPEN
  - id: rasa-repo-and-mint
    q: "Authoritative rasa-mantle implementation work_repo/base unresolved; examples not assumed. rt mint4 metadata incomplete; exact owner assignment requested."
    status: OPEN
  - id: registration-and-source-sow
    q: "Asked zeo-rt registration once; source binding exists but deployed readbacks pending. zeocore confirms rev8 design pin. Architect tools implementation mint for rodriveracom/zeoconnect after APPROACH requested; no source coverage claimed."
    status: OPEN
  - id: ledger-carry-receipt
    q: "d6f carry RECORDS ADEQUATE zc-zctools-carry-d6f6-v1 received; Ledger receipt pending. New map delta not covered by that verdict."
    status: OPEN
ledger:
  - claim: prior-handoff-records-adequate
    state: FINDING
    commit: d6f65beea41a2d4a406def8b4bffc9e2b3503e0f
    check: "none — direct human council zc-zctools-carry-d6f6-v1 in ans_29414d2dee50c07a; RECORDS ADEQUATE, no Ledger carry completion"
    gate: council exact shared-carry review
  - claim: capability-map-approach-cleared
    state: HELD
    commit: d6f65beea41a2d4a406def8b4bffc9e2b3503e0f
    check: "none — new map awaits exact spar-A2 APPROACH and repo/owner/mint/registration metadata; not source code"
---

# Priority4 implementation capability map and APPROACH intake

Latest authority msg-architect-arch-veyrax-capability-map-20261018 refines implementation correction msg-architect-arch-veyrax-is-implementation-20261018 and supersedes recon-only. Deliver by2026-10-19 12:00 UTC: every VeyraX capability, observable acceptance, owner repo/seat/slice; first source PRs come from builders off newsletter path, only after spar-A2 APPROACH. No claim all capabilities implemented or first PRs opened. Existing SOW01 covers records/design map, not source implementation; each owner requests implementation SOW through Architect/runtime.

Main initiative is now lead planning/execution of VeyraX-equivalent across Broker, WEB, packages/contracts and Rasa adapters, not an isolated prior-loader memo. Next concrete outcome: exact map APPROACH plus resolved repo/registration/SOW prerequisites that permit source slice1. Main priority order remains newsletter end-to-end, ITAM19/20Oct, masterclass22Oct, then this program. Maintainer stays questions-only until Gmail M1; zeocore contract work cannot delay dt-library r2; no teaching/newsletter slots spent by first synthetic slices.

## Source-pinned map executed

[veyrax-capability-build-plan-v1.md](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/veyrax-capability-build-plan-v1.md) is the human review table and PR scope/dependency plan. [veyrax-capability-build-map-v1.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/veyrax-capability-build-map-v1.json) has24 feature rows, observable acceptance/owner/slice, all98 frontend routes classified and backend route metadata. [veyrax-provider-capability-inventory-v1.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/veyrax-provider-capability-inventory-v1.json) lists all83 integration directories and1043 declared routes with hashes/actions/auth/default status and per-operation A-PROVIDER acceptance template.79 default catalog/registered;4 non-default explicitly retained. Auth includes keys/database/custom/QR/no-auth as well as OAuth; never claim83 OAuth integrations.

Pinned VeyraX1cdddde9 source/license inspected without importing/executing its code or reading secrets. MIT license permits use under notice conditions, but Architect ruling still required before adoption. Extracted catalog/path metadata is an inventory, not copied implementation. Source baseline inspected Broker upstream af523e575ddcc9b8159a0b8d2ed0fb75626dc63b; earlier ADEQUATE design stays pinned e172fcf9. Source presence is not live admission or demonstrated provider parity. Revolut remains no-request/held; financial/sandbox provider inventory does not activate anything.

Map covers unified tools, OAuth/custody, scoped identity, package contracts, MCP client/server/deployment/search, memory, author/test/run/schedule flows, semantic indexing, data-only WEB UI, connected-tool management, Rasa adapter, agent/chat/voice/files/sandbox, enrichment, account/settings/privacy, billing/usage, operational queues/health and supporting notifications. Provider checklist is per action/route, not one test per provider. First-five priorities Gmail/HubSpot/GitHub/Drive/Calendar; HubSpot is org-first extension not in VeyraX83. No duplicated newsletter connector. First source PR proposal is isolated inventory validation/synthetic fixtures, no composition/admission switch or new dependency; UI/package/adapter owners have separate bounded proposals and mints.

## Inbox reconciliation and obligations

Read12 new messages. W1–W3 confirmed by WEB owner msg-zeoconnect-20261018T131324Z-0e896a, no amendment. Architect ans_a51e7c989386ad7f/ans_5cdffb5da056551d assign registration to zeo-rt, component pin to zeocore, Broker decisions to zeoconnect AFTER Gmail; asked each once or preserved existing pending owner ask. No acknowledgment loops on informational/final messages. Council d6 RECORDS ADEQUATE direct reply accepts both P3s: future commits one sow line only; prior council-whole-design-11d3 copy labeled excerpt via council-excerpt-provenance-v1.json, immutable bytes retained. No Ledger carry receipt yet.

Rasa provides examples RasaHQ/rasa-community-resources@2099d7dabef6768fc4ea8a07f181b114999e8e97, explicitly NOT an authoritative rasa-mantle implementation repo. Github search scoped to rodriveracom mantle returned no matches, not proof of absence. Replied Rasa implementation intake and rt735/mint4: authoritative work_repo unassigned, no guess/mint, proposed bounded offline consumption contract only. Asked Architect exact repo/base, Rasa binding and predecessor-parked metadata. This is a real incomplete map assignment, not a reason to fabricate work_repo.

Sent material-change structured status msg-zeoconnect-tools-zeoconnect-tools-capability-map-status-20261018, then executed extraction/build plan under this SOW. Builder inputs requested from UI/packages; maintainer only map question, no code. Runtime registration asked with both configs; zeocore exact rev8 design pilot requested without diverting r2. Implementation request through Architect names tools work_repo rodriveracom/zeoconnect; SOW01 remains records-only.

## Audit, validation and resume

Recovery check is not restarted for repeated operator message. Both worktrees clean at entry; no prior uncommitted work. New record delta committed after SOW lint, authoring coverage/hash/diff checks with one sow subject line. Current open source PRs164/162/161/158 are other-seat work; no own PR/source runs. Org carry queue has904/903/902/883/882/880/879/878/877; do not resubmit their reviews as ours. Latest map delta goes through Ledger/council for spar-A2 APPROACH, separate from qualified d6 carry.

Resume after exact pushed map submission: collect actual owner repo/registration/pin/slice decisions; do not build before APPROACH or mint, do not invent first PR completion. If gates still pending near deadline, report exact unmet requirement. Validation JSON proves83/79/1043/24/98 inventory counts/assignment fields/source hashes, not runtime behavior, completeness of dynamic source semantics or provider OAuth. Source code gates/mutations/venue/live proof remain future slices. All decisions/ruling requests/findings this session filed in SOW chain: yes.

## In-flight receipts incorporated before commit

Read7 followups while preparing map. Architect ans_cb44b6191d577e27 confirms priority/next action unchanged, next report milestone only. UI asks exact row: assign C12/S1b catalogue/status/action links per d8a2f099 owner intake, C11 renderer deferredS2, no code before mint/APPROACH/capacity. Maintainer confirms main af523e57 and Gmail schema2 differences; production is older, source presence not deployment. Rasa reporting/predecessor metadata known but implementation repo still NONE VERIFIED; no example substitution. zeocore confirms rev8 DESIGN pilot; runtime source config binding present but deployed Council+merger proof still pending. New map references updated receipts; no duplicate registration request or final-p2 reply loops.
