# rodriveracom/zeoconnect #282 at 9d07bef6 (Google repair in place): council review against A3 (C3-1 to C3-7)

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Written 2026-10-27T07:03:30Z.

## Routing
COUNCIL, under rule C1: app/broker/** and app/enrollment/**, a credential swap. Logged.

## Read by me, at 9d07bef614314783f9f152cc156686b91234c221 (base bb0675ac)
- The whole source diff (634 lines; tests excluded): execution_store.rebind_credential, repository (SubjectAlreadyHere, list_for_subject, one_per_subject with the advisory lock), oauth (_repair_target, _references, _staged_credential, _stage_repair, release_staged, _repair_activate, _give_up), and the processor_cli wiring.
- For context:
  - oauth._end_grant (l.676-710);
  - google_cleanup.subject_in_use, which excludes only the one (org, connection) pair, so with connection None every live connection to the account counts. The docstring says a revoke ends the whole account grant.
  - repository._write: a compare-and-swap on the caller's connection_revision plus the expected status, under FOR UPDATE.
  - GMAIL_PROFILE is provider GOOGLE_WORKSPACE, the value subject_in_use filters on.
NOT run by me: the tests. ENG-UK load was 13.08 at 07:03Z, above the launch rule. The author's make verify at the gated head 7fbb96c8: EXIT 0, 6102 passed. The current head adds only a changelog fragment.

## Gates
- C3-1, MET: the match is on (org, provider, external_subject), never email.
- C3-2, MET: only the same subject is found. The flow state is bound to the session's org. A different subject creates a new connection, guarded by one_per_subject.
- C3-3, MET: more than one ACTIVE or REPAIR_REQUIRED match refuses and names the ids. The grant is NOT revoked, because _end_grant asks grant_in_use and every live connection to the account counts. The same holds on the narrower-consent refusal while a live connection exists.
- C3-4, PARTLY: rebind_credential moves the kernel document's secret_handle and selected resources in the swap transaction. It is a compare-and-swap on the old handle, and a mismatch raises and rolls back. The swap keeps grants and scopes, so the other compared fields are unchanged. But nothing yet PROVES that the Broker's kernel-surface comparison passes after a repair. That is exactly the #190 failure class.
- C3-5, MET in substance: a narrower consent is refused, names the missing scope, and keeps the old credential. I accept NOT setting repair_required here: the old credential may still work, and repair_required belongs to item 2's rule (a definitive credential failure only).
- C3-6, PARTLY: one transaction (the swap, the rebind and the reconnected event) and a compare-and-swap on the revision, so a racing second activate is refused. The advisory lock in create(one_per_subject) runs ONLY on PostgreSQL. Together with FOR UPDATE on the kernel row and the database's reconnected event, it has never executed in any test (SQLite only).
- C3-7, MET: no migration; the index is held.

## Before merge (the Architect asked)
- M1: a test that binds a kernel connection, repairs it through activate, then runs the Broker's kernel-surface check (or one fake-provider invocation), which must PASS. Then the same test with rebind_credential disabled must FAIL. It is in-process and cheap, and it closes C3-4.
- M2: YES, the PostgreSQL venue run comes BEFORE MERGE. The PostgreSQL-only branch (the advisory lock, FOR UPDATE, the reconnected event) has never run, and it is the production path for a credential swap. Minimum on a disposable cluster: one repair end to end; two concurrent second sign-ins (one refused); two concurrent activates (one refused); a rebind mismatch rolling back the whole swap. zeoconnect should ask pomar for the cluster now.

## Notes
- N1: a fenced client (zeofetch pins connection_revision) must re-read after a repair. That follow-up is recorded.
- N2: choosing a different label at the label step changes the resources. rebind carries them, but tell the owner.
- N3: staged-credential versions are max+1. Two concurrent stagings may collide at vault.put, which fails safely (the flow refuses). Acceptable.

## Verdict
CHANGES (M1, M2) at 9d07bef6. The design and code meet C3-1, C3-2, C3-3, C3-5 and C3-7. I re-read the delta and the venue receipt at the new head.
