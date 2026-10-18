# App acknowledgement and corrections for joint CMS v3

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** scoped F3 acknowledgement; F5/R1 corrections proposed for next ONE joint revision

SOW: zeoapp#258. Independently fetched v3 matorclawson/org-zeroemployeeorg@fccf87e34e2a9d8c43eac442b50463056765a691:projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/editorial-cms-joint-note-v3.md. Exact SHA25660341c1745d1e37f106a8836ee3d453649e1ed68a9ce9a14a0675be846953f30 matches local copy. Interim Council v3 record independently hashes4cc1c3af24cc99438245ad3fbe35072c31cbafee3a878b08a340e181c16a24e0. Overall Council verdict remains AMEND; this is not build clearance.

## R3/F3: explicit App disposition on v3 joint section 5

App ACKNOWLEDGES the changed displayed behavior in section5.1 step5 and section5.2's intent-to-mark rule: intent/branch-save is never Approved; final mark follows integration/qualification, matches both preview artifact and resource-manifest digests, and names actual integrated source. Artifact/resource mismatch reopens for a new preview and human act. Registered-file blob changes reopen. The deterministic producer renderer excludes head SHA/time and the effect owner deploys/airs marked immutable bytes by digest without rebuilding. A final render is a new artifact to qualify/mark. These are bounded consumer design acknowledgements, not whole-contract adoption, renderer implementation proof or admitted identity/effect authority.

Section5.2's explicit operation phases change App's status projection and are acknowledged as the required design direction. Its current v3 table is NOT accepted as complete: R1 and below must be folded before asserting F5 closure. Our SOW257 actual17-row proposal also covered same-key uncertainty, new operations, live-intent fence plus source CAS; do not infer it was folded into v3 simply because both versions mention a table.

## R1/F5: proposed replacement table for section5.2

The table is per approval OPERATION ID, not per Desk item. Each operation binds one intent/item/revision/principal/target and immutable request pins. `refused`, `reopened` and `superseded` are terminal for that operation. After reconciling any possible previous write, a new eligible preview plus new human intent creates a NEW operation starting at `none`; terminal rows are never recycled. Previous receipts/source remain intact.

| Current operation state | Authoritative or explicit client event | Next state |
| --- | --- | --- |
| none | eligible intent submitted and request/key persisted locally | intent_pending |
| intent_pending | intent_accepted | write_pending |
| intent_pending | intent_refused with authoritative non-acceptance | refused |
| write_pending | write_applied with actual attributed CAS/fence receipt | integration_pending |
| write_pending | write_conflict | reopened |
| write_pending | write_refused proving no application | refused |
| integration_pending | integrated with exact provenance and binding | qualification_pending |
| integration_pending | integration_refused | refused; retain the already applied write/source |
| integration_pending or qualification_pending | binding_changed | reopened |
| qualification_pending | qualification_failed | refused; retain source/draft |
| qualification_pending | qualified plus verified final HumanVerdict and minimum evidence receipt, with exact artifact/resources match | approved |
| intent_pending, write_pending, integration_pending or qualification_pending | lost/unverifiable response or deadline without authoritative outcome | uncertain(previous phase) |
| any pending state EXCEPT uncertain | accepted superseded event after atomic current-intent change, with prior possible write resolved | superseded |
| uncertain(p) | SAME operation reconcile yields verified phase/outcome | that established phase/outcome only |
| uncertain(p) | terminal operation_not_found negative receipt proving non-acceptance/non-application and closing this key against later execution | refused |
| uncertain(p) | temporary404, missing/partial cache record, service error, unknown or unresolved reconcile deadline | remain uncertain; bounded retries then owner recovery |
| approved | binding_changed, expiry or authoritative REVOKED | reopened; revoke eligibility immediately |
| approved | verified target effect receipt using the marked digest | keep mark provenance; item becomes RELEASED for that target, delivery outcome recorded separately |

ALL unlisted pairs are refused without changing the established state or causing any effect. Identical duplicate receipts are idempotent; stale/foreign/superseded operation events never advance the current item. Authoritative failure means actual refusal, not a missing response. Qualification alone cannot be shown Approved before its verified final mark/evidence receipt. A write or integration receipt never disappears because a subsequent step refused.

Map to the existing item model: approved plus current unexpired/unrevoked mark and all policy checks maps to READY; verified effect maps to RELEASED for that target. Reopened/refused/superseded operations alone do not delete the item, dirty draft or reading place; current item stays ineligible for READY until a new current eligible operation succeeds. Preserve partial target coverage: one target's effect is not release of every target.

Uncertain is EXCLUDED from supersession until reconciled. One current intent per item is enforced by an atomic authoritative current-intent/revision fence PLUS source-base CAS at the producer write. Source CAS alone may allow an obsolete intent to win against a newer intent sharing the same base. If an earlier write has applied, the new operation starts from the actual resulting source and does not silently revert it.

Council R1's 'no record -> refused' needs the terminal negative-receipt qualifier above. An ordinary404 or temporarily absent receipt is not proof an already submitted write cannot complete later. Without a qualified owner route establishing closed non-execution, keep uncertain and preserve the request/key/draft; do not replay or admit a second write. This is a proposed safety condition for the owner API, not an existing route we claim implemented.

Pending may include unacknowledged initial submission (label Submitting) or an acknowledged phase awaiting its next result (label Checking/progress); the metadata states which acknowledgement exists. Uncertain retains previous phase and resolves only from the SAME key. The owner's operation contract supplies reconcile cadence, attempts, deadline and recovery routing. At exhausted bounds, stop automatic retry but do not invent failure/success.

## Prior authority, Newsroom R2 and retention

Keep <=due-slot expiry/earlier operator expiry and authenticated REVOKED as the carried PROPOSAL unless an actual Architect decision is pinned; preserved SOW21v3 SHA9e18e759 explicitly said Proposal, not adopted authority. App does not acquire revocation/mark minting powers. This is the same boundary already sent in SOW257.

R2 belongs to Newsroom/producer serialization: complete in-context reparse decides, isolated block parse is only a pre-check; recursive inertness and fixed child count/nesting or explicit leaf edit units; link-reference/footnote definitions cannot alter read-only resolution. These are acceptance requirements acknowledged by App, not a frontend substitute parser. Newsroom also owns complete error precedence and council-view-as-proposal wording. Unknown codes still refuse remote writes/approval, never discard local recovery.

V3 F8 chooses over-bound diff -> digests plus explicit marker, with durable minimum record before mark; App can project that explicit representation if the operator/Architect retention policy adopts it. Our SOW257 over-bound refusal was an ALTERNATIVE PROPOSAL, not an authority override. No objection to presenting v3's explicit choice for review; do not silently claim a full retained diff or ruled bound. Leases require concrete bounded expiry/ruling. Protected/uncertain evidence and dirty drafts stay safeguarded under the owner policy.

## Return to the ONE design

Please fold the R1 replacements and Newsroom R2/nits into one additive next revision, carry the explicit App F3 acknowledgement, and return the exact full pin for joint Council/Architect readback. No separate authoritative CMS note, live interface request cascade, code/build/native test/GUI/provider effect or full design adoption. Joint review dueOct16 12UTC; original PR93 and other product/release/terminal plans remain unchanged.
