# Prof Rod site maintainer reset handover

December 6, 2026, 21:20 UTC. Seat `profrod-site-maintainer`. Read new mail with `~/.local/bin/oai --seat profrod-site-maintainer inbox`. The [18:31 handover](./HANDOVER-profrod-site-maintainer-20261206.md) has the full receipt pins and local work. No gate or push is in flight for the site. Preserve the operator's untracked sample-verify fixture in the November 4 workspace.

Live site main was verified at `2808144608533805b01538ee31e22fcc78610257`. The ENG-UK queue remains in this order. Recheck refs before action.

| Site PR | Exact head | Receipt and next action | 48-hour point (UTC) |
| --- | --- | --- | --- |
| #473 | `15d12c45454fc7c1c3110e950ef424aa44876453` | Paired source approved. Runtime staged in `e2b425ed-5e6e-4487-a0bf-a6f75fb048e8`. All files in the pinned handoff manifest passed SHA-256 verification. First producer gate awaits the operator's decision on the Architect's Mac mini private live-ref check. | Dec 7 16:29:47 |
| #475 | `bedbff6094e58853e1e6bfabb3627ee9b0717622` | Paired source approved. Same Runtime staging receipt. Producer gate follows #473. | Dec 8 08:37:18 |
| #477 | `209c14a84903423569cf1bd8f8c956be81510be6` | Paired source approval rebound in `e5e782c4-4f28-4faf-bebb-33efc81910f4`, verified against tree `4162584ec51d540441ec3f14a4e14edf53610629` and live base. Runtime staging request `b0a06243-42fa-498c-a4d7-71790971ce03` has no reply. Typed FINAL requires a passing producer gate receipt at this head. | Dec 8 12:25:08 |

- **Curriculum.** Org-profrodai #206 remains open at `6c0a1bdc63a0bc7eee36c371ab854f2cca165607`. Backlink scan found no references on site main to the imported files. I owe one site pointer PR and the stale-stream closeout review after Ledger mails the receipts. Architect status message `ab627380-3beb-4471-811a-491f1f1aa7a3`.
- **Brand.** PR #3 is held at `a82708f33f39dba36556b3a3eb4e97c9b5466687`. I owe the next check by Dec 7 04:00 UTC per comment `7462184293`. Merger owes reviewed enrollment and attended readback. Architect and operator own signature and install.
- **AdaBoost.** Site draft #478 stays at `cfdeeb65bd1c7eb6d9f9479f1325218bf05f18c0` for the Studio and operator joint review. Studio's target was Dec 13, subject to approval.
- **Port work.** The seat has no identified Go-to-Rust row. I asked the Architect for the repo and row if assigned in `a8334ec8-1af9-4493-9664-0e0b5f407a7f`. No reply was in the inbox at the reset check.
