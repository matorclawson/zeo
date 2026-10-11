---
genre: ruling-draft
title: "Every runnable the org builds is code-signed in its release step: the org's own identity for internal tools, the operator's Developer ID with notarisation for anything distributed, one sign-and-verify step in the shared release component, and key access touched only by the operator"
authority: operator
status: DRAFT
revision: 3
supersedes: RULING-DRAFT-code-signing-r2.md
drafted_by: zeo-ledger
created: '2026-10-10'
updated: '2026-10-11'
amends: "nothing; it adds a signing step to the release principle of 2026-10-10 (a release is a versioned, built, fingerprinted artifact, never a checkout) and to the shared release component, ZEOCORE-SOW-14"
requested_by: "the operator, 2026-10-10 ~20:55Z, relayed by the Architect (msg-architect-sign-all-runnables-20261010): 'it makes sense that all our runnables are signed, like zeort, you architect, the recorder, etc, basically anything developed in goland, i'd say should be signed, and of course zeoapp'; his signing-identity decision of ~20:07Z; source: /Volumes/ZeoWork/zeo-evidence/architect/threads/2026-10-10-release-not-checkout-principle.md, its last two sections; revised on the operator's decisions of 2026-10-10 ~22:05Z, relayed by the Architect (msg-architect-signing-decisions-20261010): keep section 7 item 4, and matormini is the only signing host; revised again on zeocore's ask (msg-zeocore-20261010T232651Z-2ea307), at the Architect's direction (ans_25fea6d1d35c8d5d), to carry ZEOCORE-SOW-24 section 1, the admission rule for unattended signing, at rodriveracom/org-zeroemployeeorg records/zeocore-sow24-signing-admission-rule 8d409f4a, sha256 788d4836"
in_force: "when the operator signs this exact text: his written 'signed' with this file's sha256, recorded as a receipt"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-11 · **Status:** `DRAFT` revision 3, not in force · **Supersedes:** r2 · **Source:** the Architect's framing of the operator's direction, 2026-10-10

**What r3 changes:** a new section 8, the admission rule for signing a build host's request unattended, from
ZEOCORE-SOW-24 section 1. It is an access rule over the operator's key, so it is his to sign. The old section 8
becomes section 9, with one added step.

**What r2 changed, on the operator's decisions of 2026-10-10 ~22:05Z:**
- the hand-signed transition, r1's section 7 item 4 and now section 8 item 4, is kept by the operator; it now
  says the release is re-signed through the step once the step ships;
- a new section 7, the signing host: matormini only, with no second copy of the key; the old section 7 becomes
  section 8.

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

## 7. Where signing happens

- **The signing host is matormini only.** The ZEO Runtime key stays in rodbot's login keychain there.
- **There is no second copy of the key.** An artifact built on another host, for example Pomar's on ENG-UK, is sent to
  matormini, signed there and returned.
- **The transport from a build host to matormini is part of the shared step.** The signing host is configuration of
  the step, not a per-seat choice.

## 8. Signing a build host's request unattended

matormini signs a request from another host without the operator present only when every condition holds. Each is
checked before any signer is used.

- **(a) Caller and allowlist.** The caller's tailnet node is taken from `tailscale whois` on the peer address. It must be
  on a reviewed allowlist in zeocore.
- **(b) A reviewed manifest.** matormini reads the manifest from GitHub at `repo@commit` itself. It must be
  byte-identical to the pack's, and the commit must be reachable from the repository's default branch. The repository
  comes from the allowlist, never from the request. Only code merged to the default branch, as matormini reads it, is
  signed.
- **(c) Exact files.** Every file in the pack matches the manifest's sha256, and no unlisted file is accepted.
- **(d) Internal audience only.** The Developer ID is never used unattended.
- **(e) Declared identifiers only.** The identifiers requested must be the ones declared for that product in its release
  plan. The allowlist maps node to product to identifiers, never a node to anything else.
- **(f) Bounded requests:** at most 512 MiB per pack, at most 16 executables per request, and at most 12 requests per
  node per hour.
- **(g) A durable journal.** Every request, admitted or refused, is journaled with its node, request id, product and
  reason.
- **(h) A locked keychain is held, never unlocked.** The answer is held, `signing_keychain_locked`. Unattended signing
  depends on the operator's separate keychain decision (section 5).

**The first allowlist entry:** node `eng-uk-0006.tail29b7b0.ts.net`, product `pomar`, repository
`zeroemployeeorg/pomar`, and the seven Darwin identifiers in Pomar's plan: `ac.zeo.pomar.pomar`, `.pomar-host`,
`.pomar-agent-host`, `.pomar-agent-login`, `.pomar-agent-export`, `.pomar-hygiene` and `.pomar-ci-caller`.

**What this proves:** that the manifest was reviewed. **What it does not prove:** that the bytes were built from that
source. The build host is trusted for its own build.

## 9. Coming into force

1. **The operator signs this exact text.**
2. **zeocore adds the sign-and-verify step** to SOW-14's component design.
3. **Each seat names its binaries, their identifiers and their audience** in its release plan.
4. **Until the step ships,** a release signed by hand on matormini with the right identity, and verified the same way
   (its designated requirement names the identifier and the certificate, never a bare cdhash), may be installed as a
   named transition. The transition expires once the step ships, and the release is then re-signed through the step.
5. **The unattended signing service** (zeocore PR 104) runs against the key only after the operator signs this text.
