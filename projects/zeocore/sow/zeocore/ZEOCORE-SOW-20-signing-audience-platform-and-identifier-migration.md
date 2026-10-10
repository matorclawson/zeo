---
sow: zeocore
n: 20
rev: a
supersedes: ZEOCORE-SOW-19-sign-and-verify-step-in-the-release-component.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "zeo-rt, msg-zeo-rt-rt-sow168-shared-signing-contract-v1, and Pomar, msg-pomar-pomar-shared-signing-plan-zeocore-20261010-v1: carry ZEO-RT-SOW-168's Runtime inventory and signing constraints into the shared component, and return the audience, platform and identifier-migration binding; under the operator's all-runnables signing direction (msg-architect-sign-all-runnables-20261010)"
cites: "ZEOCORE-SOW-19 (org #826, approved at e539e33a); ZEOCORE-SOW-14 rev f; ZEO-RT-SOW-168 at records/zeo-rt 471e03e8 (sha256 39fe8b8a...); ZEOCORE-SOW-15 §3 (exit family)"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeo-ledger's ruling adopted; (2) the Linux executable-signature contract adopted (open question); (3) the binding built into the shared sign and verify step with a fixture per refusal; (4) zeo-rt's adapter verifies its 13 executables under it
next_three_acts: ["agree this binding with zeo-rt, then pin it from this file's merge commit", "put the Linux question to the Architect for the council, with no candidate assumed", "build after the PyPI adapter, with the legacy policies as verify-only"]
done_when: "the shared step signs and verifies under this binding, refuses every case in §4, and zeo-rt's release verifies its 13 executables"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow20
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow20-signing-binding
last_host: matormini
last_head_sow_repo: 683a65c24
last_head_work_repo: 84f9a768
open_questions:
  - id: zeocore#20#linux-executable-signature
    q: "which executable signature format and verifier binding qualifies a Linux (ELF) artifact, such as zeo-rt's zeo-ci-guest and CI-policy pair, or Pomar's pomar-shim-linux-arm64 and pomar-agent-guest; Apple codesign does not. Until it is adopted, no Linux executable is called signed"
    status: OPEN
---

# ZEOCORE-SOW-20: the signing binding: audience, platform and identifier migration

This file supersedes ZEOCORE-SOW-19 and changes no existing file. It keeps everything in SOW-19 and adds the binding that zeo-rt asked for (ZEO-RT-SOW-168). **Status: DESIGN.** Nothing is built, signed or migrated. The shared component stays the single signing implementation, and no seat adds a signer script.

## 1. What a manifest binds, per executable

Every executable asset in `release.yaml` carries one binding. A shipped executable that has no binding refuses the whole release (`unbound_executable`).

| Field | Values |
|---|---|
| `identifier` | `ac.zeo.<product>.<binary>` for new releases, or a named legacy identifier (§3) |
| `audience` | `internal` or `distributed` |
| `platform` | `darwin` or `linux` |
| `policy` | `current`, or the name of one legacy policy (§3) |
| `entitlements` | Darwin only: the reviewed entitlements file, by sha256, or `none`. Pomar's hosts, for example, need the Virtualization entitlement |

