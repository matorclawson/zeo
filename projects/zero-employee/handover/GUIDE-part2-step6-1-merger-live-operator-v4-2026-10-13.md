# Part 2, step 6.1: turn the merger live on one repository (operator guide v4, one paste)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** READY, supersedes [v3](GUIDE-part2-step6-1-merger-live-operator-v3-2026-10-13.md) (HELD: its paste stopped at the download with a gh 404 and changed nothing), [v2](GUIDE-part2-step6-1-merger-live-operator-v2-2026-10-13.md) and [v1](GUIDE-part2-step6-1-merger-live-operator-v1-2026-10-13.md) · **Author:** zeo-ledger, for zeo-rt#359 · **Approved pair:** controller `golive-6-1-v3.1.sh`, sha256 `97e5ccbd506641291c0b80a5f6c36b53b117f2b7ed91c6731e10159f1c4c0145`, at `e5ace672140d404e15e660d130610f6c04163292`; paste `operator-paste-v3.2a.sh`, sha256 `0560289be25edbe101618c10e30f6217c25dec96d2c045fadc3b4481d9281746`, at `bb0c8d12d58c234142f038f4386903aecbec8f23`, under `projects/zero-employee/evidence/zeo-rt/sow368-20261013/` (controller) and `sow387-20261013/` (paste); both exact voices approve the pair: the council (first voice, interim, `0560289b` review) and the Architect (second voice, msg-architect-20261013T144151Z-bc2e7d)

**What it does.** Run the one block below as `rodbot` on matormini. It asks for two passwords, `rodadmin`'s and then `sudo`'s, and does the rest. It reads the reviewed controller from a local copy of the org repository, or from the org by `gh` if no local copy has it, and stops if its sha256 differs from the pinned one. It then vetoes zeocore #121, takes the read-only rules snapshot, checks that the merger would merge exactly one PR (zeocore #120 at `f8679ba2`), switches the merger live on zeocore only, waits for that one merge, puts the merger back in plan mode, lifts the veto and reads everything back. Any failure undoes itself. It prints progress on stderr and ends with one result line:

| Result line | What it means | What to do |
|---|---|---|
| `PROVED merge_commit=… release_tag=…` | zeocore #120 merged by the merger, the merger is back in plan mode, the veto is lifted | Tell the Architect the line. Nothing else. |
| `UNDONE recovery=complete reason=…` | it stopped before merging or after undoing, and everything is back as it was | Tell the Architect the line. |
| `UNDONE recovery=not-needed reason=…` | it refused before changing anything, for example a wrong password | Tell the Architect the line; paste again if it was a typo. |
| `UNDONE recovery=incomplete …` or `recovery=unknown …` or `recovery=state-unreadable …` | the undo could not finish, or the outcome is not known | Paste the block again. It recovers. Tell the Architect the line if it repeats. |
| `BUSY operation-in-progress …` | another paste is still running | Wait for that one's result; don't paste a third time. |
| `MERGED-LATE recovery=complete …` | #120 merged, but after the wait window, and everything is restored | Tell the Architect the line. Nothing else; pasting again only finds the PR no longer open. |
| `MERGED-LATE recovery=incomplete …` | #120 merged, but the cleanup did not finish | Paste the block again to finish the cleanup, then tell the Architect the line. |

Lines before the last are progress (`PASS attended-admin-stdin-hop`, `STARTED controller=golive-6-1-v3.1`, and stderr progress); only the last line is the result. A second paste only reports `BUSY` while one runs.

**The block** is verbatim `operator-paste-v3.2a.sh`. Its first line is the command, so paste all of it, and nothing else, into the `rodbot` terminal on matormini:

