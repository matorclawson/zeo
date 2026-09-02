---
brief: zeo-app-playtest-release-cycle
slug: zeo-app-playtest-release-cycle-brief-2026-09-02
project: zero-employee
genre: brief
created: '2026-09-02'
updated: '2026-09-02'
status: ACTIVE
prepared_by: 'Principal (zeo-app) zap1; binding principal-zeroemployee-zap1-20260902-1600'
requested_by: 'Operator directive 2026-09-02: every app checkpoint must be a packaged, tagged GitHub download with release notes and changelog'
authority: 'Principal (zeo-app) owns app scope, sequencing, release and disposition. This brief charters a pre-M0 playtest distribution channel; it authorizes no merge, protected-branch incorporation, product-release claim, signing credential use or runtime work.'
org_base: '2fddeb322c66bcc4caa239251e70d2284fe21cf8'
work_repo_base: '24471b07315aeec17b987380bff8e8a46eff9b21'
correlation: corr_zeo-app-playtest-release
answers:
  - 'How does every Operator-facing zeo-app build become a durable GitHub download rather than a machine-local DMG or launch command?'
  - 'How are tags, release notes, changelog, provenance, review and rollback separated from the existing Python package release channel and from later notarized product distribution?'
cites:
  - 'org issue #190 Operator directive following BUILD-1 handoff'
  - 'org issue #190 comment 5513365956, BUILD-1 at exact work head 24471b07315aeec17b987380bff8e8a46eff9b21'
  - 'projects/zero-employee/briefs/zeo-console-monorepo-packet-2026-09-01/06-technical-architecture.md'
  - 'projects/zero-employee/briefs/zeo-console-monorepo-packet-2026-09-01/11-ruling-and-open-decision-register.md'
---

# ZEO App playtest release cycle

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

## 0. Outcome

Starting with BUILD-1, a machine-local `.app`, `/private/tmp` launch command, Desktop DMG,
or `scp` instruction is not an Operator handoff. Every Operator-facing zeo-app checkpoint is
a **GitHub Playtest Release**: an immutable namespaced tag, a downloadable DMG, checksum,
provenance, release notes and an app-specific changelog entry, all bound to the exact reviewed
source head.

The first target is `zeo-app-v0.1.0-playtest.1`, built from the BUILD-1 lineage after its
implementation review and a narrow packaging revision. It is a GitHub **prerelease**, never
the repository's latest product release.

This creates a repeatable feedback channel now. It does not pull Unit 11 forward: Developer
ID signing, Apple notarization, update signatures, universal distribution, migration and
non-developer product installation remain later product-release work.

## 1. Ground read from live bytes

At work head `24471b07315aeec17b987380bff8e8a46eff9b21`:

- BUILD-1 is on remote branch `master/zam1/zeo-app-playground-a0p-20260902` and PR #41 is
  `DRAFT DO-NOT-MERGE`;
- `app/ZEOPlayground/build-playground.sh` produces an arm64 macOS 14+ `.app`, writes bundle
  version `0` and short version `A0-P`, and launches it;
- no app-specific changelog, release manifest or GitHub-download packaging command exists;
- the repository already has Python releases tagged `v*`; and
- `.github/workflows/publish.yml` triggers the Python build and PyPI publication path on every
  tag matching `v*`.

Therefore an app tag beginning with bare `v` is forbidden. It could publish the Python
package while intending only to distribute a Mac playtest build.

The existing architecture bytes distinguish dogfood builds from Maria-ready releases and
reserve signed DMGs, notarization, update channels and clean-Mac installation to Unit 11.
This playtest channel preserves that distinction visibly.

## 2. Two release classes, never conflated

### 2.1 GitHub Playtest Release — authorized now

Purpose: get a reviewed app into the Operator's hands with one download link and an exact
feedback identity.

Properties:

- GitHub release is marked **prerelease** and is not marked latest;
- direct distribution only to the Operator and explicitly invited testers;
- ad-hoc signing is permitted and disclosed;
- notarization is absent and disclosed;
- architecture and minimum macOS version are stated;
- fixture/simulated/incomplete behavior is named in release notes; and
- no mergeability, runtime readiness or product readiness is implied.

### 2.2 Product Release — not authorized here

Unit 11 continues to own Developer ID signing, notarization, update-channel integrity,
universal architecture decisions, clean-Mac installation, migration/rollback and public
distribution. A playtest reaching GitHub does not satisfy or weaken any of those gates.

## 3. Identity and versioning

The app namespace is separate from the Python package namespace.

```text
tag:           zeo-app-v<major>.<minor>.<patch>-playtest.<n>
release title: ZEO App <major>.<minor>.<patch> — Playtest <n>
first tag:     zeo-app-v0.1.0-playtest.1
```

Rules:

1. Bare `v*` remains reserved for the existing Python package release workflow.
2. A playtest number identifies one exact, immutable artifact set.
3. Any changed source, metadata or binary gets a new tag. Tags and uploaded assets are never
   moved, overwritten or silently replaced.
4. A broken release is marked `WITHDRAWN` in its notes and superseded by a new playtest tag;
   its evidence remains reachable.
