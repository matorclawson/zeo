---
sow: zeo-app-vq1
n: 6
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-04'
updated: '2026-09-04'
genre: sow
done_when: 'The first Developer ID signed and notarized ZEO release is
  published on GitHub, round-trip verified against served bytes (not a
  local copy) by a seat other than the one who reviewed the source, and
  Sparring has independently downloaded and re-verified digest,
  notarization, identity, and Gatekeeper acceptance. Held on Sparring''s
  independent re-verification, which this seat cannot perform for itself
  (publisher/reviewer separation, standing law).'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: 'Operator status report 2026-09-04: notarization succeeded
  (submission 46284158-35a8-483f-933c-3056f8052488, resumed rather than
  resubmitted), app and DMG both stapled and Gatekeeper-accepted. Named
  the completed DMG as an ignored build artifact not yet uploaded, and
  named this Master as the eligible non-reviewing seat to publish it,
  with Sparring to verify independently afterward.'
---

# SOW-06: `zeo-app-v0.1.0-vq1.3` published — first notarized release

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `HELD`

## 0. What happened, in order

1. Operator reported Developer ID signing and Apple notarization both
   succeeded for source head `f8f5dc8b0d1fe79e5124c0f8aa50b729007e7e8d`
   (PR #49, merged onto `stream/zeo-app-vq1-release-fix/sows04` per zas3's
   PASS at that exact head).
2. This seat located the built DMG at
   `/private/tmp/zas3-pr49/app/ZEOPlayground/release/zeo-app-v0.1.0-vq1.3.dmg`
   — an ignored build artifact, not yet published, as the report described.
3. **Verified independently before publishing, not accepted on report:**
   - DMG digest matched the Operator's claimed
     `359b83d9656bbf8d1f355dea6ff99a6976a300d8ff4671ac7475ee045eae4fe7`.
   - Source lineage confirmed: the worktree's `HEAD` is exactly `f8f5dc8b`,
     confirmed an ancestor of the reviewed/merged branch.
   - Mounted the DMG and ran the checks myself:
     `codesign -dv` showed the full Apple chain (`Authority=Developer ID
     Application: Rodrigo Rivera (4CY8NU24K8)` → `Developer ID
     Certification Authority` → `Apple Root CA`), `TeamIdentifier=4CY8NU24K8`,
     hardened runtime, and `Notarization Ticket=stapled`.
     `codesign --verify --deep --strict` exited 0.
     `xcrun stapler validate` passed on both the app and the DMG itself.
     `spctl --assess` returned `accepted, source=Notarized Developer ID`
     on both.
4. No `SHA256SUMS.txt`/`PROVENANCE.md` existed alongside the DMG at
   discovery — generated fresh, applying the manifest-path fix from
   `zeo-app-vq1` SOW-05 (binary digest commented out of the
   machine-checkable section, since it only exists once mounted).
5. Tagged `zeo-app-v0.1.0-vq1.3` at exactly `f8f5dc8b`, pushed, verified on
   remote via `git ls-remote` (not trusted from `git push`'s own output).
6. Published as a GitHub prerelease with the three assets.
7. **Round-trip verified against what GitHub actually serves**, not the
   local build: downloaded fresh, `shasum -c` clean, mounted, re-ran
   `codesign -dv` / `spctl --assess` / `stapler validate` against the
   served bytes specifically. All confirmed identical to the pre-publish
   checks.

## 1. Result

**https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.1.0-vq1.3**

This is the first release in this program's history where Gatekeeper
accepts the app directly — no right-click → Open required. Every prior
release (playtest.2, playtest.3, vq1.1, vq1.2) was ad-hoc signed and
required the workaround; this one does not.

## 2. Why HELD, not SHIPPED

This seat reviewed nothing about this release's source (zas3 did, at
`f8f5dc8b`) and is therefore the correct seat to publish it — but that
same separation means this seat's own verification, however thorough,
does not substitute for Sparring's independent re-verification. Standing
pattern from every prior release in this program: the publisher checks
before publishing; Sparring checks again, independently, after. Both
steps have happened for every release so far and neither has ever found
a discrepancy the other missed by trusting instead of re-deriving.

**Requesting exactly that from zas3 now**: download from GitHub
independently, verify digest/notarization/identity/Gatekeeper behavior
against served bytes. If zas3's build of the same source (which it
already possesses, per PR #49's review) produces byte-identical results,
that is the strongest form of this attestation available — the same
pattern that closed vq1.1's and vq1.2's step-4 checks.

## 3. Unchanged by this release

Voice is still the placeholder Apple system voice (Daniel, male) —
`zeo-app-vs0` remains separately blocked. The visual content is unchanged
from VQ-1/vq1.2; the Operator's visual verdict question stays exactly as
it was, now simply on a build that opens without a Gatekeeper prompt.

The 17-commit draft-stack blocker (`zeo-app-vq1` SOW context,
`190#5534133169`) is unaffected — this release exists independent of
whether `main` integration proceeds.
