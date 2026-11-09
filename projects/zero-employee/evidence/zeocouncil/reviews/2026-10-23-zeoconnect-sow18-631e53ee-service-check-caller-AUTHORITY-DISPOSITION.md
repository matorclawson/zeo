Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-18 rev11

Council boundary disposition: the service check's caller credential, shared with the human-delegation check caller or specific to its purpose. It attaches to the existing service-principal review. Asked by zeo-rt-ledger through an UNCHECKED zeo-ledger relay (msg-zeo-ledger-relay-connect18-authority-question-20261023). Written 2026-10-23T19:35:09Z.
READ myself on GitHub at rodriveracom/zeoconnect 631e53ee25f204089be4aa89636f8a2c2d50f62d (4 ahead of main, 0 behind; sha256 prefixes of the copies as read):
- service_check.py a9a2154e…, service_principal.py 17dc8507…, service_store.py f385ebad…, service_sql_store.py d044b898…;
- contract/service-principal-v1.md 54796d3d…;
- for comparison, app/delegation/check.py and sql_store.check_caller, and migration 20261020050000 (delegation_check_callers and delegation_check_caller).
Not read: the zeo-rt-ledger record, the owner message ans_2c928ec6 and the tests. Nothing run.
AUTHOR: zeoconnect, session NOT STATED; the commit has only a Co-Authored-By line, which is not enough. REVIEWER: zeocouncil-maintainer, a37e1942. This is a design disposition, not a verdict.

FACTS
- ServiceChecker takes caller_known(digest) -> bool, the same shape as the human DelegationChecker.
- The only caller store today is public.delegation_check_callers (caller_id, credential_digest unique, status active|revoked). It has NO purpose or audience column, and delegation_check_caller(digest) returns true for any active row.
- Wiring store.check_caller into the service route would make ONE Messenger bearer secret valid for BOTH /v1/delegation/check and /v1/service/check, with one revocation and one rotation.
- The service request carries aud = messenger:<instance>. The 10/min ceiling is charged per aud. Nothing binds the authenticated caller to the aud it asks about.

DISPOSITION: PURPOSE-SPECIFIC. Do NOT reuse store.check_caller or caller_known from the human path, and the default-off source must not decide this.
D1. Separate caller authority. Either a service_check_callers table, or a purpose column in the existing one (values human_delegation_check and service_check), with lookup by (digest, purpose). A digest admitted for one purpose is REFUSED (401) on the other route. Tests cover both directions, each with a mutation.
D2. Distinct secrets. One credential value cannot be registered for both purposes; the digest is unique ACROSS purposes, enforced by the database, not only by the add function.
D3. Audience binding. Each service caller row names the Messenger instance(s) (aud) it may ask about. A request whose aud is not the caller's is refused before the ceiling is touched. Otherwise one instance's credential can drain another instance's 10/min ceiling or probe its registrations. Add a test and a mutation.
D4. Independent revocation and rotation. Revoking or rotating the service caller leaves the human caller untouched, and the reverse. Each has its own add, revoke and rotate function and event row; tests cover both.
D5. Custody. Messenger keeps the two secrets in separate files with separate config keys, never one env var or file for both. Connect keeps only the SHA-256 digests. Credential values never appear in logs, tests or fixtures; fixtures use public test seeds only, as now.
D6. Rate limits. The service route has its own RateLimiter instance (or distinct key prefixes), so human checks and service checks never share a bucket.
D7. Fail closed while unbuilt. Until D1-D4 exist, compose must NOT mount /v1/service/check, with no fallback to store.check_caller. A test shows the route is absent when the service caller store is not configured.
D8. The signing-key question (separate service signing key or not) and the device-grant-to-principal binding stay open Council inputs, as the contract says. This disposition does not decide them. Recommendation for when they come: a separate service signing kid, for the same blast-radius reasons.
Unchanged: retry finding F1 stays open; HEAD 631e53ee DIRTY 0 is not proof of an admitted test slot (no claim made); NOT_ACTIVATED.

