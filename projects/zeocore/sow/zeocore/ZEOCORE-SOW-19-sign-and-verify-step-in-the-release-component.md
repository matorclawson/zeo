---
sow: zeocore
n: 19
rev: a
supersedes: ZEOCORE-SOW-14-unified-release-and-deploy-component.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "the Architect, msg-architect-sign-all-runnables-20261010, relaying the operator's direction of 2026-10-10 (verbatim: \"it makes sense that all our runnables are signed, like zeort, you architect, the recorder, etc, basically anything developed in goland, i'd say should be signed, and of course zeoapp\"): add the sign-and-verify step to ZEOCORE-SOW-14's component design"
cites: "ZEOCORE-SOW-14 rev f (on org main, #813); ZEOCORE-SOW-15 §3 (the proposed-v0 command pin) and SOW-18; the Architect's thread 2026-10-10-release-not-checkout-principle.md, sections 'signing identity for internal binaries', 'Signing proof' and 'every runnable we build is signed'; ZEO-RT-SOW-14's certificate pin"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeo-ledger's ruling adopted by the operator; (2) the sign and verify step built in the shared component; (3) each owner names its binaries and identifiers; (4) each product's release passes verify
next_three_acts: ["align §2 with zeo-ledger's ruling text when it is drafted", "build sign and verify after the PyPI adapter, with fixtures for each refusal in §3", "collect each owner's binaries and ac.zeo identifiers into one table"]
done_when: "the shared component signs and verifies a real internal binary and refuses each case in §3, and the operator has adopted the ruling"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow19
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow19-sign-and-verify
last_host: matormini
last_head_sow_repo: 683a65c24
last_head_work_repo: 84f9a768
---

# ZEOCORE-SOW-19: one sign-and-verify step in the shared release component

This file supersedes ZEOCORE-SOW-14 (rev f, on org `main`) for stage 3 only, and changes no existing file. Everything else in SOW-14 stands as written. **Status: DESIGN.** Nothing here is built or adopted. zeo-ledger drafts the operator's rule as a ruling, and this design follows that ruling where they differ.

## 1. What changes in SOW-14

- **Stage 3, "Sign and package", becomes one implementation in the shared component**, used by every product. A seat never writes its own signing script.
- **It applies to every executable the org builds:** Go binaries, the zeoapp app, and future CLIs. A Python wheel on PyPI is not a code-signed executable. Its signature is PyPI's trusted-publishing attestation, which the PyPI adapter records.
- **Stage 3 is two acts with separate receipts: `sign`, then `verify`.** A release counts as signed only if `verify` passes. Promotion (stage 4) checks the verify receipt, not the sign receipt.

## 2. The step

Inputs come from the reviewed manifest (`release.yaml`), never from flags:

| Field | Meaning |
|---|---|
| `artifact` | the unsigned build output, by path and sha256 (from stage 2's receipt) |
| `identifier` | `ac.zeo.<product>.<binary>`. It is unique per binary and never reused across products; zeo-rt's existing `org.zeroemployee.zeo` stays its own |
| `audience` | `internal` or `distributed` |

The audience picks the identity:

- **internal** (run by seats, the operator or launchd on org hosts): "ZEO Runtime Code Signing", pinned by certificate SHA-1 `093E02C5…` (ZEO-RT-SOW-14's pin).
- **distributed** (anything outside the org): "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)", followed by Apple notarisation and stapling. Notarisation is part of the same step, with its own intent and receipt, and it never retries blindly. A submission whose answer was lost is reconciled by its submission id.

**`sign`:**
1. Write the durable intent: artifact sha256, identifier and identity pin.
2. Run `codesign` with that identity and identifier, with the hardened runtime on for distributed builds.
3. Record a receipt with the unsigned sha256, the signed sha256, the identity's certificate SHA-1, and the designated requirement as printed.

**`verify`** is read-only, and any seat may run it:
- The signature verifies strictly (`codesign --verify --strict`).
- The designated requirement must name **both** the identifier and the certificate:
  - for internal, `identifier "ac.zeo.<product>.<binary>" and certificate root = H"<pinned SHA-1>"`;
  - for distributed, the Developer ID anchor with team `4CY8NU24K8`, plus a valid stapled notarisation ticket and a Gatekeeper assessment that accepts it.
- The signed sha256 must equal the sign receipt's.

## 3. Refusals, each with a fixture

| Case | Outcome |
|---|---|
| the designated requirement is a bare cdhash, or has no identifier or no certificate | refused: `not_signed`. The binary is not called signed |
| the identifier or certificate differs from the manifest or the pin | refused: `identity_mismatch` |
| an internal binary signed with the Developer ID, or a distributed one with the internal identity | refused: `wrong_audience` |
| the login keychain is locked | **waiting: `signing_keychain_locked`**, with the plain message "unlock the login keychain". It is checked before `codesign` runs, so it is never reported as `errSecInternalComponent` |
| the identity is missing, or the build has no key access | held: `signing_identity_unavailable`. Key access is the operator's act; the step names it and never changes it |
| a notarisation answer was lost | `ambiguous`. Reconciled by its submission id, never resubmitted |

The exit codes are the zeocore family (SOW-15 §3): 0 done, 2 invalid, 11 waiting (the locked keychain, retried as the same request after the operator unlocks it), 13 ambiguous, 20 held or refused.

## 4. Custody (the operator's rule 6)

- Only the operator touches key access: grants, ACLs, partition lists and exports.
- The step reads that access and never changes it, and seats only verify.
- Unattended signing, through a dedicated signing keychain or a no-auto-lock setting, is a separate operator decision. Nothing here assumes it.

## 5. Status

2026-10-10: filed on the operator's direction, relayed by the Architect. What's left is with the owners:
- zeo-rt, zeomessenger, Pomar, POMAR-CC and zeo-ledger (for `zeo` and zeorecorder) each add their binaries and `ac.zeo.*` identifiers to their own release plans;
- zeoapp states its audience.

The order of the build is unchanged: the PyPI adapter first (SOW-15), then sign and verify.
