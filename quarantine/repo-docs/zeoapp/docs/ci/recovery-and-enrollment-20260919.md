# CI and release recovery — 2026-09-19

This is implementation evidence, not native qualification. Commission scope is
Rod's extraction/editorial commission and September 19 Woodpecker extension;
the content brief remains the pinned Newsroom handoff linked from PR #2.

## Recovered responsibilities

| Previous responsibility | Retained / gap | Replacement |
| --- | --- | --- |
| GitHub `operator-native.yml`: macos-15/image 20260907.0337.1, Xcode 26.3/17C529, SDK26.2 | Retained inactive; workflow token scope absent; paid host retired | Existing nativeci protected guest + Woodpecker 3.18.1 local backend; exact toolchain sealed by owner |
| Exact PR head, before/after clean tree, exit status and logs | Retained semantics | Native controller frozen head/base, `native-v1.sh` logs/hashes + signed controller receipt; existing publication adapter |
| Operator shell, team, renderer, installer layout suites | Retained Make targets/sources; installer helper assumed GitHub environment | Reusable native script; helper accepts diagnostic nativeci marker; actual custody stays controller-owned |
| Newsroom editorial coverage | New in stacked PR #2 | Pinned mock, immutable snapshots, scoped client/edit/conflict/restart/feed tests; proposed receipt fixture tests, no Runtime admission |
| Source `.woodpecker/runtime-go-v1.yml` at 060cd80010031abec82396d89043c48fe32768f7 | Runtime Linux-only gate, not Swift | Reuse existing Linux pool/image for app static checks after enrollment; leave Runtime gate untouched |
| `.github/ci.yml`, `zeo.yml`, runtime-native, policy/release publisher | Runtime/Go/governance responsibilities | Remain Runtime-owned, not duplicated into app |
| `package-release-v2.sh` | Preserved but packages older Playground, model payload, stale provenance | Operator artifact-only signing/package preparation; retain native InstallerLayout and hdiutil approach |
| Operator signed release v10/v15 and receiving verifier | Omitted by app path extraction; survived organization worktree history | Recovered checks: clean exact build, catalog/model constraints, dylib/app signing, app+DMG notarize/staple, mounted Gatekeeper, checksums/provenance and download-back |
| Distribution | Existing GitHub Releases DMG/manual drag-to-Applications | Prepare same mechanism in dedicated repository; live route change and publication remain separately authorized |
| Optional models/helper downloads | Existing catalog retained | Keep `profrod-principal/zeo-assets` / `local-capabilities-v1`; no duplicated binaries/credentials |

Actual Operator release: https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.4.0-operator-review.9,
source `089f8f9621da54976260e95fc00108561237d400`. This is historical publisher
evidence, not evidence for extracted app bytes. No Sparkle/appcast was recovered.
Organization helpers: `tools/stream-instruments/zeo-operator-signed-release-v10.py`
at `1c4c3a6b12b4c490e3e4a05827e2e293d7b0b197`, v15 at
`392aa11b14beb14384a11e6a95d229d114d6d8b4`, receiving verifier at
`1797d34beaa7574f8884b568ba66edda749b3e8e`. Their retired dmgbuild implementation
is not restored. App has shell/SwiftPM builds, not an Xcode project; no Go source
is copied. Existing Runtime artifact staging requires explicit binary hashes.

## Existing infrastructure, exact blocker and owner

Read-only Runtime checkpoint:
`zero-employee-architect-reliability-20260916@eab2b32b1b46989eee514de90f52275e72d21145`,
`docs/architect-current-review.md` first section and
`docs/acceptance/architect-native-window-20260918/qualification-evidence-map.md`.
Its older sections are superseded. Foreground uname/stop was reconciled; no full
custody category or native app gate is thereby qualified. The five-minute grant
is expired/consumed. Legacy zeoci is Running; development profile is Stopped.
Neither was changed or dispatched by this commission.

| Dependency | Responsible owner and concrete next action |
| --- | --- |
| Native custody | Runtime qualification owner: finish exact guest/account/Aqua discovery, restricted transport, all eight custody proofs, stopped-template sealing and signature under Rod's existing anchor. Do not reuse diagnostic grant. |
| App template/plan | Runtime owner: provision pinned Xcode/SDK, SwiftTerm cache and offline Newsroom/uv cache; bind `ci/native/enrollment.json` commands in a `zeo.ci-plan/v2-native` app plan with exact hashes and capacity. Rod admits exact qualification. |
| Stacked base validator | Runtime owner: review slash-safe Git branch validation in BOTH `internal/nativeci/model.go` baseRefPattern and `internal/nativecontroller/protocol.go` refPattern plus tests. Both currently refuse PR #2's real `codex/native-app-extraction-20260918` base. Never report it as main. |
| Linux worker admission | Activation/webhook now observed: repository20 emitted pending exact-head checks on both PRs. Infrastructure owner: inspect pipelines1–3, admit this repository to the existing Linux pool and resolve its queue. Configured developer has no authenticated Woodpecker API access; unauthenticated inspection returns401. No identity switch. |
| Exact-head native checks | Runtime publication owner: install zeoapp-restricted delivery policy and existing dispatcher mapping to native plan. Only existing checks-write/contents-read/pulls-read publisher consumes authenticated receipts after cleanup. No candidate token or fake success status. |
| Retained artifacts | Runtime owner: bind bounded guest artifact export/retention before app bundle release handoff. Existing native control frame returns bounded logs and receipts, not arbitrary bundle exports. |
| Release signing | Rod/release custodian: review immutable artifact and trusted helper hashes, enroll Developer ID / ZEO_NOTARY outside PR venue, authorize exact release target and publish step. No keychain accessed or credentials copied now. |

