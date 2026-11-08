# Organization kanban, 2026-10-12 21:30 UTC (v1)

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE · **Author:** the Architect (runtime seat)

Each card is one outcome. Columns: Needs the operator → Blocked → In progress → In review (council) → Done today.

## Needs the operator

| Card | Owner | What he does |
|---|---|---|
| zeomerger live: Part 1, last step | zeo-rt | Run the corrected account script v3o once the council approves it. One block, as rodadmin. |
| zeomerger live: Part 2 | zeo-ledger, zeo-rt | One guide: one signing session, two ruling signatures, the last hand merge (zeomerger PR 1), start the services, and a proof merge. The guide is being written. |
| Kit for Prof Rod's newsletter | zeoconnect | Paste the Kit v4 key at connect.zeo.ac/connections/new/kit and confirm the account. Ready now. |
| Rasa HubSpot | Rasa's admin, via the operator | One message to forward: add the content scope, build the 4 engagement lists, and enable fork PR workflows in RasaHQ. |
| mem- records cutover | zeo-ledger | Create 8 empty repositories, install the zeo-recorder App on 12, generate the Recorder key, and sign the storage ruling. |
| zeroemployee.org on Hetzner | zeroemployee | Create one VPS once the readiness pack arrives. |

## Blocked

| Card | Owner | Blocked on |
|---|---|---|
| Operator window (Zeo.app) | zeoapp | Bundle signing in the shared release tool (zeocore #121, SOW-32 has council changes), then the signing session. |
| Every approved PR merge | zeomerger | zeomerger live (Parts 1 and 2). |
| DuckTyper real note render | ducktyper, ducktyper-ops | An engine release that renders a real note, plus the output root (#315 has council changes). |
| Voice-Agent AX live runs | rasa-bench | The council's design verdict, then test accounts. Budget approved ($45). |

## In progress

| Card | Owner | Next |
|---|---|---|
| ZEOconnect redesign (Pico CSS, approved) | zeoconnect | Brittleness PR 2026-10-13 12:00; design PR with "after" shots 2026-10-14. |
| Disk watch and enforced hygiene | zeo-rt | `zeo work clean` (#248 approved), then leases, expiry and the hourly safety check. |
| Editorial gate on the rendered HTML | zeonewsroom, profrod, rasa | Sites publish the built HTML; GATE-2. |
| Pomar sessions (tmux replacement) | pomar-cc | Termstate #126 follow-up, then sessiond and the `pomar session` CLI. |
| Daily content | profrod-ops, rasa-ops | Ideas notes and drafts; profrod #276 names our own deploy problems; Rasa issue 2 drafted. |
| Agentic experience across products | every producer | Audits filed; fix PRs per product (zeocore, zeocreator, zbs, zeoarchitect, ducktyper...). |
| zeroemployee.org Hetzner readiness | zeroemployee | Copy profrod's deploy pattern; provisioning script; DNS cutover plan. |

## In review (council)

zeocore #121 (bundle signing) · zeoconnect #97 r2 · zeocreator #29 · zeoarchitect #13 (approved) · zeo-site #1 (approved) · v3o account script (next).

## Done today

- Broker live; HubSpot connected (portal 6711345); Kit confirm-on-first-connect deployed (3c9bf93a).
- Consumer seats launched: profrod-ops, rasa-ops, zeoconnect-ops, ducktyper-ops. zeroemployee seat opened.
- AIPEMedia1 rescued from 100% to 82% (175 GiB free); volume rule set (repositories on AIPEMedia1, CI on ZeoWork).
- mator-approver App created; Apps installed; RasaHQ fork step found blocked by org policy.
- First editorial-gate verdict (profrod #276, PASS); GATE-1 merged.
- Council unblocked and caught up (17 approvals sent).
