---
sow: corpus-tooling-exact-review
n: 3
schema_rev: 17
project: org
status: HELD
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06
abweichung: DISCOVERED-WORK
branch: stream/corpus-tooling-exact-review/sow-01
incarnation: b1e2b5db
last_head_sow_repo: c7ba119945b83439ade174c676bd42626cbc532f
last_head_work_repo: 132064af4f01d29bb7423accca555ff9044490fe
sow_worktree: /private/tmp/org-corpus-tooling-exact-review-filing
supersedes: 2
work_worktree: /private/tmp/zero-employee-corpus-tooling-exact-review
ledger:
  - claim: custom-transport-payload-survives-remote-identity-sanitizer
    state: FINDING
    commit: zero-employee@132064af4f01d29bb7423accca555ff9044490fe
    check: "UV_OFFLINE=1 uv run python pure _sanitize_remote_identity probe -> ext and custom transport payloads retain the synthetic credential marker in the returned survey value"
    gate: "P0 Must-NOT: durable cold-start evidence must not retain credentials or target-controlled helper payloads"
  - claim: focused-cold-start-and-full-project-gates-pass
    state: FINDING
    commit: zero-employee@132064af4f01d29bb7423accca555ff9044490fe
    check: "UV_OFFLINE=1 uv run pytest -q tests/test_cold_start.py -> 43 passed; UV_OFFLINE=1 make verify -> 1107 passed and 1 documented skip plus distribution and every Go package green; org make verify at 39937b9c -> 88 passed plus all configured corpus gates"
    gate: "positive controls pass but do not discharge the P0 redaction finding"
  - claim: exact-target-heads-and-skill-mirrors-are-identical
    state: FINDING
    commit: 39937b9c61fd0194a3e230cdb9f53dcd97b1d2d4
    check: "git ls-remote exact branch reads match both assigned full SHAs; cmp and SHA-256 a309b6329a17825b74728761c91b351f8d3f8eae7e09acfc8c857e16297f28df match runtime packaged skill and both org mirrors"
    gate: "immutable review and synchronized instructions"
---

# Corpus tooling exact-head review — SOW-03

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Verdict

Runtime PR `rodriveracom/zero-employee#75` at exact remote head
`132064af4f01d29bb7423accca555ff9044490fe` and org PR
`rodriveracom/org-zeroemployeeorg#544` at exact remote head
`39937b9c61fd0194a3e230cdb9f53dcd97b1d2d4` remain **HELD**. This is an
independent finding, not an implementation act, approval, merge, or ruling.

The remote-helper execution repair works for its tested control, and evidence-kind
rendering is now truthful. A separate redaction edge still violates the cold-start
Must-NOT: custom Git transport/helper payloads survive the claimed host/repository
sanitizer in the in-memory survey.

## 2. P0 — custom transport payload survives sanitization

`_sanitize_remote_identity()` treats every colon-bearing non-URL as SCP syntax
(`src/zero_employee/cold_start.py:79-96`). That is correct for
`git@example.invalid:owner/repo.git`, but it also accepts Git helper transports such
as `ext::...` and arbitrary custom transports such as `tripwire::...`. The returned
identity includes everything after the first colon.

A pure-function probe at the assigned SHA, with no subprocess or target execution,
returned:

- `ext/:sh -c echo ghp_SyntheticCredentialValue1234567890`; and
- `tripwire/:ghp_SyntheticCredentialValue1234567890`.

In both cases the synthetic credential marker remained in the value returned to
`survey_identity()`. This contradicts SOW-04's statement that the survey retains
only sanitized remote host/repository identity and the skill's `never URL userinfo,
query, or fragment` safety framing. Rendering later applies a known-pattern redactor,
but the in-memory survey has already retained target-controlled helper payload, and
unknown secret shapes or shell payload text can still reach durable evidence.

Repair must fail closed for unsupported/helper remote syntax: emit a bounded transport
classification or `UNKNOWN`, never the payload. Add regression coverage asserting the
marker is absent from the survey dictionary, rendered body, and persisted SOW for
both `ext::` and an arbitrary custom-helper form.

## 3. P1 — no-origin branch is still reported as default

The local-ref repair correctly avoids `ls-remote`: default-branch discovery uses only
`refs/remotes/origin/HEAD` (`cold_start.py:118-127`), and the existing helper
tripwire test passes. However, when no origin exists and symbolic `HEAD` names any
checked-out branch, lines 128-130 report that branch as `default_branch` and label the
source `unborn/local HEAD with no origin` without checking that the repository is
unborn. In a committed local-only repository checked out on a feature branch, the
actual default is unknowable from those bytes. This also conflicts with SOW-04's
remaining-risk statement that an unavailable local `origin/HEAD` records
`CANNOT-COMPLETE` rather than guessing.

The safe rule is uniform: a valid local `origin/HEAD` establishes the remote default;
otherwise record `UNKNOWN` and `CANNOT-COMPLETE`, unless a separate mechanically
proven unborn-repository condition is implemented and named narrowly.

## 4. Controls that passed

Remote branch reads exactly matched both assigned full SHAs. The existing focused
cold-start suite passed 43 tests. It covers inert local `origin/HEAD`, no remote-helper
dispatch, HTTPS userinfo/query/fragment redaction, complete fixed checklist fields,
executed versus discovered evidence labels, containment refusals, no-chain SOW-01,
partial-tail digest/path/ordinal successor, full-tail no-op, compatibility no-op,
duplicate/concurrent collision refusal, output-inside-target refusal, and packaged
skill assertions.

Runtime `UV_OFFLINE=1 make verify` passed format, lint, release-fragment, 1,107
Python tests with one documented sibling-org digest-hook skip, wheel/sdist isolation,
and every configured Go package. Org `make verify` passed 88 tests and every
configured corpus gate; format, lint, and typecheck honestly remain `NOT CONFIGURED`.

The runtime packaged skill and both org skill copies are byte-identical at SHA-256
`a309b6329a17825b74728761c91b351f8d3f8eae7e09acfc8c857e16297f28df`.

## 5. Resume pointer and channel audit

Repair forward without editing implementation SOW-01 through SOW-04. Freeze new
immutable runtime and org heads, delta-review unsupported remote syntax and the
no-origin default-branch fallback, then rerun the focused suite, skill identity, and
both full gates.

All decisions, ruling requests, and findings from this review session are filed in
this SOW chain: yes. There is no ruling request. No implementation branch was modified
and no merge was performed.
