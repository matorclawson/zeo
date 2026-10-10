---
genre: ruling-draft
title: "Every runnable the org builds is code-signed in its release step: the org's own identity for internal tools, the operator's Developer ID with notarisation for anything distributed, one sign-and-verify step in the shared release component, and key access touched only by the operator"
authority: operator
status: SUPERSEDED-BY RULING-DRAFT-code-signing-r2.md
revision: 1
drafted_by: zeo-ledger
created: '2026-10-10'
updated: '2026-10-10'
amends: "nothing; it adds a signing step to the release principle of 2026-10-10 (a release is a versioned, built, fingerprinted artifact, never a checkout) and to the shared release component, ZEOCORE-SOW-14"
requested_by: "the operator, 2026-10-10 ~20:55Z, relayed by the Architect (msg-architect-sign-all-runnables-20261010): 'it makes sense that all our runnables are signed, like zeort, you architect, the recorder, etc, basically anything developed in goland, i'd say should be signed, and of course zeoapp'; his signing-identity decision of ~20:07Z; source: /Volumes/ZeoWork/zeo-evidence/architect/threads/2026-10-10-release-not-checkout-principle.md, its last two sections"
in_force: "when the operator signs this exact text: his written 'signed' with this file's sha256, recorded as a receipt"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SUPERSEDED-BY r2`, never in force · **Source:** the Architect's framing of the operator's direction, 2026-10-10

# Ruling draft: every runnable we build is signed

## 1. What is signed

- **Every executable the org builds is code-signed in its release step.** That covers every Go binary, the zeoapp app
  and every future CLI, including the Architect's own tools once they are binaries.
- **A release that is not signed and verified is not a release.** It is not installed, promoted or run as a service.
- **Development builds in a checkout are not covered.** They are never run in use: the release principle already says
  nothing in use runs from a checkout.

## 2. Which identity signs

| Audience | Identity | Notarised |
|---|---|---|
| internal: run by seats, the operator or launchd on org hosts | "ZEO Runtime Code Signing", certificate SHA-1 `093E02C58091461DDDC1320EC7F163B9854590B9` | no |
| distributed outside the org | "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" | yes, by Apple, before release |

- **Each product says which audience it has** in its release plan. zeoapp states its own.
- **The Developer ID stays reserved** for what is distributed. It never signs an internal tool.

## 3. Identifiers

- **Each product has its own stable identifiers,** `ac.zeo.<product>.<binary>`, named in its release plan.
- **Nobody reuses another product's identifier.** An identifier that is already in use stays with its owner; zeo-rt's
  `org.zeroemployee.zeo` is one.
- **An identifier does not change between releases.** That is what lets macOS keep its file-access consent across an
  upgrade.

## 4. One implementation

- **Signing and verification are one step of the shared release component** (ZEOCORE-SOW-14), never a per-seat script.
- **The step signs, then verifies.** Each binary's designated requirement must name its identifier and its certificate.
  A bare cdhash fails, because it changes with every build: zeomessenger measured that an ad-hoc signature with a fixed
  identifier does not survive a rebuild.
- **The step refuses to call a release signed otherwise,** and records each binary's identifier and designated
  requirement beside its `SHA256SUMS`.

## 5. A locked keychain

- **The step detects a locked keychain and says so plainly:** "unlock the login keychain". It never passes on a bare
  `errSecInternalComponent`, which is how the lock showed on 2026-10-10.
- **Unattended signing is not assumed.** A dedicated signing keychain, or a keychain that does not lock itself, is a
  separate decision for the operator.

## 6. Who touches the keys

- **Only the operator touches key access:** grants, access lists, partition lists and exports.
- **Seats verify signatures. They never change key access,** and never read, copy or export a key.

## 7. Coming into force

1. **The operator signs this exact text.**
2. **zeocore adds the sign-and-verify step** to SOW-14's component design.
3. **Each seat names its binaries, their identifiers and their audience** in its release plan.
4. **Until the step ships,** a release that is signed by hand with the right identity, and verified the same way, may be
   installed as a named transition that expires once the step ships.
