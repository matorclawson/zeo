sow: zeoconnect-ops-SOW-11

# Revise rasahq HubSpot connection @2 to @3: the operator's iMac line (FOR COUNCIL STATIC REVIEW; nothing run)

Created 2026-10-21. Architect msg-architect-20261021T115614Z-20e56a (newsletter next; ZEONEWSROOM-SOW-56). Release 0.1.47 (940e1dd8) is deployed; zeonewsroom reports the connection still at hubspot.newsroom@2 and its first @3 call refused. No key, secret, address or token appears here.

## Why an operator act
zeoconnect-revise runs on the Broker host as root (it changes the connection row and the kernel binding in one transaction, adds the operations to the Broker's allowlist file, and the Broker is restarted). The only way in is the operator's K1 key from his iMac; the consumer key reaches only the actuator verbs and the actuator has no revise verb.

## The step
host_revise_at3_v1.sh sha256 0d7781481d8fd0bb4256040207437a43ea71b988043686bef30a5f14b46e97ec, built from host_sitting_190_v4 (council-passed, ran 2026-10-20; unchanged). Differences:
1. The deployed manifest (revisions_manifest.json read from the venv's package directory) must hold EXACTLY the two ruled entries (@1 to @2 adding read_email_structure and update_draft; @2 to @3 adding upload_template_source and publish_template_source, both rasahq/hubspot); the ruling used is the SECOND entry's; two entries sharing a ruling, any other shape or count stops (status 4, 5, 6).
2. The dry run runs first; the open or ambiguous execution count N must be 0, else the script STOPS before any edit and prints the execution ids for the Architect's ruling. No id is pre-acknowledged (v4 had the two ruled ids of 10-20).
3. The Broker allowlist gains the two new operations (idempotent; restore from backup on any failure; one restart; healthz and journal checks), as in v4.
4. The CLI itself refuses unless exactly one ACTIVE connection matches the entry and is at @2; re-runs are safe (already revised exits 0).
Same K1 fingerprint, jump host and pinned host-key checks as v4. The iMac line (host_revise_at3_v1_line.txt) fetches the script from ~/zeo-sitting on the Mac mini (not /Volumes/ZeoWork: scp is denied there) with the sha256 pin; K1_KEY is supplied by the Architect's existing K1 finder.

## Evidence
Stub harness tests/harness_at3_v1.sh: 32 cases (all steps, dry-only, refusals, manifest shapes, DynamicUser, unreadable env, allowlist edit and restore, N = 0 proceeds with the second entry's ruling, N = 1 or 2 stop with ids printed). Mutations killed: the N rule, the second entry's operations, the shared-ruling check, the ruling choice.

## Not claimed
Nothing run. The 'content' scope question is separate and UNKNOWN to ops (see the Architect message). The connection's current open executions are unknown until the dry run.
