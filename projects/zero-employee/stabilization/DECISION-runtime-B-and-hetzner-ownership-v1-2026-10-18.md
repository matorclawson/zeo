**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Source:** the operator's message to the Architect at about 21:55 UTC, recorded as binding.

# DECISION: Runtime option B for the first deployment, and the org owns the Hetzner setup (v1)

## Runtime: B
**The operator's words:** "B for the first Runtime deployment: remote API, authoritative state and scheduler; persistent host-local workers execute authorized work on the Macs."

- **On the VPS:** the Runtime API, the authoritative store (the SOW ledger, session registry, seat observations and commitments) and the scheduler.
- **On each Mac:** a persistent host-local worker, independent of the operator's terminal and of any agent session. It starts automatically, its health is observed, and it recovers from an ordinary process failure. It pulls the authorized work for its host and executes it locally.
- **No act-back credential on the VPS.** B does not mean the operator runs local commands repeatedly.
- **Acceptance:**
  1. The remote services keep organizational state while a Mac is offline.
  2. An available Mac's persistent worker receives and executes authorized work with no operator prompt.
  3. The worker restarts by itself after an ordinary failure.

## Hetzner: the org owns the routine setup
The operator: "I am not taking over routine server, key or firewall setup."
1. **Investigate before asking for a recreate,** and establish causes. Findings: threads/hetzner-02-setup/FINDINGS-zeo-internal-production-02-v1-2026-10-18.md.
2. **One accountable deployment owner** for zeo-internal-production-02: zeomessenger. zeoconnect-ops advises on the Hetzner CLI, and zeo-rt-seats installs the Runtime services and host-local workers. The restrictive firewall is restored as part of setup.
3. **Escalate only a real human-only boundary,** with the failed operation, the access needed, the paths checked, why the org cannot do it, and the smallest owner-only action.
4. **Finish it as an operational outcome,** stage by stage.
5. **Keep the working procedure in the responsible software or automation.**
