---
sow: zeo-app-vq1
n: 4
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
supersedes: 3
requested_by: zeo-app-vq1#3
done_when: 'The Operator has a GitHub release URL for a build made from
  exact-head-reviewed source at 28d2e2334e3aaad61b5da82cec268a38a569bfe0 (or
  its Sparring-approved successor head if the review moves it), the
  downloaded artifact has been verified from GitHub bytes (not a local
  copy) by digest match and a successful mount/launch, and the release notes
  state plainly whether the build is Developer-ID-signed-and-notarized or
  still adhoc-signed with the right-click-Open instruction - never silently
  presenting one as the other. The Operator has not yet been asked to judge
  VQ-1 visually; this SOW''s only job is getting them something to open.'
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
ledger:
  - claim: vq1-release-built-signed-published-round-trip-verified
    state: SHIPPED
    commit: 28d2e2334e3aaad61b5da82cec268a38a569bfe0
    check: "gh release download zeo-app-v0.1.0-vq1.1 --repo rodriveracom/zero-employee, then hdiutil attach on the downloaded DMG, shasum -a 256 on the mounted binary matches SHA256SUMS.txt's authentication key (4d5275d1...), codesign --verify --deep --strict exits 0, and codesign -dv confirms Signature=adhoc / TeamIdentifier=not set against the GitHub-served bytes, not a local copy"
---

# SOW-04: VQ-1 release shipped — adhoc-signed, `zeo-app-v0.1.0-vq1.1`

**Created:** 2026-09-03 · **Status:** `SHIPPED`

## 0. Result, stated plainly

All seven steps of SOW-03's chain executed and verified. The Operator has a
real GitHub release URL for a build made from the exact Sparring-reviewed
head, downloaded back from GitHub (not a local copy) and confirmed to mount,
contain a well-formed `.app`, and pass strict codesign verification with its
actual signing identity checked directly (not inferred from `--verify`
alone).

**Release:** https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.1.0-vq1.1

## 1. Step-by-step record

**Step 1 — exact head confirmed.** `stream/zeo-app-vq1/sow-01` at
`28d2e2334e3aaad61b5da82cec268a38a569bfe0` — unchanged since Sparring's
review cited in SOW-03. No re-review needed; built from exactly the
reviewed byte.

**Step 2 — build.** `app/ZEOPlayground/build-playground.sh` at that head,
via a fresh worktree (`/private/tmp/zero-employee-vq1-release`, branch
`release/zeo-app-vq1/vq1.1`). Swift 6.3.3, Xcode 26.6, SDK macOS 26.5,
target `arm64-apple-macos14.0`. Build succeeded; the script's own
`codesign --force --deep --sign -` applied its default adhoc signature.

**Step 3 — Developer ID signing attempted.** Identity `Developer ID
Application: Rodrigo Rivera (4CY8NU24K8)` (fingerprint
`18518F308DBD22D522C9E89E627278C81D5BC754`) confirmed present via
`security find-identity -v -p codesigning`. Ran:

```
codesign --force --deep --options runtime \
  --sign "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" \
  build/ZEOPlayground.app
```

Result: `errSecInternalComponent` — the exact known-blocker signature from
SOW-03 §2, independently reproduced by this seat. The partition-list ACL
grant remains an Operator-only act on the private key; not attempted.

