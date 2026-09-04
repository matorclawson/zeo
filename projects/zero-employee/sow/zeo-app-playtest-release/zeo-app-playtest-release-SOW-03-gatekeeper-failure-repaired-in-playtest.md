---
sow: zeo-app-playtest-release
n: 3
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: GitHub playtest.3 downloads, hash-matches, mounts, passes strict codesign
  verification, launches a process, and the Operator confirms the downloaded app opens
  without the damaged verdict
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-03
abweichung: DISCOVERED-WORK
branch: stream/zeo-app-gatekeeper-repair/sow-01
issue_first: true
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 1d9158e13e434339c0579fcf07178cb4c3d46e14
last_host: matormini-01.local
sow_worktree: /private/tmp/org-zeo-app-gatekeeper-repair
supersedes: 2
work_worktree: /private/tmp/zeo-app-gatekeeper-repair
---

# ZEO App playtest release SOW-03 — Gatekeeper failure repaired in playtest.3

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `HELD`

## 0. Outcome

The Operator downloaded `playtest.2` and received macOS's “ZEO is damaged and
can't be opened” verdict. The failure was reproduced against GitHub's served
artifact. `codesign --verify --deep --strict` and `spctl --assess` both failed
with `code has no resources but signature indicates they must be present`.

`playtest.3` is now published from work commit
`1d9158e13e434339c0579fcf07178cb4c3d46e14`:

https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.1.0-playtest.3

The chain rests `HELD` only on the Operator opening that downloaded replacement
and giving the perceptual verdict. The model cannot close that checkpoint.

## 1. Diagnosis and falsification

Hypothesis: the completed application bundle was never signed; only Swift's
Mach-O executable signature existed, so the signature declared resources while
the bundle carried no `_CodeSignature/CodeResources` seal.

Direct evidence: the broken GitHub DMG mounted, but strict `codesign` and
Gatekeeper assessment failed with the same resource-seal error. The bundle's
signature display had previously reported `Info.plist=not bound` and
`Sealed Resources=none`.

Falsifier: if signing the completed bundle still produced the resource-seal
failure after download from GitHub, this diagnosis would be wrong. It did not:
the repaired mounted bundle reports `valid on disk` and `satisfies its
Designated Requirement` under strict verification.

Blind spot: an ad-hoc signature is not Developer-ID signing or notarization.
Ordinary double-click remains outside the promise; the supported playtest path
is right-click `ZEO.app`, then **Open**, then **Open**. Only the Operator can
verify that UI path on the quarantined browser download.

## 2. Repair shipped

- The build script now ad-hoc signs the completed `.app` bundle and immediately
  verifies it with `codesign --verify --deep --strict`.
- Packaging repeats strict verification against the staged app and fails closed.
- The stable application-binary digest is separated from the non-reproducible
  DMG transport digest.
- `NO_LAUNCH=1` prevents packaging from starting a GUI process on the build host.
- `playtest.2` was not overwritten; correction advanced the immutable identity
  to `playtest.3`.

## 3. Verification

- Work repo `make verify`: 1,078 Python tests passed, one structural test skipped;
  all Go package gates passed.
- Privacy probe: no private path, operator identity, phone, WhatsApp, `tel:` or
  `mailto:` string. The only email-shaped value is the reserved synthetic fixture
  `studio@ashgroveprint.example`.
- Fresh GitHub round trip: DMG SHA-256
  `ef8de56b5a314bccdd829d22a6bbf493cb9369db5503a58b38638bfce083985c`
  matched; DMG mounted; strict bundle verification passed; application binary
  SHA-256 `1e6b9abe4ced18424c2a7eb571634e3d57a229787b2e27dfc86223f10fb5a34f`
  matched; `open -n` created process `71358`; clean detach followed.
- Source correction is durable on remote branch
  `stream/zeo-app-gatekeeper-repair/sow-01`; PR #44 records the three-file diff.

## 4. Paid lesson

Displaying signature metadata is not signature verification. The release gate
must execute strict verification against the app inside the final DMG; a mounted
image and a visible `Signature=adhoc` line are insufficient proxies. The repair
makes that check part of packaging, so this exact malformed-bundle class fails
before another asset can be produced.

## 5. Resume pointer

1. Operator downloads `playtest.3`, opens the DMG, right-clicks `ZEO.app`, and
   chooses **Open**, then **Open**.
2. If macOS still says “damaged,” record the exact dialog and macOS version;
   inspect the browser-applied quarantine record before changing signing again.
3. If it opens, file the Operator's taste verdict and close this release chain.

All decisions, findings and corrections from this session are filed in this SOW
chain: yes.
