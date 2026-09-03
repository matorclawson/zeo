---
sow: ducktyper-engine-release-hardening
project: ducktyper
n: 2
rev: b
schema_rev: 17
incarnation: 7cc1fa46
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator acceptance boundary; Sparring verdict msg_f2c9d5a8-6b31-4e7d-9a04-8c5e1f72b6d9 prescribing digest-only token storage"
status: HELD
lifecycle: HANDOVER
genre: sow
depends_on:
  - "sow: ducktyper-engine-release-hardening-SOW-01-immutable-published-release-held"
  - "ruling: RULING-384"
  - "ruling: RULING-399"
issue_first: true
restaufwand: 4
done_when: "PR #104 and PR #105 are independently reviewed and merged, engine/v0.1.0 has a green two-machine attestation and published GitHub Release, only a high-entropy token digest is stored, and the three verified v0.1.0 runs can be accepted only by entering the external plaintext at the terminal."
standdown_cause: REVIEW-BOUNDARY
standdown_ground: "Both remaining code changes are independently authored and filed; Principal cannot self-merge, publish the GitHub Release, possess the Operator's plaintext token, or supply the Operator's perceptual acceptance."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-engine-release-hardening-sow-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-operator-token-digest-20260902
branch: principal/dtp1/engine-release-hardening-sow-20260902
last_host: matormini-01.local
last_head_sow_repo: 5a714e0b6d7c9386b4713f4708ccb0d4d45da267
last_head_work_repo: 745b0ab3edf31675c65c83eb124044673dcbd21e
next_three_acts:
  - "Master reviews PR #104 at exact head 3b47af809de4128d83ffc560bda5039ba0e1cd8a; Master and Sparring review PR #105 at exact head 745b0ab3edf31675c65c83eb124044673dcbd21e; Master merges only after required checks and review clear."
  - "Re-dispatch engine-release for engine/v0.1.0, require the identity plus verify-ci proof bundle green, publish the GitHub Release, and retain the provisioned-machine doctor exit-0 receipt as the vault half of the attestation."
  - "Operator creates a high-entropy secret outside the repository, stores only DT_OPERATOR_ACCEPT_TOKEN_SHA256, reviews the frozen contact sheet, and enters the external plaintext separately for each approved run-accept act."
ledger:
  - claim: per-harness-env-denial-is-not-an-acceptance-fact
    state: SHIPPED
    commit: ducktyper@745b0ab3edf31675c65c83eb124044673dcbd21e
    check: "Master's shell read and Sparring's same-route denial produced opposite outcomes; PR #105 removes the denial claim and makes readable verifier material non-authorizing."
    gate: "Sparring verdict msg_f2c9d5a8-6b31-4e7d-9a04-8c5e1f72b6d9 and focused digest tests 12/12"
  - claim: digest-only-challenge-fails-closed
    state: HELD
    commit: ducktyper@745b0ab3edf31675c65c83eb124044673dcbd21e
    check: "Only an exact 64-hex DT_OPERATOR_ACCEPT_TOKEN_SHA256 is parsed; hidden terminal input is hashed and timing-safely compared as 32 bytes; missing, malformed, empty, wrong, legacy plaintext-only, and digest-as-input controls all refuse."
    gate: "Independent exact-head review and merge of DuckTyper PR #105"
  - claim: exact-head-digest-gate-green-and-durable
    state: HELD
    commit: ducktyper@745b0ab3edf31675c65c83eb124044673dcbd21e
    check: "make verify passed locally under Node 24.19.0; protected push independently replayed the full gate at exit 0; GitHub zeo run 33639043561 passed; remote branch contains exact head and tree 9f8b20ee25f7832b23a5caee63e29efc6d8ffd77."
    gate: "Required independent review on PR #105"
  - claim: release-attestation-is-two-machine-conjunction
    state: HELD
    commit: ducktyper@3b47af809de4128d83ffc560bda5039ba0e1cd8a
    check: "Failed dispatches 33637146099 and 33637396906 prove immutable identity through step 6 and fail only because make verify invokes vault doctor in vault-less CI; Sparring ruled PR #104's complete verify-ci plus provisioned-machine doctor receipt as the honest conjunction."
    gate: "Independent review and merge of PR #104, green re-dispatch, proof bundle, and GitHub Release publication"
  - claim: frozen-v010-acceptance-packet-is-ready-but-not-routed
    state: HELD
    commit: ducktyper@5a15ca44494ee4c476993ee0b57c4ed2890c09be
    check: "Slate exit 0; manifest hashes and byte counts verified; release worktree clean; episode run 20260902132643-ba45d0dd and HUD runs 20260902132802-d90b0927 and 20260902133052-ae7bc0cb are ATOMICALLY_PROMOTED_REVIEW_PENDING with exact v0.1.0 receipts."
    gate: "Green attestation, GitHub Release, merged digest challenge, Operator eyes, and separate terminal proofs"
---

