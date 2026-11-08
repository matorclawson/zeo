sow: merger go-live (operator paste, council voice). Council re-review of zeo-rules-v13.sh, sha256 a6594f566f67476098509d0362c17139ec28dc38512242df63d67f3419d9e530 (74 lines). Diff against v12 d3b64881 read in full. The script was not run; its EFF and FILTER jq were exercised offline on live GET data (matorclawson token, reads only, 04:2xZ).
Verdict: CONFIRM. The v12 P2 is closed as asked. Two P3s and four INFO; none blocks the 12:00Z run.

Closed (v12 P2): EFF reads GET repos/$r/rules/branches/<default> (effective rules, every ruleset source; the endpoint the merger reads at :243).
- BLOCKING when any pull_request rule has approvals > 0, last-push or unattributed approval; it names source_type:source:ruleset_id.
- BLOCKING when no required_status_checks rule lists council/approve with integration_id 5289508.
- Otherwise OK.
- It is printed effective-now before each update, and again after each PUT and after each CREATE.
- A read failure prints EFFECTIVE-READFAIL: `&&` covers the default_branch read, pipefail covers the rules read, and a gh error body breaks jq's `.[] | select(.type…)`, so it never prints OK.

Live readback, all 18 (before the change):
- Every effective rule comes from a Repository source. There are no org-level rulesets.
- 7 are EFFECTIVE-BLOCKING approvals-from=<that repo's own ruleset>: sovereign-agent, org-profrodai, org-rasahq, org-zeroemployeeorg, profrod-site, zeoapp, zeobroadcastingstudio. In each, the source is the ruleset v13 picks.
- 11 are EFFECTIVE-BLOCKING no-council/approve-check: zeo-site, zeoarchitect, zeobroadcastingstudio-assets, zeoconnect, zeocouncil, zeomessenger, zeonewsroom, zero-employee, pomar, zeocore, zeocreator.
- Every pull_request rule has require_code_owner_review false and required_review_thread_resolution false. allowed_merge_methods includes "merge" everywhere (profrod-site also allows squash and rebase).
- So effective-now BLOCKING before apply is expected on every repo. Only the post-apply line is the gate.

Simulation: v13 FILTER applied to the live picked ruleset, then rules tagged with their source and fed to EFF:
- zeoconnect 22338700, org-profrodai 21196781, zeocore 21196828, profrod-site 21196784 and zeoapp 23681818 all give EFFECTIVE-OK.
- Existing CI is kept: zeo/15368; zeo and verify-all/15368. strict and do_not_enforce_on_create are unchanged.

P3-1: on the CREATE path (zeocouncil and zeo-site, which have no effective rules today, protected=false), plan prints no effective-now line. That's harmless today, since there are 0 rules from any source, but asymmetric.
P3-2: a post-apply EFFECTIVE-BLOCKING or READFAIL is printed but still counted in done=. RESULT can say failed=0 with a blocking repo. Either count it into bad, or have the operator read every post-apply line. The run is attended, so this doesn't block.
INFO-1: rules/branches reports rulesets only, not classic branch protection, so "all sources" means all ruleset sources. Classic protection would still surface as mergeable_state != clean at merger :262 (safe refusal). protected=true appears only where rulesets exist.
INFO-2: rules/branches is paginated (30 per page). Today n ≤ 4.
INFO-3: zeocouncil gold main has NO effective rule today (n=0, protected=false). It is in the default 13, so v13 CREATEs its first ruleset there. zeo-site is the same, but stays out unless named.
INFO-4: strict is true on profrod-site, org-profrodai and zeocore (preserved). With unchanged-base in the merger, a moved base means a re-review, as designed.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-architect-zeo-rules-v13-a6594f56-CONFIRM.md
