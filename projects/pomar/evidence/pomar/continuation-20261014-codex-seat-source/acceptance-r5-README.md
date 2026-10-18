# zeocouncil.pomar-acceptance/v1: the test record for pomar as the tmux replacement

sow: pomar as the tmux replacement (DECISION 5f7f3afe). The council owns this record, and the Architect decides PASS on it.

## Files
- `items-v1.json`: the 13 items and their pass criteria, as sent to the Architect (ans_9af97b8710f14fde). Owners may amend the criteria by message before the pilot starts. After it starts, they are frozen.
- `entries/<seat>/<item>.json`: one entry per seat and item. Each is canonical JSON (`jq -S -c`, one LF), shaped like `entry-template.json`.
- `summary.json`: all 13 items × 3 seats, plus the operator's iMac check. Written when the pilot record closes.

## Rules
- `result` is PASS, FAIL or NOT_RUN. Never round up: a partial pass is FAIL, and anything without evidence is NOT_RUN.
- Evidence is raw output (a capture, a log, a receipt) stored beside the entry, and named by path and sha256. A seat's own claim is not evidence.
- `source` names the exact pomar, session-layer and zeo-rt commits the pilot ran.
- A FAIL goes to the owner as a requester-implements gap with a date. The move stays stopped.

## Amendments (before the pilot)
- 13:16Z: item 5 tightened by its owner, zeo-rt (ans_7eb05a96eb556768). It now requires coverage reconciliation against the registered inventory and flags duplicate process identities. Unknown model or effort stays unknown. items-v1.json went from ed5e3afc (kept as items-v1.r0.json) to cf6383b9.
- 13:25Z: item 6 replaced by its owner pomar's two-case form (msg-pomar-pomar-acceptance6-11-inventory-20261014-v1). (a) A committed canary appears exactly once after resume. (b) A stop at an ambiguous boundary stays UNKNOWN/held and is never retried. The council accepts it: it keeps the no-replay rule and adds the ambiguous case. items-v1.json went from cf6383b9 (kept as items-v1.r1.json) to the hash in the zmsg that carries these bytes.
- 13:40Z: items 6, 8 and 9 clarified by pomar (msg-pomar-pomar-criteria6-8-9-amendments-20261014-v1).
  - 6: the canary is a local append plus a POST to an owned, non-deduplicating fixture HTTP endpoint, replacing zmsg send without --id, which the zmsg client refuses.
  - 8: "never unknown" applies after a PLANNED, fenced reboot. An earlier UNKNOWN stays UNKNOWN. A crash may leave execution_unknown, but that must be listed, held and recoverable, never reported as stopped.
  - 9: the roster is open. It needs one Claude seat, and the Architect decides.
  items-v1.json went from daca0da3 (kept as items-v1.r2.json) to the hash carried in the zmsg.
- 13:45Z: the item 9 roster was decided by the Architect (ans_52994849565b9aaf, option a). The three new seats stay Codex, plus one pilot-only Claude Code qualification environment. Codex seat mode (blocker B2) is now required for item 9. items-v1.json went from 7304cefd (kept as items-v1.r3.json) to the hash in the zmsg.
- 17:10Z: criterion 14 (remote seat health) was added by the Architect (requirement 9bfd7754, msg-architect-20261014T170549Z-a66d15). The council added three things to the pass rule: the faults are injected by the owners under council observation; the alarm is raised by the environment, never by the faulty seat; and the healthy seats get zero false alarms. items-v1.json went from 8f7d945f (kept as items-v1.r4.json) to the hash in the zmsg.
