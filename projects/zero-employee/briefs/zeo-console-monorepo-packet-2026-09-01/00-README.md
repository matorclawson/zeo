---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "00"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: 1903100cd47304424bd7e7efe488f224c9732a1da1ab86ca543eaecb8809f40e
---

# ZEO Console and Multi-Project Monorepo Planning Packet

| Field | Value |
|---|---|
| `packet_id` | `planning_53bae14c-7f05-45a6-bfc0-667b07104b8c` |
| `prepared_at` | `2026-09-01T01:47:37Z` |
| `prepared_by` | `Principal (zero-employee / ZEO Go), outgoing knowledge-transfer binding` |
| `status` | `PRINCIPAL_DRAFT` |
| `authority` | planning and charter input only |
| `implementation_authorized` | `false` |
| `repository_effect_authorized` | `false` |
| `governing_product` | `ZEO` |
| `governed_projects` | `zeo-runtime`, `zeo-console` |

## Purpose

This packet contains the material required to seat a Master and Sparring for the native macOS ZEO Console without confusing repository identity, project authority, seat identity, path ownership, or release integration.

It also specifies the safe conversion of the existing private `zero-employee` repository into a multi-project monorepo. The conversion is deliberately additive: the existing Go module remains at repository root during the first phase. “Monorepo” means multiple governed projects in one repository; it does not require a disruptive move into `runtime/`.

This packet does not authorize implementation. Before code changes:

1. the doctrine and architecture files must be filed in the org;
2. Sparring must independently challenge them;
3. Principal must dispose the findings and declare the accepted bytes operative;
4. a bounded migration packet must close;
5. `Master (zeo-console)` must file a complete durable `ACTIVE` declaration;
6. Console Sparring must verify the declaration before its evidence clock arms.

## Files

| File | Purpose |
|---|---|
| `01-authority-and-decisions.md` | Authority classification and recommended Principal dispositions |
| `02-multi-project-monorepo-doctrine.md` | Repository/project/seat/path model and cross-project change law |
| `03-monorepo-migration-runbook.md` | History-preserving additive conversion and rollback |
| `04-zeo-console-product-charter.md` | Product purpose, scope, non-goals, first business function |
| `05-ui-ux-and-surface-system.md` | Information architecture, visual grammar, components and journeys |
| `06-technical-architecture.md` | Swift shell, TypeScript renderer, Go authority, IPC and security |
| `07-implementation-packet-map.md` | Ordered packets from repository conversion through quote delivery |
| `08-acceptance-and-failure-matrix.md` | Exact review posture and adversarial cases |
| `09-master-boot-brief.md` | Boot contract for `Master (zeo-console)` |
| `10-sparring-boot-brief.md` | Independent review contract for `Sparring (zeo-console)` |
| `11-ruling-and-open-decision-register.md` | Rulings to mint and decisions that remain intentionally open |

## Settled planning facts carried into this packet

- ZEO Go and its native surface are one private proprietary product.
- The existing repository becomes private without history rewrite or sanitization.
- Sovereign Agent remains the small public executable textbook.
- zeocore may be comprehensive and public.
- ZEOconnect is a managed hosted deployment/product built on zeocore, with private custody, multitenancy and service operations.
- The native app is the primary Operator surface; messenger is secondary.
- Console v0 has exactly five capabilities: Presence, Decision inbox, Artifact review, Capture, Operating log.
- Voice may create input, proposals and drafts; authority consumption requires deliberate manual action.
- Models never generate executable UI. A finite, versioned surface specification selects audited components.
- The first customer-facing business function is a quote desk that works for Lucy's ice-cream shop and David's print shop.
- The November media loop is internal dogfood, not the product definition.
- Unit 2D recovery is not to be contaminated by repository restructuring or Console implementation.

## Packet-wide invariants

1. `repository_id` is not `project_id`.
2. A project does not create new seat kinds.
3. `Master (zeo-console)` is the stable Master seat qualified by project scope—not a new role.
4. Every active packet has exactly one primary project and one owning Master.
5. Every writable path has one primary owning project.
6. Cross-project changes are explicit and never inferred from a wide diff.
7. Console is a projection and command client, never organizational truth.
8. Console never calls provider APIs, zeocore or ZEOconnect directly for organizational effects.
9. All effects pass through ZEO Go authority.
10. UI state is disposable; records, artifacts, judgments, receipts and evidence are durable.
11. No credential, signing key or reusable provider token reaches model context.
12. A compelling demonstration cannot waive exact evidence, refusal/no-effect or independent review.

## Required first outcome

The first accepted Console slice is not a dashboard. It is one honest vertical interaction:

```text
receipt-grounded Presence
→ one DecisionPacket
→ one exact artifact preview
→ one deliberate response
→ one OperatorResponseReceipt
→ visible operating-log entry
```

No external provider mutation is required for that first slice.