# DuckTyper engine release hardening SOW-02 — digest-only operator challenge held

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD ·
**Lifecycle:** HANDOVER

## Outcome

The frozen-engine boundary remains sound, and the access half is now repaired at DuckTyper
PR #105, exact head `745b0ab3edf31675c65c83eb124044673dcbd21e`, tree
`9f8b20ee25f7832b23a5caee63e29efc6d8ffd77`. The repository stores only the
SHA-256 digest of a high-entropy Operator secret. The plaintext remains outside the
repository and is entered through `/dev/tty` only at acceptance time. Reading `.env` by
any shell or harness therefore does not reveal a value that can answer the challenge.

No plaintext acceptance token was created, read, logged, or committed during this work.
No waiting run was accepted or mutated.

## Measured cause and correction

PR #100's comment treated agent denial of `.env` reads as a mechanical system fact. Master
measured a successful shell read while Sparring measured denial through the same command
class in another seated harness. The guard was a property of the caller's harness, not of
DuckTyper. Route enumeration cannot make a per-caller permission setting durable for the
next seat.

PR #105 removes that premise. `DT_OPERATOR_ACCEPT_TOKEN_SHA256` must decode to exactly 32
bytes. The hidden terminal value is independently hashed, then the two equal-length buffers
are compared with `timingSafeEqual`. Missing or malformed digest configuration refuses;
legacy plaintext-only configuration refuses; an empty or wrong terminal value refuses;
and entering the readable digest itself refuses. Documentation now states the real claim:
local possession proof for a high-entropy external secret, not personal cryptographic
identity. It also names the remaining entropy boundary: SHA-256 cannot rescue a weak,
human-memorable password from offline guessing.

## Verification

The focused CLI digest suite passed 12/12. CLI typecheck, strict lint, and formatting passed.
The exact head passed `make verify` under Node 24.19.0. The protected push independently
replayed the complete gate and exited zero, and GitHub workflow run 33639043561 passed at
the exact head. The branch is durable on origin, clean, and a descendant of current trunk;
PR #105 is MERGEABLE and awaits the independent review this Principal cannot supply.

The full gate exposed an inherited generated-capability census drift from release and
acceptance commands already merged on trunk. Regeneration added only those byte-present
commands and Make targets; the refreshed census then passed the complete gate. This is
included in PR #105 and called out for review rather than hidden as incidental churn.

## Attestation boundary discovered after PR #103

PR #103 repaired the annotated-tag checkout and merged as
`b68426196c1e4868ad22c264ef9949942ddca95a`. Dispatches 33637146099 and
33637396906 then proved the immutable identity at detached
`5a15ca44494ee4c476993ee0b57c4ed2890c09be` and advanced to the repository gate. Both
failed at the vault doctor because GitHub CI structurally lacks `SA_MEDIA_ROOT` and the
machine-local font vault. No GitHub Release exists yet.

Sparring's `msg_a1e7f3c5-8d20-4b96-b3e4-6f92c8a51d07` rules the attestation as a
two-machine conjunction. PR #104, exact head
`3b47af809de4128d83ffc560bda5039ba0e1cd8a`, gives CI the entire vault-independent
workspace gate as `verify-ci`; `make verify` remains doctor plus `verify-ci` on a
provisioned operations machine. Sparring separately measured `make doctor` exit zero in the
pinned v0.1.0 worktree. Principal will not duplicate that already-filed implementation.

## Waiting acceptance packet

The frozen v0.1.0 slate exited zero, its artifact hashes and byte counts were independently
verified, and its release worktree returned byte-clean. Three runs are ready but held:

- episode `20260902132643-ba45d0dd`
- ProfRod HUD `20260902132802-d90b0927`
- Zero Employee HUD `20260902133052-ae7bc0cb`

Each is `ATOMICALLY_PROMOTED_REVIEW_PENDING` and carries engine v0.1.0 at exact commit
`5a15ca44494ee4c476993ee0b57c4ed2890c09be`. None routes to Operator acceptance until
PR #104 and PR #105 merge, the re-dispatch is green, the GitHub Release is published, and
the Operator configures only the digest of a high-entropy secret retained elsewhere.

## Resume pointer

Coordination lives on org issue #176 under `corr_ducktyper-release-freeze`. Diff-bound
review lives on DuckTyper PR #104 and PR #105. The exact remaining sequence is: independent
reviews; merges; re-dispatch `engine/v0.1.0`; green proof bundle; GitHub Release publication;
digest-only Operator setup; contact-sheet eyes; then one terminal challenge per approved
`run-accept`. Principal does not self-merge or handle the plaintext.

## Channel audit

The digest finding, prescription, attestation contract, and held state are durable here and
in their cited issue envelopes. PRs carry only diff-bound evidence. Chat contains only
Operator-addressed envelopes. The earlier Principal message with the wrong underscore
correlation is superseded by correction
`msg_2ad783f4-b6d7-4fdd-a75f-af9d0d7e5d70` on issue #176.
