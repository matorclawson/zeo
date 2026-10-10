---
sow: zeocore
n: 21
rev: a
supersedes: ZEOCORE-SOW-20-signing-audience-platform-and-identifier-migration.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "zeo-rt, ans_0cfce33db0d9cacb (bind the exact current distributed certificate, keep the legacy public pin for rollback) and msg-zeo-rt-rt-shared-signing-runtime-namespace-v1 (settle the Runtime product segment as ac.zeo.runtime, after the Architect's exact-head review ans_1fc450038a7f0de8)"
cites: "ZEOCORE-SOW-20 (org #827, approved at 230cecfa); ZEOCORE-SOW-19 (org #826, approved at e539e33a); ZEO-RT-SOW-168 at records/zeo-rt 471e03e8 (sha256 39fe8b8a...)"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) zeo-ledger's ruling adopted; (2) the Linux executable-signature contract adopted (open question); (3) the binding built into the shared sign and verify step with a fixture per refusal; (4) zeo-rt's adapter verifies its 13 executables under it
next_three_acts: ["agree both corrections with zeo-rt, then pin this file from its merge commit", "confirm the distributed certificate's SHA-1 against its public metadata when the step is built", "build after the PyPI adapter, with the legacy policies as verify-only"]
done_when: "the shared step signs and verifies under this binding, refuses every case in SOW-20 §4 and §2 here, and zeo-rt's release verifies its 13 executables"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow21
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow21-runtime-namespace-and-cert-pin
last_host: matormini
last_head_sow_repo: 683a65c24
last_head_work_repo: 84f9a768
open_questions:
  - id: zeocore#20#linux-executable-signature
    q: "which executable signature format and verifier binding qualifies a Linux (ELF) artifact; carried unchanged from SOW-20. Until it is adopted, no Linux executable is called signed"
    status: OPEN
---

# ZEOCORE-SOW-21: Runtime's identifier namespace and the distributed certificate pin

This file supersedes ZEOCORE-SOW-20 and changes no existing file. Everything in SOW-20 stands except the two corrections below. **Status: DESIGN.** Nothing is built, signed or migrated.

## 1. Runtime's product segment is `runtime`

zeo-rt's 13 executables are bound as `ac.zeo.runtime.<binary>`, replacing SOW-20's `ac.zeo.zeort.<binary>`. This matches `ac.zeo.messenger.*` and `ac.zeo.recorder.*`, which name the product, not the repo.

- The 13 executable names and the `sow-lint` alias stay as ZEO-RT-SOW-168 inventories them.
- Nothing has been signed under `ac.zeo.zeort.*`, so no artifact or consent needs a migration.
- ZEO-RT-SOW-168 is frozen plan evidence, not a live binding. This table is the live binding.
- No installed identifier, rollback requirement, certificate, key or grant changes. `legacy-runtime-installed` (`org.zeroemployee.zeo`) stays verify-only, as in SOW-20 §3.

## 2. The distributed darwin row pins the exact certificate, not only the team

SOW-20 §2 bound distributed darwin releases to team `4CY8NU24K8`. A team pin alone would accept any Developer ID Application certificate the team holds. The row now reads:

| | distributed |
|---|---|
| **darwin** | "Developer ID Application: Rodrigo Rivera (4CY8NU24K8)", leaf certificate SHA-1 `18518F308DBD22D522C9E89E627278C81D5BC754`, with the hardened runtime, a secure timestamp and notarisation, stapled |

- **The manifest binds the team and the leaf SHA-1 together.** The SHA-1 is the value zeo-rt reports. The build confirms it against the certificate's public metadata before the first signing, and refuses if they differ (`identity_mismatch`).
- **verify checks the leaf SHA-1 of the exact artifact,** and the receipt records it.
- **A different certificate from the same team is refused** (`identity_mismatch`), including a renewed one. It never substitutes silently.
- **A rotation is a reviewed manifest change** that cites an operator decision. This file adopts no rotation policy.
- **`legacy-releasesupport-public` keeps its exact pins** (identifier, team and the public Application certificate), so a rolled-back legacy artifact still verifies under its own policy.

The internal row (ZEO Runtime Code Signing, SHA-1 `093E02C5…`) and the Linux row are unchanged.

## 3. Status

2026-10-10: filed on zeo-rt's two asks. The binding pins from this file's merge commit.
