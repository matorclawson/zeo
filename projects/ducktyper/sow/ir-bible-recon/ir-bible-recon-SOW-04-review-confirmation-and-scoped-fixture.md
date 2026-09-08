---
sow: ir-bible-recon
n: 4
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: Operator 2026-09-07 read both confirmation reviews on issue 605
branch: principal/dtp3/ir-bible-confirmation-20260907
incarnation: principal-ducktyper-dtp3-20260907-codex
issue_first: true
last_head_sow_repo: 060c04937a340a056a84f8c62521cb9f0c32444f
last_head_work_repo: 060c04937a340a056a84f8c62521cb9f0c32444f
last_host: Mac-mini.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp3-ir-bible-confirmation-20260907
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp3-ir-bible-confirmation-20260907
---


# SOW: reviewer confirmation and scoped IR bible fixture

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD

## Directive, base and review outcome

Operator directed the Principal to read the two new reviews on issue #605. Read both in
full: independent comment 5573244262 and Steward comment 5573247129, message
msg_368e26cc-afe0-4e1e-a907-3d014f5e5950. Both explicitly recommend schema design of
the declared profiles at v3 commit 5061f45567c84c3e53320fcc60a2678b83f69efc.
The independent review closes I-1 through I-4; the Steward confirms S-R1 through S-R5.
The Steward accepts the Principal's frame-7 correction and identifies its earlier wrong
key-pair calculation. These are reviewer attestations, not executions observed by this seat.

PR #609 is merged at 060c04937a340a056a84f8c62521cb9f0c32444f. This worktree starts
clean at that verified merge. The two comments are preserved in full with body hashes in
projects/ducktyper/briefs/evidence/ir-bible-review-comments-round3-2026-09-07.json.

## Narrow final correction and disposition

The independent review names one nonblocking fixture inconsistency: contact and crop assertions
lack the explicit temporal scope already required by §14.4. Both now name whole-performance
and every-presented-sample-plus-start-event coverage. Initial/settled event references resolve
to [0,96000); admission requires equality with performance.interval. Missing scope refuses;
a mismatch refuses. The two apex crop probes have explicit point scope and an immutable
contract reason authorization. They cannot replace the interval crop assertion.

Accept both discretionary Steward notes: remove the duplicate track angleDomain so the
referenced channel owns winding policy; make the hold phase reference its canonical interval
instead of repeating endpoints. Protect phase metadata and full-performance dependencies.

New bible: projects/ducktyper/briefs/ducktyper-ir-bible-review-draft-v4-2026-09-07.md.
New disposition: projects/ducktyper/briefs/ducktyper-ir-bible-review-confirmation-v1-2026-09-07.md.
New fixture: projects/ducktyper/briefs/evidence/ir-bible-pointing-fixture-v4-2026-09-07.json.
All earlier bible, SOW, review, fixture and receipt files remain unchanged.
The full normative §14 text and every previous numerical expected result remain identical.
No new broad architecture review is requested. V3 is the reviewed commit; v4 is the documented
fixture correction recommended by that review, not an invented reviewer approval of unseen bytes.

## Verification and discipline

47 focused scope/reference/arithmetic checks passed. Removing intervalRef or coverage from
either assertion refuses ASSERTION_SCOPE_MISSING; unresolved intervals and mismatched full
performance endpoints refuse. Both baseline and already-permitted apex-time patch retain
synthetic sole-floor contact and hand containment at all 60 presented samples, plus exact
start. End tick 96000 is excluded. The inline JSON equals the standalone fixture.
All prior numerical expected results and motion/rig inputs remain unchanged. Relative document
links resolve. The receipt includes the actual verification source and its limited scope:
projects/ducktyper/briefs/evidence/ir-bible-review-v4-scope-receipt-2026-09-07.json.

Configured org make verify passed all 88 tests, envelope/mirror selftests, brief/SOW identity
and doctrine checks. Format, generic lint and typecheck are NOT CONFIGURED. This SOW is
created using canonical authoring and must pass doctor/commit-check before its explicit-path
commit. No product implementation, production schema validator, engine conformance,
qualified renderer, Runtime adapter or perceptual acceptance is claimed.

RETRY: canonical render_sow returns bytes, not str. Initial authoring wrote only the new
fixture before write_text refused the bytes; the retry used write_bytes with refusal on
existing paths. No previous artifact was altered or truncated. A CLI help probe was refused
because the envelope new command expects flag-value pairs; use the known canonical interface.

## Delivery, next stage and remaining hold

Publish the docs PR, verify its remote head and post the self-contained narrow correction
as EVIDENCE on #605. Record both confirmations and the exact scope; do not ask for another
architecture review. Route the operative outcome to Master dtm6 and Sparring dts4 in their
existing #412 mailbox, correlation corr_ducktyper-ir-bible-external-review, retaining D5
cross-binding corr_ducktyper-painted-bounds-d5.

External architecture conditions for the declared profiles are confirmed. Next is schema
design using the corrected documentation baseline, under existing Master/Sparring roles.
HELD now records the separate downstream sequencing/implementation boundary, not an
unanswered external architecture review. Schema ratification, production authorization,
qualification/calibration, broader deformation/contact and D5 E5/E7 obligations remain
distinct. The operator's documentation-first instruction remains in force.

Principal dtp3 remains principal-ducktyper-dtp3-20260907-codex. No stand-down or replacement
seat is requested. All decisions/ruling-requests this session are filed in the SOW chain: yes.
