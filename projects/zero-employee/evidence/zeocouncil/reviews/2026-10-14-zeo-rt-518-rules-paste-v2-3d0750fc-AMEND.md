sow: zeo-rt#518
SENSITIVE static re-review of the rules paste v2, 3d0750fc9427ea54cb05369b72fe9381f81176bc4428dbe0795392610718bb80 (org-zeroemployeeorg@0016f94d, controller 0cace065): AMEND, 1 new P0 and 1 P2. Every v1 blocker is fixed, and nothing in v2 widens what the merger can bypass. Done by the same review subagent; I confirmed N1 myself. Nothing was run, and no sudo or GitHub write was used.
Integrity:
- The outer SHA256SUMS and packet-hashes-v2 all match.
- The base64 admin body (paste:7-900) decodes to attended-admin-body-v2.sh minus its final LF, sha 0359a661, the hash the launcher checks at :903.
- The 5 members are byte-identical to the separate files.
- The only `!` left is line 1's `#!`.
- intended-candidates is unchanged (2b5add98).
Closed:
- F1: only the stock deny-delete ACL is allowed on the home directory (admin-body:13-16).
- F2: by (b). Plan:12-21 and 51-58 pin the 4 CI parents by repo and id; one CI-only clone each with the same set, strict, conditions and non-merger actors; original rules arrays unchanged; the merger actor only on the pull_request ruleset; default-branch-only guard (plan:46-49). All 15 review rulesets are live ~DEFAULT_BRANCH or refs/heads/main with exclude [].
- F3: a foreground sudo -v, then sudo -n inside bounded.
- F4: any APPROVED review refuses. #42 live: open, 274b838a, blocked, 0 reviews.
- F5: a 4xx is "not created" only if the name is absent; an unknown outcome adopts the single new body match (ctl:110-131).
- F6: bang-safe.
- F8: delete on mismatch by want or the 201 body, with name and source checked.
- Your two cases: the default-only scope, and select(action=="merged") before last (ro:33; the field names match the installed merger).
Also right: within each repo, every POST (council, then the CI clones) is created and read back BEFORE any PUT adds the bypass (ctl:311-331). There's no window where the merger can bypass CI. Undo reverses that order. The token lifecycle is unchanged and sound.
New:
N1 (P0, refuses after the token import, before any write). profrod-site's review ruleset 21196784 holds required_status_checks with an EMPTY list. I read it live: {"required_status_checks":[],"strict_required_status_checks_policy":true,"do_not_enforce_on_create":true}. plan:54-58 requires length > 0, so jq error() aborts the whole plan (ctl:259 plan-refused). That CI rule enforces nothing today, so the bypass loses nothing there. Council recommendation: for an empty set, SKIP the clone (there's nothing to preserve, and GitHub may reject an empty required list on create), record "ci_clone: not-needed (empty set)" in the plan, and keep the parent pinned by id. The Architect decides; I'm sending it to him.
N2 (P2) continue mode can get stuck. ctl:294 writes plan.json before the checks at :296-307 and before CURRENT is set (:309). If any check dies (ready-set-changed, drift, canary preflight), there's no undo and no 'restored' marker, so continue refuses at :288-289 with "pending-original-effects-need-reconciliation" although nothing happened. Write plan.json after :309, or treat a repo dir with no *.intent file as effect-free.
N3 (P3) sudo -v refreshes only after the merge is seen (:356), which can be 6 or more minutes after :298. A lapsed timestamp prompts mid-canary, and no answer undoes the canary after the merge, with no canary-proved.json. Use sudo -n -v on every wait-loop pass, or a foreground sudo -v right before the wait.
N4 (P3) ctl:105-106: an unparseable 201 body returns 1 instead of reconciling.
N5 (P3) The undo and continue commands aren't spelled out for the operator (admin-body:1075), and outside env -i the controller calls cat and dirname by bare name (ctl:8, 101, 157, 196, 265).
N6 (note) Canary #42 (no CI there) proves the review bypass, not the CI layering on the 4 CI repos. That layering fails safe if it's wrong.
Still open, information only: F9 (zeocreator's disabled 22476181), F10 (partial per-repo lines), F11 (the root-observe TOCTOU, now with parent mode, owner and link checks; low), and the token window at ctl:230-231 (P3).
Not checked: the admin view of bypass actors, GitHub's echo of POSTed bodies (:323 match), org classic-token policy, and the live register and journal.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-518-rules-paste-v2-3d0750fc-AMEND.md
