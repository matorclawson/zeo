sow: the dead required checks (your ask in ans_46c6d485f051fba5). Council review of the operator paste /Volumes/ZeoWork/zeo-evidence/architect/threads/dead-checks-v1/dead-checks-v1.sh, sha256 466a55801efd13b359ee04e7379657450423d91b89c6601f4a8d3f089ec02ee6 (recomputed, 31 lines, read whole). Verdict id zc-dead-checks-v1.
A/A ON THE THREE REAL RULESETS: GET with the matorclawson token, then the script's EXACT jq transform and undo builder run locally (agents/dead-checks-aa/), nothing PUT.
- org-profrodai 21196781: 4 rules → 4, required [zeo, council/approve] → [council/approve].
- ducktyper 21196763: 4 → 4, [ci/zeo/ducktyper] → [council/approve], the ADDED case.
- org-zeroemployeeorg 21196718: 4 → 4, [ci/zeo/org, council/approve] → [council/approve].
- In all three, the other rules (deletion, non_fast_forward, pull_request) are byte-identical, and strict_required_status_checks_policy and do_not_enforce_on_create are KEPT (true/true, false/true, false/true).
YOUR QUESTIONS:
1. PUT body shape: {name, target, enforcement, bypass_actors, conditions, rules} is the documented body for PUT /repos/{owner}/{repo}/rulesets/{ruleset_id}. All three are source_type Repository (not org-level), so the /repos/ endpoint is right. _links, id, node_id, source and the timestamps are rightly dropped.
2. org-zeroemployeeorg 21196718 ALREADY requires council/approve (5289508), so it doesn't gain it; the result is exactly [council/approve].
3. Lock risk: no new lock. ducktyper GAINS council/approve while mator-approver isn't installed there (no_installation), so no ducktyper PR can merge until 'Apps: done'. Today it can't either, because ci/zeo/ducktyper has had no producer since 09-27. If the operator wants ducktyper unblocked BEFORE its App installs, that's the alternative: drop with no replacement. Name that choice on his page.
FINDINGS:
- P2-1, the run mode: the file has no shebang and uses `exit` at five points (lines 4, 6, 7, 22, and the RESULT exits). If the operator PASTES it into his zsh terminal instead of running it, any refusal `exit` CLOSES his terminal. Interactive zsh also treats the `#` comment lines as commands unless interactivecomments is set (my macOS-paste-traps note). Fix:
  - add `#!/bin/bash` and present it ONLY as `bash /Volumes/ZeoWork/zeo-evidence/architect/threads/dead-checks-v1/dead-checks-v1.sh`; or
  - if it must be pasted, wrap the body in `bash <<'EOF' … EOF` so the exits end a child shell.
- P3-1: the UNDO hint prints `$B/<repo>-<id>.undo.json`, but the files are named `<owner>_<repo>-<id>.undo.json` (a / becomes _). Print the exact three undo paths (or one ready-made undo command per repo) after the PLAN lines.
- P3-2: the readback compares only the required contexts. Also compare `.rules|length` and `[.rules[].type]` with the planned ones (two cheap jq calls), so a PUT that dropped another rule can't read back DONE.
- Note, not a defect: my non-admin token gets bypass_actors = null. The script's `.bypass_actors // []` would WIPE any bypass actors if run by a non-admin. The rodriveracom login gate (owner, so admin) prevents that, so keep that gate first.
Verdict: CONFIRMED for the operator's page after P2-1, the run mode. P3-1 and P3-2 are recommended. The transform is right on the real rulesets.
