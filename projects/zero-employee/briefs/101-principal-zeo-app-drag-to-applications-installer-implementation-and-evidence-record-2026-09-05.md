---
genre: principal-implementation-record
project: zero-employee
scope: "zeo-app:distribution; drag-to-applications-dmg; developer-id; notarization; remote-evidence"
created: 2026-09-05
updated: 2026-09-05
status: IMPLEMENTED_PENDING_REVIEW
authority: "Operator-directed ZEO App installer implementation during the Principal-only workflow pause. It authorizes exact-head review of work PR 69 only. It grants no self-merge, release publication, perceptual acceptance, runtime mutation, ambient-capture expansion, or external effect."
correlation_id: corr_zeo_app_dmg_installer_20260905
org_ground: 40e4e51c023e924f34796cd4244690b5390d9ce7
work_base: 3d24223fa6071ef9a00fc5806a7366017459fd34
implementation_head: 325ad1f2b5b750d33dfd0f091ef2291b3610e698
implementation_pr: "rodriveracom/zero-employee#69"
evidence_commit: 867b55712f9e00eeb9ddd217b9b8d284d1211b5f
canonical_issue_comment: "rodriveracom/org-zeroemployeeorg#190 issuecomment-5553613958"
prior_records: [91, 96, 97, 100]
supersedes: "none; additive implementation and evidence record"
---

# Principal implementation record — ZEO App drag-to-Applications installer

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `IMPLEMENTED_PENDING_REVIEW`

## 0. Outcome

Work PR 69 implements the Operator's requested Mac installation experience. Opening the signed
DMG presents a 660×420 point Finder window with `ZEO.app` on the left, an actual `/Applications`
symlink on the right, and an authored Quiet Authority background that communicates the drag
gesture. The app is no longer distributed as an unexplained file inside an uncomposed volume.

The release artifact `zeo-app-v0.2.0-playtest.4.dmg` has been produced and independently accepted
by Apple's notarization service. It is not published while PR 69 remains outside protected main.

## 1. Ground and containment

The implementation started from protected work main
`3d24223fa6071ef9a00fc5806a7366017459fd34` in isolated worktree
`zero-employee-worktrees/zeo-app-dmg-installer-20260905` on branch
`principal/zap1/zeo-app-dmg-installer-20260905`.

The two additive commits are:

- `239887514eb8a7e7e9d8c8305f88f179dd21ab68` — authored installer background, Applications
  symlink, layout composition and fail-closed assertions;
- `325ad1f2b5b750d33dfd0f091ef2291b3610e698` — deterministic headless composition after the
  Finder-automation instrument failed.

The branch changes exactly five paths:

```text
app/ZEOPlayground/Assets/ZEOInstallerBackground.svg
app/ZEOPlayground/Assets/ZEOInstallerDMG.py
app/ZEOPlayground/CHANGELOG.md
app/ZEOPlayground/package-release.sh
app/ZEOPlayground/test-playground.sh
```

No application view, microphone path, ScreenCaptureKit path, transcript store, NeuTTS runtime,
llama.cpp runtime, model payload, retention rule, entitlement, ZeoCore contract, ZeoConnect path,
credential, or organizational authority boundary changed.

## 2. Installer composition

`ZEOInstallerBackground.svg` is a 660×420 authored surface in the established Quiet Authority
palette. It states “Make Zeo at home on your Mac,” gives one concise installation instruction,
uses a central directional arrow and keeps local voice and local meeting memory visible as trust
signals without competing with the two Finder objects.

`ZEOInstallerDMG.py` is a declarative `dmgbuild` layout:

- APFS and compressed UDZO output;
- `ZEO.app` at `(165, 237)` and `Applications` at `(495, 237)`;
- 112-point icons, 13-point labels and no Finder toolbar, sidebar, path bar, tab bar or status bar;
- the authored background as the only visual plane; and
- a real `Applications -> /Applications` symbolic link.

The release script pins build-only `dmgbuild==1.6.7`. The tool is MIT-licensed, has existed since
2014, and is specifically designed to write Finder layout metadata without Finder or a GUI
session. It is not bundled into `ZEO.app` and does not participate at runtime.

## 3. Fail-closed release trace

The relevant path is:

