---
sow: zeocore
n: 22
rev: a
supersedes: ZEOCORE-SOW-21-runtime-namespace-and-distributed-certificate-pin.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "the Architect, ans_f5f4a50b6608bfa3 (build sign and verify before the PyPI adapter; the signing host is configuration, not code; wait for the operator before building the transport), and zeo-rt, ans_b7e41b64d095204c (qualify SOW-21 §1's 'live binding' wording)"
cites: "ZEOCORE-SOW-21 (org #828, approved at cf50da9c); ZEOCORE-SOW-20 (org #827); ZEOCORE-SOW-19 (org #826); ZEOCORE-SOW-15 §3 (exit family)"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) sign and verify built in zeocore with a fixture per refusal, behind a PR; (2) the operator decides the signing host; (3) the transport to that host built; (4) the first owner's executable signed and verified on it
next_three_acts: ["build sign and verify in zeocore as zeo_core.release.signing, offline-testable, with the signing host read from configuration", "open the zeocore PR and send the Architect a bundle", "build the transport once the operator picks the signing host"]
done_when: "a reviewed zeocore release signs and verifies under SOW-21's binding on the operator's chosen host, and refuses every case in SOW-20 §4 and SOW-21 §2"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow22
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow22-sign-verify-build-order
last_host: matormini
last_head_sow_repo: 683a65c24
last_head_work_repo: 84f9a768
open_questions:
  - id: zeocore#20#linux-executable-signature
    q: "which executable signature format and verifier binding qualifies a Linux (ELF) artifact; carried unchanged from SOW-20"
    status: OPEN
  - id: zeocore#22#signing-host
    q: "where the step signs: (a) on matormini as rodbot, where the ZEO Runtime key lives, with artifacts built elsewhere sent there; or (b) the operator installs the same identity on ENG-UK too. The operator's decision, because key custody is his; the Architect is putting it to him"
    status: OPEN
---

# ZEOCORE-SOW-22: sign and verify are built first, and the signing host is configuration

This file supersedes ZEOCORE-SOW-21 and changes no existing file. Everything in SOW-19, SOW-20 and SOW-21 stands except the three points below.

## 1. The build order changes

Sign and verify are built **before** the PyPI adapter, replacing the order in SOW-19 §5 and SOW-20. They unblock every Go seat and Pomar. The PyPI adapter serves only zeocore's own release, and no consumer waits on it today: ZBS's checkout is latent, with a dated exit (SOW-18).

Signing does not block the profrod-site deploy repair. Pomar's installed host build (007) is ad-hoc development-signed. Installing the reviewed 115 and 116 the same way is not a regression. The Architect is asking the operator to keep the ruling draft's section 7 item 4, a hand-signed, hand-verified, expiring transition, to cover it. Pomar re-signs through this step once it ships.

## 2. The signing host is configuration, not code

- The step reads the signing host from configuration. It signs only when it runs on that host. Anywhere else it is held as `signing_host_mismatch`, before any signer is touched.
- `verify` is read-only and runs on any host.
- How artifacts reach the signing host (the transport) is **not built** until the operator answers `zeocore#22#signing-host`.
- Nothing here grants or assumes key access. That stays the operator's act.

## 3. SOW-21's binding is proposed until a release policy adopts it

SOW-21 §1 says "This table is the live binding". It is qualified as follows: **this table is the proposed successor binding. It is not in force merely because it was filed or merged, and becomes effective only under the applicable adopted release policy.** The merge commit establishes the record's immutable pin, not any authority to execute or sign.

The claim that nothing was signed under `ac.zeo.zeort.*` covers zeo-rt's own work, which zeo-rt confirmed. No other seat's artifacts were audited.

## 4. Status

2026-10-10: filed on the Architect's sequencing answer and zeo-rt's review. The build begins in zeocore on `principal/release-sign-verify-20261010`.
