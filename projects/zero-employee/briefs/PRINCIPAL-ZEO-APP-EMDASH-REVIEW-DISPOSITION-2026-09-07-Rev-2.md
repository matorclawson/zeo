FROM: Principal (zeo-app)
TO: Operator
AUTHORITY: Operator-requested review of feedback on the previously authorized external-review issue; proposal amendment only, no implementation release.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_0ab63334-b5a3-4b4d-ba4b-02253967e8b7
CREATED AT: 2026-09-07T20:01:51Z
CORRELATION ID: corr_zeo_app_emdash_external_review_20260907
BOUND TO: GitHub issue 614 review comments 5575137050 and 5575140561
SUBJECT: Reviewer dispositions and amended console proposal revision 2

OUTCOME: Both reviewers support B. Retain that recommendation with the contract changes below. The interactive-access blockers are accepted as requirements; implementation proof remains outstanding. Several proposed metrics and status inferences are deliberately amended rather than adopted literally.

OPERATOR ACTION: None required to consume this disposition. Implementation remains unreleased pending the narrow transport proof, concrete capacity allocation and explicit reconciliation of the existing terminal restriction.

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD FOR IMPLEMENTATION RELEASE · **Revision:** 2

This is an additive amendment to the proposal in issue #614. Revision 1 and both reviews remain intact. **Reviewer A** is the [first review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575137050), which discloses prior involvement in the earlier terminal restriction. **Reviewer B** is the [second review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5575140561). Both reviewed the issue, not the source or running product. Their agreement is design feedback, not independent implementation acceptance.

## 1. Recommendation and explicit policy delta

Proceed toward a bounded existing-seat console experiment alongside the current native document-review proof. The console proves access to existing work; native review proves an authorized outcome. Neither substitutes for the other. The next deliverable is a narrow transport/interaction packet with measured feasibility and named resources, not another general architecture programme.

Reviewer A is right that the earlier restriction is broader than sequencing. I re-read the filed bytes: `zeo-operator-dogfood` SOW-02, lines 84–110, excludes consumer tmux capability, allows later terminals only from a work item's **Show details**, forbids a terminal sidebar destination and requires intervention receipts. App programme `zeo-app-ada-2027` SOW-03, lines 78–84, carries that restriction; SOW-04, lines 66–72, retains profile separation and excludes terminals from the current proof. Dogfood SOW-03 and successors retain the first-proof-first sequence.

**Proposed scoped exception, not an already-effective supersession:** allow direct seat-console navigation in the internal Operator profile for the bounded R0 experiment; do not require an active work item to reach a continuing seat. Retain consumer capability exclusion, native document-review acceptance, intervention accounting and the prohibition on unattended model-generated shell input through the Operator console. Classify ordinary operator input separately from rescue of a supposedly autonomous workflow; log both, but only the latter establishes an automation failure.

The release record must name these exact restrictions and adopt the exception explicitly. This comment does not silently supersede a governing SOW. The experiment's permission ends at its evidence checkpoint unless explicitly promoted. Expiry disables new experimental writable attachments; it does not stop actors. A successful terminal remains an available operator tool if useful; automatic demotion based on time spent in it is rejected below.

## 2. Concrete R0 contract

### What the seat view establishes

Organization and project are separate fields: the organization supplies the authority boundary; a project sits within it. A seat header shows canonical seat, recorded binding/generation, observed endpoint/incarnation, connection state and observation time. Credential identity is a separate observation with source, scope and age, or **unknown**. Host-wide `gh auth status` does not establish which credential an existing process will use. Matching names do not establish matching authority.

Show current assignment only from a durable source; otherwise display **Current assignment unavailable**. A known canonical brief reference and readable history belong in the minimum useful surface; automated filing does not block R0. Disclose truncated or missing history and the period during which output was unobserved.

Bring truthful activity visibility into R0, but do not implement the proposed `output recently → working` inference. Keep separate observations:

- **Transport:** attached, disconnected, replaced or unknown.
- **Output:** last observed output time; absence means quiet or unobserved, not idle.
- **Provider state:** working/turn-ended/input-requested only when a supported event establishes it, with freshness; otherwise unknown.

An explicit fresh input request can receive attention priority. Unknown or stale observation must remain visible. Do not reorder the seat under the operator's pointer on every output event. This addresses polling cost without presenting a terminal activity heuristic as work truth.

### Operator input, authority and acknowledgements