```text
Developer ID signed and hardened ZEO.app
→ app ZIP notarized and stapled
→ deterministic APFS DMG composition
→ Developer ID signed DMG
→ DMG notarized and stapled
→ final DMG remounted read-only
→ mounted ZEO.app deep/strict verified and Gatekeeper assessed
→ Applications symlink target equals /Applications
→ .DS_Store exists
→ embedded .background.png byte-compares with authored PNG
→ release digests and provenance emitted
```

The Applications link, background and layout database are checked against the final compressed,
signed, notarized image. Their presence in a staging directory is not counted as proof that they
survived packaging.

## 4. Paid failures and correction

The first packaging attempt used AppleScript to ask Finder to write `.DS_Store`. It failed with
Finder error `-1728`, “Can't get disk ZEO.” A direct probe then proved the disk really was named
`ZEO`; the stated cause was therefore falsified. A second probe showed Finder timed out on even a
read-only disk-list Apple Event. The release environment could mount the image but could not use
Finder automation reliably. The implementation was changed to write the layout deterministically
with `dmgbuild`, eliminating the GUI dependency rather than weakening the layout.

The first deterministic image passed signing, Apple notarization and both Gatekeeper checks, then
the content gate refused it because `dmgbuild` stores the embedded background as
`.background.png`, not `.background/ZEOInstallerBackground.png`. Inspection of the mounted bytes
showed the actual representation. The assertion was corrected and strengthened to byte-compare
the embedded background with the authored input. The final complete packaging run exited zero.

## 5. Mechanical and Apple verification

At exact implementation head:

- `make verify-app` passed: 18 voice cases, MeetingStore, recording companion tests, static
  release guards, Swift 6.3.3 build and strict application signature verification;
- `make verify` passed: 1,092 Python tests, one existing documented structural skip, isolated
  Python distribution coexistence and every Go package green;
- the pre-push hook reran all 1,092 Python tests with the same one documented skip;
- Python compiled the declarative installer settings file;
- `git diff --check` passed; and
- final mounted-content assertions passed.

Apple receipts and release digests:

| Evidence | Value |
|---|---|
| App notarization | `df5dabcf-0bb2-4743-8ca8-2186f667b3db` — `Accepted` |
| DMG notarization | `3d07254d-c3d7-4a53-8e85-e1be70e056da` — `Accepted` |
| Gatekeeper | DMG and mounted app both `accepted`, source `Notarized Developer ID` |
| App binary SHA-256 | `f58f297987fc0f33ed5be421f68d7242e15d5ced3111adf48b82a5b7aba15bad` |
| DMG SHA-256 | `185eaa587d94771f782e0150dc309096e3a77d32e4ee551563dd17c77561e3c2` |

## 6. Remote evidence

The evidence is published on canonical issue 190:

<https://github.com/rodriveracom/org-zeroemployeeorg/issues/190#issuecomment-5553613958>

The exact embedded 660×420 background is remotely preserved at org commit
`867b55712f9e00eeb9ddd217b9b8d284d1211b5f` under
`projects/zero-employee/evidence/zeo-app-dmg-installer-20260905/installer-background.png`, with
SHA-256 `f86173bb47c327776fb2d743b4c316c78855e07aa70dbddc2e6ff5c267504eb9`.

The real Finder window opened at the authored 660×420 dimensions, proving that Finder consumed the
layout metadata. macOS denied programmatic capture of that window. The preserved image is therefore
the exact byte-compared background, not a fabricated screenshot of Finder chrome or icon rendering.

## 7. Honest limit and Operator checkpoint

No seat has visually accepted the installer. After review, integration and release publication,
the Operator must open the downloaded DMG and judge:

1. Does the first view unmistakably communicate dragging ZEO into Applications?
2. Are both icons visually aligned with the authored halos and arrow?
3. Does the composition feel like the same polished ZEO product rather than generic packaging?
4. Does dragging replace an existing version without confusion?
5. Does launching the copied application retain the notarized, malware-alert-free experience?

The release must not claim perceptual acceptance until that real downloaded-image checkpoint is
closed by the Operator.

## 8. Returning Master and Sparring

A returning Master should review and integrate PR 69 before publication, then release the artifact
from the integrated head and perform a download-back digest check. A returning Sparring should
attack the final mounted image, not the staging directory: symlink target, `.DS_Store`, embedded
background identity, app signature, DMG signature, notarization tickets and Gatekeeper verdicts.

Neither seat should infer the Finder composition from the background image alone. The visual
verdict remains the Operator's downloaded render.

All decisions and findings from this implementation are filed in this record and canonical issue
190; none remain only in chat.
