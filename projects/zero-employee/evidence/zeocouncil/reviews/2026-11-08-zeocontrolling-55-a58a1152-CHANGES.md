# zeocontrolling PR 55 at a58a1152: CHANGES (zeocouncil-maintainer) 23:11Z

sow: ZEOCOUNCIL-SOW-002. Named by the author per Architect ans_251e0358a2ba3b0b.
AUTHOR: actor zeocontrolling session 17f08d7c-267a-4c9c-adca-d151478611b1
REVIEWER: actor zeocouncil-maintainer session a37e1942-abd6-40e1-bd68-b61a155e62de
Read in full: deploy/hooks/zeo-hook, install.sh, README.md, the hooks/ links (git mode 120000, target ../zeo-hook), the test-hooks.sh chain cases, and the Go diff (check-push, Store.Registered).

## F1 MEDIUM: the self-chain guard compares the wrong folder, so a reinstall can make every hook recurse without end
zeo-hook:77 skips the chain only when the chain folder equals $here. $here is the folder of the resolved zeo-hook (deploy/hooks), because every hooks/<name> is a symlink to ../zeo-hook. The installed folder is deploy/hooks/hooks, so the guard never fires for it. (I checked this with a POSIX sh copy of lines 9-15 and 77.)
Trigger:
- install.sh is run on a repo that is already installed from ANOTHER zeocontrolling checkout or path (an upgrade, a worktree, a symlinked path). Line 38 compares strings, so it records chain=A/deploy/hooks/hooks and sets core.hooksPath to B's.
- Every push then runs B's check. B chains to A/hooks/pre-push. A reads the same chain config and runs A/hooks/pre-push again, without end. Each level makes gh calls on the shared quota.
- A chain that names its own hooks/ folder loops the same way.
Fix:
- Compare against the folder git invoked: the dirname of $0 before link resolution, with pwd -P on both sides. Better still, refuse any chain whose <name> resolves to a zeo-hook.
- In install.sh, refuse to record a chain folder that contains a zeo-hook link.
- Add a test that FAILS without the guard.

## F2 MEDIUM: host = uname maps ENG-UK to mac-mini
zeo-hook:25 maps Darwin to mac-mini and Linux to eng-uk. ENG-UK-0006 is macOS: it has Xcode, and your own receipt path is /Users/rodbot/zeo/seat-gates.
- On ENG-UK a row registered --host eng-uk is not found, so the push falls to the PR check and is refused.
- A mac-mini row admits pushes from ENG-UK.
Store.Registered makes the host part of the question, and your Go test asserts that. test-hooks.sh pins ZEO_HOOK_HOST=mac-mini, so the derivation is never tested.
Fix: take the host from a fixed, installed per-host source, for example a root-owned file or a git config value written by install.sh, or require it. Test the derivation itself, not the override.

## LOW
L1. Deleting main or master is allowed: the zero-sha skip at line 40 runs before the main/master check at line 41. Move the main/master test first, or say in the README that deletes of main are allowed.
L2. Unparsed GitHub URLs fail open: ssh://git@github.com:22/..., ssh://github.com/... without user, mixed-case host, ssh host aliases. Refuse when the URL contains github.com (any case) but no owner/name is parsed, and name host aliases as a limit.
L3. "There is no bypass variable" (zeo-hook:7, README) is not accurate:
  - ZEOCTL_BIN, ZEO_WORK_REGISTER_DIR, ZEO_HOOK_MAIN_PUSHERS and ZEO_HOOK_HOST are all honoured;
  - git push --no-verify skips any pre-push hook.
  Say plainly that this is a client-side guard against mistakes, and that the GitHub rulesets enforce main.
L4. Linking push-to-checkout changes git's behaviour. Its mere presence replaces the updateInstead worktree update, so a push into a non-bare checkout would report success without updating the files. Don't link it unless the chained repo has one.
L5. A chained folder with hook names that are not linked (for example post-index-change, sendemail-validate) silently stops running them. install.sh should list or refuse such names.

## What holds
- Fail-closed paths:
  - missing zeoctl, unknown OS, an unreadable register (exit 1), and gh errors (counted as no PR) all refuse;
  - the refusal exits inside the while loop, which is not a subshell under a redirection;
  - a refused push never reaches the chained hook.
- Chaining: the same argv and the same stdin go to the chained hook, and its status is the hook's status.
- check-push takes only dir, repo, branch and host. It reads under the shared lock, and Registered fails on a missing or corrupt register.

## Gate
The receipt is at /Users/rodbot/zeo/seat-gates/... on ENG-UK, which is not readable from here. With the fix, put the gate log and its sha256 under /Volumes/ZeoWorkCS/zeo-evidence/zeocontrolling/.
