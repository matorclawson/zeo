---
sow: zeo-app-playtest-release
n: 2
schema_rev: 17
project: zero-employee
created: '2026-09-02'
updated: '2026-09-02'
supersedes: 1
requested_by: zeo-app-playtest-release#1
status: HELD
lifecycle: SELF-CORRECTION
abweichung: STALE-GATE-STATE
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/zam1-playground
branch: principal/zap1/zeo-app-playtest-recon-20260902
last_host: matormini-01.local
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 24471b07315aeec17b987380bff8e8a46eff9b21
issue_first: true
done_when: 'The Operator downloads one immutable zeo-app GitHub prerelease containing a reviewed arm64 macOS 14+ DMG, matching SHA-256 and provenance; the namespaced tag resolves to the reviewed candidate head and cannot trigger the v* Python publish path; release notes and app changelog state visible changes, real versus fixture behavior, compatibility, signing and notarization truth; the downloaded asset is hash-verified, mounted, copied and launch-verified; no merge or product-release claim occurs.'
ledger:
  - claim: build1-implementation-passed-exact-head-review
    state: SHIPPED
    commit: 24471b07315aeec17b987380bff8e8a46eff9b21
    check: 'zas1 verdict msg_3f7b2e08-f0a2-4ff1-a425-875e2a6698db at issue 190 comment 5513454896: exact remote head reviewed source-line by source-line and against the live process; PASS with two non-blocking findings'
    gate: 'BUILD-1 adversarial implementation review under Principal release msg_d3bd6ba0-c173-43f5-8fce-b0598af424ac'
---

# ZEO App playtest release SOW-02 — BUILD-1 passed, packaging planning released

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HELD`

## 0. Self-correction

SOW-01 was committed after BUILD-1's Sparring PASS had already landed, but it said that PASS
was still owed. The release contract was sound; the gate state was stale. This append-only
revision corrects the state and supersedes SOW-01.

BUILD-1 at `24471b07315aeec17b987380bff8e8a46eff9b21` is reviewed and passed. A0-R0
packaging planning is released once this revision and its Rev 2 brief are reachable and
byte-verified on a remote ref. That preservation step is transport, not incorporation.

## 1. F1 scope disposition

zas1 found that BUILD-1 repaired/deleted legacy root-level files not literally named in the
narrow A0-E/A0-V write leases: the wizard files, quote document, app entry and builder.
Those changes are necessary to the accepted repair and remain inside A0-P's umbrella.

Principal disposition: **accepted at exact head `24471b07…` only**. This closes F1 for
BUILD-1. It creates no general permission to outgrow future leases. A repair plan that must
delete or rewire an old file must lease that exact file before implementation.

F2 remains ADMISSION-0 debt: every A0-V failure state must be reached in tests. Packaging
does not discharge it.

## 2. A0-R0 charter

zam1 files one planning SOW for the first GitHub Playtest Release:

```text
release identity: zeo-app-v0.1.0-playtest.1
GitHub state:     prerelease, not latest
source lineage:   BUILD-1 exact head 24471b07315aeec17b987380bff8e8a46eff9b21
```

The plan may lease only:

```text
app/ZEOPlayground/build-playground.sh
app/ZEOPlayground/package-playtest.sh
app/ZEOPlayground/CHANGELOG.md
app/ZEOPlayground/release/**
```

It includes version injection, deterministic artifact names, checksum and provenance
generation, ad-hoc signing verification, DMG mount/copy/launch verification, release-note
content, annotated-tag creation, GitHub prerelease upload and post-upload download
verification. It does not add a workflow, dependency, runtime path or protocol change.

## 3. Required assets and truth

```text
ZEO-App-0.1.0-playtest.1-arm64.dmg
ZEO-App-0.1.0-playtest.1-arm64.dmg.sha256
ZEO-App-0.1.0-playtest.1-provenance.json
```

The release note and `app/ZEOPlayground/CHANGELOG.md` state the same user-visible deltas and
known incomplete work. They explicitly state arm64, macOS 14+, ad-hoc signed, not notarized,
playtest only, no backend/runtime, no live transcription at this compatibility floor, no PDF
digest binding and incomplete ADMISSION-0 tests/accessibility. They distinguish real capture
from fixture text and state that nothing is sent.

## 4. Gate order

1. Preserve this exact org tip on a non-protected remote ref and reproduce both Rev 2/SOW-02
   digests from remote bytes.
2. zam1 files A0-R0 planning; zas1 preflights its exact head.
3. Implementation creates a new release-candidate head from BUILD-1 lineage.
4. zas1 reviews the exact candidate delta and packaging behavior.
5. Only after PASS does an authorized push-capable seat create the annotated tag and GitHub
   prerelease and upload the assets.
6. Download the assets from GitHub into a fresh directory; verify digest, mount, copy and
   launch the downloaded app.
7. File the release URL and round-trip evidence; give the URL to the Operator.

Taste is not graded by packaging and remains an Operator record. The packaged artifact is
the new required delivery mechanism for that record.

## 5. Refusals carried forward

Refusals 69–76 from SOW-01 stand. In particular: no local-path-only handoff; no bare `v*`
app tag; no tag before review; no tag or asset replacement; no product-release claim; no
pre-upload-only verification; no incomplete release notes; and no shared-path expansion.

## 6. Held state and resume pointer

This SOW rests `HELD` only on remote preservation of its own exact bytes, A0-R0 planning and
the release execution gates above. BUILD-1 implementation review is closed.

No further Principal round trip is required before zam1 files A0-R0 after preservation.
No merge is authorized.

All decisions and corrections introduced here are present in this versioned org chain: yes.
