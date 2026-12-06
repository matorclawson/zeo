# Coordinated extraction proposal — 2026-09-18

Status: extraction-only review candidate; no coordinated cutover or release executed.

Destination already exists: https://github.com/rodriveracom/zeoapp, main originally README-only. This candidate merges its original main commit with filtered app history from zero-employee df65a6c714497e45f1b7b7ed8f25824173de0caa. GitHub identity is the configured matorclawson; no account switching. rodriveracom/zeoruntime was not resolvable to this identity; do not infer absence or create it. Runtime owner must confirm its eventual canonical destination.

## Review and qualification

1. Agree the extraction inventory and unmerged Swift disposition with Runtime owner. Pin source and filtered commit map; retain license and native assets. Original source app remains intact.
2. Publish an extraction-only draft branch to existing private zeoapp under Rod's explicit destination instruction. The destination initially has only a README and no source-repository hooks or publication rules. Source-side cutover remains subject to Runtime's own publication process. No force push, no repository creation, no change to live routes. Merge ancestry includes existing destination main.
3. Run Operator CI through the existing Woodpecker protected nativeci controller on matormini after qualification and zeoapp enrollment. Paid GitHub macOS activation is superseded by Rod's September19 direction. The app recipe retains Xcode26.3 build17C529 / SDK26.2 pending a reviewed template seal or explicit toolchain update, native suites, full build, installer layout and renderer tests. PR jobs have no secrets and use ad-hoc signatures. See docs/ci/recovery-and-enrollment-20260919.md for exact blockers, stack handling and signing separation.
4. Runtime stays independently packaged through scripts/package-zeo-runtime-v2.sh. App transport is pinned framed JSON v1 at source df65a6c. Diagnostic tests accept explicit binaries plus SHA-256, never compile copied Go source. A distributable Runtime version/digest and editorial contract must be agreed before connected qualification.
5. Rod pinned Newsroom content/editing at rodriveracom/zeonewsroom@1d7b3e99f10f833c77c20ffcb9ad0689062f2bca (reviewer packet a06861bd890f02d36073497ccffc1f94dcbcb84e). Stacked PR #2 consumes that immutable snapshot and supplied mock. Runtime actions/decisions/receipts remain proposed; require owner-agreed mappings, real scoped enrollment and verified Kit draft outcome before connected acceptance. Record native/UI and connected evidence separately.
6. Coordinate source CI ownership and documentation cutover after app acceptance. Only then propose removing duplicated app files in a separate Runtime-owned PR. This commission does not remove them. Repository rename and live release routing remain separate decisions.

## Rollback

Until coordinated merge, abandon only this candidate branch; original app/Runtime/release routes are unchanged. After app merge, revert candidate changes in zeoapp (do not rewrite history), keep the previous qualified app artifact and matching Runtime interface enrollment. An app rollback must preserve local draft/operation journals and recover Runtime decisions by stable request ID. Source app removal must have its own revert commit and exact previous tree reference. Never downgrade Runtime or duplicate provider effects to roll back presentation.

## Authorization boundary

Rod confirmed using the existing private zeoapp repository; publish a draft extraction PR with exact evidence and pending qualification. Do not merge before native qualification and review. No authorization is inferred for a release, Runtime replacement, provider publication or signing-key access.

CI publication disposition: native CI is retained as the **inactive** `ci/templates/operator-native.yml` template under Rod's instruction. No GitHub Actions qualification runs until a separately authorized activation. All native qualification claims remain pending.
