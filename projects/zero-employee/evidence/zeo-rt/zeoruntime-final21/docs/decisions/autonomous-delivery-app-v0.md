# APP-V0 exact-head checks and merge effect — implementation decisions

Status: sections A through E implemented and tested. Section D records intent
and the submission boundary before mutation, then reconciles without a second
automatic submission after crash or ambiguity. Section E is under
`packaging/github-app/`; live registration, selected-repository installation,
Keychain import, sacrificial merge, and ruleset cutover remain explicit
Operator credential/settings checkpoints.

Governing SOW: `autonomous-delivery-t1-SOW-02-app-v0-exact-head-checks.md`.

## Why this file exists

Two facts in SOW-02 section B ("independent ACCEPT verdict at that head and
different author/reviewer numeric subjects"; "valid repository-wide path
lease") and one ("Principal conditional release and unexpired single-use
authorization") do not correspond to any existing field on
`internal/governance`'s `Authorization`, `Session`, or `PrepareMergeRecord`
types. This document records the interpretation this implementation used, so
a reviewer with the SOW's original intent in mind can confirm or correct it
rather than discovering an unstated assumption later.

## Consumed vs. added

**Consumed as-is from `internal/governance` (Unit 2C), unmodified, no new
fields:**

- `Authorization` (`authorization.go`) — the complete, already-validated
  merge decision, including `Session`, `Review`, `MergeSettings`, and all
  three internal receipts.
- `PrepareMergeRecord` / `PrepareMerge` / `NewPrepareMergeRecord`
  (`prepare_merge.go`) — the short-lived, freshly re-observed settings
  snapshot bound to one `Authorization`.
- `Receipt` / `Diagnostic` / `Decision` / `Gate` (`receipt.go`,
  `gate.go` conventions) — `internal/delivery`'s own `AuthorityVerdict`
  deliberately mirrors the same "an AUTHORIZED result can never carry a
  diagnostic; a REFUSED result always carries at least one" discipline,
  rather than inventing a materially different decision shape.
- `VerifyPostMerge`, `PostMergeProvider`, `PostMergeInspector`
  (`postmerge.go`) — called after APP-V0 fetches the provider result and Git
  objects; its receipt is persisted through the existing governance store.

**Added in `internal/delivery`, because Unit 2C's model has no representation
for it:**

- `NumericIdentity` (`authority.go`) — GitHub's numeric user/bot subject
  behind a `governance.ReviewIdentity.GitHubLogin` string. Unit 2C's
  `Session.Author` / `Session.Reviewer` carry only the login string;
  `CheckReview` already refuses on a login-string match between author and
  reviewer (`review.self_approval`) and on an author/reviewer instance-ID
  collision at the `Session.Validate()` layer. APP-V0 additionally requires
  the *numeric* subjects differ, because a GitHub App's own event and API
  surface authenticates by numeric ID, and a login string is not guaranteed
  stable against a renamed or re-registered account. This is a genuinely new
  fact, not a restatement of anything Unit 2C already checks — hence a new,
  narrow type rather than a field bolted onto `ReviewIdentity`, which stays
  Unit 2C's alone.
- `PrincipalRelease` (`authority.go`) — a single-use, expiring release record
  binding one specific `Authorization.MergeReceipt.ReceiptID`. Nothing in
  Unit 2C represents "the Principal separately and explicitly released this
  exact authorized decision for live effect"; `Authorization` is Unit 2C's
  own internal governance verdict, produced without any Principal
  involvement. APP-V0 is the first consumer that needs the Principal's act
  as a distinct, checkable fact, so it is modeled here rather than by adding
  an unrelated concern to `Authorization`.
- `PathLease` (`authority.go`) — a path allowlist plus expiry, the same
  shape of grant this delivering stream itself operates under (see this
  SOW's own "YOUR LEASE" section). No prior Go type represents this; the
  only other "lease" in the codebase is `internal/service/fence.go`'s
  process-coordinator flock, an unrelated single-process mutual-exclusion
  primitive, not a path-scoped grant. Deliberately kept in a different
  namespace (`PathLease` vs. `service.Fence`/`domain.LeaseID`) to avoid
  implying they are the same mechanism.
- `RequiredChecksEvidence` / `TrustedCheckRun` (`authority.go`) — freshly
  observed Check Run state at the exact delivered head, including which App
  integration ID published each run. Section C emits
  `zeo/review-accepted` and `zeo/integration-authorized`;
  section B only needs to *verify* that whatever already exists at this head
  is green and from the trusted publisher before anything is allowed to
  proceed — hence a read-only evidence type here, with no dependency on
  section C's emission code.
- `RemoteRefInspector` / `AdvertisedSHA` (`authority.go`) — proves the
  delivered head is the object a *named* trusted remote ref currently
  advertises. This is deliberately not implemented by reusing
  `governance.GitState.RemoteReachability`: that field only proves
  `origin HEAD` was reachable at inspection time (see
  `hermeticGitInspector.Inspect`'s `ls-remote --exit-code origin HEAD` call
  in `internal/governance/git.go`), which is a materially weaker claim than
  "this specific ref advertises this specific SHA right now" — the same
  reachable-vs-advertised distinction RULING-391 draws for branch durability
  in a different context. Probe 9 exists precisely to catch code that
  conflates the two.

## Why not extend `governance.Authorization` itself

The SOW's instruction is unambiguous ("Consume rather than duplicate Unit 2C
authorization and preparation records... Building a parallel authorization
type here would be the defect the governing SOW's 'consume rather than
duplicate' clause forbids"). Reading that literally: the defect it forbids is
a **parallel type carrying the same authority Unit 2C already carries** —
not the addition of a genuinely new fact Unit 2C's model was never scoped to
represent. `internal/governance`'s own package doc says it "implements the
Go-native operational governance gates introduced by Unit 2C"; Unit 2C's
scope, per every type in that package, is the session/review/merge-settings
decision, not App credentials, Principal-specific release semantics, or a
delivering stream's own path lease. Adding those fields to `Authorization`
would also break `Authorization.Digest()`'s reflect.DeepEqual binding checks
against `SessionReceipt`/`ReviewReceipt`/`MergeReceipt`, none of which know
about App-specific facts — i.e. it would require rewriting Unit 2C, not
extending it.

If this reading is wrong and the SOW intended these facts to live inside
`governance.Authorization` itself (e.g. as an amendment coordinated with
whoever owns Unit 2C), that is a lease and design question this stream is
not positioned to resolve unilaterally, and is called out in the SOW-02
report as an open item for Master/Sparring to confirm or correct.

## Implemented provider and effect boundary

- `GitHubInstallationTokenExchanger` performs the live
  `POST /app/installations/{id}/access_tokens` exchange with the exact
  repository and permission down-scope.
- `GitHubAppClient` creates, updates and re-fetches Check Runs, fetches live
  identities, changed paths and protected-base state, submits the SHA-fenced
  merge, and supplies post-merge evidence using only the installation token.
- `GitRemoteRefInspector` uses `git ls-remote --refs` for the named trusted
  ref; it never substitutes a mutable local tracking ref.
- `DeliveryEffectStore` persists immutable intent and a pre-submission marker.
  A crash or uncertain response after that marker enters observation-only
  reconciliation, so an automatic retry cannot submit a second merge.
- `zeo delivery integrate` composes these seams and persists the resulting
  Unit 2C post-merge record. It accepts only secret-free configuration; the
  private key comes from the named macOS Keychain item.
