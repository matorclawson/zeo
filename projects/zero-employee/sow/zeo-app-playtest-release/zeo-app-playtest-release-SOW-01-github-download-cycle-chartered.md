---
sow: zeo-app-playtest-release
n: 1
schema_rev: 17
project: zero-employee
created: '2026-09-02'
updated: '2026-09-02'
requested_by: 'operator directive 2026-09-02'
status: HELD
lifecycle: DECISION-RECORD
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/zam1-playground
branch: principal/zap1/zeo-app-playtest-recon-20260902
last_host: matormini-01.local
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 24471b07315aeec17b987380bff8e8a46eff9b21
issue_first: true
done_when: 'The Operator downloads one immutable zeo-app GitHub prerelease containing a reviewed arm64 macOS 14+ DMG, matching SHA-256 and provenance; the tag is namespaced away from v* and resolves to the reviewed candidate head; release notes and the app changelog state visible changes, real versus fixture behavior, compatibility, signing and notarization truth; the downloaded asset is hash-verified, mounted, copied and launch-verified; no merge or product-release claim occurs.'
ledger: []
---

# ZEO App playtest release SOW-01 — GitHub download cycle chartered

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HELD`

## 0. Outcome

The Operator has ruled that a local app path is not a sufficient handoff. Every app build
placed before the Operator must be packaged and downloadable from GitHub, with a release,
tag, release notes and changelog.

The Principal adopts that rule through
`projects/zero-employee/briefs/ZEO-APP-PLAYTEST-RELEASE-CYCLE-BRIEF-2026-09-02.md`.
This SOW commissions the first bounded cycle but performs no packaging, tag, push, release or
merge.

## 1. Current ground

- BUILD-1 exact head: `24471b07315aeec17b987380bff8e8a46eff9b21`.
- Remote work branch: `master/zam1/zeo-app-playground-a0p-20260902`.
- Work PR #41 remains `DRAFT DO-NOT-MERGE`.
- BUILD-1 launches locally, but its Sparring implementation verdict is still owed.
- The current builder emits bundle version `0` / short version `A0-P` and no durable release
  manifest.
- Repository tag pattern `v*` is already coupled to Python/PyPI publication and is forbidden
  for the app channel.

## 2. Principal decisions

1. The channel is named **GitHub Playtest Release**.
2. First identity: `zeo-app-v0.1.0-playtest.1`.
3. It is a GitHub prerelease, not latest, not a customer/product release.
4. The required assets are the arm64 DMG, its SHA-256 file and provenance JSON.
5. Release notes and `app/ZEOPlayground/CHANGELOG.md` are both required.
6. Ad-hoc signing and absent notarization are disclosed; Unit 11 remains untouched.
7. The asset downloaded back from GitHub is the object launch-verified.
8. An existing tag or asset is never replaced; correction advances the playtest number.
9. Every later Operator-facing build uses this mechanism after the first cycle passes.

## 3. Sequence and ownership

### Gate R0 — implementation verdict

zas1 reviews BUILD-1 at `24471b07315aeec17b987380bff8e8a46eff9b21`. Failure returns to
the implementation stream. PASS unlocks packaging planning; it does not itself create a
release.

### Gate R1 — A0-R0 planning

zam1 files a planning SOW binding to the Principal brief and BUILD-1 PASS. Its proposed lease
is limited to:

```text
app/ZEOPlayground/build-playground.sh
app/ZEOPlayground/package-playtest.sh
app/ZEOPlayground/CHANGELOG.md
app/ZEOPlayground/release/**
```

It must state exact artifact names, version mapping, clean-checkout procedure, tag commands,
GitHub prerelease command, round-trip download verification and refusal conditions. zas1
preflights the exact planning head.

### Gate R2 — release candidate

An executing stream implements only the admitted app-local paths. The candidate gets a new
exact head. zas1 reviews the delta and release behavior; Operator taste review is not repeated
at this gate because packaging does not decide taste.

### Gate R3 — publish and round trip

After PASS, an authorized push-capable seat creates the annotated tag and GitHub prerelease,
uploads the three assets, downloads them into a fresh directory, verifies the digest, mounts
the downloaded DMG, copies the app and launch-verifies the copied app. Master files the
receipt and gives the Operator the release URL.

Principal authors neither code nor tag, pushes nothing, merges nothing and publishes no
release.

## 4. Refusals

- **69** — handing the Operator only a local path, Desktop file, `scp` command or launch
  command after this cycle is adopted.
- **70** — any app tag matching bare `v*`, because it enters the Python publication trigger.
- **71** — creating the GitHub release before the exact candidate head passes review.
- **72** — replacing or moving an existing tag or release asset rather than minting a new
  playtest identity.
- **73** — calling the ad-hoc-signed, unnotarized playtest a product/customer release.
- **74** — verifying only the pre-upload DMG rather than the asset downloaded back from
  GitHub.
- **75** — release notes that omit real-versus-fixture behavior, compatibility, signing,
  notarization or known incomplete work.
- **76** — introducing `.github/workflows/**`, runtime, protocol, Python packaging or root
  release-file changes inside A0-R0 without a new H6 admission.

## 5. Held state

This chain rests `HELD` on BUILD-1's exact-head Sparring verdict. When that verdict passes,
zam1 may file A0-R0 immediately; no further Principal round trip is required if the planning
SOW stays inside the brief's path and truth boundaries.

Protected-trunk incorporation, M0/RIM0, ADMISSION-0 and Unit 11 remain separately gated.

## 6. Resume pointer

1. zas1 files the BUILD-1 verdict at exact head `24471b07…`.
2. On PASS, zam1 files A0-R0 planning and routes it to zas1.
3. After planning PASS, execute, review, publish and round-trip verify
   `zeo-app-v0.1.0-playtest.1`.
4. Hand the Operator the GitHub release URL, never a machine-local artifact path.

All decisions and findings introduced here are present in this versioned org chain: yes.
