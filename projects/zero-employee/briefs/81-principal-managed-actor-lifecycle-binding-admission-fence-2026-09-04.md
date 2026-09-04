---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:actor-control; authority:binding-admission; delivery:review-head-correction"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 adversarial correction adding the missing authoritative binding-admission fence. It advances the exact review head and performs no integration, enrollment, rotation, release, termination, or provider effect."
correlation_id: corr_runtime_injected_actor_lifecycle
amends:
  - projects/zero-employee/briefs/78-principal-managed-actor-lifecycle-lca-implementation-receipt-2026-09-04.md
  - projects/zero-employee/briefs/80-principal-managed-actor-lifecycle-ambiguous-dispatch-fence-2026-09-04.md
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
work_provider_main: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
superseded_review_head: f3717e9fa95bc4172f4932b9707ff739fdfd285a
corrected_review_head: 5656fe296f7a1715cafeb2b1e4bcbe9a17b5bc5c
work_pull_request: https://github.com/rodriveracom/zero-employee/pull/51
---

# Principal correction — active endpoints consume binding authority

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Review zero-employee PR #51 at exact head
`5656fe296f7a1715cafeb2b1e4bcbe9a17b5bc5c`.

The prior head fenced commands against its own immutable endpoint record but did not prove that an
active endpoint matched the authoritative Unit 2D-I binding journal. A locally invented endpoint
could therefore become a self-consistent but unauthorized control target.

The current head adds `OrganizationBindingVerifier` and requires it:

1. before an active endpoint is recorded;
2. before every later command provider effect; and
3. before an active endpoint is restored after daemon restart.

The current seat row must match project, seat, binding event ID, runtime ID, provider session,
capsule and external numeric subject, and it must be neither revoked nor expired. Missing journal
root or identity evidence refuses registration. A binding change after command issue advances the
command to `HELD` before any provider injection.

Provisional successors deliberately skip active-binding admission because they hold no authority.
For an automatic cutover, their future binding root, declared seats, capsule and subject must
match the immutable rotation plan. They become active only after the existing cutover adapter
appends their exact superseding Unit 2D-I binding.

The CLI no longer invents a runtime ID while launching an endpoint. It requires the runtime,
binding-journal root, capsule and external subject already present in the occupied binding.
Organization, project, binding and runtime identifiers accept the current corpus's safe opaque
legacy identifiers during RIM0; endpoint, controller, command and rotation IDs retain their typed
generated prefixes.

Non-status control commands now require a rotation ID. The public direct-control API therefore
cannot inject a free-standing handover, cutover or termination command merely because a caller
typed a non-empty authority string. The rotation state machine remains the only implemented path
to those lifecycle kinds.

New probes prove an exact current legacy-shaped binding admits, a wrong provider session refuses,
an endpoint without journal evidence creates no endpoint row, and a binding superseded after
command issue prevents provider effect. `make verify-go` and the pre-push suite remain green; the
latter reports `1077 passed, 1 skipped` with the same explicit sibling-helper cause.

One limitation remains named: the current Unit 2D-I schema does not contain lease epoch as a field.
LC-A fences the epoch consistently inside endpoint, command and receipt, but cannot claim the
binding journal independently attests it until RIM0 evolves that schema. This is a review focus,
not a reason to create a second occupancy store.

**RESTING STATE: `LC-A_REMOTE_PRESERVED / ACTIVE_BINDING_ADMISSION_ENFORCED /
PR_51_EXACT_HEAD_REVIEW_REQUESTED / NO_LIVE_ENDPOINT_ENROLLED / NO_SEAT_ROTATED`.**
