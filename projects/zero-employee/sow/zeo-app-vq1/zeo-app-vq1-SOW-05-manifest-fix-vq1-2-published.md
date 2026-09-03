---
sow: zeo-app-vq1
n: 5
schema_rev: 17
project: zero-employee
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: 'shasum -a 256 -c SHA256SUMS.txt exits 0 on a fresh download of
  the published GitHub release, without falsely reporting the app binary
  as missing; the binary and source remain byte-identical to vq1.1; and
  round-trip verification is repeated against GitHub-served bytes, not a
  local copy.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: 'Operator status report 2026-09-03 identified one packaging
  defect: SHA256SUMS.txt verifies the DMG correctly but also references
  the internal app binary as though it existed beside the download, so
  running shasum -c directly reports one missing file. Confirmed by this
  seat before fixing rather than accepted on report.'
supersedes: 4
---

# SOW-05: Manifest fix — `SHA256SUMS.txt` no longer references a mount-only path

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SHIPPED`

## 0. The defect, confirmed before fixing

The Operator's status report named a real defect. Verified independently
before touching anything:

```
$ shasum -a 256 -c SHA256SUMS.txt
shasum: ZEO.app/Contents/MacOS/ZEOPlayground: No such file or directory
ZEO.app/Contents/MacOS/ZEOPlayground: FAILED open or read
zeo-app-v0.1.0-vq1.1.dmg: OK
shasum: WARNING: 1 listed file could not be read
```

Root cause, found in `app/ZEOPlayground/package-release.sh`: the manifest's
"AUTHENTICATION KEY" line lists the app binary at
`ZEO.app/Contents/MacOS/ZEOPlayground` — a path that exists only inside the
mounted DMG, not beside `SHA256SUMS.txt` in the download directory. The DMG
transport digest was always correct; only the binary line broke a direct
`shasum -c` run.

## 1. The fix

`package-release.sh`'s manifest generation now comments the binary line out
of the machine-checkable section (prefixed `#AUTH#`), with explicit
`hdiutil attach` instructions for anyone who wants to verify it by hand.
The DMG transport digest remains the only line `shasum -c` evaluates.

No source or binary change. Re-running `package-release.sh` at the same
head produces a byte-identical binary to the original vq1.1 release:

```
vq1.1 binary: 4d5275d170a4f22c61eb6c466f070a05eee41a40456035447b5ca3c060a36c45
vq1.2 binary: 4d5275d170a4f22c61eb6c466f070a05eee41a40456035447b5ca3c060a36c45
```

Fix branch: `stream/zeo-app-vq1-release-fix/sows04` on `rodriveracom/zero-employee`,
head `2eef46907b199b256b10d65c73f1317f13c7a376`.

## 2. Published and round-trip verified

`zeo-app-v0.1.0-vq1.2`:
https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.1.0-vq1.2

Tag dereferences to `28d2e2334e3aaad61b5da82cec268a38a569bfe0` — the same
zas3-reviewed source head as vq1.1. Only the packaging manifest changed.

Verified against what GitHub actually serves, not a local copy:

```
$ gh release download zeo-app-v0.1.0-vq1.2 --repo rodriveracom/zero-employee
$ shasum -a 256 -c SHA256SUMS.txt
zeo-app-v0.1.0-vq1.2.dmg: OK          ← previously FAILED on this exact check

$ hdiutil attach zeo-app-v0.1.0-vq1.2.dmg ...
$ shasum -a 256 .../ZEOPlayground     → 4d5275d1…36c45  (matches)
$ codesign --verify --deep --strict   → exit 0
$ codesign -dv                        → Signature=adhoc, TeamIdentifier=not set
```

`zeo-app-v0.1.0-vq1.1` is not pulled — it remains published and functionally
identical; `vq1.2` is the recommended download going forward because its
manifest verifies cleanly with the standard tool invocation.

## 3. Non-goals

Does not touch voice (still the placeholder Apple system voice, per
`zeo-app-vs0`'s separate, currently-blocked scope). Does not touch signing
(still ad-hoc, per the two confirmed Operator-only blockers on
`zeo-app-vs0` SOW-01/02). Does not resolve the outstanding governance debt
on org PRs #413/#414/#416/#418, named separately.