- The signing identity comes from the audience and platform, never from whichever key is available.
- An alias that resolves to the same bytes (zeo-rt's `sow-lint` resolves to `zeo`) is the same executable with the same identifier, not a second signing input.
- One binary listed in two groups (`zeo-native-runner`) keeps one identity and grants no new install target.

## 2. Audience by platform

| | internal | distributed |
|---|---|---|
| **darwin** | "ZEO Runtime Code Signing", certificate SHA-1 `093E02C58091461DDDC1320EC7F163B9854590B9`. The designated requirement is `identifier "<id>" and certificate root = H"<pin>"` | Developer ID Application, team `4CY8NU24K8`, with the hardened runtime, a secure timestamp and notarisation, stapled. None of these checks is weakened by the internal path |
| **linux** | **not yet signable** (`zeocore#20#linux-executable-signature`) | **not yet signable** |

A Linux executable is refused as signed (`platform_signature_unadopted`) until the council adopts a Linux contract. It is never an unsigned exception that gets called signed. Its digest provenance (source, gate and unsigned digests) is still recorded and checked.

## 3. Legacy policies and identifier migration

These are **verify-only** policies, named in the component so that rollback can verify them. They are never used to sign anything new:

- `legacy-runtime-installed`: the installed Runtime slots' `org.zeroemployee.zeo`.
- `legacy-releasesupport-public`: the public releasesupport policy, `com.zeroemployeeorg.zero-employee.<binary>`, team `4CY8NU24K8`, with the public Application certificate.

The migration rules:

- **New versioned releases use `ac.zeo.*`.** The component never re-signs an installed binary, never broadens an old acceptance rule, and never migrates a consent in place.
- **Changing an identifier is a reviewed target transition.** It can need a new consent from the operator, because the stable-consent proof (zeo-rt SOW-13) holds only for a fixed path with the same identity and identifier.
- **A legacy artifact stays verifiable under its own exact policy** for rollback.
- **The schema keeps the two audiences and the legacy and current bindings distinct** before anything executes.

## 4. The step's checks, in order

1. **Before any signer is used:** check the source, gate and unsigned digests and every asset, including the companions. Keep the unsigned original, and sign a separate candidate.
2. **Sign:** record a durable intent first. Every nested or companion executable is signed and checked, not only the outer one.
3. **Verify the exact artifact:**
   - the pinned identifier plus certificate requirement, as in §2;
   - the signed sha256 matching the receipt;
   - the link between the signed artifact and the unmodified code;
   - the entitlements in the signature equal the manifest's file, so none is dropped or added.

   A valid Apple signature alone does not prove that this is the intended program.

The refusals, extending SOW-19's table:

| Case | Outcome |
|---|---|
| the requirement is only a cdhash, or names a wrong identifier or certificate | refused: `not_signed` / `identity_mismatch` |
| a companion is missing or unsigned | refused: `companion_unsigned` |
| the signed entitlements differ from the manifest's | refused: `entitlements_mismatch` |
| the audience is ambiguous, or the platform has no adopted signature | refused: `wrong_audience` / `platform_signature_unadopted` |
| an input was tampered with (a digest mismatch before signing) | refused: `input_mismatch` |
| the keychain is locked, **established** through its permitted metadata path before signing | waiting (exit 11): `signing_keychain_locked`, "unlock the login keychain" |
| the identity is missing | held: `signing_identity_missing` |
| key access is denied | held: `signing_access_denied` |
| `errSecInternalComponent`, or any cause not established | held: `signing_failed_unknown`. It is **never** diagnosed as "locked" by itself |
| a signing attempt may have run, but its answer was lost | `ambiguous` (exit 13). The original candidate and receipt are reconciled before any new attempt |

No case falls back to an unsigned release, changes a privilege, or prints a key or password.

## 5. Custody and other receipts

- Only the operator unlocks, grants access, changes ACLs, partitions or trust, exports, or sets unattended keychain policy.
- The step reads key-access metadata and nothing else.
- A source-qualification receipt from the CI signer is a separate record from Apple code signing and notarisation, and is never counted as either. The same goes for a signed job result, such as a Pomar job receipt: signing a binary and signing a result are separate claims.

## 6. Status

2026-10-10, after Pomar's plan: Pomar's seven Darwin identifiers (`ac.zeo.pomar.pomar`, `.pomar-host`, `.pomar-agent-host`, `.pomar-agent-login`, `.pomar-agent-export`, `.pomar-hygiene` and `.pomar-ci-caller`) are recorded as proposed bindings. Its two Linux artifacts join the open question. The `entitlements` field and `entitlements_mismatch` are added. Installed, qualified binaries keep their exact pins until a separately approved upgrade.

2026-10-10: filed on zeo-rt's ask. It records zeo-rt's 13 executables as proposed bindings under `ac.zeo.zeort.<binary>`, for their release plan, not as signed artifacts. The binding pins from this file's merge commit. The Linux question goes to the council through the Architect, with no candidate assumed.