**Step 4 — signature identity checked directly, not inferred.** Per SOW-03's
explicit warning, `--verify` was NOT trusted alone (it exits 0 against a
leftover signature). Ran `codesign -dv` after the failed Developer ID
attempt: `Signature=adhoc`, `TeamIdentifier=not set` — confirming the
Developer ID signature did NOT land; the bundle carried only the
build script's own adhoc signature. Fell back to that adhoc path
(`package-release.sh`'s internal rebuild is adhoc end-to-end, matching
playtest.2/playtest.3's precedent) rather than silently reporting Developer
ID success.

**Step 5 — notarization.** No Apple notarization credentials available in
this sandboxed session (expected, per SOW-03). `PROVENANCE.md` states
plainly: "NOT signed with a Developer ID and NOT notarized... right-click
the app → Open → Open" — same wording pattern as playtest.2/playtest.3,
plus an added paragraph documenting the specific Developer ID attempt and
`errSecInternalComponent` failure so the fallback is explicit, not silent.

**Step 6 — release, download, round-trip verify.**
- Tagged `zeo-app-v0.1.0-vq1.1` directly at `28d2e2334e3aaad61b5da82cec268a38a569bfe0`
  (no collision with existing `zeo-app-v0.1.0-playtest.2`/`.3`), pushed to origin.
- `gh release create` with the DMG, `PROVENANCE.md`, `SHA256SUMS.txt`.
- Downloaded back with `gh release download zeo-app-v0.1.0-vq1.1` into a
  clean directory (not the local build copy).
- DMG digest of the downloaded file matches the local build's DMG digest
  and `SHA256SUMS.txt`'s transport digest
  (`6571ac4fe7f39e8ab215a21f31d25a4339dd45ea2856deb2b42f936b6a44abdc`).
- Mounted the downloaded DMG (`hdiutil attach`): mounts cleanly, contains a
  well-formed `ZEO.app`.
- Binary digest inside the mounted, GitHub-served bundle matches
  `SHA256SUMS.txt`'s authentication key
  (`4d5275d170a4f22c61eb6c466f070a05eee41a40456035447b5ca3c060a36c45`).
- `codesign --verify --deep --strict` on the GitHub-served, mounted bundle:
  exits 0.
- `codesign -dv` on the GitHub-served, mounted bundle: `Signature=adhoc`,
  `TeamIdentifier=not set` — matches what the release notes and
  `PROVENANCE.md` claim; no false green.
- Detached the mount; no leftover state.

**Step 7 — release notes restate the visual questions and the voice
caveat.** The release notes state VQ-1 is the hero-moment visual/motion
layer, that voice is still the placeholder Apple system voice ("Daniel",
separate `zeo-app-vs0` scope, not part of this build), and ask the Operator
to judge the visual/motion layer only. Per this stream's instructions, no
separate Operator-facing message was authored — the release notes are the
artifact; the dispatching Master handles relaying it.

## 2. Signing outcome, unambiguous

**Adhoc, not Developer ID.** Developer ID signing was attempted and failed
with `errSecInternalComponent` (the known, already-reported blocker). The
shipped bundle carries `Signature=adhoc`, `TeamIdentifier=not set`,
confirmed both on the local build and independently on the bytes GitHub
actually served back. Not notarized. Release notes and `PROVENANCE.md` both
say so in the same words playtest.2/playtest.3 used.

## 3. What is NOT done (restaufwand: 0 for this SOW's own scope)

- The partition-list ACL grant is still the Operator's outstanding act;
  Developer ID signing will keep failing from any non-interactive seat
  until it lands. Not this SOW's job to resolve (SOW-03 §3 non-goals).
  Restated here so it is not lost: a future release attempted before that
  grant lands will hit the identical `errSecInternalComponent`.
- Apple notarization was not attempted (no credentials in this session);
  unresolved for the same reason as every prior playtest build.
- Visual judgment of VQ-1 itself is explicitly NOT this SOW's job (SOW-03
  §3) — that is the Operator's act once they open the release.
- `zeo-app-vs0` (voice substrate) untouched, as directed.

## 4. Artifacts

- Release: https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.1.0-vq1.1
- Tag: `zeo-app-v0.1.0-vq1.1` at `28d2e2334e3aaad61b5da82cec268a38a569bfe0`
- Assets: `zeo-app-v0.1.0-vq1.1.dmg`, `PROVENANCE.md`, `SHA256SUMS.txt`
- Application binary SHA-256: `4d5275d170a4f22c61eb6c466f070a05eee41a40456035447b5ca3c060a36c45`
- DMG transport SHA-256: `6571ac4fe7f39e8ab215a21f31d25a4339dd45ea2856deb2b42f936b6a44abdc`
- Build worktree (ephemeral, `/private/tmp`): `release/zeo-app-vq1/vq1.1`
  branch, pushed to `rodriveracom/zero-employee` origin as a durability
  record of the exact commands run.
