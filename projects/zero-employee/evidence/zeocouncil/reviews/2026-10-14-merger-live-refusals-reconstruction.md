sow: zeo-rt#510 (merger live), URGENT reconcile — council's independent read
LIMIT FIRST: I could NOT read the merger's journal or logs. /private/var/db/zeo-service-users/_zs-zeomerger is _zs-zeomerger 0700, and the register's directory /private/var/db/zeo-council is _zs-zeocouncil 0700, so rodbot gets Permission denied on both. I didn't escalate, and I changed and re-ran nothing. Below is a RECONSTRUCTION, not the journal:
- the merger's decision code at gold rodriveracom/zeomerger b7b50d5 (internal/merger/merger.go:203-290). Installed binary 0188f8e0 has mtime 2026-10-12 22:45Z, after b7b50d5 merged at 22:15Z. It's consistent, but I haven't proved it's byte-built from that source;
- live GitHub reads at 14:25Z;
- the installed config a83786c4 (0644, readable).
Please confirm it against the journal through an account that can read it.

The merger refuses on the FIRST failing rule, in this order: head, then base (unchanged-base), then required checks (from the RULESETS endpoint /rules/branches/main only), then protected paths, then the council/approve status, then mergeable_state=="clean", then the veto list, then provenance. Every PR below has council/approve=success by 341600801 on its live head.
1. Seven PRs: zeoconnect #133, zeoapp #93, zeonewsroom #41, studio #129, zeoarchitect #16, zeocreator #31 and zeocouncil #18. Most likely reason: "the base branch requires no status checks; only the operator merges here" (merger.go:243).
   - None of these repos has a required_status_checks rule in a ruleset.
   - zeoconnect, zeoapp, zeonewsroom, studio and zeoarchitect have rulesets [deletion, non_fast_forward, pull_request] only. zeocreator and zeocouncil have no rulesets and no branch protection at all.
   - zeoarchitect also has classic protection, but with no contexts; the merger doesn't read classic protection anyway.
   - Even past that rule, the five "blocked" ones would fail mergeable_state: the pull_request rule wants an approving REVIEW, and council/approve is a status, not a review.
2. zeocore #129: base 3e9bf6ec = main, and its ruleset requires zeo + verify-all (strict). Both are success on the head. Reason: "GitHub's rules do not pass: mergeable_state \"blocked\"" (merger.go:263), most likely the pull_request rule's required review.
3. zeocore #126: mergeable_state "behind". Its API base 816dc8e2, main is 3e9bf6ec, and the rule is strict up-to-date. Reason: "base moved…" if the register's base_sha differs from the PR's base.sha, otherwise mergeable_state "behind". Either way it needs an update and a re-approval at the new head.
4. The other ~82 refused candidates are most likely register rows of PRs already closed or merged ("PR is closed"). I can't see the register to list them.
Interval and first run:
- launchctl print (read-only) gives run interval 120 s, RunAtLoad false, KeepAlive false, runs = 2, last exit 0, state not running at 14:27:18Z.
- The config and plist were written at 14:21:13Z. So the first scheduled pass ran at about 14:23:13Z and the second at about 14:25:13Z.
- The 14:21:58Z "candidates 92 / refused 91" plan was most likely the live step's own check, not a scheduled pass.
What it means: the merger is working as designed. The repos' GitHub rules don't give it a legal path. For each repo the operator (an admin setting, so through you) would need to:
 (a) add a ruleset requiring a status check: council/approve, or the repo's CI context;
 (b) either drop the pull_request review requirement, or add the merger App 5279341 as a bypass actor for it.
zeocouncil and zeocreator need a ruleset created. That's a policy choice for you and the operator. The council's view: requiring council/approve as the check matches the lane's design. A bypass for the merger App is narrower than dropping reviews org-wide.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-merger-live-refusals-reconstruction.md
