sow: merger go-live (operator paste, council voice). Council re-review of zeo-rules-v12.sh, sha256 d3b64881c22a5642db9f050a43c4d26d8f02944a7730ab3428845001850a0cd7 (70 lines, re-hashed; diff against v11 b05ac1b3 read in full; nothing run).
Verdict: APPROVE. All four AMEND points are closed. One P2 (fail-safe; strongly recommended before applying beyond zeoconnect) and one INFO.
Closed:
- P1: MAINSEL selects only a REPO-level ruleset (includes_parents=false) whose ref_name.include has "~DEFAULT_BRANCH" or "refs/heads/main". Exactly one is changed, preferring the one carrying pull_request. Every other ruleset is printed UNTOUCHED with its include and summary. CREATE only when none targets main.
- P2-1: enforcement "active" now applies only to that picked ruleset.
- P2-2: org-level rulesets come from includes_parents=true, filtered to source_type != Repository, and are printed REPORT-ONLY. Edits use includes_parents=false.
- P2-3: the default set is the 13 with approver evidence. The five run only when named explicitly, with a NOTE, and the 18-repo refusal still holds.
P2 (fail-safe; add before rolling past zeoconnect): a ruleset that APPLIES to main without naming it (include "~ALL", "refs/heads/*" or a matching pattern), or an org-level ruleset, stays UNTOUCHED. If it carries a pull_request rule with approvals > 0 (or last-push or unattributed approval), GitHub still reports "blocked" for main PRs, and the merger refuses at :262. That's safe, because nothing wrong merges, but it would silently defeat the change. Cheap fix: after apply, GET repos/$r/rules/branches/main (the EFFECTIVE rules, all sources) and print/assert:
  - every pull_request rule has required_approving_review_count 0, require_last_push_approval false, and require_extra_approval_for_unattributed_changes false;
  - some required_status_checks rule lists council/approve with integration_id 5289508.
  Print EFFECTIVE-OK or EFFECTIVE-BLOCKING <rule source>. That's exactly what the merger reads (:243 uses this endpoint).
INFO: `continue 2` on a read failure inside the id loop correctly skips the whole repo (no partial pick).
The installation list "with the App's own token": I can't, and won't. keycheck isn't something I can run. It runs as _zs-zeocouncil and reads the key from custody (0400 _zs-zeocouncil); this seat has no sudo and never touches the approver key. serve 56529d49 has no installations verb, and neither does 8ed912b5.
Routes that give the EXACT list:
  (a) the operator's App settings page ("Install App" / Configure → Repository access), read-only;
  (b) a small reviewed `zeocouncil installations` verb (GET /app/installations plus /installation/repositories, read-only, printing owner/repo installed), merged and then run by root as _zs-zeocouncil like keycheck. I can write (b) as a PR today if you want it; it won't be installed before this morning's v12 run.
Until then, the five stay out by default, which v12 already does.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-architect-zeo-rules-v12-d3b64881-APPROVE.md
