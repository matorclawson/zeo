---
genre: principal-implementation-record
project: zero-employee
scope: "zeo-app:github-release; playtest5; standalone-local-wedge; download-back; gatekeeper; delivery-law"
created: 2026-09-05
updated: 2026-09-05
status: SHIPPED
authority: "Operator-directed publication of the merged standalone local ZEO wedge through the only admitted delivery channel: a verified GitHub release URL. It grants no perceptual acceptance, production status, ambient-capture expansion, organizational-memory admission, external effect, or dependency on zeo-runtime or ZeoConnect."
correlation_id: corr_zeo_app_local_wedge_repair_20260905
org_ground: 8c31c4317fc03b92cfb2d7923897db44c9bd260c
work_merge: bc28e42efce90c37e4b5bf65368eab594bca98cc
implementation_pr: "rodriveracom/zero-employee#71"
release_tag: zeo-app-v0.3.0-playtest.5
release_url: "https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.3.0-playtest.5"
canonical_issue_comment: "rodriveracom/org-zeroemployeeorg#190 issuecomment-5554786817"
prior_record: 103
supersedes: "none; additive publication and round-trip record"
---

# Principal implementation record — ZEO App playtest.5 GitHub release

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SHIPPED`

## 0. Outcome

The standalone local-wedge work from PR 71 is integrated into protected work main. A fresh detached
worktree at exact canonical head `bc28e42efce90c37e4b5bf65368eab594bca98cc` built the pinned
Neuphonic llama.cpp substrate, verified both NeuTTS model digests, built ZEO 0.3.0, signed every
native component, notarized and stapled the app and DMG, and published the resulting bytes here:

<https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.3.0-playtest.5>

This URL is the only Operator delivery. Host-local builds and downloaded verification copies are
evidence, never substitutes for GitHub delivery.

## 1. Canonical source and build ground

Work PR 71 merged as `45c44ae9614ae9dd13e69abc850795a9519081e0`. Protected main subsequently
advanced only through an independently merged CI change and now stands at
`bc28e42efce90c37e4b5bf65368eab594bca98cc`; the PR 71 merge is its verified ancestor.
Publication targeted that exact protected-main head rather than relabelling a feature-branch build.

The build fetched the pinned Neuphonic llama.cpp commit, compiled its native executable and the
native ONNX decoder, and verified the two gated model assets by expected size and SHA-256 before
embedding them. Packaging had no ad-hoc signing fallback.

## 2. Apple and artifact receipts

| Evidence | Value |
|---|---|
| App notarization | `0e789d6a-5033-4635-bc8a-054dd024af6c` — `Accepted` |
| DMG notarization | `d9112d87-a701-4fc2-93a9-54453b37b3e7` — `Accepted` |
| App binary SHA-256 | `70f5b28930705523a282d2e31770c4f36f904bcd75ddff9f9ed5442ef0147e6b` |
| DMG SHA-256 | `28ce1f0f1218bae2bc3db231a1e55e97eea7f2426ca7208108fd326fb99b1437` |
| GitHub DMG size | `519294624` bytes |

Before upload, the packaging gate verified the signed helpers, ONNX framework and outer app; checked
the Developer ID authority, Team ID, hardened runtime, timestamp and microphone entitlement;
stapled and validated both Apple tickets; mounted the DMG read-only; made Gatekeeper assess the DMG
and mounted app; and verified the Applications symlink, Finder metadata and authored background.

## 3. GitHub round trip

The release publishes exactly three assets:

```text
zeo-app-v0.3.0-playtest.5.dmg
SHA256SUMS.txt
PROVENANCE.md
```

All three were downloaded from GitHub into a fresh directory after publication. Verification of
those downloaded bytes established:

- `shasum -a 256 -c SHA256SUMS.txt` returned `OK`;
- GitHub's asset API reported the same DMG digest and 519,294,624-byte size;
- provenance named exact protected-main head `bc28e42efce90c37e4b5bf65368eab594bca98cc`;
- the downloaded image mounted read-only;
- every embedded native component and the outer app passed deep/strict code-sign verification;
- Gatekeeper accepted the mounted app as `Notarized Developer ID`;
- `Applications` was a symlink resolving exactly to `/Applications`;
- `.DS_Store` was present at 16,388 bytes; and
- the authored installer background was present at 266,866 bytes.

The durable evidence filing is on canonical issue 190:

<https://github.com/rodriveracom/org-zeroemployeeorg/issues/190#issuecomment-5554786817>

## 4. What this release makes testable

Without zeo-runtime or ZeoConnect, the installed app now offers local value:

- ordinary spoken thoughts become private Markdown notes in `Documents/ZEO/Voice Notes`;
- Zoom, Google Meet and other call audio can be captured alongside the person's microphone without
  inviting a bot;
- meeting transcripts persist under `Documents/ZEO/Meetings`;
- recording survives hiding or closing the main window;
- a draggable always-on-top companion shows truthful two-source levels and owns reveal and stop;
- the Held quote state retains visible return controls; and
- primary surfaces speak in customer outcomes rather than model, device, fixture, journal or runtime
  terminology.

## 5. Operator checkpoint

The Operator downloads only the GitHub release and judges the actual macOS 26 build:

1. Does the live material read as Liquid Glass rather than a generic translucent card?
2. Does an ordinary spoken thought save and reveal correctly?
3. Does a real Zoom or Google Meet call show truthful levels for both the person and the meeting?
4. Does capture continue when the main window is hidden or closed?
5. Can the companion be dragged, reopened and stopped without ambiguity?
6. Is the finished transcript useful and visible under Documents?
7. After choosing Hold on the quote, are both return routes obvious and reachable?
8. Does the local NeuTTS reply sound complete rather than clipped?

No seat claims those visual, audible or live-call outcomes from byte verification.

## 6. Returning Master and Sparring

A returning Master should read Briefs 101–104 in order. Brief 103 records the implementation and
known perceptual limits; this Brief 104 records integration, publication and downloaded-byte proof.
A returning Sparring should independently download from the release URL and repeat the checksum,
provenance, mount, signature, Gatekeeper and installer-surface checks before treating the artifact as
authentic. Operator taste and live-call findings remain the only ground for the experience itself.

Nothing required for resumption remains only in chat or on the remote host.