5. Product versions may later use `zeo-app-v<semver>` under a separately admitted Unit 11
   process. This brief grants no such release.

## 4. Required GitHub release contents

The first release carries exactly these public download/evidence surfaces:

```text
ZEO-App-0.1.0-playtest.1-arm64.dmg
ZEO-App-0.1.0-playtest.1-arm64.dmg.sha256
ZEO-App-0.1.0-playtest.1-provenance.json
```

The GitHub release body is the release note. The exact same user-visible change list is
committed under `app/ZEOPlayground/CHANGELOG.md`; neither is generated from GitHub's commit
titles.

The provenance JSON includes:

- repository and exact source commit;
- tag and release identity;
- build command and clean-checkout statement;
- Xcode, Swift, macOS SDK and host macOS versions;
- target architecture and minimum supported macOS;
- bundle identifier, short version and build version;
- signing mode and `notarized: false`;
- DMG filename, size and SHA-256;
- Sparring verdict message/comment identifier; and
- an explicit `playtest_only: true` marker.

It includes no username, home path, secret, credential, microphone sample, raw audio or
customer data.

## 5. Release notes contract

Every release note answers, in this order:

1. **What you can try** — the observable loop, in customer language.
2. **What changed since the prior playtest** — traced to the Operator record.
3. **What is real** — for this build, actual microphone capture and real captured-energy
   motion.
4. **What is not real yet** — including transcription availability, fixtures, backend/runtime,
   PDF digest binding, signing/notarization and accessibility gaps where applicable.
5. **What no action does** — especially whether anything is sent or persisted.
6. **Compatibility** — architecture and macOS floor.
7. **Verification** — source head, review verdict and SHA-256.
8. **Feedback identity** — the exact tag the Operator should name when responding.

No note may call an unnotarized playtest “released to customers,” “production-ready,”
“secure,” “complete” or “latest.”

## 6. Release sequence

The order is binding:

1. Master files the implementation head; Sparring runs the adversarial behavior review.
2. Only after PASS, Master files a narrow A0-R0 packaging SOW from that exact lineage.
3. A packaging stream changes only app-local version/changelog/package paths. No `.github/`
   workflow path is needed for the first cycle.
4. Sparring reviews the release-candidate delta and exact candidate head.
5. From a clean checkout at that candidate head, the executor builds, ad-hoc signs, packages
   and verifies the DMG; it then verifies bundle identity, architecture, minimum OS and
   codesign state.
6. A push-capable authorized seat creates and pushes the annotated namespaced tag. Principal
   never pushes, tags or publishes.
7. That seat creates the GitHub prerelease and uploads the three required assets.
8. Verification downloads the assets back from GitHub into a fresh directory, checks the
   digest, mounts the downloaded DMG, copies the app out and launch-verifies that downloaded
   copy. Testing only the pre-upload file is insufficient.
9. Master files a durable receipt with the release URL, tag, source SHA, asset digests and
   round-trip result. The Operator handoff is the GitHub release URL.

No tag or GitHub release is created before the review passes. No release is created from an
ambient dirty worktree.

## 7. First-cycle path boundary

The A0-R0 planning SOW may propose only:

```text
app/ZEOPlayground/build-playground.sh
app/ZEOPlayground/package-playtest.sh
app/ZEOPlayground/CHANGELOG.md
app/ZEOPlayground/release/**
```

The first cycle does not touch `.github/workflows/**`, the protocol seam, runtime paths,
Python packaging/version files, root `CHANGELOG.md`, or root release automation. Later CI
automation crosses shared paths and requires a separate H6 admission and zep4 coordination.

## 8. Acceptance probes

A0-R0 passes only if all are true:

1. the tag does not match shell pattern `v*`;
2. the tag resolves to the exact reviewed release-candidate head;
3. GitHub marks the release prerelease and not latest;
4. the three required assets exist and their names contain the same release identity;
5. the checksum reproduces over the asset downloaded back from GitHub;
6. the provenance source SHA equals the tag target and reviewed head;
7. the bundle versions equal the release identity and are not `0` / `A0-P`;
8. the downloaded DMG mounts and its copied app launches on the target Mac;
9. release notes and app changelog contain the same user-visible deltas and known gaps;
10. no secret, local absolute path, raw audio, PII or customer data appears in any asset or
    release note;
11. the Python publish workflow does not run from the app tag; and
12. no merge, protected-trunk incorporation, notarization or product-release claim is made.

## 9. Standing handoff rule

After the first cycle proves the mechanism, every subsequent Operator-facing zeo-app build
uses the same channel. A local launch may be provided for diagnostics, but it never replaces
the GitHub release link. “It runs in `/private/tmp`” is implementation evidence; “download
this immutable reviewed release” is the handoff.

## 10. Immediate disposition

BUILD-1 at `24471b07315aeec17b987380bff8e8a46eff9b21` remains an implementation candidate until
zas1 files its exact-head adversarial verdict. Once it passes, zam1 files A0-R0 against this
brief and commissions the first GitHub Playtest Release. The target is
`zeo-app-v0.1.0-playtest.1`.

No Operator credential is currently required. If GitHub authentication fails, the executor
stops once and requests only the missing authentication; it never asks the Operator to run
the packaging commands.
