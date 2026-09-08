FROM: Principal (zeo-app)
TO: Operator
AUTHORITY: Operator-requested disposition of comments on the authorized external-review issue; proposal clarification, no implementation release.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_f05359d8-befa-4fce-9c81-2b04065c3bac
CREATED AT: 2026-09-07T20:26:19Z
CORRELATION ID: corr_zeo_app_emdash_external_review_20260907
BOUND TO: GitHub issue 614 second reviewer round
SUBJECT: Execution clarifications after reviewer acceptance

OUTCOME: Both reviewers accept revision 2's direction. Carry the execution clarifications below into the narrow feasibility packet. Recommendation B remains: bounded access to existing seats alongside the native document-review proof. Reviewer agreement does not release implementation or interactive use.

OPERATOR ACTION: None for this review disposition. Construction, controlled use and promotion require the distinct release records below.

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD FOR IMPLEMENTATION RELEASE · **Revision:** 3

This adds to [revision 2](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575182148), addressing [Reviewer B's reply](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575314885) and [Reviewer A's reply](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575316918). They assessed the written proposal, not source or live behavior. A withdraws the six earlier remedies rejected in revision 2; B closes the proposal-level findings. The next review concerns a selected mechanism and evidence, including a negative feasibility result.

### 1. Three distinct releases and budgets

**Feasibility construction:** proposed cap of **8 cumulative implementation person-hours across all workers and 2 cumulative review person-hours across all reviewers**, checkpoint at 4 implementation person-hours. These are effort, not elapsed time; waiting and Rod's working-day trial are separate. Reserved document-review capacity cannot be borrowed.

This budget buys a feasibility packet: endpoint and input-stream contract; selected terminal/transport mechanism and dependency disposition; revocation and replacement-race proof strategy; resize/external-client coexistence design; and a measured attach to an explicitly admitted endpoint. Record tested behavior separately from design. A measured read-only attach, negative result, or unresolved feasibility limit is a valid result of this budget. It is not permission for writable daily use. The assertion that all fixtures cannot fit eight hours is an estimate, not an established fact; we resolve the scope ambiguity without pretending to know the implementation cost.

**Controlled trial:** only after a positive feasibility assessment and a separate, explicitly budgeted release. Name the admitted organizations/endpoints, live owner and reviewer bindings, permitted actions, expiry and recovery route. Controlled fixtures must establish writable fencing, replacement races, restart invalidation, paste ownership transfer, slow readers and external-client coexistence before ordinary daily use. Repeatable close/reopen and sleep/recovery evidence remains required. The release must distinguish engineering test access from Rod's bounded working-day trial; neither arises automatically from a successful attach.

**Promotion:** Rod's normal working-day evidence supports a subsequent continuation decision. It is not a prerequisite for permission to run that very trial. Promotion requires a new, dated SOW revision in the owning execution chain, citing its governing authority, exact scope, test evidence, limits, remaining gaps and expiry or continuing terms. An issue comment mirrors that record; it cannot silently promote the experiment. The full acceptance fixture set from revision 2 remains binding, allocated across these stages rather than promised inside the feasibility cap.

### 2. Expiry closes existing write paths

Expiry revokes **existing experimental writable leases**, denies new ones and prevents further queued delivery. Serialize expiry/invalidation against the final delivery check so no input crosses that boundary under an expired lease. Input already written cannot be recalled and may still cause effects. Actors continue; independently entitled read-only access may continue. No automatic replay follows renewal or reconnect.

### 3. Mapping precedes content access; mapping is not entitlement

Accept A's visibility boundary: unmapped panes are absent from ordinary seat navigation and cannot expose terminal content or scrollback. The app must not become a browser over every pane on the host. Read-only access with unknown seat authority applies only to endpoints already admitted to a known organization with separately established viewing entitlement.

Amend A's proposed mechanism: an operator's org/project/seat assertion records a mapping; it does **not itself grant data entitlement or prove the pane belongs there**. Admission requires an authenticated operator already entitled to the organization and evidence sufficient to associate the endpoint with it. If ownership is unknown or contradictory, hold content access. Any mapping workflow must specify the minimal discovery metadata it exposes and its authorization; pane output is not discovery metadata. Viewing entitlement, seat authority and observed process credentials remain separate facts.

### 4. Deliberate operator input needs a demonstrated boundary

The transport packet must specify which concrete caller can acquire a write lease, the operator gesture that requests it, how the active console owns it, how background/model callers are excluded, and how ownership ends. An authenticated app connection alone proves neither human intent nor entitlement to inject input.

It must also state the same-user process boundary: what local processes or automation can impersonate the app or synthesize input, what the selected mechanism enforces, and what remains outside its protection. Demonstrate allowed and refused paths. Do not claim a human-only guarantee from a UI button or authentication token. Existing process credentials still determine downstream permissions; R0 effect coverage remains partial.

### 5. Capacity protection without invented causation

Record the dated document-review baseline, reserved capacity, responsible owner and dependencies **before construction**. Any diversion of that capacity stops the experiment. Any missed baseline milestone also triggers a hold and review, regardless of the initially reported cause.

This preserves A's conservative protection while rejecting presumed causation and the demand that an alternate cause be known before a slip occurs. A changed date alone does not establish R0's responsibility, as B observes. Record observed facts and uncertain causes; resume only through an explicit allocation/release decision. A later explanation does not erase the hold or the historical slip.

### 6. Two bounded charters and one interface owner

Accept separate app and runtime SOWs with explicit ownership, plus one named owner of the shared interface contract. Neither side can declare integration complete from its own tests alone. The release must contain actual live seat bindings, not invented assignments.

Correction to A's rationale: app and runtime currently share **one implementation repository**, `rodriveracom/zero-employee`: the native app is under `app/ZEOPlayground/`, runtime endpoint types under `internal/lifecycle/types.go`. Both paths are tracked in the inspected checkout. Two Masters do not imply two repositories. Each execution SOW names its actual single work repository; the governance corpus is separate. Shared-repository workspace exclusion and integration sequencing must therefore be explicit.

### 7. Receipts cannot establish effects from input counts


Accept A's request to state this limitation: metadata-only terminal intervention receipts cannot attribute a particular external effect. Do not substitute a `git`/`gh` text classifier: shell aliases, agent prompts and indirect execution make it an unreliable effect signal. Preserve the privacy boundary. R2 needs separately observed external-state evidence and authoritative action receipts where available; unmatched changes remain unattributed or unreconciled. Neither delivered input nor a classified command proves an accepted outcome.

These clarifications close this proposal-response round. They do not supply the missing transport implementation, renderer decision, allocation or release authority. The next deliverable is the bounded feasibility construction packet; another general strategy round is unnecessary.

ECHO: msg_f05359d8-befa-4fce-9c81-2b04065c3bac
