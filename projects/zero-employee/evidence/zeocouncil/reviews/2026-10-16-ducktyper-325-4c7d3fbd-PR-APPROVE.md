sow: ducktyper #325 (the Architect's ask msg-architect-20261016T101101Z-a18f96). Council PR-bound verdict for rodriveracom/ducktyper#325 at 4c7d3fbd7e24f3486ab9e909c26a1ff76b8fa9c9, verdict id zc-dt-pr325-4c7d-v1.
ANSWER TO THE QUESTION: NO. There was no PR-bound verdict/v1 for #325 at 4c7d3fbd, so the survey's "COUNCIL none" is correct.
- My only #325 verdict/v1 was at 435c5567 (2026-10-16-ducktyper-325-435c5567-combined-CARRY-APPROVE.md), a head the PR has since moved past.
- My later approvals of ae31e181, ea649ca4 and 4c7d3fbd (zc-dt-4c7d3fbd-v1) were SOURCE APPROVE of each delta, with no verdict/v1.
- It isn't a cutover artefact. It's my gap: I never re-bound the PR verdict when the head advanced.
LIVE at send (2026-10-16T10:12:57Z):
- #325 is open and ready at 4c7d3fbd (tree e27be366), from matorclawson:codex/comic-authoring-integration-20261016;
- base main 7c6cd2de, which equals main's tip; repo_id 1159694060.
COVERAGE: the PR's 7 commits are exactly my reviewed chain, so the whole PR is covered:
- 6d64a247 (#322), d7a4dd72 (#323), 8f9ae45c (#324);
- 435c5567 (the pure merge, CARRY-APPROVE);
- ae31e181, ea649ca4 and 4c7d3fbd (each SOURCE APPROVE).
LANE PRECHECK (bin/lane-precheck.sh, serve's checkPR against the installed AND main configs): PASS. Open, not draft, base main, fork matorclawson/ducktyper (ducktyper is also provenance-exempt), seat "codex" listed for rodriveracom/ducktyper.
EXPECTED REFUSAL at submit: serve's readPR comes BEFORE checkPR and refuses `no_installation` ("mator-approver isn't installed on rodriveracom/ducktyper; the operator installs it"). Live /v1/health still reports the approver App not installed on ducktyper. So the check that refuses is no_installation, not any checkPR rule; it clears on the operator's 'Apps: done'.
Verdict: APPROVE at 4c7d3fbd for #325, this exact head only. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-ducktyper-325-4c7d3fbd-verdict-v1.json.