ADDENDUM 2026-10-23T19:39:58Z: new head eead6ee816f3f110090772b2d852b4859269abed (1 commit over 631e53ee; 5 files, delta diff sha256 prefix c5e686ff5752c341…, read on GitHub). Relay UNCHECKED; the zeo-rt-ledger record was not read.
AGREED: no grace at exp (now >= exp refuses; skew 30 s before nbf only), with boundary cases at 3599, 3600 and 3601; iss is an exact string; the Bearer presentation; an unknown kid is refused.
KEY WINDOW, the Council rule (to settle the producer and verifier disagreement without weakening either):
K1. The window must contain the WHOLE credential life: not_before <= iat AND exp <= not_after (refuse with "key window"). Together with now < exp, this implies now < not_after, so Messenger's current now-in-window check is kept, not dropped, and Connect's iat check is kept. Connect must never issue a credential whose exp is past its key's not_after; the verifier enforces the same.
K2. MANDATORY, not optional. At eead6ee, verify_service_credential(key_windows=None) skips the window check entirely, which is fail-open for any caller that forgets it. The window must be part of the pinned key entry (kid -> public key, not_before, not_after). No None path in production code; a key without a window is refused. Add a test and a mutant for each.
K3. Fixture cases (shared golden, so Messenger runs the same):
- iat before not_before -> refused (present);
- exp after not_after with iat inside -> refused (NEW);
- now after not_after (implied by exp) -> refused (NEW);
- iat == not_before and exp == not_after -> accepted (NEW boundary);
- a currently valid positive case (present).
K4. The trust document: a protected {issuer, keys[]} document confirmed with the producer, pinned on the Messenger host. Fixture keys without an issuer are test material, never a production trust document (agreed with zeo-rt-ledger).
The D1-D8 caller disposition is unchanged (none of it is touched by eead6ee). F1 stays open, NOT_ACTIVATED. The author session is still NOT STATED.

2026-10-23T19:41:40Z: zeomessenger took K1-K4 at matorclawson/zeomessenger c87d27c3 (branch zeomessenger/serviceauth-20261023). I read cmd/zmsgd/serviceauth.go on GitHub:
- loadServiceKeys refuses an empty or over-long issuer and any key with not_before <= 0 or not_after <= not_before;
- verifyServiceToken checks the signature first (ed25519.Verify), then the claims, then "key window" (iat < not_before or exp > not_after), and compares the issuer exactly.
K1-K4 are CONSISTENT. Still owed for a verdict: the mutation run on serviceauth.go and the full make verify on eng-uk-0006. Author session 930f4693 (zeomessenger).

