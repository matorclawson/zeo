---
ruling: 472
genre: ruling
title: "Every runnable the org builds is code-signed in its release step: the org's own identity for internal tools, the operator's Developer ID with notarisation for anything distributed, one sign-and-verify step in the shared release component, and key access touched only by the operator"
authority: operator
scope: org
status: ACTIVE
landing_commit: self
drafted_by: zeo-ledger
created: '2026-10-10'
updated: '2026-10-12'
amends: "nothing; it adds a signing step to the release principle of 2026-10-10 (a release is a versioned, built, fingerprinted artifact, never a checkout) and to the shared release component, ZEOCORE-SOW-14"
requested_by: "the operator, 2026-10-10 ~20:55Z, relayed by the Architect (msg-architect-sign-all-runnables-20261010): 'it makes sense that all our runnables are signed, like zeort, you architect, the recorder, etc, basically anything developed in goland, i'd say should be signed, and of course zeoapp'; his signing-identity decision of ~20:07Z; source: /Volumes/ZeoWork/zeo-evidence/architect/threads/2026-10-10-release-not-checkout-principle.md, its last two sections; revised on the operator's decisions of 2026-10-10 ~22:05Z, relayed by the Architect (msg-architect-signing-decisions-20261010): keep section 7 item 4, and matormini is the only signing host; revised again on zeocore's ask (msg-zeocore-20261010T232651Z-2ea307), at the Architect's direction (ans_25fea6d1d35c8d5d), to carry ZEOCORE-SOW-24 section 1, the admission rule for unattended signing, at rodriveracom/org-zeroemployeeorg records/zeocore-sow24-signing-admission-rule 8d409f4a, sha256 788d4836; revised again at the Architect's final ruling ans_491602033aab84b0 (item 2: admit ZeoApp beside ENG and Pomar) on zeo-rt's ask msg-zeo-rt-rt-app-signing-admission-r3-successor-20261012, against r3 as zeo-rt fetched it in ZEO-RT-SOW-325 at 727c6c5b (git blob 7d589499, sha256 6b32a36f); filled as r5 from zeoapp's declaration ans_0a49125942b7bead (ZEOAPP-SOW-207 at a1a5a7d6, sha256 82334076) and zeocore's agreement msg-zeocore-20261012T210409Z-249d16 and ans_6a757d82f4a81901 (ZEOCORE-SOW-32 rev d at ab6af5dd, sha256 49ff0800), the Architect having directed the asks in ans_5409d5ea7edc2dcb"
source_text: "projects/zero-employee/design/RULING-DRAFT-code-signing-r5.md, revision 5"
source_file_sha256: d9615a57ce6f531c376a30d41ee0299501f2164da7965e563f85008d96a764be
source_commit: 874122b58f61d264c97e4a7922e8eb54b51a282b
adopted_by: "the operator signed this exact text on 2026-10-12 between about 22:37 and 22:39 UTC: \"signed d9615a57ce6f531c376a30d41ee0299501f2164da7965e563f85008d96a764be\", relayed verbatim by the Architect (msg-architect-20261012T223729Z-7b2e72); receipt at projects/zero-employee/evidence/zeo-ledger/RULING-472/operator-signature-receipt.md"
in_force: "since the operator signed it, 2026-10-12 about 22:37 to 22:39 UTC"
numbered_by: "zeo-ledger, the integrator"
integrator_fields: [ruling, genre, scope, status, landing_commit, source_text, source_file_sha256, source_commit, adopted_by, in_force, numbered_by, integrator_fields]
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-12 · **Status:** `DRAFT` revision 5, not in force, ready for the operator's signature · **Supersedes:** r4 · **Source:** the Architect's framing of the operator's direction, 2026-10-10

**What r5 changes, and only this:** section 8A's entry is filled from zeoapp's declaration, as agreed with
zeocore: product `zeoapp`, node `eng-uk-0006.tail29b7b0.ts.net`, repository `rodriveracom/zeoapp`, and two
nested identifiers. Two wording points come from zeocore's design note, ZEOCORE-SOW-32 rev d:
- (i): the App's identifier is the outer bundle's, and nested code is signed under its own;
- (j): a bundle with no code is listed and signed, the main executable is listed under its bundle's identifier,
  and the count toward (f) is the bundle plus each nested item.

A new paragraph records what the entry is checked against today, and section 9 gains step 7. Nothing else
changes. Sections 1 to 8, Pomar's entry and conditions (a) to (h) are still r3's, byte for byte.

**What r4 changes, and only this:** a new section 8A admits ZeoApp, an app bundle, to unattended signing beside
Pomar's entry. It adds what a bundle needs beyond a single binary: inside-out signing with the ZEO Runtime identity,
no `--deep`, every nested executable listed in the manifest, and strict verification. Section 9 gains one step.
Sections 1 to 8, Pomar's entry and every condition (a) to (h) are unchanged, byte for byte. r4 has blanks that
zeocore and zeoapp fill in, marked `DECLARE`. It is not put to the operator until they are filled; the filled
text becomes r5, and r5 is what he signs.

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

