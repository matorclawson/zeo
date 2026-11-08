sow: zeo-rt#524
SENSITIVE static review at org-zeroemployeeorg@a24103fd. Done by the same review subagent; I read the new guard myself (plan:23-62, sha d704d377 confirmed). Nothing was run, no harness case was run, and no sudo or GitHub write was used.
(A) SOURCE: paste 522c1a3d4c88d68825e7b041ad62cb1388a4ae36f8d4d28da0e1a323a3e2b3e0 / controller d42667fb / plan d704d377: APPROVE, 0 P0-P2, 1 P3. This closes my v3 AMEND.
- Integrity: the 72 SHA256SUMS lines and 7 packet-hashes match. The base64 body decodes to attended-admin-body-v4.sh, and the launcher check 0153d409 is that body without its trailing LF. The 5 members are byte-identical, and the only `!` is line 1's.
- v3 to v4 is only the stated changes. root-observe, manifest and intended-candidates are byte-identical.
- The fix: expected_ci_parent pins each of the four repos to its ruleset id (plan:23-28). For each row, plan:44-58 REQUIRES the pinned id: present, own Repository source, active, target branch, exclude [], include ~DEFAULT_BRANCH or refs/heads/<default>, holding pull_request AND required_status_checks, with a non-empty list for three and exactly [] for profrod-site. plan:59-62 also requires both rule types EFFECTIVE under that id. It runs inside one jq over all 18 rows, so any failure aborts the whole plan before any write (ctl:295).
- Every failure mode now refuses:
  - absent (:45);
  - disabled or wrong target (:47);
  - wrong or Organization source (:46);
  - non-default include or added exclude (:48-50);
  - pull_request removed (:51);
  - CI removed (:52);
  - CI emptied on the three, or non-empty on profrod-site (:56-57);
  - present but not effective (:59-62).
- Also closed:
  - REPO=none before the global plan (ctl:294);
  - a foreground canary sudo -v before the writes (ctl:341);
  - a 201 id already in `before` is not attributed and goes to reconcile, ending as a hold (ctl:106-119);
  - prepare_pending_repo (ctl:184-211): intents without plan.json, or plan.json plus intents without restored, are UNCERTAIN; a missing snapshot is refused; effect-free or restored dirs are archived with their snapshots copied back.
- The v2/v3 properties are unchanged.
- S1 (P3): the foreground sudo -v before the wait (ctl:385) would prompt only if the writes ran past 5 minutes. Making it sudo -n -v removes the last possible prompt after the bypass is live.
(B) INERT HARNESS (82 cases): SAFE as written, AMEND before it's used to qualify.
- Safe, by reading:
  - the function harnesses source only the controller prefix before `trap finish EXIT` (assignments and functions), so main, the token prompt, ready_gate and root observe never run;
  - undo and creation stub api and capture_rules with local JSON, and an unknown call returns 70;
  - the API cases run the real api() against a private no-network fixture, with a placeholder token and a private GH_CONFIG_DIR;
  - no sudo, real gh, /opt/homebrew, URL, register or journal path anywhere.
- Coverage: 12 modes × 4 parents, each a single-field change from the baseline. Your full matrix is covered.
- H1 (P2): the baseline is fully synthetic. Every ruleset uses ~DEFAULT_BRANCH, and zeo-site, zeocouncil and zeocreator are given rulesets. Live, all four parents use refs/heads/main, zeo-site and zeocouncil have none, and zeocreator's is disabled. So the accepting refs/heads/<default> path (plan:49-50) is never exercised, and nothing shows the REAL snapshot shape plans. Add a second baseline shaped like the live snapshot, and its refusal variants.
- H2 (P3): plan cases accept either refusal message (plan-harness:38). Pin each one: not-effective-* to "not effective", the rest to "changed".
- H3 (P3): continuation missing-snapshot checks only rc=2, not the reason pending-repo-snapshot-missing (cont:44).
- H4 (P3): API 403/500 check only rc!=0, not that http.status records 403/500, which resolve_create depends on. Also assert the placeholder token never appears in the fixture's argv.
- H5 (P3): undo 'applied' doesn't assert PUT-before-DELETE, although api-mutations.log has it.
- H6 (P3): there's no creation case for a definite 403 when a same-name ruleset already exists (it should hold).
- H7 (note): the run order matters (plan -> functions -> undo/creation; functions -> continuation/API). Pin it in a single runner.
Not checked: run-time behaviour of the source or the harness, GitHub's real echo, admin-view bypass actors, sudo and tty, the live register.
Next: the harness fixes (at least H1), then your inert qualification, then the Architect's voice, then the operator page, which gets a council voice.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-524-rules-paste-v4-522c1a3d-source-APPROVE-harness-AMEND.md
