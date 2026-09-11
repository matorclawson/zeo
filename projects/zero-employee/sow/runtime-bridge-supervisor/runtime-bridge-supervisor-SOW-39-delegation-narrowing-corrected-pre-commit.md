---
sow: runtime-bridge-supervisor
rev: am
n: 39
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 26c970a3
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 38
status: HANDOVER
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): pre-commit source review caught this stream's own SOW-38 fix to CI-47 finding 3 (permissionSurface structural equality) as a second, sharper defect than the one it closed -- equality forbids narrowing, and narrowing is the entire point of delegation"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 48573ab2
last_head_work_repo: 3e70d41
open_questions:
  - id: q35-governance-push-refused-despite-narrowed-freeze
    status: OPEN
    text: "Unchanged from SOW-37. Not retried this rev."
  - id: q33-production-issuer-for-operator-device-event-undecided
    status: OPEN
    text: "Unchanged from SOW-36. No action this rev -- Master's message explicitly reaffirmed no production-issuer or current-binding acceptance yet."
  - id: q34-authentication-overclaim-audited-and-removed
    status: RESOLVED
    text: "Unchanged from SOW-37. Master's message reaffirmed q34 remains required implementation work, not reopened as an audit question."
  - id: q36-relay-root-second-contamination-route-acknowledged
    status: RESOLVED
    text: "Master: a second contamination route exists where an explicit --root CLI argument to zeo relay/zeo seat is silently overridden by inherited ZEO_RELAY_ROOT -- do not run either subcommand, including with an explicit --root. Grepped this session's own tool calls: no zeo relay or zeo seat invocation anywhere in this stream's history; only sow-lint, git, gofmt/go vet/go build, and plain file operations. Already compliant, no behavior change required. The named design principle (a resolved scope must be the one a caller could have predicted from what they explicitly passed, never silently overridden by ambient state) is already how this package's own resolution works: ResolveAuthority/CheckLive act only on the EffectAuthorization struct and EffectDeps explicitly passed to them, never on package-level or process-level ambient state, and StartExecution's EffectIntent requires the caller's own explicitly stated operation/resource/destination to match the stored grant rather than trusting an ambient assumption. No code change from this finding; recorded as an explicit self-check that passed, not assumed."
ledger:
  - claim: delegation-narrowing-rule-corrected-pre-commit
    state: SHIPPED
    commit: "zero-employee@3e70d41"
    check: "cd work_worktree && gofmt -l internal/authorization/ (empty, clean) && go vet ./internal/authorization/... (exit 0) && go build ./... (exit 0, whole module). Proves the corrected package and its now-sixteen authored test functions are well-formed and type-correct -- PRESENCE and TYPE-CORRECTNESS, not BEHAVIOUR. go test is never run by this stream per RULING-435; behavioural PASS/FAIL against this exact commit, including the new positive narrowing control, is root's isolated CI proof obligation, requested explicitly, not yet returned."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

# runtime-bridge-supervisor SOW-39 — delegation narrowing corrected before it landed behaviorally

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 39`, supersedes `n: 38`.
Master's static source review caught a defect in SOW-38's own fix to CI-47 finding 3
before root's CI ever ran it behaviourally. Recorded here as a distinct, dated
self-correction rather than folded silently into SOW-38's own history.

## 1 — The defect: equality is not non-widening

SOW-38 replaced `validateDelegation`'s field-by-field enumeration with a `permissionSurface`
struct compared by `==`, reasoning that a single structural comparison could not miss a
field the way an ad hoc enumeration could. Master's own words, exact: **"equality is not
non-widening; it is non-change. And delegation exists to narrow -- a surface that forbids
narrowing forbids the entire point of the mechanism."** A parent with an open
`AssignmentRestriction` (`""`) could no longer delegate to any specific runtime at all,
because any nonempty child value would fail the equality check. Named explicitly as this
session's own recurring shape: "a correction pushed to an absolute becomes a new defect,"
and the comment documenting the (wrong) rule shipped anyway -- the self-check that should
have fired was "does my own comment describe a contract nobody asked for."

## 2 — The corrected rule: three explicit categories

`validateDelegation` (`resolve.go`) now sorts every permission-shaping field into exactly
one of three named categories rather than one blanket comparison:

1. **FIXED, no movement:** `OrganizationID`, `ProjectID`, `EffectClass`, `Operation`,
   `Resource`, `Destination`, `ApprovedActorSeat` -- compared exactly, always.
2. **OPTIONAL, narrowing-eligible:** `AssignmentRestriction`, `ArtifactDigest`,
   `ArtifactVersion` -- an empty parent value permits a child to introduce ANY value
   (narrowing, always legal); a nonempty parent value must be retained EXACTLY by every
   descendant (`narrowsOrRetains`, a small shared helper, not a repeated inline check).
3. **ORDERED, may only shrink:** `ExpiresAt`.

`ArtifactVersion`, silently absent from SOW-38's struct entirely, now participates
explicitly, with its own decided semantics recorded directly on the field in `types.go`:
independent of `ArtifactDigest`, not required to co-vary with it.

## 3 — Positive control added

`TestResolveAuthority_DelegatedChildMayNarrowThenRetain` proves: a child MAY narrow an
open parent's restriction and artifact pin (must resolve); a grandchild MAY retain that
same narrowed value one hop deeper (must resolve); a grandchild may NOT widen back out
once a parent has fixed a nonempty value (must refuse). The existing CI-47 finding 3
widening/dropping-refusal tests (`TestResolveAuthority_DelegatedChildCannotWidenParent`,
`...CannotWidenOperationOrRestriction`) remain correct and unchanged under the corrected
rule -- verified by re-reading each assertion against the new three-category logic before
this SOW was filed, not assumed to still hold.

## 4 — Verification performed, and its honest limit

`gofmt -l`, `go vet ./internal/authorization/...`, `go build ./...` all pass clean.
Presence and type-correctness only. **Root's own CI, requested explicitly, has not yet
re-run against `3e70d41`.**

## 5 — Second contamination route, acknowledged, no code change

Master separately reported a second `ZEO_RELAY_ROOT` contamination route: `zeo relay`/
`zeo seat` silently override an explicit `--root` argument with inherited ambient state.
This stream has never invoked either subcommand (verified by reviewing this session's own
tool-call history, not assumed) and draws the named parallel to this package's own design:
`ResolveAuthority`/`CheckLive` act only on the `EffectAuthorization`/`AuthorityDeps` a
caller explicitly passes, never on ambient state, and `EffectIntent` requires the caller's
own explicitly stated operation/resource/destination to match the stored grant. Recorded
in `open_questions#q36` as a self-check that passed, not a new finding requiring a fix.

## 6 — Resume pointer

Return the exact commit (`3e70d41`) for root's isolated CI re-run, including the new
positive narrowing control. `open_questions#q35` (governance push) and `#q33`
(production issuer) remain open and untouched this rev, per Master's own explicit
reaffirmation that neither is accepted yet. No push attempted on either repo this rev.
