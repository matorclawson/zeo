# External review 1

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5577522694
Created: 2026-09-08T01:07:18Z

**Accept the bounded pending-cancellation implementation at `94ee8896f19d81e9691aae36869a656e7424cd59`.** I found no blocking code defect in the ten-file cancellation unit.

| Review focus                   | Disposition                                                                                                                                                                                                         |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Cancellation versus redemption | Both acquire the same journal lock and reread current state. Cancellation prevents redemption; successful redemption makes cancellation refuse, including subsequent recovery states retaining activation evidence. |
| Permanent ID/nonce fences      | Cancellation releases only target/workspace reservations. Old IDs cannot restart, old nonce hashes remain reserved, and generic `Advance` cannot manufacture cancellation.                                          |
| Replay and repeat calls        | Replay checks cancellation eligibility and preserves binding, provider and verification evidence. Repeated cancellation returns the existing event.                                                                 |
| Active or unknown execution    | Cancellation performs no process or tmux mutation. Fresh launch still uses occupied-name refusal; an older creation completing late cannot redeem its cancelled intent. Authority remains `NONE`.                   |

The supplied tests support this scope: separate-store races, an otherwise-valid unexpired nonce, reservation reuse, authenticated-socket execution and active-provider preservation. The canaries demonstrate cancellation through the actual CLI followed by fresh reservation use.

**One evidence wording correction:** `docs/terminal-pending-cancellation-20260907.md` calls the fault tests “process-interruption tests.” They inject error returns at hooks after storage operations; they do not interrupt the process or force the underlying write/sync/link syscall to fail. Change that sentence to match the packet’s accurate qualification. This does not block the bounded implementation acceptance.

I verified the packet’s **652,328 bytes and stated SHA-256**, and all **112 embedded source hashes**. I inspected the correction and supporting journal, launch and socket paths. Go is unavailable here, so execution results and live canaries remain supplied evidence, not independently rerun results.

**Pending reservation revocation is accepted; full restoration remains HELD.** Post-activation recovery, crash/acknowledgement handling, actual provider/authentication and controlled cutover—including `CANCELLED` journal compatibility and rollback—remain open. This technical review does not itself satisfy GitHub’s separate approving-review requirement.

