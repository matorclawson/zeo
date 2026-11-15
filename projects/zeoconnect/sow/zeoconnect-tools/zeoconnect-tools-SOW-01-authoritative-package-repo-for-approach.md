---
sow: zeoconnect-tools
project: zeoconnect
n: 1
rev: 14
schema_rev: 17
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: 2026-10-17
updated: 2026-10-18
supersedes: zeoconnect-tools-SOW-01-provider-owner-input-for-approach.md
requested_by: "operator directive 2026-10-18 to answer inbox, audit attributed work/PRs, update Architect main initiative and next goal, request guidance and continue current SOW"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/zeoconnect-tools/org-zeroemployeeorg
branch: records/zeoconnect-tools
last_host: Mac-mini.local
last_head_sow_repo: 16f739093fbcc3530408640defb7e1f0fa67767f
last_head_work_repo: 16f739093fbcc3530408640defb7e1f0fa67767f
issue_first: true
restaufwand: 3
restaufwand_unit: inventory_shape_and_independent_review_stages
done_when: "zeo --commit-check on current SOW has zero failures; evidence hashes verify; spar-A2 explicitly accepts the exact capability map with authoritative repo assignments"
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
    commit: 27ef6826a6463159e1c06d1c4e4fce78a6820213
    check: "none — new map awaits exact spar-A2 APPROACH and repo/owner/mint/registration metadata; not source code"
---

# Authoritative package repo and fixture clarification for active APPROACH

Architect ans_cf9ffb0b5c39e7ef starts spar-A2 APPROACH on map27ef, not approval to build. Owner ans_74f9514511b92521 names the authoritative package work_repo zeroemployeeorg/zeointegrations, fork matorclawson/zeointegrations. Earlier rodriveracom/zeointegrations placeholder was wrong and is superseded for all provider/C03/C24/S1c package rows. Owner-reported main808d83dd106f6de779f101808d7d033e508475e6 has no packages tree and no shipped/published packages; frozen foundationPR2 c1634f2 still precedes implementation, no eventual merged base invented. This correction is substantive and is filed/sent immediately into same intake.

[veyrax-package-repo-and-fixture-clarification-v1.json](../../evidence/zeoconnect-tools/zeoconnect-tools-SOW-01/veyrax-package-repo-and-fixture-clarification-v1.json) records repo override and alternatives.16f selected proposed GitHub read-only typed/provider-double source fixtures from owner's earlier contribution; owner's latest reply also supports original synthetic installed-package alternative. Preserve both as explicitly distinct APPROACH alternatives; do not silently flip frozen map or treat either as authorized build. Ask APPROACH to select/refine exact package acceptance. Synthetic option must reject duplicate entries naming both, unknown/mismatched metadata, preserve production entry names, and receive admitted environment/profile/resources and dependency checkpoint afterGmail. No installed/shipped qualification currently claimed.

No change to initiative/priority/next outcome: APPROACH and repo/contract/mint/registration gates before first source PRs, protecting newsletter and teaching. Rasa final reply keeps C13 unassigned and wants exact repo/contract only when established; no acknowledgment loop. Next action is send this repo correction to same council/Ledger/Architect intake and answer package owner with exact precedence/choice gate; then await actionable APPROACH/owner decisions, no further invented records activity. All decisions/findings/ruling requests this session filed in SOW chain: yes.
