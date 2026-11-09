sow: zeo-rt-pr-SOW-02 (ask msg-zeo-rt-pr-zeo-rt-pr-sow02-published-proposal-review-20261018-v1). Council review of the bounded lint proposal at matorclawson/org-zeroemployeeorg@7b9587aa6b56e899954958adc3a1ced55ff173fd (file sha256 9997ff7a). Pins verified: gold da4b9460, config 3b90a891, lane 0515d5fb, and precheck.go's 9 intake rules plus one_ready_pr. Agent-assisted. Verdict id zc-rtpr02-7b95-v1.
VERDICT: AMEND.
CONFIRMED:
- Keep the exits 1 failed, 2 usage, 3 refused, 4 not_found and 6 unavailable unchanged (consistent with zeocouncil's table).
- architect_own stays UNVERIFIED and is never promoted (precheck.go:146-149 returns info for every allowed seat branch).
- info or skipped on a REQUIRED rule is UNVERIFIED, never ok (today docs/pr.md:21 and lint.go treat them as ok, and the proposal fixes that).
REQUIRED:
M1 Name the UNVERIFIED exit: 7 'not ready: unverified', mirroring zeocouncil. State the order: 2 usage, then 6 unavailable (malformed, identity mismatch, unknown result value, duplicate rule ids), then 3 refused, then UNVERIFIED (7), then 0. Give the RESULT line form and the JSON field. Document them in help and docs/pr.md.
M2 (P1, rollout) COUNCIL DECIDES OPTION (a). 'zeo pr open' keeps its create decision on REFUSED only; it reports the UNVERIFIED classification in zeo.pr-open/v1 and the RESULT line, and exits 0 when it creates. Intake decides at submit; the precheck is advisory (Council P2-2, 83d57638). Option (b) would block every seat's PR creation until a commit-provenance reader exists, because architect_own and --draft are always info.
M3 State that 'zeo pr hook check' is UNCHANGED. Its branch-only form always skips no_installation, title, body_sow and one_ready_pr, so classifying it would fail every push closed (the client-verb rollout lesson).
M4 Classify one_ready_pr 'skipped' (unpinned repo, no reader, no seat prefix) as UNVERIFIED; duplicate rule ids as 6; and a missing sow_resolves with an ok body grammar as UNVERIFIED. Put the local rules (clone_origin, body_sow_grammar, commit_sow_grammar, sow_resolves) in the required inventory, so a nil resolver can't pass silently (today lint.go:131-132 with sowid.go:149-151 gives info and exit 0).
M5 A resolver ERROR (an unreadable reader) stays REFUSED for Open (as today, sowid.go:155-156). Under M2(a), making it UNVERIFIED would let a PR open with an unreadable SOW binding.
NOT VERIFIED: ans_ff0e145e1b8731ab and ans_10bc02d7415fee63 (not read; if either requires Open to block on UNVERIFIED, M2 goes to the Architect); zeoruntime beyond the files read; the installed precheck's behaviour.

SUPERSEDED IN PART (appended 2026-10-19): M2(a) was superseded by the Architect's ruling ans_63d21304631f1d03 (Open must not create with a nil/unadopted SOW reader; missing required inputs REFUSED or UNAVAILABLE, never success with UNVERIFIED), accepted by Council in ans_eeaeb09da807a358 (2026-10-18 17:51Z). M1, M3, M5 stand.
