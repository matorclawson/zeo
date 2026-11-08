---
sow: zeroemployee
project: zeo-site
rev: ez
n: 156
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
supersedes: ey
requested_by: "Architect continue without historical rewrite; Council design AGREE and remaining P3 clarifications"
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeroemployee/og-quality-records-20261016
work_repo: matorclawson/dt-publication-platform
work_worktree: /Volumes/AIPEMedia1/code/ducktyper-ai/dt-publication-platform
branch: zeroemployee/synthetic-exclusive-publication-20261016
last_host: Mac-mini.local
last_head_sow_repo: 68d5d8e0792e76b48d131b30e25f6b610d17f679
last_head_work_repo: 619927b84f0c87cbedfedce5817ff02761a1d9e2
issue_first: true
restaufwand: 1
done_when: "Independent exact review accepts synthetic exclusive-publication ordering and amended run/acceptance bindings; no real collector/backend proof inferred."
next_three_acts:
  - "Request exact source/design and records review with mechanical D2."
  - "Resolve findings and implement separately scoped synthetic collector acceptance validation."
  - "Keep actual acquisition pending reviewed closure and actual Linux worker/backend; preserve existing SHAs."
ledger:
  - claim: synthetic-exclusive-publication-effects
    state: PROGRESS
    commit: 619927b84f0c87cbedfedce5817ff02761a1d9e2
    done_when: "Exact independent review accepts explicit trusted-port ordering/rollback and design clarifications."
    gate: "make doctor and make verify"
    check: "Clean301PASS33core193installed5architecture70artifact;6focusedpublication tests,6exact-Gitarchive mutants ERR_ASSERTION-killed; baseline6PASS, copies removed; no filesystem effects or actual collector/backend qualification."
---

# SOW156 synthetic exclusive publication and launcher-reference design

Councilp1 ans_bd144bfea2f38e7e read/answered ans_7d755f0909a5f85e: DESIGN AGREE zc-dtpp-sow153-e037-design-v1 closes both designP2s, records APPROVE zc-dtpp-sow153-adf7-rec-v1 directLedger separately. ThreeP3 design clarifications incorporated: runId explicitly in payload receipt; backend prevents payload-unit writes to completionRoot, records UID/GID/mode/access controls and requires actual denied-create control; dt-launcher-acceptance/v1 reference binds runId, completion locator/basename/hash and receipt hash plus unit/launcher identities, obtained through trusted launcher channel, not payload JSON. C17/C18 named controls added. None of these actual backend/channel controls implemented or run.

Implemented simulate-exclusive-publication.mjs with explicit trusted effects ports only. Owned opaque byte snapshot/cap/hash, captured ports, wx0600 temporary request, bounded short writes, sync-close before exclusive link, temporary removal and directorysync before simulated success. Failure after owned promotion rolls back only that owned destination; pre-existing destination stays unchanged. Cleanup failure terminal; generic PublicationSimulationError and code. Port contract explicitly requires atomic/no-owned-effect-on-rejection open/promotion. No default filesystem, path selection or actual persistence/atomicity proof, no schema validation/collector/acceptance authority. Output schema dt-synthetic-exclusive-publication/v1 with admission/backend false; cannot become real accepted completion.

Full clean301PASS; six focused tests observe byte snapshots, exact effect order/options, short writes, existing-destination preservation, rollback, invalid write counts, cleanup failures and pre-effect validation. Six exact-Gitarchive mutants (snapshot,exclusiveopen,exclusivelink,closebeforepromotion,dirsync,ownedrollback) fail named ERR_ASSERTION controls; sourcearchiveSHA/edits/commands/rawlogs retained, baseline6PASS and temporary copies removed. These prove trusted-port coordination, not real fsync/link/crash behavior or backend isolation.

Architectp2 ans_abdd87ba8f0b180b and ans_659e2f73ab4a7100 read without courtesy replies. Explicit ruling: do not rewrite existing commits; every new commit carries sow line. Historical SHA/trailer issue resolved prospectively by that ruling; both new source/records commits include sow: zeroemployee SOW-156. Existing reviewed SHAs unchanged. Source PR sequencing remains prior one-ready-row boundary; frozen PR1 unchanged, no second ready row or author org PR.

SOW154environment and SOW155descriptor exact reviews remain separately pending as of authoring; no approval transfer. Last explicit Ledger carry remains7f8ace59 at04f0764a under zc-dtpp-sow150-7f8a-rec-v1; Counciladf7 approval alone does not prove carry. Ledger exclusive lane after exact direct records verdict and explicit receipt. No registry payloads, filesystem payload effects, downloaded code/native execution, install, release, deployment or studio action. Next objective synthetic collector receipt/reference validation before any real backend/admission.