R0 permits deliberate Operator interaction with an existing process under that process's existing permissions. That input can cause GitHub or other external effects. It is not converted into structured ZEO approval, and R0 does not claim those effects passed runtime authorization. No unattended model, background job or compiled surface may use the Operator input endpoint. Enforce this at authenticated runtime/session boundaries, not merely with a UI flag.

Read-only means input-disabled, not access-control-free: viewing still requires the operator's entitlement to that organization's data. Read-only viewing may remain available when the actor's seat authority is unknown. **Writable** access requires a current verified seat binding and endpoint mapping. An unknown credential observation is clearly shown and does not imply verified effect authority; a known contradictory identity holds writable admission for reconciliation. No actor gains new credentials or authority by attaching.

Bind each writable stream and input batch to the endpoint incarnation and current binding generation, with one writable app owner. Verify them at actual delivery and serialize invalidation against queued writes. Rotation, replacement, expiry or loss of mapping ends writable admission; pending data cannot migrate to a successor. Runtime restart invalidates write leases and requires revalidation without killing the actor. A one-time attach check is insufficient. If the adapter cannot establish the necessary identity or close the replacement race, that endpoint remains input-disabled.

Record distinct states: **received by runtime**, **written to transport**, **output observed**, **agent action evidenced**, **work accepted**. Transport write is not agent execution. Input delivery is uncertain when an in-flight write lacks a definitive transport disposition, including a lost acknowledgement. Lack of subsequent terminal output is not evidence of lost input. Never automatically replay input across a broken or uncertain connection, including Enter. A timer may trigger an observation warning, not invent a delivery verdict. Routine receipts retain input counts and sequence/disposition metadata, not raw command text or secrets.

### Coexistence and transport boundary

Permit multiple app viewers but only one writable app attachment per endpoint. A second view is read-only. Transferring ownership freezes new input; a pending paste must be resolved or marked uncertain before transfer. Reads and closing a view must not stop the actor or disconnect another viewer.

The transport experiment must choose and test one resize policy with different-size viewers and an attached external terminal. The provisional requirement is that the writable app view controls app-originated resize requests; read-only app views never issue them. External tmux clients may still affect geometry and input: app exclusivity is not fleet-wide exclusivity. Do not silently detach the external recovery client or claim it is fenced. Any stronger coexistence policy requires proof and an explicit implementation decision.

Retain runtime-mediated transport as the proposed baseline. The optional direct app-to-tmux lease is not accepted yet: it moves the final write boundary into the app and could outlive runtime revocation. Reconsider only if measured latency/restart behavior requires it and the alternative proves equivalent revocation and accounting. No terminal dependency is selected; neither a native package nor a web terminal is presumed compliant with the existing renderer decision.

### Receipts and external effects

An attachment/intervention receipt records operator, organization, seat, binding, endpoint incarnation, input owner, times, input-byte counts and disposition; interrupted sessions remain open/uncertain until reconciled. It must not claim downstream effects merely because input was written.

R0 always labels controlled-effect coverage as partial. Before R2 claims complete coverage for a particular workstream, reconcile the scoped external objects against operation receipts, with source cutoff and health. Unmatched refs/PR changes are **unattributed / not reconciled**, not automatically “performed outside ZEO”: missing, delayed or corrupt receipts are alternative causes. Label an effect outside the controlled path only when evidence establishes that. Unknown actor attribution remains unknown. A complete GitHub audit cannot establish complete coverage of unrelated publishers or services.

## 3. Workspaces and filing: an enforced, recoverable operation

The agent supplies content and a runtime-bound packet reference, not an authoritative destination. The runtime resolves the admitted repository, canonical worktree, Git common/admin identity, branch or exact detached revision, writer generation and artifact path. An environment packet ID aids routing but is not authentication. Caller binding must be authorized for that packet. Check the specific checkout, not just repository name or common directory; two worktrees can belong to the same repository.

Serialize ownership against actual writable resources, across sessions: checkout/index for file changes, branch/ref and integration lane where applicable. Use isolated writers and explicit pathspec commits. Record the staged path list and the actual committed file set in the receipt; displaying the index is not a substitute for checking it. Do not copy unrelated staged work into an artifact commit.

Filing crosses filesystem, Git, remote preservation and message delivery. It is **not one atomic transaction**. Use a stable operation identity and persisted stages. At retry, reconcile content/digest, existing commit, observed remote ref and delivery acknowledgement before advancing. Conflicting results refuse; uncertain external effects are inspected rather than replayed. Test crashes after write, commit, push and delivery, each before its receipt is recorded. “Delivered” names the recipient, content digest, channel and delivery evidence; consumption remains separate.

