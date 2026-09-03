---
brief: zeo-app-playtest-release-cycle
slug: zeo-app-playtest-release-cycle-brief-rev-2-2026-09-02
project: zero-employee
genre: brief
created: '2026-09-02'
updated: '2026-09-02'
status: ACTIVE
supersedes: 'projects/zero-employee/briefs/ZEO-APP-PLAYTEST-RELEASE-CYCLE-BRIEF-2026-09-02.md'
prepared_by: 'Principal (zeo-app) zap1; binding principal-zeroemployee-zap1-20260902-1600'
requested_by: 'Operator directive 2026-09-02: every app checkpoint must be a packaged, tagged GitHub download with release notes and changelog'
authority: 'Principal (zeo-app) owns app scope, sequencing, release and disposition. This revision corrects the BUILD-1 gate state and charters a pre-M0 playtest distribution channel; it authorizes no merge, protected-branch incorporation, product-release claim, signing credential use or runtime work.'
org_base: '35b7df368e0a2a1b9d2bbffeb08fb9ff3b347309'
work_repo_base: '24471b07315aeec17b987380bff8e8a46eff9b21'
correlation: corr_zeo-app-playtest-release
answers:
  - 'What exact release cycle replaces machine-local app handoffs?'
  - 'What is already discharged now that BUILD-1 passed exact-head review?'
cites:
  - 'projects/zero-employee/briefs/ZEO-APP-PLAYTEST-RELEASE-CYCLE-BRIEF-2026-09-02.md'
  - 'org issue #190 comment 5513454896, zas1 BUILD-1 PASS at exact head 24471b07315aeec17b987380bff8e8a46eff9b21'
---

# ZEO App playtest release cycle — Rev 2

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

## 0. Correction and operative outcome

Rev 1 correctly defines the release mechanism but its final gate state was stale when
committed: zas1 had already filed BUILD-1 PASS at issue #190 comment `5513454896`. Rev 2
supersedes that state without erasing the first revision.

The operative outcome is:

> Every Operator-facing zeo-app checkpoint is an immutable GitHub Playtest Release, not a
> local path. BUILD-1 at exact head `24471b07315aeec17b987380bff8e8a46eff9b21` has passed
> implementation review. A0-R0 packaging planning is released now, with first target
> `zeo-app-v0.1.0-playtest.1`.

Rev 1 §§1–9 remain operative except where this revision sharpens them below.

## 1. The distribution contract

The first and every later playtest handoff carries:

```text
annotated tag:  zeo-app-v<semver>-playtest.<n>
GitHub state:   prerelease, never latest
DMG:            ZEO-App-<version>-playtest.<n>-arm64.dmg
checksum:       matching .dmg.sha256
provenance:     matching -provenance.json
release notes:  GitHub body
changelog:      app/ZEOPlayground/CHANGELOG.md
```

The tag prefix is load-bearing. Bare `v*` triggers the repository's Python/PyPI workflow;
app tags never use that namespace.

## 2. Exact gate state

zas1's verdict `msg_3f7b2e08-f0a2-4ff1-a425-875e2a6698db` gives BUILD-1 PASS at
`24471b07315aeec17b987380bff8e8a46eff9b21`. It verifies the real-input RMS path, same-frame
motion stop including the in-flight callback race, type-token enumeration, consequence and
reversibility copy, removal of the wizard and chart primitives, unchanged palette, no
network sockets and an honest unavailable-transcription state.

Two findings carry forward:

- the A0-V failure-state test suite is ADMISSION-0 debt and cannot be called complete; and
- the BUILD-1 repair necessarily touched legacy root-level app files outside the narrow
  A0-E/A0-V path wording but inside the A0-P umbrella. The Principal accepts that exact-head
  scope retrospectively, without making it a precedent for future loose leases.

Operator taste remains open, but packaging no longer waits on it. The GitHub artifact is the
means by which this and future taste checkpoints reach the Operator.

## 3. Immediate A0-R0 release

zam1 may file A0-R0 planning immediately after this Rev 2/SOW-02 pair is remotely preserved
and byte-verified. No further Principal round trip is required if the plan stays inside:

```text
app/ZEOPlayground/build-playground.sh
app/ZEOPlayground/package-playtest.sh
app/ZEOPlayground/CHANGELOG.md
app/ZEOPlayground/release/**
```

The release candidate must then pass zas1 review before tag creation or upload. The uploaded
asset must be downloaded back from GitHub, checksum-verified, mounted, copied and launched.
Only that round trip closes the release.

## 4. Truth boundary

The release notes must say: arm64, macOS 14+, ad-hoc signed, not notarized, playtest only;
microphone capture and input-energy response are real; live transcription, backend/runtime,
PDF digest binding and the complete accessibility/test gates are not. Nothing has been sent.

This is not Unit 11, a product release, a merge, or protected-trunk incorporation.

