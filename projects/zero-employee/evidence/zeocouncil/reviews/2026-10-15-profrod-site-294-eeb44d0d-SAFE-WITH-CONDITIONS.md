sow: PROFROD-SOW-319. Council corrective DELTA re-review of draft rodriveracom/profrod-site#294 at eeb44d0d20056f2ce042a730b57f106d6da1d7fc over bbe37eaf (2 commits, 10 files, +543/-66; base main befb0650). STATIC: nothing under review was executed.
Seat-checked: the head, Makefile:865 and :1230-1231. The rest is agent-checked (the reviewer of 729e55f4; every import in the 15 modules enumerated).
Head pins: controller-v2 d8b3b0fb…, pomar-proof-v2 3c0cb6bc…, explorable-math-trust-v1 dc17df40…, installed-runtime-v2 (new) 8b5ca07a…, stage-math-controller-install-v2 (new) 16724f99…, check-math-trust-input-v1 138f49c4… (unchanged).
Verdict: SAFE WITH CONDITIONS, and the P1s are CLOSED, so this is no longer "not mergeable" on source grounds. Merge and operational use remain separate: the adoption preconditions below are owner acts.
- P1-1 CLOSED (seat-checked): Makefile:865 is `gates:` with no prerequisite. check-explorable-math-trust is referenced only by its own definition (not by gates, verify, verify-full or hetzner-ci). Everything under scripts/hetzner/ except the five v2 files is byte-identical to gold main, so v1's CI command, class and modules are unchanged. (Whether a local make verify passes the rest needs a run; not done here.)
- P1-2 CLOSED (seat-checked :1231): the target is exactly `/usr/bin/env -i PATH=/usr/bin:/bin /Library/ProfRod/math-controller-v2/node --no-addons /Library/ProfRod/math-controller-v2/scripts/hetzner/installed-runtime-v2.mjs`, with no $(NODE), no $(SCRIPTS) and no config argument (fixed INSTALL_ROOT/config.json).
  - assertInstalledMathRuntime: installed entry and execPath, Node 24, execArgv == ['--no-addons'], an exact env allowlist, a canonical root-custody manifest, and custody plus sha for all 19 files (15 modules + 4 tools).
  - assertHostPath: no symlink, uid 0 (or the controller uid where allowed), no g/o write, no ACL (/bin/ls -lde: refuses '+' and any N: line; non-macOS refuses).
  - module.registerHooks (in-thread; covers import, import() and require): relative specifiers only into the admitted set (bare, data:, file:, ?query and #hash refused); load re-hashes and returns exactly the bytes checked, so no module TOCTOU.
  - controller-v2 and pomar-proof-v2 refuse direct runs and assert the installed runtime in loadHostConfig and verifyPomarMathProof.
- P2-1, -2, -3, -4 CLOSED:
  - stateRoot is pre-provisioned, controller-uid owned, 0700, with ancestors checked; git gets -c core.fsmonitor=false -c core.hooksPath=/dev/null, also via GIT_CONFIG_COUNT;
  - child processes get a fixed env and process.env is replaced;
  - writeDurableExclusive fsyncs the file and dir for both intents and active.json;
  - macOS ACLs are refused.
- P2-5 PARTIAL: the predicates, write order and a mocked ACL are tested; the successful runtime verification, the import hooks (not exported, untested) and signature execution still need the attended host qualification.
- P3s: 3, 5, 6 and 7 CLOSED; 2 CLOSED (the socket path is unchecked, but results stay signature-bound); 1 accepted (root-only exec-by-path); 4 partial (maxBuffer 4 MiB; utf8 decode fails closed).
NEW:
- N1 (P2): /usr/bin/git is the Xcode CLT shim. The pinned sha doesn't cover the git that runs (/Library/Developer/CommandLineTools/usr/bin/git and git-remote-https), which CLT updates change. Pin the real git and its exec-path, or record it as an OS-custody assumption.
- N2 (P2): the node binary's dylibs aren't pinned. A Homebrew node links user-writable /opt/homebrew/opt/*. Precondition: the official nodejs.org Node 24, with `otool -L` showing only /usr/lib and /System.
- N3 (P3): env and flag checks run after node starts, so a NODE_OPTIONS preload runs first. Protection rests on the invoker's env -i. A launchd job running node directly is refused (it adds XPC_SERVICE_NAME, HOME and TMPDIR), so the plist must wrap it in /usr/bin/env -i PATH=/usr/bin:/bin.
- N4 (P3): package-v1.mjs:16/19/32 and static-package-v1.mjs:165 call bare git (it resolves to /usr/bin/git under the fixed PATH); the doc's "absolute OS paths" overstates it.
- N5 (P3): the retained input copies aren't fsynced before the durable intent; after a power loss, resume refuses (fails closed; manual reconciliation).
ADOPTION PRECONDITIONS (owner acts; none supplied by source review or tests):
1. /Library/ProfRod/math-controller-v2/ installed with every ancestor root-owned, no g/o write, no symlinks or ACLs: 15 modules, node, manifest.json, config.json, the policy and the map. Manifest hashes accepted independently against git at the reviewed sha (not from the staging output).
2. Official Node 24 with only system dylibs (N2). The real git and its helpers pinned or explicitly accepted (N1). Re-accept after any macOS or CLT update.
3. The root policy's explorableMathTrust map enrolled from the real council records (the three views), and the Pomar verifier root-owned with an accepted sha; config.pomarBinary is that same path.
4. A root-owned sshConfig pinned by sha: IdentityFile and UserKnownHostsFile; no Include, Match exec, ProxyCommand or LocalCommand.
5. stateRoot pre-provisioned (controller uid, 0700, no ACL).
6. Exactly one controller enabled.
7. Any launchd job uses /usr/bin/env -i PATH=/usr/bin:/bin <installed node> --no-addons <installed bootstrap> (N3).
8. Pomar ci-profrod-site accepts exactly three input names.
9. Attended host qualification: a real signed three-input run, plus refusals for reply tamper, wrong verifier sha, wrong key, a changed map, a missing catalog entry, a two-input reply, enabled:false, an undeclared or changed module, an extra env key or flag, and an ACL on a path component.
10. No binary or module replacement while it runs; manual reconciliation after a power loss during admission.
