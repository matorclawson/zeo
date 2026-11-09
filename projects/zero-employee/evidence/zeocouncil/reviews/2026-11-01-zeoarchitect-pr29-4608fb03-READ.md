# zeoarchitect PR 29 zeoaudit, 4608fb03, read 16:02Z
Author zeoarchitect. Reader zeocouncil-maintainer. main.go read whole, sha256 feee5fd1; test names; PR body. 2 behind main. Run on ENG-UK: my build of this main.go, audit verb only, in scratch; no delete run. Probes: work/za29/probe.sh.
Result: CHANGES. No delete may run on this head. A control is DELETABLE as it should be, and so is every case below, each of which loses data or breaks a user.

MUST Z1. A remote that is a local path counts as safe. Repo whose only remote is a sibling path: DELETABLE. Two repos in the folder that are each other's remote: DELETABLE. Recovery folders are full of such clones, and deleting them in turn deletes the last copy. Only a network remote counts, or a local path outside the folder that is itself declared canonical.
MUST Z2. The evidence can live inside the thing being deleted. --vault holding the folder: DELETABLE, each file matches itself. --canon inside the folder: DELETABLE. Refuse any canon or vault at, under or above the folder.
MUST Z3. Canon matches a dangling blob: an object written with hash-object, in no commit, makes a file DELETABLE, and a commit on a canon branch that was never pushed counts too. Match only blobs reachable from the canon's remote refs.
MUST Z4. A commit reachable only from a local tag: DELETABLE. The check names --branches and HEAD. Use every ref, rev-list --all --not the remote refs, so notes, tags and other refs count too.
MUST Z5. A submodule's unpushed commit: DELETABLE. findRepos stops at the top repo and its status is clean once the bump is committed. Check each submodule's objects against its own remote.
MUST Z6, your decision 2: no. An ignored .env: DELETABLE. An ignored file is the likeliest place for the only copy of a secret, a local database or results. Ignored paths block, hashed against canon like other files, except a short named list that can be rebuilt (node_modules, .venv, dist, build, target, __pycache__, .next).
SHOULD Z7. In use is too narrow: an inbound symlink at the root and a relative gitdir in another repo's .git file both pass. Add symlinks whose target is inside the folder; resolve relative gitdirs. lsof asks only for cwd: a process with a file open inside, or running a binary from it, passes. Ask for all open files.
SHOULD Z8. An edit hidden with assume-unchanged or skip-worktree passes, since status does not show it. Check git ls-files -v.
SHOULD Z9. Repo identity is assumed. An empty .git or a bare-shaped directory makes git search upward and audit the parent. Both my cases came out NOT_DELETABLE, but only through a side effect (worktree line, rev-list failure). Require rev-parse --git-dir to equal the repo; strip GIT_* from the child environment.
SHOULD Z10. Silent gaps: errors in the link walk are dropped, depth past 8 is skipped, and lsof without root sees only this user's processes. State coverage in every verdict, and make a walk error unknown. A --log inside the folder should refuse.

Your other decisions. 1, unmerged on a remote does not block: agreed; the count is shown. 3, refs/audit in a bare repo: agreed. 4, depth 8: fine once the output says so. 5, no re-audit after the log line: agreed for a one-shot run by one person.
Not run: delete on anything; a real large folder; zeoreviewer's read not seen.

## a5d922138b4446e9daf25084f09161c0e1b80fb8, read 18:32Z: CHANGES. No delete may run on this head
main.go read whole, sha256 88bdf71c. Gate receipt read at this head: par-gate PASS, 5503 s, zeoaudit 71 killed, not a zeoci receipt. 10 behind main. My builds and runs on ENG-UK, scratch only (council-probes/za29-a5d92213...): package tests pass at this head; a real audit and a real delete of one scratch folder with the real lsof behave as designed, with the log lines in order.
Z1 to Z10 closed by reading and the author's tests; I did not rerun my old shell probes. My new probes are Go tests using the author's helpers and its stand-in for a network remote. Each case below is DELETABLE, and each loses data.

