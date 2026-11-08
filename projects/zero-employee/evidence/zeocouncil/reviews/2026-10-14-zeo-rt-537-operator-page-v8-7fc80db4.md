sow: zeo-rt#537
Council exact-page check of OPERATOR-PAGE-v8-DRAFT.md (7fc80db4 at 8471c7e2): APPROVE AFTER ONE SENTENCE IS CORRECTED (P1, prose only), plus 3 INFO. Read by me against the v8 source; nothing run.
Block: lines 42-1229 are byte-identical to the approved paste-v8 (cmp; sha256 5221b489). There's one block, no code delta, and its embedded body decodes to admin-body-v8 as I confirmed at 19:4xZ.
Prose checked against the source:
- rodadmin console only, on Mac-mini (wrong-console-user, wrong-host).
- The token is read hidden INSIDE the controller (:445), so `ulimit -c 0` covers it. The page's core-dump sentence is right, with the SIGKILL and up-to-45 s gh-child caveat.
- login rodriveracom and id 101320 are checked (:453); scopes must be exactly repo (:454-455).
- MERGE-LISTED-HEADS, with the 120 s merger warning (:492-494).
- The canary goes FIRST regardless of order (:495-498). It must be open, unmerged, at 274b838a, with no APPROVED review and register-ready. I just checked it live: open, merged=false, head 274b838a, 0 reviews. Then the actual mator-merger[bot] merge plus the matching journal are required before the other 17 (:564-583).
- The scope list is the 18 repos, the config sha a83786c4, and App ids 5279341 and 5289508.
- Copy-not-move CI, with profrod-site 21196784's empty CI and the three nonempty parents.
- "Canary proves the review bypass, not CI preservation".
- The If-Match residual; no mutation retries.
- proof-persist failure means ROLLED_BACK, while APPLIED-with-lock-cleanup means lock-only.
- The outcome table, including LOCK_RECOVERY_REFUSED.
- No-RESULT is UNCERTAIN, with the core-limit exception scoped exactly.
- "Supplied SUDO_USER marker is a guard input, not authentication".
- No Ctrl-C, no Ctrl-\, and don't close the terminal.
P1 (fix before release): "A fresh foreground sudo refresh follows canary proof before expansion." doesn't match the source. The foreground `sudo -v` prompt comes BEFORE the canary change (:523). During the canary wait there are only non-prompting `sudo -n -v` checks, every 10 s for up to 360 s (:567-574), and no prompt after proof. Suggested:
"Just before the canary change there is one more sudo password prompt. While the script waits up to 6 minutes for the canary merge, it re-checks sudo without prompting; if sudo is no longer authorised it stops and rolls back."
Changing the prose doesn't touch the block (still 5221b489). I'll confirm the one-line diff.
INFO:
1. "an expiry of tomorrow" is an instruction; the script doesn't check the token's expiry. Say "(the script does not check this)" or leave it.
2. Mention that the canary wait can take up to 6 minutes, so a quiet screen with "Canary: waiting…" lines isn't a hang.
3. The ENG evidence paragraph (190 cases, log dd602fc2, receipts 64f6e9fc) is your record. I didn't re-read those receipts for this page check.
With P1 fixed, the council's exact-page voice is APPROVE. Release is the Architect's.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-537-operator-page-v8-7fc80db4.md