Completion requiring a brief must carry a filing receipt checked against the commissioned destination and actual bytes. A direct scratch write cannot satisfy it. Include lint/claim-verification results alongside custody evidence: correctly filed content can still be wrong, and independent substantive review remains necessary.

R1 covers two populations: runtime-created resources must have ownership at creation; pre-existing and externally created resources must appear in the reconciled census as owned, preserved-unclaimed, missing/unreachable or retired, each with a next owner/action where needed. Require full inventory accounting at a dated cutoff, not fabricated knowledge of every resource's owner. Being unclaimed never implies safe deletion. Historical migration remains an open finding until explicitly disposed.

## 4. Capacity, acceptance and trajectory

**Proposed feasibility budget:** at most 8 cumulative implementation hours plus 2 independent review hours, with a checkpoint at 4 implementation hours. This is an estimate-bound experiment, not a promised delivery date or implementation authorization. If the transport proof requires lifecycle reconstruction, credential migration or broader fleet reconciliation, stop R0 and return the measured dependency. Do not expand it silently.

Before any implementation starts, the release packet must record exact live owner/reviewer bindings for console and document-review work, exclusive files/resources, shared-interface owner, the existing proof's dated baseline and reserved capacity. Role responsibility is app Master for the terminal UI, runtime Master for mapping/input transport, and the respective independent Sparrings for review; these are responsibilities, not claims that people/agents have been allocated. **Maximum attributable slip of the document-review baseline: zero working days.** Any unplanned diversion of its reserved writer/reviewer capacity pauses R0. An absent baseline or allocation means B is not released, not that it has infinite budget.

For R0 admission, require one normal day using real Claude and Codex sessions and counted exercises: at least 10 view close/reopen cycles in total, at least 5 per provider, plus app quit/relaunch, runtime restart and sleep/disconnection/recovery. Record actor identity before/after each benign recovery. Add deliberate binding invalidation, process replacement during queued input, two app windows, external terminal coexistence with different dimensions, ownership transfer during paste, and sustained output with a slow reader. Require zero observed wrong-target or duplicate input, no undocumented loss, visible uncertainty, and zero actor stops caused by view/runtime closure. Negative replacement tests must refuse; they do not require the deliberately replaced process to remain identical.

Measure **access adoption** separately from **coordination burden** and **accepted work**. The 80% app-use gate cannot pass R2 while Rod relays messages between embedded terminals. R2 requires a real workstream with zero manual seat-to-seat relay and zero routine GitHub administration, with unresolved work, failures, receipt coverage and external discrepancies counted.

Publish raw departure and exclusion counts, reasons and observation coverage. Audit a sample of specialist-diagnosis exclusions rather than imposing an arbitrary 20% ceiling. If exclusions or missing observations prevent a defensible denominator, the percentage is inconclusive. Optional, narrowly scoped existing activity logs may flag discrepancies for Rod's daily reconciliation; shell history/reflog/tmux activity do not establish exact departures, human authorship or causation. Do not ingest raw commands or silently enable broad activity collection. Actor statements about received messages are additional claims to reconcile, never the ground-truth denominator.

Repeated in-app friction and work-specific failures can justify a composed surface even when Rod never leaves ZEO. Existing commissioned work, authority requirements and accessibility also qualify. A “two actions in a console” test does not measure clarity, error avoidance or decision quality. Therefore the departure ledger is important evidence, not the sole admission mechanism.

Track manual coordination time per accepted work item, polling rounds, relays, recovery effort and decision latency by comparable work type. Console minutes are diagnostic only. A high terminal share during intensive development is not failure. After two comparable weekly cycles without improvement in targeted coordination costs, review scope and stop adding console features until the bottleneck is resolved; do not remove useful access to force a metric down. If the first week shows decision/review work dominates the friction, prioritize the already-commissioned review surface. This is evidence to redirect investment, not proof of a causal counterfactual. Record Reviewer A's prediction that review/approval will be the first recurring unmet job as a hypothesis to test.

## 5. Finding-by-finding disposition

References below use each review's own section numbering. **Accepted** means incorporated into this proposal, not implemented or independently verified.

