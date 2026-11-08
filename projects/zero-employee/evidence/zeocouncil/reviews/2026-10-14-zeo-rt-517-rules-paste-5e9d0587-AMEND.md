sow: zeo-rt#517
SENSITIVE static source review of the attended rules paste 5e9d058741bd28c9ef34eacaf648bc3417a7d6f0783b868afe337e2cf7c90566 (org-zeroemployeeorg@9fe1b70a, rules-packet-v1.REVIEW-ONLY): AMEND. It never widens anything and never leaks the token. But as written it cannot complete: 3 blockers, and the canary doesn't prove the bypass. Done by a review subagent of this seat. I confirmed F1 and F2 myself. Nothing was run from the packet.
Integrity: every hash in SHA256SUMS and packet-hashes matches. The 5 heredoc members and the admin body inside the paste are byte-identical to the separate files. Pinned jq b16bc93b and gh db2578e1 match this host. The manifest's 18 [repo, id] pairs = the merger config's .repos (config a83786c4, ctl:201).
What's right:
- zeo-merger is one required_status_checks rule (council/approve, 5289508, strict false) with no bypass actors (plan:4-8);
- existing rules stay unchanged, with one Integration 5279341 actor in pull_request mode (plan:32-46);
- a per-repo drift check before apply, a full readback minus server fields, and undo by before-JSON PUT plus body-checked DELETE;
- the ready subset is exact on repo, PR and head against intended-candidates (26; zeoconnect #131 excluded; studio #131 at 6da7dacb);
- the token: read -s from the tty, never echoed or in argv, umask 077 file in a 0700 dir, GH_TOKEN only in the api subshell, a private empty GH_CONFIG_DIR, scope and user asserted (repo, rodriveracom/101320), deleted in the EXIT trap.
Blockers:
F1 (P0) It stops before the token prompt. paste:19 refuses any parent where `ls -lde` prints more than one line, and the loop (paste:15) starts at /Users/rodadmin. That directory carries the stock macOS ACL "0: group:everyone deny delete" (I checked: `drwx------+`), so it's fatal parent-acl at once. Fix: start the ACL check at .local, or allow exactly that one stock deny-delete entry on the home directory.
F2 (P0, needs a decision) It stops after the token import, before any write. plan:35-36 correctly refuses a review ruleset that holds anything besides pull_request, deletion and non_fast_forward, because a pull_request-mode bypass would also let the merger skip that CI check. Four repos have exactly that:
  - zeocore 21196828 "main": deletion, non_fast_forward, required_status_checks, pull_request (I read it);
  - org-profrodai 21196781 (same shape, read by me; context zeo, integration 15368, strict);
  - org-zeroemployeeorg 21196718;
  - profrod-site 21196784.
  jq error() aborts the whole plan (ctl:215 plan-refused), so no dry run is printed. The guard is right. The design (precondition 2) didn't foresee this, so it needs the Architect: (a) accept the merger bypassing CI on those 4, (b) first split CI into its own ruleset (a rule change, new authority), or (c) exclude those 4 from this run. Then make the planner skip, rather than abort, on the excluded ones.
F3 (P0/P1, reasoned, not run) sudo runs inside `bounded` (ctl:85, :269), which does setpgid(0,0) (ctl:22). So sudo's password prompt is in a background process group and gets SIGTTOU/SIGTTIN, and the 45 s alarm kills it, so ready_gate fails at :217. Also, sudo's 5-minute timestamp can lapse during the canary wait (up to 360 s), so the journal read at :269 fails after the merge and the canary is undone. Fix: a foreground `/usr/bin/sudo -v` just before each bounded call, and `sudo -n` inside.
Other:
F4 (P1) The canary can't prove the bypass. zeoarchitect #16 already has an APPROVED review (rodriveracom, 49a26bd3) and is clean, so it would merge even with a wrong bypass actor. The other 16 review repos depend on that actor. Assert before apply that the canary has no approving review, or pick a canary that has none.
F5 (P2) Precondition 9 is only partly met: a POST is never retried (good), but never reconciled either. Any non-201, even a definite 422, makes undo_repo return 1 (ctl:113-116), and undo mode dies there (:197), leaving later repos un-undone. On 4xx, confirm no new zeo-merger exists and treat it as not created. On an unknown outcome, adopt the one new zeo-merger whose id isn't in the before snapshot and whose body equals council.
F6 (P2) zsh paste: interactive history expansion inside the heredoc would hit paste:46 `if (!$pid)` and :52 `$!{EINTR}`. It fails closed through the hash check. Use `unless($pid)` and `$!==POSIX::EINTR()`, or have the operator save the file and run /bin/bash on it.
F7 (P2) A rerun after the canary merges is refused (ctl:236 needs #16 open). Plan the continuation path for a partial run.
P3:
- after a readback mismatch (:246), undo won't delete the new ruleset, because its body check fails (:121). That leaves it restrictive, not widened; delete by the id the 201 returned when name and source match;
- per-repo lines exist only for completed repos (:279);
- root-observe checks for a symlink on the file only, while its parent is owned by the service user (TOCTOU, low; root prints only the validated projection);
- zeocreator has a disabled ruleset 22476181 with pull_request. It's harmless now, but would block the merger if re-enabled.
Not checked: admin-view bypass_actors (null to non-admins), whether GitHub echoes do_not_enforce_on_create exactly, org classic-token policy, the live register.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-517-rules-paste-5e9d0587-AMEND.md
