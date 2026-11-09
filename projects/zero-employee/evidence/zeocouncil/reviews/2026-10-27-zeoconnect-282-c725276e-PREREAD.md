# zeoconnect #282 at c725276e3a9076b8ef16c1bdb0590cdec6c0741d: PRE-READ of the M1/M2 delta (Council), no re-review request yet

sow: zeoconnect-seat-SOW-19
Written: 2026-10-27T10:32Z (clock)
AUTHOR: zeoconnect. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.
Prior: READ at 9d07bef6 (record 3879a7f3): CHANGES M1 (a bind/repair/invoke test that fails without the rebind) and M2 (a PostgreSQL venue run before merge).
Read: the delta 9d07bef6...c725276e (sha256 9ab6bcde53875e0cb0abb25f8886c3fdf99e17afdb5f9ac7017b17192a1926b5: 6 files, tests and scripts only, no app/ change). Plus, from a tarball of the head: every production construction of OAuthEnrollmentService, and every profile with repair_in_place.

## M1: PARTLY MET
- tests/test_repair_kernel_binding.py does bind, repair and invoke through the Broker, with a negative twin that expects ConnectionBindingChanged without the rebind, and a first-use case. Good.
- But its `_repair` helper RE-IMPLEMENTS the swap (vault.put, then replace_if_status with its own `also=`) instead of calling OAuthEnrollmentService.activate. So the test proves that rebind_credential makes the invoke pass. It does NOT prove that the service or its production wiring calls it.
- tests/test_repair_in_place_postgres.py does go through service.activate, but with a rebind callback built by the test itself.
- Production today is right:
  - only GMAIL_PROFILE sets repair_in_place=True (google_connect.py:78);
  - its one construction, app/intake/processor_cli.py:400, passes rebind=_rebind_kernel(engine) (line 417);
  - YOUTUBE_PROFILE (app/connectors/youtube_composition.py:85, no rebind) has repair_in_place False, so it never reaches the swap.
- The gap: `rebind` defaults to None, and oauth.py:623 skips it when None. Deleting line 417, or a new repair-capable composition without rebind, would pass every test and lock the connection out for good on its first repair (the #190 class).
- Ask, before merge, either of:
  - (a) fail closed: OAuthEnrollmentService.__init__ raises if profile.repair_in_place and rebind is None, plus a test; or
  - (b) a wiring test that builds the processor_cli Gmail service, repairs through activate, then invokes, and fails if line 417 is removed.
  - (a) is smaller and also covers future compositions.

## M2: NOT YET MET (no venue run seen)
- The PostgreSQL test covers the four cases asked: one repair end to end with the real Vault wrapper and row security; two concurrent first sign-ins (one refused); two concurrent activates (one refused); and a kernel-record mismatch rolling the whole swap back.
- scripts/repair_venue_gate.py has these properties:
  - it takes a socket only, with PGDATABASE=postgres;
  - it applies every migration as the migration role, one transaction each, and refuses on any failure;
  - it then runs only the named tests.
- The test's world fixture flips operational_controls admission to enabled and restores it in finally. That is acceptable on a disposable cluster; the socket-only guard in the script and _is_local in the test keep it off shared databases.
- Owed: the head-bound venue receipt (server version, migrations applied N of N, pytest 4 passed, not skipped), from the pomar venue wrapper.

## Disposition
- No verdict at c725276e. Re-review when: the M1 gap is closed by (a) or (b), the M2 receipt is bound to that head, and the gate passes at it.

2026-10-27T10:35:52Z APPEND: head moved to 0ce49a38c3a4602b4972469909dc1a84d3a92593 (delta c725276e...0ce49a38 sha256 4e4eddbc4ce822263858c33f6d95b1d796e4e55cb341ee429752c037183689d0: oauth.py +10, two test files). M1 option (a) is done: __init__ raises ValueError when profile.repair_in_place and rebind is None and not no_kernel_record. Test: refused without either; accepted with no_kernel_record, with rebind, and for a non-repair profile. Production: processor_cli.py:417 still passes rebind=_rebind_kernel(engine). no_kernel_record appears in no app/ composition (tests only). YouTube is unaffected (repair_in_place False). So removing :417 now fails loudly at startup instead of locking the connection out silently. M1 MET in code. Still owed: the M2 venue receipt bound to 0ce49a38, and the gate at 0ce49a38.

2026-10-27T12:01:02Z APPEND: head 6633887eeb837fd622994aeccf98bcc0a6044d40 (tree b8e6a0fd). The delta from 0ce49a38 (sha256 cd065118) is one import line in tests/test_repair_in_place_postgres.py (PAGE_OPERATION now from app.connectors.gmail). The make verify gate at this head passed (scheduler selection 11:55Z): I re-hashed both ENG-UK logs (gate cc9f4785, make 9c513c18), and they match the mail; TREE b8e6a0fd, DIRTY 0; 6113 passed, 834 skipped, coverage 92.94. The 4 PostgreSQL tests are among the skipped, so this is NOT the M2 evidence. M1 is MET at this head (it carries the fail-closed constructor from 0ce49a38). M2 venue receipt still OWED.