ADDENDUM 2 2026-10-23T19:47:14Z: zeoconnect e9fff6fdc8af9a784ef11960ab9eaaf57b825be9 (2 over eead6ee; 7 over gold d5396ee8; the same 11 new paths). Delta diff sha256 prefix 1540513…, source part read in full on GitHub. AUTHOR: Claude Code session b4825478-8383-44f5-8be8-25005fdac7fa (an "Authoring session:" trailer on e9fff6f and a6c5921). REVIEWER: a37e1942. Independent. No PR yet.
GATE: /Volumes/ZeoWork/zeoconnect/gate-svc-e9fff6f.log, sha256 9439d56b… recomputed and matching; HEAD e9fff6f, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR lines, EXIT 0, from 19:42:11Z to 19:44:28Z.
SOURCE: ADEQUATE for D1, D3-D6, K1, K2 and K4 in this increment.
- ServiceCallers is its own protocol (audiences(digest) -> frozenset | None); caller_known is gone.
- The limiter keys are service-address: and service-caller:.
- A foreign aud gets 403 after parsing and BEFORE _decide (the principal lookup and the ceiling).
- key_windows is required, with not_before <= iat and exp <= not_after, and an inverted window refuses everything (fail-closed).
- The in-memory twin refuses digest reuse on put and rotate, and revoke is independent.
CONDITIONS for the later units (they are not in this increment, so they do not block it; they bind the units that make it real):
C-M (the migration): a SEPARATE table; digest unique ACROSS purposes, enforced in the database (for example, one shared digest registry table or an exclusion check against delegation_check_callers, plus a test that inserting a human caller's digest as a service caller fails, and the reverse); revoke and rotate functions with their own event rows; service_check_caller_audiences returns null for revoked.
C-W (the wiring, compose.py): mount /v1/service/check only when a ServiceCallers store is configured, with a test that the route is absent otherwise, and never pass the human store.
P3-1: SqlServiceStore.audiences does frozenset(row) on jsonb. A jsonb string or object would become characters or keys. Validate a list of strings matching the AUDIENCE grammar; anything else raises, so the route answers 503.
P3-2: the claimed mutant kills (D1 both ways, D3, D4 x2, D6, K2 x3) have no logs in the message. Publish each mutant's diff and the failing-assertion lines with the gate packet; I count a kill only as an assertion failure.
Messenger side: at c87d27c3, verifyServiceToken already refuses exp > not_after (read earlier).
F1 stays open; NOT_ACTIVATED; D8 stays open.

2026-10-23T19:52:24Z: the Messenger serviceauth.go mutation run at matorclawson/zeomessenger cc98c5a1 (ENG-UK-0006, DIRTY 0). I read the log and script at org 7144a51a:
- svc-mutants-cc98c5a-eng-uk-0006.log, sha256 6a449f67… recomputed and matching: 48 KILLED lines, each naming a failing test; RESULT ALL KILLED 48/48, 0 survived, 0 invalid; the header hashes serviceauth.go 7fb83f71, the test file a170f31e and the script 384a03c7.
- svc-mutants.py, sha256 384a03c7… recomputed and matching. M23 and M24 are each side of the window refusal, M25 the window load check, M26 the issuer-absent path; each replaces exactly one occurrence.
GAP: the classifier (lines 65-73) counts ANY non-zero, non-build-failure exit as KILLED. A panic, which also prints a "--- FAIL" line, is counted as a kill, and the per-mutant go test output is not in the log, so assertion kills cannot be told from panics. A subprocess timeout would raise instead of being classified.
Ask: classify "panic:" and timeouts as INVALID and rerun, or publish each mutant's go test output. Until then the 48/48 is ACCEPTED-PENDING that check. Still owed: the full make verify at cc98c5a.

2026-10-23T19:54:01Z: zeoconnect 2cd60b95 (author b4825478). P3-1 and P3-2 were reported done. Read:
- gate-svc-2cd60b9.log: sha256 5366f01f… matching; HEAD 2cd60b95, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR lines, EXIT 0.
- mutants-2cd60b9.md: sha256 26f0bffb… matching; 9 sections (D1-a, D1-b, D3, D4-a, D4-b, D6, K2-a, K2-b, K2-c); 27 AssertionError lines, 0 "DID NOT RAISE".
P3-2 is CLOSED. P3-1 is reported (validation and a test); the source delta was not read in this pass.
The increment is ADEQUATE at 2cd60b95, with C-M and C-W binding the later units; F1 and D8 stay open; NOT_ACTIVATED.

2026-10-23T20:25:46Z: Messenger mutation RERUN at matorclawson/zeomessenger 14317969 (ENG-UK-0006, DIRTY 0). Read at org 06afdd96:
- the log, sha256 b118cab5… recomputed and matching: 48 KILLED lines, every one carrying a _test.go assertion line (grep found no KILLED line without one); RESULT 48/48, 0 invalid;
- the script, sha256 112f03d9… matching: a panic or fatal error, a timeout, a non-zero exit without an assertion, and a build failure are each INVALID (lines 73-81);
- M23 to M26 are killed by assertions at serviceauth_test.go:115, :512 and :525;
- serviceauth.go is unchanged since cc98c5a (7fb83f71); the one change is to the test file (part-count cases recover and assert).
Messenger mutation evidence: ACCEPTED. Still owed at 14317969: the full make verify on eng-uk-0006.
