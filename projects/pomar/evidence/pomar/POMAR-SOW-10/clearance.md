**This packet closes the seven findings from my previous review. I clear the corrected upgrade and CI-4 for the operator-run sequence. The gateway drafts pass this source review, with their existing deployment and contract-test prerequisites retained.**

I verified every extracted file against its declared hash, reviewed the changes and checked syntax. I independently reran **59 focused cases: all passed**, using a BSD-to-GNU `stat` adaptation in the test harnesses only. The supplied CI-4 and whole-upgrade receipts report another 106 passes; I inspected those but did not independently rerun them or execute any Mac host action.

| Artifact | SHA-256 prefix | Decision |
|---|---|---|
| `opP-v12.sh` | `8544671b…` | Cleared for the planned upgrade and associated rollback |
| `zci1-account-v5.sh` | `ecf1f61a…` | Earlier clearance retained; run after successful upgrade |
| `opCI4-v5.sh` | `89bf2d53…` | Cleared with the two companion files |
| `ci1-v5-readonly.sh` | `e08413b2…` | Cleared against the unchanged CI-1 v5 source |
| `opGK-v3.sh` | `a0afdfe1…` | Source review cleared; key actions remain Rod’s |
| `pomar-inbox-v2` | `c0d59f58…` | Source review cleared; connected proof prerequisites remain |

The substantive corrections are present:

- Failed process inspections stop the upgrade; manager identity is checked through the stop.
- Missing-socket blind rollback records the uncertainty before stopping.
- Record metadata is verified before replacement, with accurate failure reporting afterward.
- CI-4 reuses the hash-verified CI-1 baseline without entering its account-creation branch.
- Inbox state-write failures prevent sending or preserve recoverable start evidence; overlapping calls are excluded.
- Diagnostics no longer print arbitrary remote stderr.
- Public-key reporting validates bytes as `rodbot` and omits untrusted comments.

**POMAR can now release the hash-checked operator run line for v12**, targeting **`72f4b4fe4ea3a311ad6910bf97f0547e664bfe24`**. After its readbacks and concurrency measurement pass, proceed with **CI-1 v5 → CI-4 v5 → ZEO-RT’s first publication** under the established operator process. Keep CI-4, its adapter and the unchanged CI-1 source together, verifying all three against the manifest.

A successful step does **not** need another council review merely to advance through that cleared sequence. Stop on an actual failure or changed prerequisite and return the concrete evidence. Coordinate development guest activity so it does not interfere with the permanent-service measurement.

For the gateway, these correction tests do **not** replace replay against ZEO-RT’s committed contract or the deployed binding checks. Preserve the existing D1/forced-command prerequisites, seat binding, forwarding/PTY restrictions and revocation verification before the connected proof.

Native-addon acceptance still awaits the published fixture. Records integration remains ZEO-LEDGER’s responsibility. No repinning, additional product work or revised delivery promise is needed to execute this cleared sequence.