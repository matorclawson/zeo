sow: zeoconnect SOW 02 (reply under the requester's SOW)
# Interim zeocouncil design delta review: zeoconnect Broker rebind rev b (/Volumes/ZeoWork/zeoconnect/design/rebind-20261013/DESIGN-NOTE-rev-b.md, sha256 957c2eb843522bc21cc40c6ab0dc407c482671088b052f38df61842aeb26c8be)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (design) with conditions. No HIGH or MEDIUM remains. Every residual is LOW and becomes a condition of the code PR review. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review, grounded at zeoconnect beef70f4. Both note hashes were re-read (the first note is unchanged at 726dbb5b).

**M1 to M5 are answered in substance, and L1 to L3 are FIXED.** Each M has a residual for the code PR:
- **M1:**
  - **Fixed:** uuid5 over exactly source_org, source_connection and target_org; the candidate written before the reseal and promoted in the insert transaction; adopt or abandon on re-run; crash tests at the wrap, the put and the insert.
  - **Name** a constant uuid5 namespace.
  - **put() mints a random secret_ref** (envelope.py:363), so reseal must take a pre-minted ref, and the candidate's claim_id (the credential_cleanup CHECK) should be move_id.
  - **The existing cleanup path is Revolut's claim_for_deletion,** under a lock HubSpot and Kit don't have, so define the move's own abandon.
  - **A crash between wrap and put** leaves a custody_dek_refs DEK nobody can name. Either state it's harmless garbage with no ciphertext, or add a custody-owner sweep by (org, connection_id).
- **M2:**
  - The intake's exact key (processor.py:376-377) is used, and re-taking the locks per transaction is right behind a transaction-mode pooler.
  - **State that the sorted locks are the FIRST statement** of every writing transaction: the candidate, the step-1 insert and the completion function. The pin anchor alone doesn't stop an intake paste under the configured pin, or `hubspot_cli enrol` (no lock, no pin read), from creating a second live 6711345 in the target org.
  - Completion must re-check that the source holds no other live connection for the subject.
- **M3:**
  - Put the "subject left this org" guard in the shared activation transaction (the HubSpot/Kit enrollment `create(also=…)`), not only in the processor. `hubspot_cli enrol --expect-portal` never reads pins and would re-admit 6711345 into the source org.
  - List "guard deployed" as a prerequisite beside #100 and #101.
- **M4:**
  - The CLI loads deploy/moves/manifest.json from a fixed path in the installed release, with no flag or env override.
  - `--ruling` must equal the entry's ruling.
  - Both audit rows carry the manifest's sha256 and the release commit.
- **M5:**
  - **The role:** no "Broker-side definer role" exists today (only zeoconnect_web_definer and zeoconnect_custody_owner). Create a nologin, noinherit, nobypassrls role with `set search_path = ''`, revoke from public, and grant execute to zeoconnect_broker only.
  - **List the function's checks:**
    - the target is pending, with moved_from = the source and id = the derived one;
    - the source is active with the same subject;
    - the target pin equals the subject;
    - no other live connection for the subject exists in either org;
    - the person is owner in both;
    - the locks are held.
  - **Name the durable row** that move_id resolves to before completion. Alternatively, one Broker transaction re-binding the tenant with tenancy.bind between statements avoids a new cross-tenant role.
  - **Name the timer** that runs `report`, or a non-zero exit alerts nobody.

**New LOWs in rev b, also conditions for the code PR:**
- **N1, abort is terminal for a deterministic id:** revocation is one-way (repository.py:130-169) and there's no connection-row delete. State it. A retry needs a new manifest entry with an attempt number in the uuid5 input, and a re-run reports "aborted" rather than resuming.
- **N2, the source cleanup has no durable obligation:** a crash after complete_connection_move commits, but before the Vault revoke and envelope delete, leaves a live source envelope. Insert a credential_cleanup 'revoked' row for the source secret_ref inside the function, and have `report` flag it.
- **N3:** abort acts only on a pending connection whose moved_from names a manifest source, and refuses any active connection. `move --connection` takes the source id, so the same flag on abort invites revoking the live source.
- **N4 (info):** the uuid5 input "a|b|c" is ambiguous unless ids exclude '|'. Use canonical JSON or length-prefixed input.
