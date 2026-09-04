---
sow: zeo-app-signing-notarization
n: 1
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-04'
updated: '2026-09-04'
genre: sow
done_when: A Developer ID signed, Apple-notarized, stapled ZEO DMG passes strict codesign
  verification and Gatekeeper assessment after download, is independently reviewed
  at its exact source head, and is published from a source commit durably reachable
  on remote.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: rodriveracom/zero-employee
requested_by: 'Operator directive 2026-09-04: repair the malware warning using the
  installed Developer ID Application certificate and publish only after signing and
  notarization.'
---

# SOW-01: Developer ID signing green, Apple notarization held on credential persistence

## Problem

The downloadable `zeo-app-v0.1.0-vq1.2` DMG contains an ad-hoc-signed app.
Direct inspection returned `Signature=adhoc`, `TeamIdentifier=not set`, and
`spctl --assess` rejected it. The release source at
`2eef46907b199b256b10d65c73f1317f13c7a376` hardcoded
`codesign --sign -` in `build-playground.sh`; `package-release.sh` merely
verified that ad-hoc signature and documented the Gatekeeper bypass.

The Operator installed the Developer ID Application identity, authorized
`/usr/bin/codesign`, and stored a `notarytool` profile. A direct signing probe
then exited 0 and reported:

```text
Authority=Developer ID Application: Rodrigo Rivera (4CY8NU24K8)
Authority=Developer ID Certification Authority
Authority=Apple Root CA
Timestamp=4 Sep 2026 at 03:18:28
TeamIdentifier=4CY8NU24K8
Runtime Version=26.3.0
```

## Desired invariant

Release packaging can never silently fall back to ad-hoc signing. A release
exists only after the app and DMG are Developer ID signed with secure
timestamps, Apple returns `Accepted`, both artifacts carry valid stapled
tickets, and Gatekeeper accepts the mounted app. Development builds may remain
ad-hoc.

## Approach

Work repository branch `stream/zeo-app-signing-notarization/sow-01` is rooted
at the VQ-1.2 manifest-fix head. Commit
`c5a70c34b55dfdaa314fec61b12edf4db694f4ec`:

- teaches `build-playground.sh` to sign with hardened runtime and a secure
  timestamp when `ZEO_SIGNING_IDENTITY` is supplied;
- makes `package-release.sh` require the named Developer ID identity and the
  `ZEO_NOTARY` profile;
- refuses an incorrect authority, Team ID, hardened-runtime flag, or missing
  timestamp;
- submits an app ZIP, requires `Accepted`, and staples the app before building
  the DMG;
- signs, notarizes, and staples the DMG, then requires Gatekeeper acceptance
  for both the DMG and its mounted application.

The exact source is pushed and open as work-repository PR #49. Automated PR
checks are green and `profrod-sparring` has been requested for independent
exact-head review.

Mechanical proof completed before the external hold:

- unavailable-identity adversarial probe refused with exit 3;
- `make verify-app` passed 14 command cases and the native build;
- a Developer ID build reported Team ID `4CY8NU24K8`, hardened runtime, and a
  secure timestamp;
- `make verify` passed 1,079 Python tests and every Go package.

The first real app notarization submission was accepted for processing by
Apple as ID `46284158-35a8-483f-933c-3056f8052488` at
`2026-09-04T02:23:13.051Z`. It remained `In Progress` for more than 90 minutes.
The local `--wait` client was interrupted without cancelling or resubmitting
the server-side job. A direct `notarytool info` retry then found that the
Keychain profile `ZEO_NOTARY` was no longer present. This is the current human
credential checkpoint; no second upload has been made.

## Done when

1. Operator re-runs `xcrun notarytool store-credentials ZEO_NOTARY` with the
   same Apple ID, Team ID `4CY8NU24K8`, and app-specific password.
2. `xcrun notarytool info 46284158-35a8-483f-933c-3056f8052488
   --keychain-profile ZEO_NOTARY` returns the existing submission state.
3. If accepted, execution resumes from stapling without resubmitting the app;
   if rejected, its Apple log is inspected and the exact defect is repaired.
4. The final DMG is independently reviewed at source head `c5a70c34...`, passes
   strict signature, stapler, and Gatekeeper checks after download, and only
   then is published.
