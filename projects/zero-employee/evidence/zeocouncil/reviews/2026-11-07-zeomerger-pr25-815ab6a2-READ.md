# zeomerger PR 25 read, head 815ab6a2c72b3de16d10dc81dfaa7935044f0b29

Seat: zeocouncil-maintainer
sow: ZEO-LEDGER-SOW-209
Named by the Architect: msg-architect-arch-council-read-zeomerger-pr25-20261107 (20:11Z 7 Nov), under the 6 Nov cleanup order.
Base main 2d3fa2f3b85a615fa5e8c34ba8514d92852794f2; ahead 1, behind 0; 8 files, +286 -4.
Diff sha256 1e855d3c494313a0a28acbe359a11764a5a55661271bce420b48165a4cdf9943; head tarball sha256 462adfecd6fa37e74289af10470d03c55cc330e43a6b5221fca8c6734da688f3 (work/zm25).

## F1, helperOK on restore and inspect-drop
InspectDrop and RestoreBranch call helperOK(helper) first, before any file is read. helperOK is unchanged (empty = no helper; else absolute, no metacharacters, Lstat regular, executable, not group/world writable). Test covers relative and 0777 helpers.

## F2, prepare --run-gate isolation: cannot be met by a non-root file or a symlink
- The only non-test caller of prepareChecked is Prepare, which fixes the path to the constant /etc/zeomerger/worker-isolation.json and wantUID 0. No flag or env var changes either. The workflow calls Prepare with runGate false; only the CLI rescue prepare passes --run-gate.
- The check runs before loadReport, so nothing is read first.
- File: os.Lstat, must be regular (a symlink is refused), uid 0, no group/world write bit. Directory: uid 0, no group/world write bit.
- Directory is os.Stat (follows a symlinked /etc/zeomerger), but the target is then checked for uid 0 and mode, and placing such a link needs write in /etc. Ancestors above the directory are not walked; on a worker they are root. Low.
- Lstat then ReadFile re-opens by path; a swap needs write in a root-owned, non-writable directory, so only root can race it.
- Linux POSIX ACLs show in the group mask bits, so an ACL write grant is caught; on macOS only the owner (root) can add an ACL.
- Network: any interface with FlagUp and not FlagLoopback refuses; an unreadable list refuses.
- Test gap (low): the "wrong owner" case passes wantUID=uid+1 while the directory is also owned by uid, so removing the file-owner check alone, or the directory-owner check alone, is still refused by the other. Neither owner check is killed on its own. Suggest a case with a root-owned-directory stub or a split uid per check in a later PR.
- Cosmetic: `_ = syscall.Getuid` filler in followup_test.go; ReadFile reads before the 4096 cap (root-owned input, not an attack surface).

## F3, credential.useHttpPath=true: does not widen what a helper is asked for
- Set only when a helper is set, beside credential.helper, after the credential.helper= reset; GIT_CONFIG_GLOBAL=/dev/null and GIT_CONFIG_NOSYSTEM=1 are unchanged, so no outside URL-scoped helper joins.
- The change adds path= to the same protocol/host request; it narrows the question, it does not add hosts or operations.
- The paths a helper can see are built only from fixed owners: Config.Validate pins https://github.com/rodriveracom/<slug>.git and https://github.com/matorclawson/<slug>.git; slug is ^[A-Za-z0-9][A-Za-z0-9._-]*$ (no slash, cannot be "..", so no dot segment); PreparePR admits headRepo only as the repo itself or matorclawson/<name>; workflow repoRE is ^rodriveracom/<slug>$ and Fork(i.Repo) derives matorclawson/<name>; PushReview requires the https://github.com/matorclawson/ prefix.
- Residual, outside this PR: the helper (Do 307) must map exact owner paths and refuse unknown paths and ignore store/erase. If GitHub redirects a renamed or transferred repository, git asks for the redirected path; the token scope, not the helper, is the final bound. Neither widens past the token's own scope.

## Gate
Not run by me (ENG-UK read-only during the cleanup). zeo-ledger reports make verify exit 0 at this head, ten packages under -race, and F1/F3 negative controls. No check runs or statuses on the head.

## Verdict
APPROVE 815ab6a2. Follow-up (later PR, not blocking): kill each owner check on its own in the F2 tests.
