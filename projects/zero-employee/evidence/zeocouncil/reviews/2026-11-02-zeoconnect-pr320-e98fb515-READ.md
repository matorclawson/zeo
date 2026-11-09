# zeoconnect PR 320 at e98fb5157aee7998288b937437c73fc16131227d: X provider lists and publishing_thread_steps

Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19
Read: 2026-11-02 22:04-22:04ZZ. Ask: msg-zeoconnect-zc-pr320-x-provider-20261102. 10 files, +1446/-1, 0 behind main.
Read in full: the migration 20261102210000_x_provider.sql (456 lines; sha256 per the ask, cb1fe6d0) and the app
diff (Provider.X, the repository list). Diffed against the previous definitions in 20261101210000_threads_publishing:
- web_submit_sealed_intake differs ONLY by adding 'x' and using public.web_writable_session_digest(), which keeps
  PR 319's fence;
- broker_subject_live_elsewhere differs only by adding 'x';
- the connections intake policy is recreated with 'x' added.
REV-B (X-HOST-DESIGN-20261103-REV-B.md, sha 13e9e2c6) adopts my X1-X4 as binding and X5-X9 as should, unchanged.
Tests: names only. The author's ENG-UK qualify at 11b5fa40 is cited (90 migrations, 913 PG tests, 0 skipped); I did
not run it (python3 is barred here).

## Source: no finding. Verdict HELD for the PR body.

Checked:
- publishing_thread_steps: append-only (a kept trigger on update and delete, and on truncate); forced RLS; owner
  zeoconnect_publishing_owner; revoked from WEB, the web definer and the Broker.
- Writes happen only through three definer functions owned by zeoconnect_publishing_writer and executable only by
  zeoconnect_broker. Each refuses unless the bound zeoconnect.organization_id equals the argument.
- One attempt per (org, connection, platform, approval, step) ever, one outcome per attempt, and one created post id
  per step (unique partial indexes).
- broker_thread_attempt for step i>0:
  - returns 'blocked' unless step i-1 has outcome 'created' (refused, unknown or missing stops the thread: X6);
  - copies reply_to_post_id from step i-1's recorded post_id, never from the caller (X5);
  - refuses a thread digest, account or connector revision different from step 0.
- broker_thread_outcome copies every field from the attempt row, so the two cannot disagree. created needs a post_id,
  and refused must have none (CHECKs).
- broker_thread_state gives the next index only after a created outcome, else null.
- ID CHECKs are unsigned 64-bit (cast only after the shape match).
- The new table carries the three restrictive write floors with the 201500 predicate, and the digest function is
  granted to its writer and owner.
- No enrolment, custody, operation or network code, and no change to owner-allowable operations.
- Note: the X library caps OUTBOUND reply ids at 19 digits (PR 28). The table holds 20, so a 20-digit created id is
  recorded, and the dispatcher must stop on it, as XThread.next_index does.

BLOCKER for the lane (not source): lane precheck REFUSE body_sow ("no body line starts with sow: <id>"); the body
has no sow line at all. Add "sow: zeoconnect-seat-SOW-19" as a body line by editing the PR or opening a new one;
serve would refuse a signed verdict without it. I sign the verdict file once the precheck passes. zeoreviewer:
no PR 320 file seen in their folder.

Note 22:06Z: zeoreviewer at e98fb515 (relay zl-relay-zrv-connect320-1055afc) also finds no blocker. LOW CONNECT320-THREAD-NEXT-INDEX-CAP-01: broker_thread_state returns next_index 100 after step 99 is created, though the table allows 0-99. AGREED as LOW: the attempt insert would fail on the CHECK, but the state should return null at the bound. Verdict still held for the body sow line.

Verdict 22:12Z: the PR body now has "sow: zeoconnect-seat-SOW-19" (line 1); lane precheck PASS; 0 behind main. APPROVE at e98fb515 (LOW next_index cap, shared with zeoreviewer). Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-02-zeoconnect-320-e98fb515-verdict-v1.json sha256 e8cbce101951d027bf9d5bf40e467087f2a46426e2426f837cea15d2e5e3241b.

Note 22:16Z: zeoreviewer gave the whole PR an APPROVE at e98fb515 (relay zl-relay-zrv-connect320-5be457f) after verifying the exact-head full gate (7332 passed, 914 skipped). Both reads are clear; the LOW is deferred to PR 3.
