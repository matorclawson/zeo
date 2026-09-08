---
sow: articulated-production
n: 27
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: HANDOVER
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: Complete reviewed paper, cast art, speech, production consumers and Runtime
  commissioning obligations
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator Judge Dredd directive 2026-09-08
---

# Paper packet published and image connector in progress

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

Continues SOW26. Work continues under direct Principal authority. This is a durable
checkpoint, not a program closeout or review pause. All SOW03 scope remains.

## Published and verified

DuckTyper 7155d0745a6e2fc97931f13d1c5893a8e1bc509c is pushed to PR148.
Org ea929393e0b3fb7f6aa84605a549524607ec35f3 is pushed to PR635. Bible v2 and
285-record flat packet are durable. Issue612 comment5590533019 publishes the exact
commit download; publication receipt is archived beside this finding. Review remains
available while implementation continues. Native comparison art remains UNKNOWN.

## Image connector implementation

New isolated ZeoCore worktree principal-ducktyper-images-20260908, branch
principal/ducktyper-images-20260908, base e2b55aa6b1751afb95614e7b5cbab9f339f5f9e6.
Uncommitted src/zeo_core/integrations/gemini has closed request/receipt models,
organization and project scoped immutable artifacts, fixed-origin Interactions POST
and GET transport, strict model_output image selection, and ImageGenerationService
invoking actual EffectOrchestrator through Keychain custody. Missing authorization
refuses before custody. No native provider idempotency claim: durable broker dispatch
marker precedes one POST; recovery reads local evidence or GETs a recorded interaction
ID. Lost response without an ID stays ambiguous, never blindly POSTs again. Exact
project membership is checked against the admitted connection. Output qualification
is UNREVIEWED. Basic image signature is transport validation; full decoding and paint
qualification remain downstream obligations.

12 offline tests currently pass, using real SQLite broker, custody implementation,
artifact persistence and HTTP transport with a synthetic provider and test-only
signature verifier. This proves wiring and failure behavior, not live authority or
provider conformance. Focused strict mypy passes. Full gate first failed because the
shared main venv lacks locked Supabase dependencies. Removed only this worktree's venv
symlink and am provisioning an isolated frozen-lock environment, leaving main untouched.
Log /tmp/dtp3-gemini-verify-v1.log preserves the failure. No new dependency introduced.

Official Google Interactions and image-generation docs verified for fixed route,
response_format, store and steps/model_output. No API request has been billed in this
increment. A live connection and signature trust must come from actual Runtime host
configuration; do not substitute the synthetic test verifier or manufacture admission.

## Next acts

Finish connector adversarial tests, isolated full gate, docs and PR. Wire facial/speech
bindings using actual episode audio timing and registered drawing regions. Continue
canonical three-cast art commissioning and production consumers. The operator hostname
question for matormini remains pending; no paint PASS or renderer reachability claimed.
