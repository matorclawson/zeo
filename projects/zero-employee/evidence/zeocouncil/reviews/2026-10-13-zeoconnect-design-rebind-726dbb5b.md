sow: zeoconnect Broker rebind design (reply under the requester's SOW)
# Interim zeocouncil design review: zeoconnect Broker rebind verb (/Volumes/ZeoWork/zeoconnect/design/rebind-20261013/DESIGN-NOTE.md, sha256 726dbb5bd98b43c2d30cb0a76088774ea85f61ccffc03572d5fb4f530dc7af69)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (design): 5 MEDIUM, 3 LOW, 3 info. The direction is sound. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: the note's hash was re-read before sending.
**Grounded in the code** at refs/review/zeoconnect-105 (beef70f4): app/custody/{envelope,supabase,repository}.py, app/intake/*, hubspot_enrollment.py, config and the migrations.
- The AAD is JSON of {connection_id, credential_kind, custody_schema, organization_id, provider, version}.
- Each envelope has its own DEK in Supabase Vault, bound to the same bytes. There's no per-org KEK.
- HubSpot is `service-key` and Kit is `api-key`: static keys with no refresh.

**The four questions:**
1. **A new connection id: agree, and make it deterministic** (for example uuid5 of source org, source connection and target org). connection_id is in the AAD, so a reseal is needed anyway. Keeping the id would silently move a known id between tenants. A deterministic id makes re-runs land on one primary key (M1).
2. **Two committed steps: agree.** One transaction isn't possible: the Vault wrap commits on its own, and the readback is a network call. Two steps hold only with M1, M2 and M5 fixed.
3. **reseal inside custody as the single plaintext site: accept, with conditions.**
   - Put it on a separate narrow protocol (like EnumerableCustody), not on CredentialCustody, which every connector and fake implements. Wire it only into the rebind CLI.
   - Re-derive the source binding from the stored envelope, and assert that its org and connection_id equal the source.
   - Require exactly one live envelope for the source.
   - Accept only service-key or api-key. Refuse any OAuth kind, or any connection with connection_credential_state or credential_cleanup rows. There's no refresh race today, but the verb must refuse OAuth rather than handle it.
   - Never build it as dispatch→put, which passes plaintext through a callback.
4. **A two-person rule: not a generic one.** The gap is consent, not headcount. `--person` is typed by the operator, so "owner in both" shows eligibility, not a request (M4).

**MEDIUM:**
- **M1, step 1 isn't one transaction.** SupabaseVaultKeyWrapper.wrap commits on its own (broker_engine.begin()), and put_envelope commits in its own transaction, both before the connection insert.
  - A crash in between leaves a live DEK and envelope bound to the target org with no connection.
  - Idempotency read from the database (moved_from) can't see that, so a re-run reseals again.
  - **Fix:** the deterministic target id, plus a credential_cleanup 'candidate' row written before the reseal (the existing R1 pattern) and promoted in the insert transaction. A re-run adopts or abandons it. Test a crash after the reseal and before the insert.
- **M2, check-then-act races.** The locks are listed last, and the existing pg_advisory_xact_lock releases at each commit, with the readback between the steps.
  - Take the locks first, with the intake's exact key `zeoconnect.pin:{org}:{provider}`, so a concurrent paste or confirm can't pin the target elsewhere.
  - Re-run checks 1 to 5 inside the transaction that inserts the target connection and pin: admission via require, owner via still_owner. Re-run checks 1 and 3 inside step 2.
  - There's no unique index on connections(organization_id, provider, external_subject), so check 4 alone isn't race-free. Insert the target pin with a plain INSERT on provider_pins (PK org, provider) as the anchor.
- **M3, the global configured pins are ignored.** The intake uses `configured or stored`, and production sets ZEOCONNECT_EXPECTED_HUBSPOT_PORTAL=6711345 (in the go-live run.log) and EXPECTED_KIT_ACCOUNT, for every org.
  - So after step 2 deletes the source pin, the source org can re-admit 6711345 by pasting the key, which brings back the two-org state the ruling ends.
  - **Fix:** check 4 must consider the configured pin, and the note must say how it ends: per-org database pins only, or the intake refuses a subject that connection_moves shows left that org.
- **M4, authorization:** anyone holding the Broker host identity can move any owner's connection.
  - Require the person's own evidence: a WEB move request the owner confirms (the confirm-on-first-connect pattern: signed-in session, 30-minute expiry, re-checked in the step 1 transaction).
  - For this one-off, a `--ruling` reference is acceptable instead, if it's recorded in both audit rows and checked against a committed manifest of the exact two (connection, target org, subject) moves. Refuse anything outside the manifest.
- **M5, there's no abort path, and the middle state is undefined.** If the readback keeps failing, or a re-check fails on resume, both orgs hold a live, grantable credential with no end.
  - Prefer creating the target non-active (not listed or invocable). The readback then goes through custody directly, and the target is activated in the same transaction that revokes the source (a security-definer function across both tenants), so the account always has one live owner.
  - Add `abort --connection`: revoke and delete the target through the existing delete, delete the pin if this move wrote it, and write an 'aborted' audit row.
  - `report` flags a half-done move, and ops is alerted when a move sits at step 1 longer than N minutes.
  - On resume, a failed re-check aborts the move; it never proceeds.

**LOW:**
- **L1, the audit row:**
  - Add the step (in, out or aborted), credential_kind, external_subject, both associated_data_sha256 values, the secret_ref handles and the ruling reference.
  - Tamper resistance rests on grants alone: add a per-org prev-hash, or state that it's accepted.
  - Each side seeing the other org's id is fine under "owner in both". Keep moved_from out of WEB.
- **L2, destruction is logical, not crypto-erase:** the Vault DEK and the envelope share one Postgres, so PITR and backups keep the source copy for the backup window, and the key stays valid at HubSpot and Kit. Say so, and offer rotation at the provider (re-paste into the target) as the true erase.
- **L3:** the readback and `report` must never call identify through the source, or the source org's history shows the move's calls.

**INFO:**
- There are no webhooks to rebind: zeoconnect has no webhook receiver, and HubSpot subscription_types is only metadata.
- Clients holding the old id get not-found after step 2 and must rediscover the connection.
- The move's Vault use is already logged in custody_access_events.
