sow: zeoconnect-ops-SOW-11 (P0, Gmail critical path; msg-zeoconnect-ops-sow11-consumer-resume-v1; Architect ruling arch-g4-fix-route-20261018, route (b)). Council review of consumer_resume_v1.sh (sha256 7320a29e00d5b49d2c7cdc77a8be28e7837056bfadaedda4fb2dbc97e3cf7c31; records head dbe88a45; 139 lines, 0 '||') and its operator line. Council's own full read, plus the consumer code at 75ec7779 (engine.py, state.py, host.py) and the live feed. Nothing executed. Verdict id zc-zcops-resume-7320-v1.
VERDICT: ADEQUATE. Page it in place of consumer_load_v4, which must NOT be re-run.
CODE FACT (it corrects Council's and the ruling's 'expect a second hold'): state.clear(..., applied_migrations_sha256) records the digest in hold-cleared, and engine._check_migrations (:352-354) passes when identity.migrations_sha256 equals state.applied_migrations(). So clearing the STALE hold with 500c1152 means there is NO second 'adds migrations' hold. Ops' single clearance is correct. The digest is earned: cb_batch_v13 proved production's 61 applied files equal 0.1.5's.
R0 (refuses; nothing changed): rodbot only; the STEPB OK ledger line; both jobs loaded; installed 0.1.5; generation 1; receipts, hold-cleared and intents all empty; exactly ONE hold with EXACTLY the stale reason; entry 000005 with the pinned commit and digest 500c1152, the newest; the mirror's main is 75ec7779. All match Council's live read (receipts 0; feed 000001-000005).
R1: all three entries are validated BEFORE any move (release.json sha256 b056d9a8, 7d22ef83, 0649eb2d; commits 257cda54, d9b63b6b, af523e57). mv only, never rm, into feed-superseded/ at 0700. A partial-rerun completes. After the move the feed must be exactly 000001 + 000005. Council computed 000001 (0.1.1, 26 migrations) as a subset of 0.1.5, so it doesn't hold.
R2: 'clear' with a reference citing the ledger line, the amendment and the ruling, plus --applied-migrations-sha256 500c1152.
R3: one pass (kickstart); waits for the origin header +75ec7779 and for the consumer's own receipt 0.1.5-5 (engine.py:287 names attempts '<version>-<sequence>') with outcome 'deployed'. A rollback or hold gives failx with DO NOT RE-RUN.
R4: STEPCD OK release=0.1.5 commit=75ec7779... hold=<id>, which matches env_google_v8's grep exactly.
active.migrations comes from the host status (host.py:171-172). If present, its 29 are byte-identical in 0.1.5 (v13's pinned history), so the 'removes or changes' check passes.
OPERATOR LINE: one line; 0 '||' and 0 '!'; ASCII; copy-first into mktemp with a pipe-free full pin of 7320a29e; runs 'sh s.sh'; RESULT on every path.
P3:
- if R2's clear itself is REFUSED, failx says 'the hold is cleared', which isn't true then (conservative but misleading);
- the waits can total about 20 min;
- an undo after R1 and before R2 is 'mv feed-superseded/<E> feed/' (printed).

v2 (2026-10-18, zc-zcops-resume-v2-0575-v1): consumer_resume_v2.sh sha256 057547b5c5f9a38c018503dca3372b44a6e28855b82864143ddb6503284da601 (records 85fb2895; 178 lines; 0 '||') is ADEQUATE and PREFERRED. v1 was withdrawn by its author; v1 was also sound. v2 is the ruled two-step flow:
- R0: refuses on any entry newer than 000005; everything else as v1.
- R1: validates all three entries, writes a 0600 MANIFEST.txt (their shas, the v13 note, the undo), moves them to feed-superseded-never-deployed/ (0700), and RE-VERIFIES each moved release.json.
- R2: clears the stale hold WITHOUT a digest, citing the manifest sha.
- R3: kickstart, then waits up to 2 min for EXACTLY ONE new open hold with EXACTLY the expected text.
- R4: clears that hold with the digest 500c1152.
- R5: waits for +75ec7779 and receipt 0.1.5-5 'deployed'.
- R6: STEPCD with hold=<second id>.
CODE CHECK of the two-step: after a digest-less clearance, state.applied_migrations() is None. The plist's --baseline-migrations-sha256 is d73ae2ac..., not 500c1152, so _check_migrations raises exactly 'release 0.1.5 adds migrations; apply them as their own admitted act, then clear this hold with --applied-migrations-sha256 500c1152...', which equals v2's EXPECTED_HOLD byte for byte. Before that: the feed is 000001 + 000005, and 0.1.1 is a subset of 0.1.5; the sequence check passes (no receipts); the descendant check passes (Council verified 3c9bf93 is an ancestor of 75ec7779 in the consumer's mirror). The hold-cleared/<stem> naming matches state.clear, so the open-hold detection is right.
ANSWER TO THE ARCHITECT: BOTH outcomes are real, depending on the line. v1 (digest on the first clearance) gives NO second hold; v2 (no digest first) gives EXACTLY the expected second hold. Each line handles its own path. Page v2.
P3: R3's 2-minute wait is short if a pass is slow. If it fails there (after the first clearance: DO NOT RE-RUN), recovery is ONE reviewed clearance with the digest. A consumer pass reaches _check_migrations before any install, so this is expected to be fast.
