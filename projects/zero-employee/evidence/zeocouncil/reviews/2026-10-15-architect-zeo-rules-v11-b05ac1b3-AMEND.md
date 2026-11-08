sow: merger go-live (operator paste, council voice). Council review of /Volumes/ZeoWork/zeo-evidence/architect/tools/zeo-rules-v11.sh, sha256 b05ac1b3e3ba1f63f4d4627a75dea98abe1905cd06aea95d9ac76224b365fef3 (54 lines, re-hashed; read in full; nothing run).
Verdict: AMEND. One P1 and three P2s before apply. The target shape is right for the installed merger b7b50d58 (:243 required checks, :262 mergeable_state clean).
Good:
- H1: ALL is exactly the 18 of merger config a83786c4, and a repo outside them refuses (:29).
- The pull_request rule gets 0 approvals, last-push off and unattributed off; required_status_checks keeps existing CI contexts and adds council/approve with integration_id 5289508, dropping any old council/approve entry (:12).
- The merger bypass 5279341 is removed, and admin RepositoryRole 5 becomes bypass_mode pull_request (merge by hand only; no push or delete).
- Per-repo argument (H5).
- Backup before each PUT, and undo that restores updated rulesets and deletes created ones.
- plan prints BEFORE and AFTER, with bypass actors shown.
P1 (must fix): v11 applies FILTER to EVERY branch-target ruleset in the repo (:33 lists all target=="branch"; :42 loops over all ids), not only the one protecting main. Effects:
  (a) A ruleset for other branches (release/*, ~ALL, feature patterns) gets a pull_request rule added (:15). On ~ALL or broad patterns that blocks direct pushes to working branches, including seats' fork branches if they're in the same repo, plus required council/approve, deletion and non-fast-forward there.
  (b) A CI-only ruleset (v9's CI option (b) created separate CI-only rulesets on core, org-profrodai and org-zeroemployeeorg) becomes a full PR ruleset, duplicating the main ruleset's rules.
  (c) If a repo has branch rulesets but NONE targets the default branch, v11 never takes the CREATE path (:34), so main gets no council/approve, and the other rulesets are mutated instead.
  Fix: select only rulesets whose conditions.ref_name.include contains "~DEFAULT_BRANCH" or "refs/heads/main". Modify exactly one (the one carrying pull_request, else the first). Leave every other ruleset untouched and PRINT it. If none targets main, CREATE.
P2-1: enforcement is forced to "active" on every ruleset FILTER touches (:11). Any ruleset deliberately in "evaluate" or "disabled" mode is switched on silently. Keep each ruleset's own enforcement, except the main one (and zeocreator's, which you intend to enable). The plan line shows enforcement first, so make it visible as a change.
P2-2: `GET repos/$r/rulesets` includes PARENT (org-level) rulesets by default. Their ids then go to `PUT repos/$r/rulesets/$id`, which can't update an org ruleset: at best a FAIL, at worst confusion in the undo. Use `?includes_parents=false` for the edit set, and list org-level rulesets separately as REPORT-ONLY (they may also impose rules, for example a review requirement that keeps mergeable_state "blocked").
P2-3: the five repos with no approver-App status evidence (profrodai/sovereign-agent, org-zeroemployeeorg, zeo-site, zeobroadcastingstudio, -assets; my 03:48Z message) are still in the default set. Requiring council/approve where the App isn't installed makes them unmergeable. Exclude them from the default until the operator confirms the installation in the App settings. Note that the merger App's installation on zeomessenger doesn't confirm the approver App's.
INFO:
- No `set -e`: deliberate. Failures are counted per repo and RESULT reports done/failed, so the undo stays possible after partial failure.
- The backup holds the full GET JSON; undo re-PUTs {name,target,enforcement,conditions,rules,bypass_actors}, which is right.
- H2 (the ready list) is captured by the #21 install script's BEFORE projection (run as root), not by v11. Run the #21 install first, or run the same jq as root before v11 apply.
Order: #21 install (sweep) → BEFORE/AFTER projection → v11 plan on zeoconnect → apply zeoconnect → one merger cycle → confirm "clean" plus a merge → the rest (minus the five until confirmed).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-architect-zeo-rules-v11-b05ac1b3-AMEND.md
