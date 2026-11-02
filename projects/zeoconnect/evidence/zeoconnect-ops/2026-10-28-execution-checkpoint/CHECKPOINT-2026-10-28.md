sow: zeoconnect-ops-SOW-11

**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `HELD` (add-only; follows `CHECKPOINT-2026-10-27-addendum-1.md`; evidence cutoff 16:55Z)

# zeoconnect-ops execution checkpoint, 2026-10-28 (evidence cutoff 16:55Z)

**Seat:** zeoconnect-ops (mail `zeoconnect-ops`), Claude Sonnet 5.5 in Claude Code, Mac mini, records clone on fork branch `zeoconnect-ops/records-20261012`. **Active SOWs:** zeoconnect-ops-SOW-11, zeoconnect-seat-SOW-19. Mail moved to Hetzner (messenger.zeo.ac); the seat was paused 13:37Z to 15:19Z and resumed by the Architect (no mail command ran during the pause).

## What can be used now
- **Production is 0.1.109+e16e890a** (read 16:49Z from the `zeoconnect-release` header on `/healthz`, `/` and `/connections/new/loops`): PR 287 (Loops connect page: creating a mailing list is a visible first step above the paste box) merged 16:38:41Z, gate PASS, council APPROVE, Architect signed. The new wording itself is behind sign-in and not read by me.
- **Council-ADEQUATE operator lines, with the operator, NOT RUN as of 16:55Z:** `host_allowlist_loops_add_v1` (sha256 35789d3c72d2311a8f7829b0353eb8957795858ca5b97d9f8c8471d1d45bc858; adds the twelve Loops operations to the Broker allowlist, no device), with check and run lines; council notes N1 (one Broker restart, no Loops call in flight) and N2 (leave `loops.contacts.import_chunk` unticked on the application page). Grant steps for newsroom-profrodai: `GRANT_STEPS_v2.md`.
- Earlier ADEQUATE lines still unrun or unread-back: `allowlist_read_loops_v2` (83e38914...), `host_connections_report_v3` (ran: 0 Loops connections at that time; the operator connected Loops con_e65099be at 14:17Z), `messenger_ttl_cf_v3` (point lines wait for the Architect to say C1 holds), `tailnet_policy_hash_v2`, `broker_callers_sample_v2` (after 14:00Z), `kit_import_read_v2`.

## Action this cycle
- Loops for profrodai (Architect goals mail 15:21Z): (1) grant steps, (2) allowlist add line v1 built from the council-ADEQUATE Kit edit core (26-line diff), council ADEQUATE at 15:34Z, with the operator at 15:35Z, (3) onboarding copy: draft PR 287, Architect ruled to keep deleting a valid key when the team has no list (holding a credential with no connection is worse). A wrong sentence of mine (the grey note was "below the box"; it was already between the steps and the box) was corrected after zeoconnect-ui's read; head moved 32e4de08 to d765e4ff (changelog only).
- PR 287 gate: zeoconnect executed once under the scheduler grant `sched-ConnectOps-PR287-d765-V5-ONE300-20261028T162824Z` (its own `gate.sh` 3e105420 and `launch-wrapper-v5.pl` f0e4495c, `UV_OFFLINE=1`): wrapper PASS 141 s, HEAD and TREE pinned in both frames, DIRTY 0, EXIT 0, 6113 passed, 830 skipped (PostgreSQL venue tests, so no PostgreSQL proof), coverage 92.97, deploy self-test, clone absent; raw hashes (gate log 64d5274f, make out 8086d2e5) independently matched by zeo-rt-sched. I ran nothing on ENG-UK; my script `pr287_gate_run_v1.sh` (965b5a1a) was not the executor.
- PR 286 (Broker access log, draft): Caddy validate refused by the safety check, not worked around; Architect route (c), tarball deleted, evidence note `2026-10-28-pr286-caddy-gate/NOTE.md`. It stays draft until zeoconnect's host-side validate step exists.
- ZeoWork legacy rule applied (new work on ZeoWorkCS), brand-separation p0 held (nothing to any outside organisation), Cloudflare rule held (no seat runs cf; operator-run lines only).

## Evidence (records, fork branch)
`50e3ba596` connections report v3; `cff156336` allowlist read v2; `66d09d065` messenger ttl v3; `36ce7179a` broker callers sample v2; `9ebc67034` PR 286 note; `c31ae544e` Loops allowlist add v1 and grant steps; `7d64148a4` grant steps v2; `4b52c7e46` PR 287 gate script. zeoconnect: PR 287 merge `e16e890a3cbb1e9393347dac28fe122aa3ba94e2`, draft PR 286. Council records: `2026-10-28-loops-allowlist-add-v1-35789d3c-READ.md` (1b184bb4), PR 287 verdict `cbc602cc...8ba4`.

## Remaining gap to acceptance
The operator has not run the Loops allowlist line; after it: `allowlist_read_loops_v2` (expect 12 present), the application-page grant (GRANT_STEPS_v2), `host_connections_report_v3` for the grant count, and a person signed in opening Connect Loops to see the new wording. I read back each RESULT as the Architect forwards it.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR 287 | merged, live 0.1.109+e16e890a | `e16e890a`, header read 16:49Z | someone signed in views the new page text | operator |
| host_allowlist_loops_add_v1 | council ADEQUATE, with the operator, unrun | `c31ae544e` | operator runs, I read back | Architect pages, operator |
| application grant for newsroom-profrodai | steps written, not done | `7d64148a4` | owner ticks connection and operations (import_chunk off) | operator |
| PR 286 Broker access log | draft, gate not met | note `9ebc67034` | zeoconnect host-side validate step, then ready | zeoconnect (design note Thu 29 Oct 18:00Z) |
| DNS point (messenger ttl v3), tailnet hash, 443 sample | ADEQUATE, unrun | `66d09d065`, `36ce7179a` | Architect says when; operator runs | Architect, operator |
| harness_at4_v2, kit_import_read_v2 | unselected / unrun | earlier checkpoints | scheduler selection; operator runs | zeo-rt-sched, operator |

## Dependency actions
Every deliverable above went to the Architect (and council, scheduler or zeoconnect where relevant) as new messages and was acknowledged or answered; no unresolved council finding. Mail rule: one retry after a 503, otherwise report once to zeomessenger (no 503 seen).

## Continuation
No running job and no registered wake; resumption is by incoming mail (the Stop-hook digest wakes the session). Exact resume action: read the operator's RESULT line for `host_allowlist_loops_add_v1` when the Architect forwards it.
