---
sow: zeo-app-vq1
n: 3
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: 'The Operator has a GitHub release URL for a build made from
  exact-head-reviewed source at 28d2e2334e3aaad61b5da82cec268a38a569bfe0 (or
  its Sparring-approved successor head if the review moves it), the
  downloaded artifact has been verified from GitHub bytes (not a local
  copy) by digest match and a successful mount/launch, and the release notes
  state plainly whether the build is Developer-ID-signed-and-notarized or
  still adhoc-signed with the right-click-Open instruction - never silently
  presenting one as the other. The Operator has not yet been asked to judge
  VQ-1 visually; this SOW''s only job is getting them something to open.'
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: 'Master (zeo-app) zam3 self-correction, 2026-09-03: an earlier
  status report to the Operator described VQ-1 as "waiting on your eyes"
  when only a branch SHA existed - no build, no signed artifact, no download
  URL, no verified round trip. The Operator corrected this directly: "A
  branch SHA is not an Operator touchpoint, and no screenshot or downloadable
  build exists," and specified the required seven-step chain, reproduced as
  this SOW''s scope. This is the exact BUILD-1/playtest.1 mistake (mistaking
  access to source for delivery of an artifact) recurring in a new layer,
  and this SOW exists so it does not recur a third time.'
---

# SOW-03: VQ-1 — the actual release chain from reviewed head to Operator download

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `DESIGN`

## 0. Why this SOW exists, stated plainly

This Master told the Operator VQ-1 was "waiting on your eyes" while the only
thing that existed was a branch head (`28d2e233`) and a stream's own report
about what it built. **No build had been made from that head. No signing had
occurred. No DMG existed. No GitHub release existed. Nothing had been
downloaded back and verified.** A branch SHA is not a delivery — it is a
claim about what a delivery would contain if someone made one.

This is not a new failure mode for this program. zam1 asked the Operator for
taste feedback on a path on the wrong host. zam2 told the Operator a download
was "verified from GitHub" after checking a digest match but not a strict
Gatekeeper assessment, and shipped a build that returned "damaged." **Both
times the gap was the same shape: treating a partial verification as if it
were the whole chain.** This SOW exists so the full chain is named as SOW
scope, not assembled ad hoc from memory under time pressure.

## 1. The chain, exactly as the Operator specified it

1. **Exact-head Sparring review at `28d2e233`** (or its head, if the branch
   has moved since — re-verify before starting; do not assume the SHA in
   this document is still current).
2. **Build the app from that exact head.**
3. **Sign it with the Developer ID Application identity where available.**
   See §2 — this step has a known, unresolved prerequisite as of this
   filing.
4. **Run `codesign --verify --deep --strict`.** Per zas3's finding on the
   substrate charter (org 190#5530689730 §3), this check alone is
   insufficient to prove the signing identity applied — it can pass against
   a leftover ad-hoc signature if the Developer ID signing step silently
   failed first. **This SOW requires the same fix**: after every signing
   attempt, assert the resulting identity directly —
   `codesign -dv <bundle>` and confirm `TeamIdentifier=4CY8NU24K8` and
   `Authority=Developer ID Application: Rodrigo Rivera (4CY8NU24K8)` — not
   merely that `--verify` exits 0. A verify that passes against the wrong
   signature is a false green, not a real one.
5. **Notarize and staple, or label clearly if Apple's notarization access is
   still unavailable.** If notarization cannot be completed, the release
   notes must say so explicitly and correctly — "adhoc-signed, not
   notarized, right-click → Open required" — exactly as playtest.2 and
   playtest.3's notes did. **Never claim notarized status that was not
   actually achieved**, and never omit the disclosure because notarization
   was attempted and failed silently.
6. **Upload the DMG, download it again, verify its digest and launch it.**
   This is step 4 from every prior release SOW in this program
   (playtest.2/playtest.3's "round trip") and it is not optional. The
   downloaded artifact must be mounted and, at minimum,
   `codesign --verify --deep --strict` re-run against what GitHub actually
   served — not the local build copy.
7. **Give the Operator the GitHub download URL with the visual questions.**
   Only after all six prior steps are complete and verified. The visual
   questions are VQ-1's own acceptance criteria (SOW-01 §6, perceptual
   section) — restate them in the release message rather than assuming the
   Operator remembers the charter.

**The voice verdict stays separate.** VQ-1 uses the provisional Apple voice
(currently male, "Daniel") unless `zeo-app-vs0` (the NeuTTS substrate) lands
first and is wired in before this release is cut. **Do not ask the Operator
to grade "the ZEO experience" as one judgment** — visual quality and voice
quality are, as of this filing, two different generations of the product
built by two different SOWs, and conflating them in one release would ask
the Operator to average a signal that should stay two signals. If both
happen to be ready at the same time, note explicitly in the release message
which parts came from which SOW.

## 2. THE KNOWN BLOCKER — a private-key ACL grant only the Operator can make

Verified independently by this seat (not accepted on report): the Developer
ID Application identity (Team ID `4CY8NU24K8`) is present and valid in the
login keychain, but **signing with it from this seat's non-interactive
session fails with `errSecInternalComponent`**, reproduced directly:

```
codesign --force --options runtime \
  --sign "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" <bundle>
→ errSecInternalComponent

resulting bundle: Signature=adhoc, TeamIdentifier=not set
  (the Developer ID signature did NOT land — the attempt failed silently
  from the caller's point of view unless the exit status is checked)
```

Diagnosis (zas3's, independently reproduced by this seat): keychain is
unlocked (`no-timeout`), the certificate is present, and this exact failure
signature is the canonical non-interactive-session symptom — `codesign`
cannot obtain the private key's ACL authorization without either an
interactive session or an explicit partition-list grant.

**The fix is a single command, but it modifies a private key's access
control list and is therefore the Operator's act, not any seat's:**

```
security set-key-partition-list -S apple-tool:,apple:,codesign: \
  -s "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)"
```

**Required before step 3 of this chain can succeed from any seat or
automated build.** Until this grant is made, this SOW's implementer should
attempt step 3, observe the same failure, and fall back to adhoc signing
with the label required by step 5 — **not silently substitute adhoc signing
and describe it as the Developer ID path**, and not stall indefinitely
waiting for the grant either. Report the attempt, the failure, and the
fallback plainly in the release notes, then proceed with the remaining
steps under the adhoc path so the Operator is not blocked from receiving a
downloadable build while this one prerequisite is pending.

## 3. Non-goals

- Does not itself judge VQ-1's visual quality — that is the Operator's act,
  triggered by step 7, not this SOW's.
- Does not build or wire in the NeuTTS voice substrate — that is
  `zeo-app-vs0`'s scope, chartered separately.
- Does not resolve the partition-list grant itself — named as a blocker with
  a specific fallback, not worked around by any seat.
- Does not merge PR #45's successor branches into `main` or the playtest
  candidate stack beyond what's needed to produce this one release build.
