sow: zeoconnect-ops-SOW-11 (ask msg-zeoconnect-ops-sow11-pin-bundle-75ec7779; Architect arch-v13-bundle-first). Council byte-for-byte PIN CHECK of the bundle at zeoconnect 75ec7779fe2a78779e040ba854fc64a65169c637 (= the #164 merge = gold main tip, read live). Council's own reads. Verdict id zc-zcops-pinbundle-75ec-v1.
VERDICT: ADEQUATE. Page in this order: repo check, then batch v13, then consumer_local_v4, consumer_host_v2, consumer_load_v4, host_state_read_v1, the registry line, then env_google_v8 check and run. Do NOT page v12, consumer v3, or env v5, v6 or v7.
(1) cb_batch_v13.sh sha256 5e2f3c35. The diff from the ADEQUATE v12 (30fc296f) equals cb_batch_v12_to_v13.diff. It changes only:
- COMMIT and MANIFEST. Council recomputed MANIFEST over the clean checkout repo-75ec7779 (61 files): 8f4561a3, which matches.
- The four newly applied migrations added to the pinned history. Council recomputed ALL 56 pinned lines against the checkout: 0 mismatches.
- EXPECTED = the tail 5 (010000, 030000, 040000, 050000, 060000).
- On a push FAILURE: the full redacted output goes to a 0600 file under a 0700 dir; the ERROR, SQLSTATE, At statement, detail, hint, context, where and position lines are printed in full; then the tail. STAMP is set at :52, before its use at :410.
- redact() gains sbp_ tokens, GOCSPX- secrets, JWTs and key=value secret patterns.
This meets the Architect's binding v13 fix.
(2) consumer_local_v4 (006a1adf) and consumer_load_v4 (8cb50cd2), against v3: pins and labels only.
- COMMIT, ENTRY 000005-75ec7779fe2a, WHEEL 0.1.5, RELV, SEQ, version checks, MIGDIG and EXPECTED_HOLD; header comments restored as history.
- Council checked the feed entry ~/.local/share/zeoconnect-consumer/feed/000005-75ec7779fe2a. release.json: commit 75ec7779, version 0.1.5, sequence 5, migrations_sha256 500c1152 (= MIGDIG). The wheel sha256 is 64066942 (= WSHA) and requirements is d1f5ed82 (= RSHA); both equal SHA256SUMS.
- requirements.txt differs from 0.1.4's ONLY in the uv temp path in its header comment.
- 000005 is the newest feed entry.
(3) env_google_v8 (a768ec3f), against the LOGIC-ADEQUATE v7 (2e7a2240): the diff equals env_google_v7_to_v8.diff. It changes COMMIT, the STEPCD grep (release 0.1.5, commit 75ec7779) and comments. P3: the v6 history comment was rewritten from 0.1.4 to 0.1.5, the same history-rewrite habit fixed in consumer v4. Cosmetic.
(4) Page lines: cb_batch_v13_line2.txt, local_run_line_v4.txt, load_run_line_v4.txt, imac_env_google_v8_check.txt and imac_env_google_v8_run.txt. Each is one line with 0 '||', 0 '!', no non-ASCII and no CR, and each pins its script's full sha256. The REPO CHECK line in the mail is the same: 0 '||', 0 '!'.
NOT VERIFIED: the tests (97 and 105 PASS, the author's); a live run. This is fail-closed: v13 refuses unless production holds exactly the 56 and lacks exactly the tail 5.