## 8A. Admitting an app bundle: ZeoApp

Every condition of section 8, (a) to (h), applies to an app bundle unchanged. A bundle also meets each of these, and
each is checked before any signer is used.

- **(i) The App keeps its identity.** ZeoApp's bundle identifier stays `org.zeroemployee.zeo.operator`, the one already
  in use (section 3), and is not renamed. It is the outer bundle's signing and designated-requirement identifier, and
  the outer signature seals the bundle's resources. Nested code, the renderer included, is signed under its own
  identifier listed in (j).
- **(j) Every nested item is listed.** The manifest lists every Mach-O file and every nested bundle in the App,
  each with its path inside the bundle, its sha256 and its declared identifier. A nested bundle that holds no code is
  listed and signed the same way. The bundle's main executable, the file its `CFBundleExecutable` names, is listed
  with its path and sha256 under its bundle's identifier, not with an identifier of its own, and is signed with the
  bundle. A file in the bundle that is executable, or is Mach-O, and is not listed is refused, as in (c). Each listed
  nested item, and the bundle itself, counts toward (f)'s 16; the main executable does not count separately.
- **(k) Inside-out, never `--deep`.** The step signs the deepest nested code first and the outer bundle last, each
  with the ZEO Runtime identity, as one call per listed item. `codesign --deep` is never used to sign.
- **(l) Strict verification.** After signing, `codesign --verify --strict` passes on every nested item and on the
  bundle, and each designated requirement names its identifier and the ZEO Runtime certificate (section 4).
  An assessment with `spctl` is run where it applies to an internal, unnotarised bundle, and its result is recorded,
  not treated as a pass on its own.
- **(m) One implementation.** Bundle signing is zeocore's, in the shared step (section 4), from zeocore's design note
  reviewed by the council. zeoapp ships no signing script of its own, and its signing waits until the step supports
  bundles. zeoapp's merge path is unchanged.
- **(n) The same admission.** A bundle is admitted through the same reviewed manifest, read by matormini from
  GitHub at `repo@commit` (b). There is no new environment variable or trusted-root setting.

**The second allowlist entry**, beside Pomar's, which stays as it is:

| Field | Value | Declared by |
|---|---|---|
| product | `zeoapp`, audience internal | zeoapp |
| caller node | `eng-uk-0006.tail29b7b0.ts.net`, the build host that builds and sends the App, the same node as Pomar's entry | zeoapp, agreed with zeocore |
| repository | `rodriveracom/zeoapp`, default branch `main` | zeoapp |
| outer identifier | `org.zeroemployee.zeo.operator`, for the bundle and its main executable `Contents/MacOS/ZEOPlayground` | in use, (i) |
| nested identifiers | `ac.zeo.zeoapp.console-renderer` for `Contents/Frameworks/libZEOConsoleRenderer.dylib`, and `ac.zeo.zeoapp.swiftterm-resources` for `Contents/Resources/SwiftTerm_SwiftTerm.bundle`, a bundle with no code that keeps its `CFBundleIdentifier` `swiftterm.SwiftTerm.resources`; these two only | zeoapp, agreed with zeocore |

A blank is never filled by a default, a wildcard or a pattern. An entry with any blank admits nothing.

**What the entry is checked against today:** ZeoApp's complete inventory is 18 files, 29,405,740 bytes, and three
counted items (the bundle and its two nested items) against (f)'s 16. Both fit, and (f) is not changed. Sources:
ZEOAPP-SOW-207 at `a1a5a7d6` (sha256 `82334076…`) and ZEOCORE-SOW-32 rev d at `ab6af5dd` (sha256 `49ff0800…`).
ZeoApp's manifest is not yet on `rodriveracom/zeoapp`'s default branch. Until it is, (b) admits no ZeoApp request:
the entry admits nothing on its own.

## 9. Coming into force

1. **The operator signs this exact text.**
2. **zeocore adds the sign-and-verify step** to SOW-14's component design.
3. **Each seat names its binaries, their identifiers and their audience** in its release plan.
4. **Until the step ships,** a release signed by hand on matormini with the right identity, and verified the same way
   (its designated requirement names the identifier and the certificate, never a bare cdhash), may be installed as a
   named transition. The transition expires once the step ships, and the release is then re-signed through the step.
5. **The unattended signing service** (zeocore PR 104) runs against the key only after the operator signs this text.
6. **ZeoApp is signed unattended** only after section 8A's entry has no blank, the step supports bundles as section
   8A says, and the operator has signed the revision that carries the filled entry.
7. **This revision carries Pomar's entry and all of r3 unchanged,** so the operator's signature on this text covers
   both entries. If he signs r3 first, for Pomar alone, this text still needs its own signature for ZeoApp.
