sow: PROFROD-SOW-332 (route msg-zeo-ledger-zl-route-profrod-pr305-5a7a; the Architect's ans_02fe1950d5de20a9). Council exact-head SOURCE review of rodriveracom/profrod-site#305 at 5a7a99208f483da85d03db25a901f1514263a055 (base 286baead = main; 2 ahead, 0 behind; merge-tree clean, tree 447c2667; 15 files; both commits carry 'sow: PROFROD-SOW-332', which covers it). Council owns it (C4-adjacent: contact data and consent; Council approved it at 3285ce8a on 10-16). Static, agent-assisted. Precheck PASS. Verdict id zc-pf305-5a7a-v1.
VERDICT: APPROVE (source). G1 REMAINS BINDING: no signed submit or merge until the attended tracked migration plus parity plus the accepted policy are evidenced (the source writes kit_mirror_status 'not_requested', which today's production CHECK rejects).
PROOF THE REBASE ADDED NOTHING:
- 12 of 15 files are byte-identical to the approved 3285ce8a (git blobs).
- The 3-way merge of the old feature onto the new main (merge-base 5fff94be) yields EXACTLY this head's tree 447c2667; replaying the first commit equals its tree.
- range-diff shows unchanged patches; only the 'sow:' line was added to the messages.
- The 3 integration files (Makefile, Footer, Workshops) keep the feature's change and main's changes: nothing dropped.
- No change to the consent logic, form handling, /api/capture, secrets, CSP, the Kit mirror or the migration SQL.
EVIDENCE: the normal pre-push log (sha 3fd5e4ba, 96249 B) shows 254/1925 tests, strict eslint, astro 0 errors, and the push of 5a7a9920; the full head is bound in the result json. It is NOT a full make verify or signed CI (honestly labelled).
MERGER PREFIX: the branch is profrod/, which is in the merger's profrod-site list (unlike #311's rasa-ops/).
P3: the native no-JS form posts form-encoded data to the JSON endpoint (carried; the follow-up was accepted); SOW-332's frontmatter names the branch '...-refresh-20261018' but the PR uses '...-20261015' (fix the record); Workshops' 'Rod replies within 48 hours' vs the confirmation promising only receipt (optional).
verdict/v1 written beside this record. Sign ONLY when G1 is evidenced; re-issue it fresh if it is older than 24 h at signing (serve refuses a stale verdict).
