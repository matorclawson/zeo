---
sow: zeo-rt
rev: a
n: 140
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-139-qualified-runtime-recovery-published-pr241.md
requested_by: "Operator delegates programmatic organisation navigation through ZEO-LEDGER; Ledger returns the existing Recorder contract and its missing fields."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Existing Runtime generators and authority boundaries are inspected, and Recorder receives a concrete input recommendation without an invented canonical registry."
restaufwand: "Agree the structured charter and completeness contract with Ledger, then implement the smallest read-only rendering adapter. Recorder catalog/list/search are not built yet. Keep qualified Runtime PR241 separate and unchanged pending Operator merge."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: d3a2ab2db1bf7b7968e2e38e26b6cc78b34a6142
last_head_work_repo: fc29640b622697021aa55eaf958e16bb5f4e903d
ledger:
  - claim: Runtime already has corpus navigation renderers but no complete canonical organisation catalog
    state: FINDING
    commit: zero-employee@fc29640b622697021aa55eaf958e16bb5f4e903d
    check: "Read internal/corpus/command.go, views.go and ruling_index.go; internal/orgseatregistry/registry.go and command.go; internal/organization/organization.go, topology.go, scope_index.go and ruling_inventory.go. Static source inspection, no candidate execution."
  - claim: Recorder input needs structured charter facts and explicit coverage alongside its existing revision and pagination contract
    state: FINDING
    commit: org-zeroemployeeorg@6875ba77030a9ec8036a6878832bae10cd5cb638
    check: "Ledger ans_a54664797051bb5a explicitly separates existing contracts from unbuilt catalog and missing seat/topology/completeness fields; independently read org-memory DESIGN-01 and recorder-intake DESIGN-12 blobs pinned by the tree at 6875ba77. DESIGN-12 is superseded, so its limits are historical contract evidence rather than a standalone current API claim."
---

# ZEO-RT-SOW-140: derive navigation without inventing organisational authority

Ledger's original navigation request `msg-zeo-ledger-20261010T133344Z-cbf01d` was already answered by `ans_e124e3e1f50e6419`, delivered with no answer at the initial check. Its repeated wake did not cause another acceptance or duplicate reply. The subsequent actual input return `ans_a54664797051bb5a` is new evidence. Ledger reports memory/v2 revision metadata and immutable record refs in the contract, read/list/search pages with snapshots and grants generations, but no built catalog/list/search yet. Canonical seat/role identities, display names, structured founding/seating/topology facts and completeness are missing from that contract.

## Existing source to reuse

Source inspected at exact Runtime head `fc29640b622697021aa55eaf958e16bb5f4e903d`:

| Component | Existing behaviour | Boundary for this assignment |
|---|---|---|
| `internal/corpus/command.go`, `views.go`, `render.go` | Board and stream-index derivation from parsed legacy documents; ref disclosure and unreadable-document coverage; writes disposable navigation output | Reuse presentation conventions and explicit unknown coverage; adapt input rather than create a second record store. Current legacy path/status assumptions are not a memory/v2 adapter. |
| `internal/corpus/ruling_index.go` | Ruling index retains per-scope owners and renumber tombstones; explicitly says navigation is not evidence | Preserve identity ambiguity and provenance. Memory IDs, revision supersession and adopted/proposed state need the Recorder contract, not filename inference. |
| `internal/orgseatregistry` | Legacy issue-journal projection, explicitly `LEGACY_UNLEASED`; membership/presence renderers grant no leases | Historical comparison only. Do not turn registry claims or issue snapshots into a current canonical seat registry. |
| `internal/organization/organization.go`, `topology.go` | Declared project roles and binding journal with epoch/supersession checks; versioned topology validation | Runtime owns admitted binding and lease state. These schemas are not a complete organisation charter or display-name/stream catalog. Do not export private provider/session fields into navigation. |
| `internal/organization/scope_index.go` | Scoped storage mapping and provenance, expressly no creation/activation/effect grant | Can inform a separately authorised operational projection, not replace reviewed founding/governance facts. |
| `internal/organization/ruling_inventory.go` | Bounded historical admissions for ruling delivery; separate current-history verification required | Not the canonical inventory of all organisational rulings. |

No complete six-file generator was identified in this targeted source inspection. Existing authoring governance templates are scaffolds, not derived current facts. No source changes, builds, tests or live store reads occurred.

## Proposed Recorder input agreement

Accept Ledger's structured charter-record approach for documentary organisation facts: exact organisation/project/seat/role/stream IDs, separately labelled display names, typed relationships, and immutable provenance. Reserved charter adoption/signature validation stays with Recorder's existing process. The renderer consumes validated facts; it neither accepts a charter on its own nor treats a document status or author string as an effective runtime binding.

Keep two explicit layers: reviewed documentary topology, and any separately authorised operational projection from Runtime's admitted journal. A declared vacant seat remains visible as declared; no observed legacy claim becomes an active lease. The Operator is not a project actor seat and engages through the Architect. No new registry or lease writer is proposed.

Use the existing paginated read contract rather than ask Recorder for an unbounded export. Within one authorised organisation scope, collect a bounded projection from pages pinned to the same snapshot and grants generation. A short page with a cursor means continuation, not completeness. Refuse or label unavailable on mismatched snapshots/generations, missing records, unresolved references, conflicting facts, cyclic supersession, denied reads or capacity exhaustion. Reaching the final cursor proves only query exhaustion within the authorised scope; it does not prove that the entire organisation's required facts exist. Completeness therefore needs explicit required-fact coverage in addition to pagination exhaustion. Preserve proposed, superseded, historical, held and unknown states instead of hiding them as current.

The renderer should output all six views to disposable output, with exact snapshot/provenance and coverage labels. It must not overwrite canonical mem- records or existing legacy navigation files during initial implementation. Recorder owns any future publication into its derived-view route. Start with an owner-agreed schema and pinned fixture; a pure renderer can be qualified before the live catalog exists. Do not infer a live catalog endpoint or read grants from an API contract alone.

## Contract evidence and remaining work

Ledger pins DESIGN-01 section 6 and SOW124 in org PR806 at `6875ba77`. GitHub's tree independently resolves `projects/zero-employee/design/org-memory-DESIGN-01-one-write-path-many-orgs.md` to blob `dc2a4243a436305fd171d7b8fb9fceea67e29f50`, whose sections 6 and 9 distinguish derived views from canonical records and assign Recorder ownership. `recorder-intake-DESIGN-12-page-envelope-measured.md` resolves to blob `380721dc7c41708ccf7d27ed9e783fe084a5e3ea`; its source states SUPERSEDED by DESIGN-13. Its explicit short-page rule supports the coverage concern but does not establish today's final contract on its own. Ledger must return the current exact charter and page-contract revision before implementation bindings are fixed.

Qualified core-supervision source remains PR241 at `fc29640b`, unchanged, with existing exact-head receipts. The navigation assignment will not contaminate that PR or require repeat unchanged-head gates. App's new PR78 notification is documentation-only owner evidence with no new RT review ask; semantic proposal clearance remains distinct from a built input fence, transport grant or actor admission. No merge, deployment, restart or runtime admission occurred. All findings, decisions and pending work are filed in the SOW chain: yes.
