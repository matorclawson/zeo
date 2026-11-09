sow: zeoconnect-ops-SOW-14 (msg-zeoconnect-ops-migrations-cd-joint-v2). Council DESIGN delta review of JOINT-migrations-in-cd-v2.md at matorclawson/org-zeroemployeeorg@e0f7de63c00136e4baa46eb523d9c0f118e488f9 (19938 B, sha256 23ba624b6b1ca6cfc19bbd7987cc89291ec3ea1f0d69ca0bb8c7b25fb665b797) against zc-ops-migcd-b4bb-v1. Agent-assisted. Verdict id zc-ops-migcd-23ba-v1.
VERDICT: AMEND (most of 1-10 closed in v2's new section 1; two blockers plus specifics).
Per condition:
- C1 PARTIAL.
  (i) BOUNDARY CONFLICT: section 0 quotes zeoconnect's gate and venue as 'one transaction per migration', while C1 says ONE per release in a shared module. Settle it with zeoconnect and state it (some statements behave differently in one big transaction, e.g. using an enum value added earlier in it).
  (ii) Commit the hand path (cb_batch) to taking the SAME advisory lock, and name its owner.
  (iii) Re-read schema_migrations inside the transaction after the lock, and refuse if a pending version is present.
  (iv) 'Not the same code' = a STOP before build.
- C2 PARTIAL.
  - Bind the export (M3) and the state read (M1) to the same release id and digest as M4-M6; recommend SET LOCAL row_security = off as the bypass proof (it fails loudly).
  - Restore: say the target (production or the venue), the contents (DDL or rows), the runner and credential, and post-export writes.
  - M3 still says 'public tables'.
  - The PII directory: name the owning service user (root 0700 can't be written by a non-root Broker); a HARD retention cap plus an alert if the backup never verifies; a Broker-side size ceiling.
- C3 PARTIAL: make the venue catalog fingerprint REQUIRED, carried inside the hash-bound venue result and checked by the Broker; scope drift to the app schemas; M5's old three-item text remains.
- C4 CLOSED as requirements for the 21 Oct custody design (the CA pin is for the chosen endpoint; who checks the old password fails after reset). But M4 and 'ON ANY FAILURE' still ship DETAIL or the full error off the custody host: fix the text.
- C5 CLOSED.
- C6 PARTIAL: pin the G4 message ids and the class-list sha NOW; name who makes migration_gate_reviewed.json Council-routed.
- C7 PARTIAL: a version in the current map whose applied bytes do NOT match must STOP; define the comparison as the shared splitter's output vs schema_migrations.statements; the applied-list sha comes from the applied bytes.
- C8 PARTIAL: add M1 and M3 to the binding; say who supplies the bytes and how the Broker fetches them from the pinned gold commit and checks them (M4 still says 'the release it is handed').
- C9 CLOSED with the build (the role fingerprint inside the hash-bound venue result).
- C10 mostly honest; add the C1 boundary conflict, the hand-path lock, the G4 pin, the restore target, PII retention and owner, and the error-block destination.
NEW:
- N1 STALE OPS-HALF TEXT the build will read: line 63 'each migration is one transaction', line 59 'public tables', lines 60/63/72 'full error or detail to the consumer and the Architect', line 75 'export-or-backup choice'. 'C1-C10 govern where they differ' doesn't cure wrong text: amend or strike it.
- N2: statement_timeout and the export size bound are set by the release author; add Broker-side hard caps (a long ACCESS EXCLUSIVE lock would stall the live app).
- N3: only the consumer runs the hold-class gate; the Broker should re-run the shared G4 classifier on the exact bytes it applies and refuse unlisted hold classes.
- N4: Supabase default privileges grant anon and authenticated access on new public tables; a CREATE TABLE without ENABLE plus FORCE RLS passes as expand-only. Add a G4 or lint rule (FAIL or HOLD a new API-exposed table without RLS) and state how policies on new tables are classed.
NOT VERIFIED: zeoconnect's half; cb_batch's lock ability; reachability; production BYPASSRLS; the CA; the Broker service user; the custody design.