| Review finding | Disposition |
| --- | --- |
| A §1: explicit Operator-only supersession and retirement | Accept the explicit policy delta; verified the actual restriction. Amend to a proposed exception requiring release, not a self-executing supersession. Time-bound experiment permission; retain useful tools after acceptance. |
| A §1 and B §1: numerical stop/capacity/flip to A or C | Accept; budgets, zero attributable delay, baseline and exact assignments are pre-code gates. Mapping ambiguity requires measured diagnosis, not a “handful” heuristic. |
| A §2: move minimal attention into R0 | Accept the polling problem; change the suggested state semantics. Output and silence are observations, not working/idle proof. |
| A §2 optional and B §2: identity/history/current SOW | Accept; header, freshness, missing history and known canonical reference in R0. Unknown assignment stays unknown; automated filing is R1. |
| A §3 blocker and B §3 blocker: effects through adopted consoles | Accept the boundary failure and manual receipts. Controlled-effect coverage is partial in R0; scoped external reconciliation gates R2 completeness. Do not assert every downstream gate is bypassed or every unmatched effect happened outside ZEO. |
| A §3: recorded/observed identity; B §3 admission modes | Accept with separate viewing entitlement, endpoint/binding/credential observations and explicit writable policy. Host account inspection cannot prove a process credential. |
| A §3 stale epoch and B §4 delivery-time binding | Accept as an interactive-release blocker; invalidate streams at the final write boundary, refuse successor migration and test replacement races. |
| A §3 uncertain write and B §4 acknowledgement taxonomy | Accept no replay and distinct acknowledgements. Reject absence of output as a delivery test; avoid retaining raw input in routine receipts. |
| A §3 optional direct transport and dependency checkpoint | Defer direct transport until measurements justify it and equivalent revocation is proved. Accept dependency/renderer review; select no package. |
| B §5: concurrent viewers/input ownership/backpressure | Accept; one writable app owner, explicit external coexistence, resize decision and the additional fixtures. |
| A §4 destination resolution and B §6 completion enforcement | Accept; runtime-bound packet resolves the precise checkout and receipt is required for completion. An injected identifier alone grants no authority. |
| A §4 explicit pathspec and B §7 actual resource exclusion | Accept; serialize actual resources across sessions, isolate writers, verify committed path set. |
| A §4 optional semantic correctness | Accept lint/claim evidence and separate substantive review; custody is not truth. |
| B §6 crash recovery and named delivery | Accept stable operation ID, recovery at all four boundaries and recipient-specific delivery/consumption distinctions. |
| B §7 organization/project distinction | Accept as separate concepts and UI/runtime fields. |
| A §5 counted recovery exercises and B §8 day proof | Accept with concrete counts and separate expected-refusal fixtures. |
| A §5 exclusion ceiling | Accept the gaming concern; reject an arbitrary cap that penalizes legitimate specialist work. Audit reasons and publish denominator uncertainty. |
| A §5 passive logs | Accept optional scoped discrepancy checks, not automatic/raw collection or treating machine activity as exact human departures. |
| A §5 existing inventory and B §7 population | Accept both populations; preserve unknown ownership rather than inventing certainty by a deadline. |
| A §5 optional message-claim diff | Accept as one discrepancy signal; actor claims cannot prove an exhaustive message population. |
| B §8 access versus burden | Accept; measure them separately and retain zero-relay/administration R2 conditions. |
| A §6 sole departure admission and two-action test; B §9 concrete needs | Accept concrete-job evidence and B's examples. Reject sole admission/two-action rules; in-app friction, correctness and accessibility also count. |
| A §6 terminal share retirement | Reject the proposed automatic demotion. Use comparable-work coordination burden as the investment trigger; a useful terminal need not disappear. |
| A §6 optional prediction | Record review/approval as the predicted first unmet job; test rather than assume it. |

## 6. Evidence and next executable packet

The governing restrictions above were read from the current filing branch. Runtime source remains `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7`. Its endpoint fields and managed-command identity checks were inspected; they do not prove an unbuilt interactive console transport is fenced. Its session ownership check iterates workers in the loaded session; that alone does not establish cross-session exclusion. No live credential probe, input injection, actor lifecycle action, package installation or source change was performed for this disposition.

The next packet contains: the exact endpoint/stream contract and caller authentication; proof strategy for revocation and replacement races; one chosen terminal/resize/coexistence design; concrete resource allocation and date; the bounded experiment and recorded results. If safe interaction cannot be established, read-only inspection and a negative feasibility result are valid outcomes. Consumer navigation, production effect authority and the existing first-proof gates remain unchanged until explicitly released otherwise.

ECHO: msg_0ab63334-b5a3-4b4d-ba4b-02253967e8b7