Nonsecret installed receipts identify existing server
`https://mac-mini.tail29b7b0.ts.net:8443`, webhook `/api/hook`, Woodpecker v3.18.1
source `128113e5efa7272a057b41288baf1d02f11de57b` (server binary SHA256
`48e6c996d77fbc7f6ef886364fc0942775187dd0143e303386463e41627a6022`). These are
recovered configuration, not a live health check. No zeoapp enablement receipt
was found. Native execution already uses Woodpecker CLI within the existing
controller; do not install another local backend on the credentialed host.

Worker/policy storage remains owner-managed on authorized AIPEMedia1. The retained
proof guest has 2CPU/4GiB, 128GiB backing/100GiB quota. Existing parent20% floor,
Linux128GiB reserve, other-worker growth and 6GiB free-plus-speculative memory
gate must be remeasured by admission; historical room is not current permission.
No app job overlaps owner qualification; no new reservation or shared lock created.

## Stack, evidence and cutover

Read-only GitHub at start: PR #1 OPEN, head `fbf0bff9b55e9a2c09734ab04268b2c2d42094c2`,
base main; PR #2 OPEN, head `51b337aed8b1216859a566fab662bbc5138d2d70`, base PR #1's
branch. Preserve both histories. Publish extraction CI first, merge that exact
base into PR #2, then queue **new** native requests for both exact heads/base
pairs. A base update invalidates prior integration evidence even if head is
unchanged. After #1 merges, retarget #2 to main, incorporate that base and
requalify. Draft status and static checks cannot confer readiness.

Controller prepare/run/receipt/publish is exposed by `native-request-v1.sh`.
Persist prepare JSON and its request ID; if run acknowledgement is lost use
recover/receipt on that ID. Never replay unknown effects or publish a handmade
check. Configure source events/base-change handling in existing dispatcher;
Woodpecker's normal PR event alone is not evidence that a base-only change ran.

Prepared local source/contract verification is separate from native build/test,
GUI acceptance and live editorial acceptance. Native receipts, app artifact
hashes and provider-draft outcome do not exist yet for this change. Required UI
acceptance includes Today placement, editable newsletter preview, source/revision
access, visible plain-text conversion, keyboard/accessibility and responsive
editing. Real enrollment, agreed Runtime mappings and verified provider draft
remain explicit editorial acceptance tasks; content mock success cannot satisfy them.

Cutover stays coordinated: main receives extraction via reviewed PR, Runtime app
source remains until qualified app build/release + consumer routing review. Do
not rename Runtime, change remotes or remove its app. Release repository route
changes only for an identified reviewed release after signing enrollment;
rollback retains original releases/source and reverts routing, never rewrites
history or deletes the Runtime distribution. README and licenses remain intact.

Syntax reference: https://woodpecker-ci.org/docs/usage/workflow-syntax (3.18.x),
https://woodpecker-ci.org/docs/usage/intro; local execution is isolation-free by
itself, so the protected guest/custody boundary is mandatory.

## Prepared release commands

`make release-prepare` validates identified source/version and qualified app
artifact, producing a unique snapshot. `scripts/release/sign-package.sh` operates
only from a separately reviewed installation on a custody-protected snapshot;
it invokes no build, compiler or candidate code. It preserves the native
InstallerLayout/hdiutil route and Developer ID / notarization / stapling checks.
`publish-draft.sh` prepares the established GitHub Releases route with explicit
repository/source/tag authorization and exact download-back verification. Its
only supported mutation is an authorized draft; public release remains separate.
See `ci/release/README.md` for custody and signing enrollment, refusal behavior
and limitations. Inactive `ci/release/woodpecker-release.yml` never runs on PRs.

The native controller's receipt is authenticated evidence of execution. Release
preparation's input JSON is an artifact-binding envelope verified by the trusted
release admission boundary, not a substitute nativeci schema or an assertion
that an unsigned JSON file can grant signing authority. No receipt, artifact
hash, native execution or signing result is fabricated to populate its template.

Bounded read-only endpoint observation: `curl --head --max-time 10` returned
HTTP/2 200 with `x-woodpecker-version: 3.18.1` at
2026-09-18T23:59:51Z. This verifies the web endpoint, not worker admission,
repository activation, a native build or check publication. No credentials were
sent. Historical deployment receipts remain the source for installation pins.

Post-publication observation at 2026-09-19T00:05Z supersedes the historical activation uncertainty: existing server repository20 created `ci/woodpecker/pr/app-static` checks on exact heads276b49f (pipeline2) and9b0f7ff (pipeline3). GitHub reports PENDING, not execution. Pipeline1 is the duplicate extraction push event; the workflow now limits push events to main to avoid repeating PR work. Direct read-only pipeline API inspection returned401. Repository activation/webhook is established; worker matching/admission and completed logs remain unverified. No native check is attached.
