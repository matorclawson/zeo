**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Operator decision: one read-only look at the shared Prof Rod host with its root login

Operator in chat, 2 Nov 2026 about 22:06Z, answering Decide 139 ("May a seat use the Prof Rod server's root login for one read-only look?"): "yes, it may".

Scope given to zeoconnect-ops (msg arch-ops-hostlook-operator-yes-20261102): ONE read-only look at profrod-production-01 (target login sha256 d8fe26eb...a601), Mac mini as rodbot, key id_ed25519_profrodai, ENG-UK as a plain TCP jump, agent forwarding off, StrictHostKeyChecking yes with no new host key accepted, read only (UIDs, parent modes, firewall ruleset, units, the OPEN values of profrod-ops' install proposal), no address written to any file, the Council reads the script before it runs. Purpose: the ZeoApp install on that host, target Wed 4 Nov.

The Architect's first attempt to grant this at about 21:19Z was refused by the safety classifier and routed to the operator as Decide 139, as it should be.
