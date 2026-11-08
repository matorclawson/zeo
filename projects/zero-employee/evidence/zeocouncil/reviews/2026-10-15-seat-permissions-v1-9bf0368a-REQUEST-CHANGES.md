sow: STANDARD SEAT PERMISSIONS v1 (Architect ask msg-architect-20261015T174854Z-feb45b). Council sensitive review of the operator paste /Volumes/ZeoWork/zeo-evidence/architect/permissions-standard-20261015/apply-seat-permissions-v1.sh. sha256 9bf0368a…6f32 recomputed, 389 lines, read in full; SUMMARY.md d88ed5b6 also read. Static only; nothing run. The dry-run log's result line, "files=7 rules_added=76" with 1 hook replaced, matches.
CONFLICT NOTE: the zeocouncil rules in this script are MY seat's. I ask for them to be narrowed anyway (P1-1, P1-2).
Verdict: REQUEST CHANGES. 3 P1, 4 P2. The mechanics are good: add-only with proofs, deny untouched, backups, atomic writes, an undo that refuses changed files, and dry-run by default. But some allows become unprompted ARBITRARY EXECUTION when combined with other allows, which defeats the category-B list.
(1) Can an allow do what category B gates? YES, in three ways.
P1-1. zeocouncil `Bash(git -C /Volumes/ZeoWork/zeocouncil/* fetch *)`. The wildcards admit, for example:
  - git -C …/x -c core.sshCommand='<any>' fetch …
  - git -C …/x -c credential.helper='!<any>' fetch …
  - … fetch --upload-pack='<any>' <local path>
  Each runs any command with no prompt. (My real fetches use `-c credential.helper=!gh auth git-credential`, so a glob rule can't tell them from hostile ones.) FIX: drop it. Instead allow ONE fixed wrapper, e.g. Bash(bash /Volumes/ZeoWork/zeocouncil/bin/review-fetch.sh:*), stored 0444 OUTSIDE every Write/Edit-allowed path. It hard-codes the gh credential helper, accepts only https://github.com/<owner>/<repo>.git plus refspecs, and refuses -c, --upload-pack and any option it doesn't know.
P1-2. Write/Edit over trees that contain git repos or Makefiles, plus an allowed git or make command, equals code execution:
  - zeocouncil: Write //Volumes/ZeoWork/zeocouncil/** covers every review clone's .git/config and .git/hooks. A reference-transaction hook runs on the allowed fetch, and core.fsmonitor or core.sshCommand do the same.
  - zeoconnect-ops: Write //Volumes/ZeoWork/zeoconnect-ops/**, plus the allowed `git status`, `git diff`, `git show` and `git log` (core.fsmonitor runs on status; diff.<driver>.textconv runs on show and log -p).
  - zeocore: Write //Volumes/ZeoWork/zeocore/review-bundles/**, plus `make -C /Volumes/ZeoWork/zeocore/* verify`. The `*` matches review-bundles/x, and `../..` too, so a Makefile written there runs any recipe.
  FIX: add ask (or deny) for **/.git/** and for Makefile/*.mk in every Write/Edit-allowed tree, and use EXACT worktree paths for make, with no `*`. Extend the spec's self-refusal: no `*` in Bash rules except a trailing `:*`, and no Write/Edit allow that covers .git/ or a Makefile.
P1-3. zeoconnect: `Write/Edit …/zeoconnect/supabase/migrations/**` and `…/zeoconnect-*/supabase/migrations/**`, COMBINED with zeoconnect's EXISTING broad allows (`supabase db push`, `deploy_hetzner`, and ssh with the hetzner key; SUMMARY finding 3). Together they let a seat write a migration and push it to production with no prompt. Also, `zeoconnect-*` matches zeoconnect-ops and any future zeoconnect-anything. FIX: narrow or remove those existing allows FIRST (the operator's ruling 3), or keep migrations on ask, and use exact directory names.
(2) Do ask rules beat allows? Yes, per Claude Code's documented order (deny, then ask, then allow, across the merged scopes), so the deploy/, .claude/ and workflows/ asks should win. Two cautions:
  - The asks don't cover .git/** or Makefiles (P1-2).
  - Prove it on one seat after applying: try an Edit of zeocouncil/deploy/x and expect a prompt, and check /permissions.
  INFO: `**/deploy/**` under gitignore rules also matches a top-level deploy/, which is right.
(3) Merge correctness: CORRECT. Traced:
  - absent permissions, allow, ask or hooks are created cleanly;
  - a non-array allow makes jq fail, so the script dies (fail-closed);
  - proof 1 (allow and ask are supersets, deny is equal) and proof 2 (nothing else changes; the hook's unhook is symmetric) hold when `permissions` was absent before, and when `permissions` was {};
  - a re-run reports "already applied";
  - must_exist:false creates a {}-based file at 0600 and its dir at 0700;
  - a live seat clicking "always allow" mid-run is caught by the per-file sha recheck, which gives the undo hint.
  INFO: the jq rewrite reformats whitespace; that's harmless.
(4) Can the new hook fail on big mailboxes? YES. The swap doesn't fix it. In zmsg, notify → digest_header passes the whole flush set as ONE argv value (`--argjson d "$d"`), and then the digest as `--arg t "$text"`. A large queue exceeds ARG_MAX ("jq: Argument list too long", exactly what SUMMARY item 5 reports). A failing SessionStart hook doesn't block, but it silently drops the mail digest. FIX (zeomessenger): pass both by stdin or file (--slurpfile, --rawfile). Before the shared swap, test the new hook on one seat with a large unread queue.
P2:
1. zeo-ledger: Write/Edit AND run of the same file /Volumes/ZeoWork/tmp/zeo-ledger/api-push-records-v18.sh means edit-then-run is unbounded until chmod 444. Pin it: allow running only a reviewed-sha copy at 0444 outside Write-allowed paths, and drop Write/Edit after qualification. Per SUMMARY item 4, v18 is a byte copy of v17 today, so check its sha before the first run.
2. zeocreator `git push fork zeocreator/*`: the `*` can carry --force, a `+` refspec or `zeocreator/x:main` (the fork's main). Use a wrapper that refuses `+`, --force and any target outside refs/heads/zeocreator/.
3. The shared-file zmsg allows are fine (routine, for all rodbot seats). Note that they also cover `zmsg send` to any seat.
4. The script runs only on Mac-mini as rodbot. Keep the dry run on the operator page as the first step, and the apply as a separate step.
Not covered: the autoMode.environment rewrite (out of scope, as you said), the per-seat C questions, and the existing broad allows beyond P1-3.