```bash
/bin/bash <<'ZEO_OPERATOR'
set -euo pipefail
exec 3>&1 4>&2
umask 077
export LC_ALL=C
rt_reported=0 rt_root_called=0 rt_keep_fetch=0 rt_phase=prerequisites rt_fetch=
abort() { printf 'UNDONE recovery=not-needed reason=%s\n' "$1" >&3; rt_reported=1; exit 2; }
finish_bootstrap() {
  local rc=$?
  if [ -n "$rt_fetch" ] && [ "$rt_keep_fetch" = 0 ]; then /bin/rm -f "$rt_fetch/source.json" "$rt_fetch/source-read-error" "$rt_fetch/golive-6-1-v3.1.sh" "$rt_fetch/result"; /bin/rmdir "$rt_fetch" || true; fi
  if [ "$rc" != 0 ] && [ "$rt_reported" = 0 ] && [ "$rt_root_called" = 0 ]; then
    printf 'UNDONE recovery=not-needed reason=bootstrap-%s\n' "$rt_phase" >&3
    exit 2
  fi
}
trap finish_bootstrap EXIT
interrupt_bootstrap() {
  trap '' INT TERM HUP QUIT
  if [ "$rt_root_called" = 1 ]; then
    rt_keep_fetch=1; rt_reported=1
    printf 'UNDONE recovery=unknown reason=outer-paste-interrupted; keep result at %s/result; paste again: recovery or a fresh gated attempt\n' "$rt_fetch" >&3
    exit 7
  fi
  abort bootstrap-interrupted
}
trap interrupt_bootstrap INT TERM HUP QUIT
[ "$(/usr/bin/id -u)" = 501 ] && [ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || abort run-as-rodbot-on-Mat
readonly rt_source_commit='e5ace672140d404e15e660d130610f6c04163292'
readonly rt_source_sha='97e5ccbd506641291c0b80a5f6c36b53b117f2b7ed91c6731e10159f1c4c0145'
[[ "$rt_source_commit" =~ ^[0-9a-f]{40}$ && "$rt_source_sha" =~ ^[0-9a-f]{64}$ ]] || abort unrendered-review-template
[ "$(/usr/bin/shasum -a256 /opt/homebrew/bin/gh | /usr/bin/awk '{print $1}')" = db2578e119b888fa9ed294fbc9db7f25133954078529aed06e8c9d6ada11a8bc ] || abort bootstrap-gh-hash
# The controller supplies the unchanged snapshot with a reviewed protected deadline shim.
# Bootstrap fetch uses only the system Perl watchdog, before any operator password.
rt_fetch_call() {
  /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /usr/bin/perl -MPOSIX -e '
    my $pid=fork(); defined($pid) or exit 125;
    if (!$pid) {defined(POSIX::setpgid(0,0)) or POSIX::_exit(125); exec {$ARGV[0]} @ARGV; POSIX::_exit(127);}
    POSIX::setpgid($pid,$pid);
    my $stop=sub {kill "TERM",-$pid; select undef,undef,undef,1; kill "KILL",-$pid;};
    $SIG{$_}=sub {$stop->(); exit 130;} for qw(INT TERM HUP QUIT);
    $SIG{ALRM}=sub {$stop->(); exit 124;};
    alarm 45; my $rc;
    while (1) {my $w=waitpid($pid,0); if ($w==$pid) {$rc=$?; last;}
      next if $w==-1 && $!{EINTR}; $stop->(); exit 125;}
    alarm 0;
    exit(($rc & 127) ? 128+($rc & 127) : $rc>>8);
  ' /usr/bin/env -i GH_PROMPT_DISABLED=1 GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson \
    GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_NO_REPLACE_OBJECTS=1 GIT_OPTIONAL_LOCKS=0 \
    HOME=/Users/rodbot PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C "$@"
}
rt_fetch=$(/usr/bin/mktemp -d /Users/Shared/zeo-golive-fetch.XXXXXXXX)
rt_phase=download
# Source choice does not grant trust: both paths must satisfy the same digest.
# At most three local reads and one fallback, each under the reviewed 45s watchdog.
rt_source_ready=0
for rt_clone in "${ZEO_GOLIVE_ORG_CHECKOUT-}" "${PWD-}" \
  /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008; do
  case "$rt_clone" in /*) ;; *) continue;; esac
  if rt_fetch_call /usr/bin/git --no-pager -c core.fsmonitor=false -C "$rt_clone" \
    show --no-textconv --no-ext-diff \
    "$rt_source_commit:projects/zero-employee/evidence/zeo-rt/sow368-20261013/golive-6-1-v3.1.sh" \
    > "$rt_fetch/golive-6-1-v3.1.sh" </dev/null 2> "$rt_fetch/source-read-error"; then
    [ "$(/usr/bin/shasum -a256 "$rt_fetch/golive-6-1-v3.1.sh" | /usr/bin/awk '{print $1}')" = "$rt_source_sha" ] || abort local-controller-hash
    rt_source_ready=1
    break
  fi
done
if [ "$rt_source_ready" = 0 ]; then
  rt_fetch_call /opt/homebrew/bin/gh api --hostname github.com \
    "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow368-20261013/golive-6-1-v3.1.sh?ref=$rt_source_commit" > "$rt_fetch/source.json" </dev/null
  /usr/bin/jq -jr '.content|gsub("\n";"")|@base64d' "$rt_fetch/source.json" > "$rt_fetch/golive-6-1-v3.1.sh"
fi
[ "$(/usr/bin/shasum -a256 "$rt_fetch/golive-6-1-v3.1.sh" | /usr/bin/awk '{print $1}')" = "$rt_source_sha" ] || abort downloaded-controller-hash
[[ "$rt_fetch" =~ ^/Users/Shared/zeo-golive-fetch\.[A-Za-z0-9]+$ ]] || abort invalid-fetch-path
IFS= read -r -d '' rt_root_program <<'ZEO_ROOT_PROGRAM' || true
set -euo pipefail
exec 3>&1 4>&2
umask 077
export LC_ALL=C
rt_controller_started=0 rt_phase=root-copy rt_private=
finish_root_bootstrap() {
  local rc=$?
  trap '' INT TERM HUP QUIT
  if [ -n "$rt_private" ]; then
    /bin/rm -f "$rt_private/controller.sh" "$rt_private/stdin-proof" "$rt_private/stdin-result"
    /bin/rmdir "$rt_private" || true
  fi
  if [ "$rc" != 0 ] && [ "$rt_controller_started" = 0 ]; then
    printf 'UNDONE recovery=not-needed reason=bootstrap-%s\n' "$rt_phase" >&3
    exit 2
  fi
}
trap finish_root_bootstrap EXIT
[ "$(/usr/bin/id -u)" = 0 ] && [ "${SUDO_USER-}" = rodadmin ] &&
  [ "${SUDO_UID-}" = "$(/usr/bin/id -u rodadmin)" ] || exit 2
[[ "$1" =~ ^/Users/Shared/zeo-golive-fetch\.[A-Za-z0-9]+/golive-6-1-v3.1.sh$ && "$2" =~ ^[0-9a-f]{64}$ ]] || exit 2
rt_private=$(/usr/bin/mktemp -d /private/var/tmp/zeo-golive-verified.XXXXXXXX)
/bin/chmod 0700 "$rt_private"
# Read as rodbot into root-private capture, rather than following a user symlink as root.
/usr/bin/sudo -n -H -u rodbot /bin/cat "$1" > "$rt_private/controller.sh"
[ "$(/usr/bin/shasum -a256 "$rt_private/controller.sh" | /usr/bin/awk '{print $1}')" = "$2" ] || exit 2
readonly rt_public=/Users/Shared/zeo-setup
rt_phase=setup-custody
[ -d /Users/Shared ] && [ ! -L /Users/Shared ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' /Users/Shared)" = 0:1777 ] || exit 2
[ "$(/bin/ls -lde /Users/Shared | /usr/bin/wc -l | /usr/bin/tr -d ' ')" = 1 ] || exit 2
if [ -e "$rt_public" ] || [ -L "$rt_public" ]; then
  [ -d "$rt_public" ] && [ ! -L "$rt_public" ] || exit 2
  case "$(/usr/bin/stat -f '%u:%Mp%Lp' "$rt_public")" in 0:0755|501:0755) ;; *) exit 2;; esac
  [ "$(/bin/ls -lde "$rt_public" | /usr/bin/wc -l | /usr/bin/tr -d ' ')" = 1 ] || exit 2
  /usr/sbin/chown -h root:wheel "$rt_public"
else /usr/bin/install -d -o root -g wheel -m0755 "$rt_public"; fi
[ -d "$rt_public" ] && [ ! -L "$rt_public" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$rt_public")" = 0:0755 ] || exit 2
[ "$(/bin/ls -lde "$rt_public" | /usr/bin/wc -l | /usr/bin/tr -d ' ')" = 1 ] || exit 2
# A root-private nonsecret fixture gates the admin stdin hop before controller/service work.
printf 'zeo-admin-stdin-proof\n' > "$rt_private/stdin-proof"
/bin/chmod 0600 "$rt_private/stdin-proof"
/usr/bin/sudo -n -H -u rodadmin /bin/cat < "$rt_private/stdin-proof" > "$rt_private/stdin-result"
/usr/bin/cmp -s "$rt_private/stdin-proof" "$rt_private/stdin-result" || exit 2
printf 'PASS attended-admin-stdin-hop\n'
for rt_file in "$rt_public/golive-6-1-v3.1.sh" "$rt_public/golive-6-1.log"; do
  [ ! -L "$rt_file" ] && { [ ! -e "$rt_file" ] || [ -f "$rt_file" ]; } || exit 2
done
/usr/bin/install -o root -g wheel -m0755 "$rt_private/controller.sh" "$rt_public/golive-6-1-v3.1.sh"
[ "$(/usr/bin/shasum -a256 "$rt_public/golive-6-1-v3.1.sh" | /usr/bin/awk '{print $1}')" = "$2" ] || exit 2
rt_controller_started=1
printf 'STARTED controller=golive-6-1-v3.1\n'
# The controller holds one kernel FD lock during both normal work and automatic recovery.
/usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
  SUDO_USER="$SUDO_USER" SUDO_UID="$SUDO_UID" \
  /bin/bash "$rt_private/controller.sh" </dev/null
ZEO_ROOT_PROGRAM
printf -v rt_root_cmd '%q ' /usr/bin/sudo /usr/bin/env -u BASH_ENV -u ENV \
  /bin/bash --noprofile --norc -c "$rt_root_program" zeo-golive-bootstrap \
  "$rt_fetch/golive-6-1-v3.1.sh" "$rt_source_sha"
# su passes arguments after the login name directly to the named shell.
# -f is a zsh flag here, not su's csh-only -f option. It suppresses user RC files.
/usr/bin/dscl . -read /Users/rodadmin UserShell | /usr/bin/grep -Fxq 'UserShell: /bin/zsh' || abort unsupported-operator-shell
rt_root_called=1 rt_root_rc=0
printf 'Awaiting rodadmin and sudo passwords; progress will appear on stderr. A second paste reports BUSY while this one runs.\n' >&2
/usr/bin/su rodadmin -f -c "$rt_root_cmd" </dev/tty > "$rt_fetch/result" || rt_root_rc=$?
/bin/cat "$rt_fetch/result"
if ! /usr/bin/grep -Eq '^(PROVED|UNDONE|MERGED-LATE|BUSY) ' "$rt_fetch/result"; then
  if /usr/bin/grep -q '^STARTED ' "$rt_fetch/result"; then
    printf 'UNDONE recovery=unknown reason=controller-result-missing; paste again: it recovers, or starts a fresh gated attempt if nothing was changed\n'
    rt_root_rc=7
  else
    printf 'UNDONE recovery=not-needed reason=password-or-privileged-launch-refused\n'
    rt_root_rc=2
  fi
fi
exit "$rt_root_rc"
ZEO_OPERATOR
```

If it prints `unknown` or `incomplete`, paste it again; it recovers.

The full log, with no secrets, is at `/Users/Shared/zeo-setup/golive-6-1.log`. To stop a PR before it merges in an emergency, suspend the `mator-merger` installation under Settings, Applications.