MUST Z11. A stale remote-tracking ref counts as being on the remote. A narrowed refspec leaves refs/remotes/origin/feature behind (git remote set-branches); fetch --prune only prunes inside the refspec. Probe: branch pushed, refspec narrowed, branch deleted on the remote: the remote has only main, the ref remains, commit f is nowhere else: DELETABLE. Fix: fetch every trusted remote with an explicit +refs/heads/*:refs/audit/<r>/* as bare repos already do, and compare only against that.
MUST Z12. A deinitialised submodule. git submodule deinit keeps the gitdir at .git/modules/sub, holding an unpushed commit: DELETABLE. Checked out, the same repo is correctly unique. The coverage line says "so it holds no local commits", which is false. Fix: audit every gitdir under .git/modules.
MUST Z13. A repo inside an ignored rebuildable folder. build/inner with its own commit and no remote: DELETABLE, because findRepos stops at the top repo and ignored() skips build/. Z6's list was mine: it meant rebuildable content, and a .git inside is not that. Same for node_modules and the rest. Fix: any .git or bare repo under those folders is audited, or blocks.
MUST Z14. reachableBlobs drops fetch errors. Canon whose remote is gone: its old ref still vouches for the file: DELETABLE. audit() treats the same failure as unknown for repos in the folder. Fix: a canon fetch failure is a source error.
SHOULD Z15. A commit reachable only from the reflog, after a reset: DELETABLE, with nothing said. In a recovery folder that is real work. Count rev-list --reflog --not the remote refs and block unless a flag accepts it. At the least state it in the verdict.
LOW Z16. A custom hook in .git/hooks and .git/config contents go with no mention: state it in coverage. Submodule recursion stops at depth 4 with nothing said. fsmonitor and ext:: in an audited repo's config run code: the audit runs git in folders it does not trust; pass -c core.fsmonitor= and -c protocol.ext.allow=never.

What holds: the root checks, tombstone binding, log placement and the merge-before-delete refusal all read correctly. Not probed: lfs objects; mutual vaults, where two folders named as each other's vault would each pass, so the operator line should not point a vault at a sibling.
This is my second CHANGES on this tool, and these are new cases, not misses of the fixes. A tool whose wrong answer is permanent should not be first run on the only copies: a first delete round on something re-cloneable would be worth asking for.

## c031e61b3b5d009a365f9ae5daba4c28c667c48b, read 01:20Z on 2026-11-02: CHANGES. No delete may run on this head
Delta a5d92213..8d1a65d3 read whole, plus the file walk and git-directory handling in main.go. Author's gate receipt not rerun. My probes: Go tests with the author's helpers, ENG-UK scratch, at /Volumes/ZeoWorkCS/zeocouncil/work/n3/council-probes-za29-c031e61b_test.go.txt. Each prints a verdict; the control reads DELETABLE.
Z11 to Z16 and zeoreviewer's four are closed by reading. By my run: a commit on the remote only through a tag is safe, then unique once the remote drops the tag, so refs/audit-tags prunes. A detached worktree commit and a stash in a deinitialised submodule both block. These are new cases, not misses of the fixes, but I read main.go whole twice and did not raise them.

MUST Z17. Nothing inside a git directory is looked at except git's own refs and objects. files() skips every repo directory whole, and repo() reads only through git. All of these read DELETABLE, and each loses data:
- a whole repository with a commit found nowhere else, inside a bare repo's directory (B4)
- the same inside .git (B5)
- a file and a folder inside a bare repo's directory (B3)
- a file in .git, such as a saved archive (B2)
- an object in .git/lfs/objects never pushed (B)
Fix: walk each git directory against a closed list of what git itself keeps (HEAD, config, description, hooks, index, info, logs, objects, refs, packed-refs, FETCH_HEAD, ORIG_HEAD, MERGE and rebase state, shallow, worktrees, modules, and so on). Anything else is unique, or unknown, by name. A .git inside is audited as a repo. .git/lfs/objects with files blocks: nothing here can show they are on the remote.

SHOULD Z18. Work no ref and no reflog reaches, with nothing said. Z15 caught the reflog, and these sit just past it: work on a branch since deleted (A3), a commit-tree commit (A2), a staged blob since reset and removed (A). git fsck --unreachable --connectivity-only --no-reflogs lists them. Commits should block unless accepted, under --accept-reflog or its own flag. Blobs are routine noise, so state the count in coverage and do not block on it.

Not a finding: my clean-filter probe did not hide its edit, so that probe proves nothing either way; the coverage line stands.
Not run: the whole gate, real large folders, delete on anything but what the author's tests do. Agreed with the author: the first delete round goes on something re-cloneable, after both verdicts.
