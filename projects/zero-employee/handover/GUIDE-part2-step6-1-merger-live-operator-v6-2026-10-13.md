# Part 2, step 6.1: turn the merger live on one repository (operator guide v6, three pastes and a token)

> **SUPERSEDED, DO NOT RUN.** Nothing below is approved to run. Wait for the operator page to say GO on a later revision. The blocks below stay in this file only as the record of what was filed. Rev e is the file `GUIDE-part2-step6-1-merger-live-operator-v6-rev-e-2026-10-14.md` (same directory); it replaces this one.

**Created:** 2026-10-13 · **Last-updated:** 2026-10-14 (rev d, after run 1 and after the proof PR moved again: step 3 is bootstrap v3.3f-revb on controller v3.2f-revb, the target is head `df3746b8` on base `816dc8e2`, step 0 is recorded as carried, run 1 is added as history; import v4 and cleanup v3 are unchanged; rev a is at commit `58128af4`, rev b at `6b4d4a63` and rev c at `80ce4c12`, voices line `e25a74aa`) · **Status:** SUPERSEDED, DO NOT RUN (2026-10-14: the Architect ruled that no runnable step blocks stay published before controller v3.2g and bootstrap v3.3g are approved; the rev d pins v3.2f-revb and v3.3f-revb ended UNDONE in run 2 and run 3 for the register reason, nothing merged; revision e follows only after those approvals; rev c at `e25a74aa` and the earlier revisions must not be used either, per council LOW-1) · **Supersedes:** [v4](GUIDE-part2-step6-1-merger-live-operator-v4-2026-10-13.md) (ran 16:16 UTC, stopped at the rodadmin identity, nothing changed), v3, v2, v1, and the unfiled v5 · **Author:** zeo-ledger, for zeo-rt#359

**Target:** zeocore **#125**, the dedicated proof PR "[merger proof] DO NOT MERGE BY HAND", head `df3746b80055f30d4eed5dbafc7e2d82e9879d82` on base `816dc8e20fe4c568dff1e1a60deacb80a98fb7ad` (main). It changes only `docs/MERGER-PROOF.md` (3 lines). The controller re-reads it live and refuses if the head, the base or its state is not exactly that, or if its state is not `clean`.

**Voices.** The Architect, exact, on both new pins: `ans_4017aeda1c6cc33b` and `msg-architect-20261013T231900Z-f4176c` (APPROVE of controller v3.2f-revb `fca2803c…` at `b2899a67` and bootstrap v3.3f-revb `3299e47a…` at `90f1d1c0`; he asks for this guide and a fresh pre-GO read). He admitted the proof tuple head `df3746b8` on base `816dc8e2` in the message zeo-rt names `msg231109-ad7ec3`. **The council's voice on the new pair is pending: I have no receipt for it, and none is claimed here.** zeo-rt asked for one combined source round (`rt448449-df-corrected-current-pair-combined-review-20261014-v1`) that supersedes its earlier pair at `2c7a`/`b48a`. The records seat's part so far is two D2 passes on zeo-rt's branch (`ans_785f1e1d5c2b55c1` at `237e6e07`, `ans_3b242fb84c590a38` at `90f1d1c0`); a D2 checks lane, add-only, hashes, credentials and size, and is not a source voice. The earlier voices on controller v3.2e, bootstrap v3.3e (council `ans_20690daea95e4d0d`, `ans_2c968f1794642762`; Architect `ans_8e025b614f438318`) and on the earlier pins and heads **do not transfer** to these pins. Voices on import v4, cleanup v3 and their role and guard programs stand (council `ans_b97d74554394b59b`, `ans_c48365b452f2294c`, `ans_907a7f00f26e7f51`; Architect `msg-architect-20261013T182629Z-bd082d`: import v4 and cleanup v3 approve-with-LOWs, with the ruling below as the compensating control). **This guide is published for preparation and byte review. It is not a GO: the operator starts only when `OPERATOR-TODO.md` says GO, which waits for the council's voice and a fresh read.**

**History: run 1 (2026-10-13, about 22:32 UTC, on controller v3.2e).** Step 2 printed `RESULT ready`, step 3 printed `UNDONE recovery=complete reason=current-council-approval-missing` (nothing merged, everything restored), step 4 printed `RESULT cleaned`. The cause was in the controller: it read the council's approval from GitHub's combined-status view, whose entries do not say who posted them, so it could not see that the council had posted `council/approve`. Controller v3.2f-revb reads the list view instead and requires the newest `council/approve` entry to be `success` and posted by creator id `341600801` (read from the controller bytes at `b2899a67`, lines 509 to 512). While the fix was prepared, zeocore main moved, so run 2 needs the new head and base below, a fresh token and all five steps again.

**What this does.** The 6.1 controller needs rodadmin's `gh` to be `rodriveracom`, headless. Last time it was not, and it undid itself. This guide does it in three pastes on the Mac mini, as `rodbot`, around one short-lived token:

1. **Import** the token for rodadmin (it checks the token is exactly `repo` and `read:org`, and is `rodriveracom`).
2. **Run** the controller: it takes the read-only snapshot, checks that #125 is the one thing the merger would merge and that no other zeocore PR is ready, switches the merger live on zeocore only, waits for that one merge, then puts it back in plan mode.
3. **Clean** the token off rodadmin, whatever the result of step 2.

Then you delete the token on github.com.

## Before you start

Start only when the operator page says **GO**. Step 0 comes first, and step 1 only after the Architect has read back that #125 is clean. The page says GO for the later steps when #125 is clean at that head and base. If zeocore `main` has moved (anything merged there), the controller refuses at its first check and nothing changes; do not merge anything in zeocore until PROVED.

## The rulings that hold zeocore during the run

The Architect's ruling (`msg-architect-20261013T182107Z-45a22c`):

> from the moment the 6.1 controller activates until it prints PROVED or UNDONE, no zeocore verdict of any kind goes into the council register. Not from the council, and not from me as delegate, other than the already-registered #121 at 06b137a5. This matches the standing zeocore freeze, which stays until PROVED. On UNDONE, the freeze stays until plan mode is confirmed restored.

That ruling was written for #121, which was withdrawn; the register row for #121's head ends `withdrawn`, and the dedicated proof PR #125 replaces it as the one exception, approved at its current head `df3746b8` (the Architect's delegate approval, as recorded for this proof PR; the council's status on that head is for the council's own receipt, which this guide does not restate). The ruling's rest holds as written: no other zeocore verdict from activation until PROVED or UNDONE.

The dedicated-target reservation: #125 exists only to be merged by the merger. **Nobody merges it by hand, and nobody merges anything else in zeocore until PROVED.** Three hand merges (#120, #121, #122) each moved the target and cost a round.

Why the ruling matters: the controller (v3.2e when this paragraph was written; I did not re-check whether v3.2f-revb changes it) does not veto other open zeocore PRs. It refuses if another zeocore PR is `ready` in the register or the register is unreadable, but the ruling is what keeps a second PR from being approved beside #125. If it prints `UNDONE … reason=other-Core-ready-or-unreadable-register`, **stop, send the Architect that line word for word, and do not retry or touch the register**; do not read it as a complete recovery unless the line itself says `recovery=complete`.

## Step 0 (github.com, about 1 minute): approve the proof PR

**Carried, not repeated.** rodriveracom's review `5509684910` on #125 is APPROVED (submitted 2026-10-13 at 20:40:27Z), and GitHub's current API now reports its `commit_id` as `df3746b80055f30d4eed5dbafc7e2d82e9879d82`; zeo-rt read this first, and I read it again myself on 2026-10-14 from the public API: #125 is open, not a draft, not merged, `mergeable` true, `mergeable_state` clean, head `df3746b80055f30d4eed5dbafc7e2d82e9879d82`, base `816dc8e20fe4c568dff1e1a60deacb80a98fb7ad` (which is current zeocore main), and its only changed file is `docs/MERGER-PROOF.md`. The Architect counts that review at this head and asks that no re-approval be inferred or required; if he says otherwise on the operator page, step 0 below is what to do. **If #125 gets another new head, or zeocore main moves, step 0 is void and must be done again** (the approval is tied to the commit, and the controller refuses anything that is not `clean` on the current base). What step 0 is, in case it must be repeated:

1. On github.com as **rodriveracom**, open zeocore **#125** ("[merger proof] DO NOT MERGE BY HAND"), check that the latest commit shown is `df3746b80055f30d4eed5dbafc7e2d82e9879d82` and that its only change is `docs/MERGER-PROOF.md`.
2. Review changes, choose **Approve** and submit it. **Approve only. Never press Merge.** Do not push to #125 afterwards, and merge nothing in zeocore until PROVED.

Then zeo-rt or zeo-ledger records the readback, read-only: `reviews` shows an approval by rodriveracom with commit `df3746b8`, and #125 is open, `mergeable` true, `mergeable_state` clean, head `df3746b8`, base `816dc8e2`. The Architect reads that back and gates step 1.

## Step 1 (iMac, about 2 minutes): create the token

On github.com, signed in as **rodriveracom**: Settings, Developer settings, Personal access tokens, **Tokens (classic)**, **Generate new token (classic)**. Note: `zeo-6-1-rodadmin`. Expiration: **Custom**, tomorrow's date. Scopes: tick **repo** (the whole group) and **read:org**, nothing else. Generate and copy the token (it starts `ghp_`). Keep the page open. Never paste the token into chat: you type it only into the terminal in step 2.

It has to be this broad: the controller's snapshot reads rulesets, branch protection and collaborators across 19 repositories under three owners, which a narrow token cannot do.

## Step 2 (Mac mini, as rodbot): import the token

Paste the block below. It asks for the rodadmin password, the sudo password, and then the token (no echo). The last line starts with `RESULT`:

| Last line | Meaning | What to do |
|---|---|---|
| `RESULT ready bridge_nonce=…` | token imported, identity and scopes verified, 12 sampled reads passed | go to step 3 |
| `RESULT busy reason=auth-transaction-active` | another auth paste is running | wait for it, don't paste again |
| `RESULT held …` or `RESULT refused …` | it refused before changing anything | no credential change; tell the Architect the line; if you already typed the token in, delete it on github.com |
| `RESULT undone … recovery=complete` | it failed after starting and restored what was there | tell the Architect the line; delete the token on github.com |
| `RESULT unknown …` | the outcome is not known | **do not retry.** Delete the token on github.com now, and tell the Architect the line |

```bash
/usr/bin/env -i HOME=/Users/rodbot PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /bin/bash --noprofile --norc <<'ZEO_AUTH_PASTE'
set -euo pipefail
set +x
[ "$(/usr/bin/id -u)" = 501 ] && [ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || exit 11
/usr/bin/dscl . -read /Users/rodadmin UserShell | /usr/bin/grep -Fxq 'UserShell: /bin/zsh' || exit 11
IFS= read -r -d '' root_program <<'ZEO_AUTH_ROOT_PROGRAM' || true
bounded() {
  local limit="$1"; shift
  /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C ZEO_GOLIVE_RECOVERY="${ZEO_GOLIVE_RECOVERY:-0}" /usr/bin/perl -MPOSIX -e '
    my $limit=shift @ARGV; $limit =~ /^\d+$/ && $limit>0 or exit 125;
    my $recover=$ENV{ZEO_GOLIVE_RECOVERY} // 0;
    my $pid=fork(); defined($pid) or exit 125;
    if (!$pid) {
      defined(POSIX::setpgid(0,0)) or POSIX::_exit(125);
      $SIG{$_}=$recover ? "IGNORE" : "DEFAULT" for qw(INT TERM HUP QUIT);
      exec {$ARGV[0]} @ARGV; POSIX::_exit(127);
    }
    POSIX::setpgid($pid,$pid);
    my $stop=sub {kill "TERM",-$pid; select undef,undef,undef,1; kill "KILL",-$pid;};
    for my $sig (qw(INT TERM HUP QUIT)) {
      $SIG{$sig}=$recover ? "IGNORE" : sub {$stop->(); exit 130;};
    }
    my $has_progress=open my $progress, ">&=4";
    my $remaining=$limit; my $elapsed=0; my $step=$remaining<30 ? $remaining : 30;
    $SIG{ALRM}=sub {
      $remaining-=$step; $elapsed+=$step;
      if ($remaining<=0) {$stop->(); exit 124;}
      if ($has_progress) {print $progress "waiting bounded-call elapsed=${elapsed}s deadline=${limit}s\n";}
      $step=$remaining<30 ? $remaining : 30; alarm $step;
    };
    alarm $step;
    my $rc;
    while (1) {
      my $w=waitpid($pid,0);
      if ($w==$pid) {$rc=$?; last;}
      next if $w==-1 && $!{EINTR};
      $stop->(); print STDERR "bounded: child wait failed; owned group stopped\n"; exit 125;
    }
    alarm 0;
    exit(($rc & 127) ? 128+($rc & 127) : $rc>>8);
  ' "$limit" "$@"
}
set -Eeuo pipefail
set +x
umask 077
export LC_ALL=C HOME=/var/empty
cd /
mode="$1"
case "$mode" in import|cleanup) ;; *) exit 11;; esac
[ "$(/usr/bin/id -u)" = 0 ] && [ "$SUDO_USER" = rodadmin ] && [ "$SUDO_UID" = "$(/usr/bin/id -u rodadmin)" ] || exit 11
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || exit 11
readonly STATE_ROOT=/private/var/db/zeo-setup/golive-6-1-v2
readonly MUTEX=/private/var/db/zeo-setup/golive-6-1-v2/controller.lock
readonly OPLOCK=/private/var/db/zeo-setup/golive-6-1-v2/operation.lock
readonly PUBLIC=/Users/Shared/zeo-setup
readonly ROLE_SHA=f485905cbda9c177f7dadd6076e4ffc2784802f67041da1aaf325b7bdcf708e5
readonly JQHASH=b16bc93b2f3c69ce3134f20b796bb72aa3410b10166566ac2ca1bee5e4153ed5
trusted_dir() {
  local p="$1" m
  while [ "$p" != / ]; do
    [ -d "$p" ] && [ ! -L "$p" ] && [ "$(/usr/bin/stat -f '%u' "$p")" = 0 ] || return 1
    m=$(/usr/bin/stat -f '%Mp%Lp' "$p") || return 1
    if [ "$p" = /Users/Shared ]; then [ "$m" = 1777 ] || return 1
    else (( (8#$m & 0022) == 0 )) || return 1; fi
    [ "$(/bin/ls -lde "$p" | /usr/bin/wc -l | /usr/bin/tr -d ' ')" = 1 ] || return 1
    p=$(/usr/bin/dirname "$p")
  done
}
refuse() { printf 'RESULT held reason=%s; no credential change\n' "$1"; exit 14; }
trusted_dir "$STATE_ROOT" || refuse unsafe-controller-state
[ -f "$MUTEX" ] && [ ! -L "$MUTEX" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$MUTEX")" = 0:0600 ] || refuse controller-mutex-unavailable
exec 9>>"$MUTEX"
# The exact same BSD descriptor-lock primitive as the approved controller.
/usr/bin/lockf -s -t0 9 || refuse controller-still-running
[ ! -e "$OPLOCK" ] && [ ! -L "$OPLOCK" ] || refuse controller-recovery-still-pending
[ "$(/usr/bin/shasum -a256 /usr/bin/jq | /usr/bin/awk '{print $1}')" = "$JQHASH" ] || refuse jq-changed
IFS= read -r -d '' role_body <<'ZEO_AUTH_ROLE_BODY' || true
bounded() {
  local limit="$1"; shift
  /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C ZEO_GOLIVE_RECOVERY="${ZEO_GOLIVE_RECOVERY:-0}" /usr/bin/perl -MPOSIX -e '
    my $limit=shift @ARGV; $limit =~ /^\d+$/ && $limit>0 or exit 125;
    my $recover=$ENV{ZEO_GOLIVE_RECOVERY} // 0;
    my $pid=fork(); defined($pid) or exit 125;
    if (!$pid) {
      defined(POSIX::setpgid(0,0)) or POSIX::_exit(125);
      $SIG{$_}=$recover ? "IGNORE" : "DEFAULT" for qw(INT TERM HUP QUIT);
      exec {$ARGV[0]} @ARGV; POSIX::_exit(127);
    }
    POSIX::setpgid($pid,$pid);
    my $stop=sub {kill "TERM",-$pid; select undef,undef,undef,1; kill "KILL",-$pid;};
    for my $sig (qw(INT TERM HUP QUIT)) {
      $SIG{$sig}=$recover ? "IGNORE" : sub {$stop->(); exit 130;};
    }
    my $has_progress=open my $progress, ">&=4";
    my $remaining=$limit; my $elapsed=0; my $step=$remaining<30 ? $remaining : 30;
    $SIG{ALRM}=sub {
      $remaining-=$step; $elapsed+=$step;
      if ($remaining<=0) {$stop->(); exit 124;}
      if ($has_progress) {print $progress "waiting bounded-call elapsed=${elapsed}s deadline=${limit}s\n";}
      $step=$remaining<30 ? $remaining : 30; alarm $step;
    };
    alarm $step;
    my $rc;
    while (1) {
      my $w=waitpid($pid,0);
      if ($w==$pid) {$rc=$?; last;}
      next if $w==-1 && $!{EINTR};
      $stop->(); print STDERR "bounded: child wait failed; owned group stopped\n"; exit 125;
    }
    alarm 0;
    exit(($rc & 127) ? 128+($rc & 127) : $rc>>8);
  ' "$limit" "$@"
}
set -Eeuo pipefail
set +x
umask 077
export LC_ALL=C
cd /
readonly PROFILE=/Users/rodadmin/.config/gh
readonly AUTH=/Users/rodadmin/.local/share/zeo-golive-auth/v3
readonly GHHASH=db2578e119b888fa9ed294fbc9db7f25133954078529aed06e8c9d6ada11a8bc
readonly JQHASH=b16bc93b2f3c69ce3134f20b796bb72aa3410b10166566ac2ca1bee5e4153ed5
mode="$1"; policy="$2"; expected_nonce="$3"
case "$mode" in import|status|cleanup) ;; *) exit 11;; esac
[[ "$policy" =~ ^[0-9a-f]{64}$ ]] || exit 11
[ "$(/usr/bin/id -un)" = rodadmin ] || exit 11
uid=$(/usr/bin/id -u)
[ "$(/usr/bin/shasum -a256 /usr/bin/jq | /usr/bin/awk '{print $1}')" = "$JQHASH" ] || exit 11
sha() { /usr/bin/shasum -a256 "$1" | /usr/bin/awk '{print $1}'; }
regular() { [ -f "$1" ] && [ ! -L "$1" ]; }
owned_dir() {
  local p="$1" m
  [ -d "$p" ] && [ ! -L "$p" ] && [ "$(/usr/bin/stat -f '%u' "$p")" = "$uid" ] || return 1
  m=$(/usr/bin/stat -f '%Mp%Lp' "$p") || return 1
  (( (8#$m & 0022) == 0 ))
}
private_file() {
  regular "$1" && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$1")" = "$uid:0600" ]
}
ensure_dir() {
  if [ -e "$1" ] || [ -L "$1" ]; then owned_dir "$1"; else /bin/mkdir -m0700 "$1"; fi
}
for p in /Users/rodadmin /Users/rodadmin/.local /Users/rodadmin/.local/share /Users/rodadmin/.local/share/zeo-golive-auth "$AUTH"; do
  if [ "$mode" = import ]; then ensure_dir "$p" || exit 11; else owned_dir "$p" || exit 11; fi
done
[ "$(/usr/bin/stat -f '%d' "$AUTH")" = "$(/usr/bin/stat -f '%d' /private/var/db)" ] || exit 11
[ "$(/usr/bin/stat -f '%Mp%Lp' "$AUTH")" = 0700 ] || exit 11
if [ -e "$AUTH/guard.lock" ] || [ -L "$AUTH/guard.lock" ]; then private_file "$AUTH/guard.lock" || exit 11; fi
if [ "$mode" = status ]; then
  private_file "$AUTH/guard.lock" || exit 11
  exec 8<"$AUTH/guard.lock"
else
  exec 8>>"$AUTH/guard.lock"
  /bin/chmod 0600 "$AUTH/guard.lock"
fi
/usr/bin/lockf -s -t0 8 || { printf 'RESULT busy reason=auth-transaction-active\n'; exit 13; }
run= nonce= created=0 had_hosts=0 had_config=0 before_hosts=none before_config=none
possible_write=0 success=0 after_hosts=none after_config=none
read_active() {
  private_file "$AUTH/active.json" || return 1
  [ "$(/usr/bin/stat -f '%z' "$AUTH/active.json")" -le 8192 ] || return 1
  /usr/bin/jq -e --arg policy "$policy" '.schema=="zeo.attended-auth/v3" and .policy==$policy and
    (.nonce|test("^[A-F0-9-]{36}$")) and (.created|type)=="number" and .created>0 and
    ([.had_hosts,.had_config,.possible_write]|all(.==0 or .==1)) and
    (.phase=="PREPARED" or .phase=="POSSIBLE_WRITE" or .phase=="ACTIVE" or .phase=="CLEANED" or .phase=="UNKNOWN")' "$AUTH/active.json" >/dev/null || return 1
  nonce=$(/usr/bin/jq -r .nonce "$AUTH/active.json")
  created=$(/usr/bin/jq -r .created "$AUTH/active.json")
  run="$AUTH/$nonce"; owned_dir "$run" && [ "$(/usr/bin/stat -f '%Mp%Lp' "$run")" = 0700 ] || return 1
  had_hosts=$(/usr/bin/jq -r .had_hosts "$AUTH/active.json")
  had_config=$(/usr/bin/jq -r .had_config "$AUTH/active.json")
  before_hosts=$(/usr/bin/jq -r .before_hosts "$AUTH/active.json")
  before_config=$(/usr/bin/jq -r .before_config "$AUTH/active.json")
  after_hosts=$(/usr/bin/jq -r .after_hosts "$AUTH/active.json")
  after_config=$(/usr/bin/jq -r .after_config "$AUTH/active.json")
  possible_write=$(/usr/bin/jq -r .possible_write "$AUTH/active.json")
}
persist() {
  local phase="$1" tmp="$run/meta.tmp"
  [ ! -e "$tmp" ] && [ ! -L "$tmp" ] || return 1
  (set -C; /usr/bin/jq -n --arg policy "$policy" --arg nonce "$nonce" --arg phase "$phase" --argjson created "$created" \
    --argjson had_hosts "$had_hosts" --argjson had_config "$had_config" --argjson possible_write "$possible_write" \
    --arg before_hosts "$before_hosts" --arg before_config "$before_config" \
    --arg after_hosts "$after_hosts" --arg after_config "$after_config" \
    '{schema:"zeo.attended-auth/v3",policy:$policy,nonce:$nonce,phase:$phase,created:$created,
      had_hosts:$had_hosts,had_config:$had_config,possible_write:$possible_write,
      before_hosts:$before_hosts,before_config:$before_config,after_hosts:$after_hosts,after_config:$after_config}' > "$tmp") || return 1
  /bin/chmod 0600 "$tmp" && /bin/mv "$tmp" "$AUTH/active.json" && bounded 30 /bin/sync
}
stable_backup() {
  local name="$1" h
  [ ! -L "$PROFILE/$name" ] || return 1
  if [ ! -e "$PROFILE/$name" ]; then return 0; fi
  private_file "$PROFILE/$name" && [ "$(/usr/bin/stat -f '%z' "$PROFILE/$name")" -le 1048576 ] || return 1
  h=$(sha "$PROFILE/$name") || return 1
  /bin/cp -p "$PROFILE/$name" "$run/before-$name" || return 1
  private_file "$run/before-$name" && [ "$(sha "$run/before-$name")" = "$h" ] && [ "$(sha "$PROFILE/$name")" = "$h" ] || return 1
  case "$name" in hosts.yml) had_hosts=1; before_hosts="$h";; config.yml) had_config=1; before_config="$h";; esac
}
restore_one() {
  local name="$1" had="$2" expected="$3"
  [ ! -L "$PROFILE/$name" ] || return 1
  if [ "$had" = 1 ]; then
    private_file "$run/before-$name" && [ "$(sha "$run/before-$name")" = "$expected" ] || return 1
    /bin/cp -p "$run/before-$name" "$PROFILE/$name" || return 1
    private_file "$PROFILE/$name" && [ "$(sha "$PROFILE/$name")" = "$expected" ] || return 1
  else
    if [ -e "$PROFILE/$name" ]; then private_file "$PROFILE/$name" || return 1; /bin/rm -f "$PROFILE/$name" || return 1; fi
    [ ! -e "$PROFILE/$name" ] && [ ! -L "$PROFILE/$name" ] || return 1
  fi
}
restore_profile() {
  owned_dir "$PROFILE" || return 1
  restore_one hosts.yml "$had_hosts" "$before_hosts" || return 1
  restore_one config.yml "$had_config" "$before_config" || return 1
}
before_profile_unchanged() {
  local name had expected
  for name in hosts.yml config.yml; do
    if [ "$name" = hosts.yml ]; then had="$had_hosts"; expected="$before_hosts"; else had="$had_config"; expected="$before_config"; fi
    [ ! -L "$PROFILE/$name" ] || return 1
    if [ "$had" = 1 ]; then private_file "$PROFILE/$name" && [ "$(sha "$PROFILE/$name")" = "$expected" ] || return 1
    else [ ! -e "$PROFILE/$name" ] || return 1; fi
  done
}
release_record() {
  persist CLEANED || return 1
  /bin/cp -p "$AUTH/active.json" "$run/receipt.json" || return 1
  private_file "$run/receipt.json" || return 1
  # Backups are retired only after exact restoration and its durable receipt.
  /bin/rm -f "$run/before-hosts.yml" "$run/before-config.yml" || return 1
  /bin/rm -f "$AUTH/active.json" || return 1
  [ ! -e "$AUTH/active.json" ] && [ ! -L "$AUTH/active.json" ] || return 1
  possible_write=0
  return 0
}
unknown() {
  trap - EXIT ERR INT TERM HUP QUIT
  [ -z "$run" ] || persist UNKNOWN || true
  printf 'RESULT unknown reason=%s; retain protected state and reconcile before retry\n' "$1"
  exit 12
}
finish_import() {
  local rc=$?
  trap - EXIT ERR INT TERM HUP QUIT
  unset tok
  if [ "$success" = 1 ]; then return; fi
  if [ "$possible_write" = 1 ]; then
    if restore_profile && release_record; then printf 'RESULT undone reason=import-failed-rc-%s recovery=complete\n' "$rc"; exit 10
    else unknown restore-incomplete; fi
  fi
  if [ -f "$AUTH/active.json" ]; then
    before_profile_unchanged && release_record || unknown prepared-state-cleanup-incomplete
  fi
  printf 'RESULT refused reason=import-preflight-rc-%s; no credential import attempted\n' "$rc"
  exit 11
}
api() {
  local remaining=$((180-(SECONDS-network_started)))
  [ "$remaining" -gt 0 ] || return 1
  [ "$remaining" -le 45 ] || remaining=45
  bounded "$remaining" /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 "$GH" api --hostname github.com "$@" > "$run/api.out" 2> "$run/api.error"
}
if [ "$mode" != import ]; then
  read_active || unknown active-state-unreadable
  if [ "$mode" = status ]; then
    /usr/bin/jq '{schema,nonce,phase,created}' "$AUTH/active.json"
    exit 0
  fi
  [ "$nonce" = "$expected_nonce" ] || unknown changed-auth-attempt
  [ "$(/usr/bin/jq -r .phase "$AUTH/active.json")" = ACTIVE ] || unknown auth-state-not-active
  GH="$run/gh"
  regular "$GH" && [ "$(sha "$GH")" = "$GHHASH" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$GH")" = "$uid:0500" ] || unknown private-gh-changed
  private_file "$PROFILE/hosts.yml" && [ "$(sha "$PROFILE/hosts.yml")" = "$after_hosts" ] || unknown profile-changed-since-import
  if [ "$after_config" = none ]; then
    [ ! -e "$PROFILE/config.yml" ] && [ ! -L "$PROFILE/config.yml" ] || unknown config-changed
  else private_file "$PROFILE/config.yml" && [ "$(sha "$PROFILE/config.yml")" = "$after_config" ] || unknown config-changed; fi
  # Logout is a local effect. Its result is checked, and read errors never mean absent.
  bounded 45 /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 "$GH" auth logout --hostname github.com --user rodriveracom > "$run/logout.out" 2> "$run/logout.error" || unknown logout-failed
  if [ -L "$PROFILE/hosts.yml" ]; then unknown hosts-link-after-logout; fi
  if [ -e "$PROFILE/hosts.yml" ]; then
    private_file "$PROFILE/hosts.yml" || unknown hosts-unreadable-after-logout
    grep_rc=0
    /usr/bin/grep -Ei '^[[:space:]]*(user:[[:space:]]*rodriveracom[[:space:]]*$|rodriveracom:[[:space:]]*$)' "$PROFILE/hosts.yml" >/dev/null || grep_rc=$?
    case "$grep_rc" in 0) unknown target-still-configured;; 1) ;; *) unknown hosts-read-failed;; esac
  else owned_dir "$PROFILE" || unknown profile-absence-unverified; fi
  restore_profile || unknown prior-profile-restore-failed
  release_record || unknown cleanup-receipt-incomplete
  printf 'RESULT cleaned recovery=complete; prior profile restored; revoke this run token on github.com\n'
  exit 0
fi
[ ! -e "$AUTH/active.json" ] && [ ! -L "$AUTH/active.json" ] || unknown previous-auth-attempt-needs-reconciliation
for p in /Users/rodadmin/.config "$PROFILE"; do ensure_dir "$p" || exit 11; done
[ "$(/usr/bin/stat -f '%Mp%Lp' "$PROFILE")" = 0700 ] || { printf 'RESULT refused reason=profile-directory-must-be-0700\n'; exit 11; }
nonce=$(/usr/bin/uuidgen); created=$(/bin/date -u +%s)
[[ "$nonce" =~ ^[A-F0-9-]{36}$ ]] || exit 11
run="$AUTH/$nonce"; /bin/mkdir -m0700 "$run"
trap finish_import EXIT
trap 'exit 12' INT TERM HUP QUIT
stable_backup hosts.yml && stable_backup config.yml || exit 11
if [ "$had_hosts" = 1 ]; then
  grep_rc=0
  /usr/bin/grep -Ei '^[[:space:]]*(user:[[:space:]]*rodriveracom[[:space:]]*$|rodriveracom:[[:space:]]*$)' "$PROFILE/hosts.yml" >/dev/null || grep_rc=$?
  case "$grep_rc" in 0) printf 'Existing operator login is not replaced.\n' >&2; exit 11;; 1) ;; *) exit 11;; esac
fi
persist PREPARED || exit 11
/bin/cp /opt/homebrew/bin/gh "$run/gh" && /bin/chmod 0500 "$run/gh" || exit 11
GH="$run/gh"
regular "$GH" && [ "$(sha "$GH")" = "$GHHASH" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$GH")" = "$uid:0500" ] || exit 11
printf 'Enter this run classic token on the terminal (no echo); choose repo and read:org only, expiry tomorrow: ' >&2
IFS= read -r -s -t300 tok </dev/tty; printf '\n' >&2
[[ "$tok" =~ ^ghp_[A-Za-z0-9_]{20,200}$ ]] || exit 11
# Durable possible-write intent precedes every credential-storage effect.
possible_write=1; persist POSSIBLE_WRITE || unknown write-intent-not-durable
network_started=$SECONDS
printf '%s' "$tok" | bounded 45 /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 "$GH" auth login --hostname github.com --with-token --insecure-storage >/dev/null 2>&1
unset tok
private_file "$PROFILE/hosts.yml" || exit 10
after_hosts=$(sha "$PROFILE/hosts.yml")
if [ -e "$PROFILE/config.yml" ] || [ -L "$PROFILE/config.yml" ]; then private_file "$PROFILE/config.yml" || exit 10; after_config=$(sha "$PROFILE/config.yml"); fi
api --include -H 'X-GitHub-Api-Version: 2022-11-28' user || exit 10
/usr/bin/awk 'body {sub(/\r$/, "");print;next} /^\r?$/ {body=1}' "$run/api.out" > "$run/user.json"
/usr/bin/jq -e '.login=="rodriveracom" and .id==101320' "$run/user.json" >/dev/null || exit 10
scope_lines=$(/usr/bin/awk 'tolower($0) ~ /^x-oauth-scopes:/ {sub(/^[^:]*:[ \t]*/,"");sub(/\r$/,"");print}' "$run/api.out")
[ "$(printf '%s\n' "$scope_lines" | /usr/bin/wc -l | /usr/bin/tr -d ' ')" = 1 ] || exit 10
scopes=$(printf '%s\n' "$scope_lines" | /usr/bin/tr ',' '\n' | /usr/bin/awk '{$1=$1;print}' | /usr/bin/sort)
[ "$scopes" = "$(printf 'read:org\nrepo')" ] || { printf 'Token scopes must be exactly repo and read:org.\n' >&2; exit 10; }
# These are bounded samples, not a complete administrative snapshot.
for ep in \
  'repos/rodriveracom/zeo-operator/contents/veto-list.md?ref=main' \
  'repos/rodriveracom/zeo-operator/rules/branches/main' \
  'repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow351-20261013/operator-rulesets/SHA256SUMS?ref=57637010822a0e1d68d67e39a2712b7466263d65' \
  'repos/zeroemployeeorg/zeocore/pulls/121'; do api "$ep" || exit 10; done
for repo in profrodai/sovereign-agent rodriveracom/zeoconnect zeroemployeeorg/zeocore; do
  api "repos/$repo" || exit 10
  /usr/bin/jq -e '.permissions.admin==true' "$run/api.out" >/dev/null || exit 10
  api "repos/$repo/rulesets?includes_parents=true" || exit 10
done
# Only Core's collaborator read is required by the full snapshot; don't invent membership elsewhere.
api 'repos/zeroemployeeorg/zeocore/collaborators/matorclawson/permission' || exit 10
api 'repos/zeroemployeeorg/zeocore/collaborators?affiliation=direct' || exit 10
private_file "$PROFILE/hosts.yml" && [ "$(sha "$PROFILE/hosts.yml")" = "$after_hosts" ] || exit 10
persist ACTIVE || unknown active-receipt-write-failed
success=1; trap - EXIT ERR INT TERM HUP QUIT
printf 'RESULT ready bridge_nonce=%s; identity verified; exact repo/read:org; 12 sampled reads passed; full 19-repository snapshot still required in controller\n' "$nonce"
ZEO_AUTH_ROLE_BODY
[ "$(printf '%s' "$role_body" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')" = "$ROLE_SHA" ] || refuse role-program-pin
scratch=$(/usr/bin/mktemp -d /private/var/tmp/zeo-auth-guard.XXXXXXXX)
/bin/chmod 0755 "$scratch"
/usr/bin/install -d -o root -g wheel -m0700 "$scratch/private"
finish_guard() {
  local rc=$?
  trap - EXIT
  /bin/rm -f "$scratch/role.sh" "$scratch/private/status.json" "$scratch/private/controller.log"
  /bin/rmdir "$scratch/private" "$scratch" || { printf 'RESULT unknown reason=guard-scratch-cleanup\n'; exit 12; }
  exit "$rc"
}
trap finish_guard EXIT
printf '%s' "$role_body" > "$scratch/role.sh"
/bin/chmod 0755 "$scratch/role.sh"
[ "$(/usr/bin/shasum -a256 "$scratch/role.sh" | /usr/bin/awk '{print $1}')" = "$ROLE_SHA" ] || refuse captured-role-pin
if [ "$mode" = import ]; then
  # Root owns the controller fence; credentials are handled only by the native operator account.
  /usr/bin/sudo -n -H -u rodadmin /usr/bin/env -i HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh \
    GH_PROMPT_DISABLED=1 PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
    /bin/bash --noprofile --norc "$scratch/role.sh" import "$ROLE_SHA" none
  exit $?
fi
/usr/bin/sudo -n -H -u rodadmin /usr/bin/env -i HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh \
  GH_PROMPT_DISABLED=1 PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
  /bin/bash --noprofile --norc "$scratch/role.sh" status "$ROLE_SHA" none > "$scratch/private/status.json" || refuse auth-state-unreadable
/usr/bin/jq -e '.phase=="ACTIVE" and (.nonce|test("^[A-F0-9-]{36}$")) and .created>0' "$scratch/private/status.json" >/dev/null || refuse auth-state-not-active
nonce=$(/usr/bin/jq -r .nonce "$scratch/private/status.json")
created=$(/usr/bin/jq -r .created "$scratch/private/status.json")
trusted_dir "$PUBLIC" || refuse unsafe-controller-result-directory
log="$PUBLIC/golive-6-1.log"
[ -f "$log" ] && [ ! -L "$log" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$log")" = 0:0644 ] || refuse controller-result-unreadable
[ "$(/usr/bin/stat -f '%z' "$log")" -le 1048576 ] || refuse controller-result-oversize
# Capture a stable root-owned result while holding the controller fence.
before=$(/usr/bin/shasum -a256 "$log" | /usr/bin/awk '{print $1}')
/bin/cp "$log" "$scratch/private/controller.log"
[ "$(/usr/bin/shasum -a256 "$log" | /usr/bin/awk '{print $1}')" = "$before" ] &&
  [ "$(/usr/bin/shasum -a256 "$scratch/private/controller.log" | /usr/bin/awk '{print $1}')" = "$before" ] || refuse controller-result-changed
mtime=$(/usr/bin/stat -f '%m' "$log"); now=$(/bin/date -u +%s)
[ "$mtime" -ge "$created" ] && [ "$mtime" -le "$now" ] || refuse stale-or-future-controller-result
last=$(/usr/bin/tail -n1 "$scratch/private/controller.log")
# Only a final complete recovery or a final PROVED permits deletion/revocation guidance.
# An uncompleted result-pending line, UNKNOWN/incomplete recovery or MERGED-LATE does not.
case "$last" in
  *"merge_state=UNKNOWN"*|*"merge_state=MERGED"*) refuse controller-merge-state-unresolved;;
  *" phase=recovery PROVED merge_commit="*) ;;
  *" phase=recovery UNDONE recovery=complete "*) ;;
  *) refuse controller-recovery-not-proved-complete;;
esac
/usr/bin/grep -Fq 'sow=zeo-rt#359 ' "$scratch/private/controller.log" || refuse foreign-controller-result
# The controller mutex remains owned throughout credential cleanup.
/usr/bin/sudo -n -H -u rodadmin /usr/bin/env -i HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh \
  GH_PROMPT_DISABLED=1 PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
  /bin/bash --noprofile --norc "$scratch/role.sh" cleanup "$ROLE_SHA" "$nonce"
ZEO_AUTH_ROOT_PROGRAM
[ "$(printf '%s' "$root_program" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')" = f71abccb6c6b2833845fdac6b24478442b4121e4079a3b26e30fa3d6dd0e6175 ] || exit 11
printf -v root_cmd '%q ' /usr/bin/sudo /usr/bin/env -u BASH_ENV -u ENV /bin/bash --noprofile --norc -c "$root_program" zeo-auth-guard import
printf -v admin_cmd '%q ' /usr/bin/env -i HOME=/Users/rodadmin PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /bin/bash --noprofile --norc -c "$root_cmd"
printf 'Attended operator import: rodadmin and sudo passwords on this terminal; never paste a token into chat.\n' >&2
rc=0
/usr/bin/su rodadmin -f -c "$admin_cmd" </dev/tty || rc=$?
case "$rc" in
  0|10|11|12|13|14) exit "$rc";;
  *) printf 'RESULT unknown reason=privileged-hop-or-result-lost rc=%s; do not infer token absence or retry work\n' "$rc"; exit 12;;
esac
ZEO_AUTH_PASTE
```

## Step 3 (Mac mini, as rodbot): run the controller

Paste this block. It asks for the rodadmin and sudo passwords again. It prints progress, and ends with one result line:

| Result line | What it means | What to do |
|---|---|---|
| `PROVED merge_commit=… release_tag=…` | zeocore #125 merged by the merger, the merger is back in plan mode | tell the Architect the line, then go to step 4 |
| `UNDONE recovery=complete reason=…` | it stopped before merging, or after undoing, and everything is back as it was | tell the Architect the line, then go to step 4 |
| `UNDONE recovery=not-needed reason=…` | it refused before changing anything, for example a wrong password or #125 not clean | tell the Architect the line; go to step 4 |
| `UNDONE … reason=other-Core-ready-or-unreadable-register` | another zeocore PR is ready in the register, or the register could not be read | **stop.** Send the Architect the line word for word. Do not retry, do not touch the register. Read it as complete recovery only if the line says `recovery=complete`; then step 4 |
| `UNDONE recovery=incomplete …`, `recovery=unknown …` or `recovery=state-unreadable …` | the undo could not finish, or the outcome is not known | paste step 3 again; it recovers. If it repeats, tell the Architect the line, and do step 4 |
| `BUSY operation-in-progress …` | another paste is still running | wait for that one's result; don't paste a third time |
| `MERGED-LATE recovery=complete …` | #125 merged, but after the wait window, everything restored | tell the Architect the line; step 4 |
| `MERGED-LATE recovery=incomplete …` | #125 merged, but the cleanup did not finish | paste step 3 again to finish the cleanup; step 4 |

Lines before the last are progress; only the last line is the result. A second paste only reports `BUSY` while one runs. A second `RESULT unknown` can print after `ready` or `cleaned` in the import and cleanup pastes: treat the last one as the result, and see the fallback below if it says refused or unknown.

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
  if [ -n "$rt_fetch" ] && [ "$rt_keep_fetch" = 0 ]; then /bin/rm -f "$rt_fetch/source.json" "$rt_fetch/source-read-error" "$rt_fetch/golive-6-1-v3.2f-revb.sh" "$rt_fetch/result"; /bin/rmdir "$rt_fetch" || true; fi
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
readonly rt_source_commit='b2899a6729de29d2fd04e769bcc7a5d31cb12dd9'
readonly rt_source_sha='fca2803ca5d3eddae1a521aaada5a1c58b7d1d0c93115d10bd4bfe3e051f17a1'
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
    "$rt_source_commit:projects/zero-employee/evidence/zeo-rt/sow448-20261014/golive-6-1-v3.2f-revb.sh" \
    > "$rt_fetch/golive-6-1-v3.2f-revb.sh" </dev/null 2> "$rt_fetch/source-read-error"; then
    [ "$(/usr/bin/shasum -a256 "$rt_fetch/golive-6-1-v3.2f-revb.sh" | /usr/bin/awk '{print $1}')" = "$rt_source_sha" ] || abort local-controller-hash
    rt_source_ready=1
    break
  fi
done
if [ "$rt_source_ready" = 0 ]; then
  rt_fetch_call /opt/homebrew/bin/gh api --hostname github.com \
    "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow448-20261014/golive-6-1-v3.2f-revb.sh?ref=$rt_source_commit" > "$rt_fetch/source.json" </dev/null
  /usr/bin/jq -jr '.content|gsub("\n";"")|@base64d' "$rt_fetch/source.json" > "$rt_fetch/golive-6-1-v3.2f-revb.sh"
fi
[ "$(/usr/bin/shasum -a256 "$rt_fetch/golive-6-1-v3.2f-revb.sh" | /usr/bin/awk '{print $1}')" = "$rt_source_sha" ] || abort downloaded-controller-hash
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
[[ "$1" =~ ^/Users/Shared/zeo-golive-fetch\.[A-Za-z0-9]+/golive-6-1-v3.2f-revb.sh$ && "$2" =~ ^[0-9a-f]{64}$ ]] || exit 2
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
for rt_file in "$rt_public/golive-6-1-v3.2f-revb.sh" "$rt_public/golive-6-1.log"; do
  [ ! -L "$rt_file" ] && { [ ! -e "$rt_file" ] || [ -f "$rt_file" ]; } || exit 2
done
/usr/bin/install -o root -g wheel -m0755 "$rt_private/controller.sh" "$rt_public/golive-6-1-v3.2f-revb.sh"
[ "$(/usr/bin/shasum -a256 "$rt_public/golive-6-1-v3.2f-revb.sh" | /usr/bin/awk '{print $1}')" = "$2" ] || exit 2
rt_controller_started=1
printf 'STARTED controller=golive-6-1-v3.2f-revb\n'
# The controller holds one kernel FD lock during both normal work and automatic recovery.
/usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
  SUDO_USER="$SUDO_USER" SUDO_UID="$SUDO_UID" \
  /bin/bash "$rt_private/controller.sh" </dev/null
ZEO_ROOT_PROGRAM
printf -v rt_root_cmd '%q ' /usr/bin/sudo /usr/bin/env -u BASH_ENV -u ENV \
  /bin/bash --noprofile --norc -c "$rt_root_program" zeo-golive-bootstrap \
  "$rt_fetch/golive-6-1-v3.2f-revb.sh" "$rt_source_sha"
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

## Step 4 (Mac mini, as rodbot): clean the token off rodadmin

Do this right after step 3, whatever its result, and only when the controller has finished (not while a `BUSY` is showing). It asks for the rodadmin and sudo passwords. It refuses, and says so, when the controller's recorded state is not clean (for example unknown); that is the fallback below. The last line:

| Last line | What to do |
|---|---|
| `RESULT cleaned recovery=complete; prior profile restored; …` | done; go to step 5 |
| `RESULT busy …` | the controller is still running; wait for its result |
| `RESULT held …`, `RESULT refused …` or `RESULT unknown …` | go to the fallback below |

```bash
/usr/bin/env -i HOME=/Users/rodbot PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /bin/bash --noprofile --norc <<'ZEO_AUTH_PASTE'
set -euo pipefail
set +x
[ "$(/usr/bin/id -u)" = 501 ] && [ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || exit 11
/usr/bin/dscl . -read /Users/rodadmin UserShell | /usr/bin/grep -Fxq 'UserShell: /bin/zsh' || exit 11
IFS= read -r -d '' root_program <<'ZEO_AUTH_ROOT_PROGRAM' || true
bounded() {
  local limit="$1"; shift
  /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C ZEO_GOLIVE_RECOVERY="${ZEO_GOLIVE_RECOVERY:-0}" /usr/bin/perl -MPOSIX -e '
    my $limit=shift @ARGV; $limit =~ /^\d+$/ && $limit>0 or exit 125;
    my $recover=$ENV{ZEO_GOLIVE_RECOVERY} // 0;
    my $pid=fork(); defined($pid) or exit 125;
    if (!$pid) {
      defined(POSIX::setpgid(0,0)) or POSIX::_exit(125);
      $SIG{$_}=$recover ? "IGNORE" : "DEFAULT" for qw(INT TERM HUP QUIT);
      exec {$ARGV[0]} @ARGV; POSIX::_exit(127);
    }
    POSIX::setpgid($pid,$pid);
    my $stop=sub {kill "TERM",-$pid; select undef,undef,undef,1; kill "KILL",-$pid;};
    for my $sig (qw(INT TERM HUP QUIT)) {
      $SIG{$sig}=$recover ? "IGNORE" : sub {$stop->(); exit 130;};
    }
    my $has_progress=open my $progress, ">&=4";
    my $remaining=$limit; my $elapsed=0; my $step=$remaining<30 ? $remaining : 30;
    $SIG{ALRM}=sub {
      $remaining-=$step; $elapsed+=$step;
      if ($remaining<=0) {$stop->(); exit 124;}
      if ($has_progress) {print $progress "waiting bounded-call elapsed=${elapsed}s deadline=${limit}s\n";}
      $step=$remaining<30 ? $remaining : 30; alarm $step;
    };
    alarm $step;
    my $rc;
    while (1) {
      my $w=waitpid($pid,0);
      if ($w==$pid) {$rc=$?; last;}
      next if $w==-1 && $!{EINTR};
      $stop->(); print STDERR "bounded: child wait failed; owned group stopped\n"; exit 125;
    }
    alarm 0;
    exit(($rc & 127) ? 128+($rc & 127) : $rc>>8);
  ' "$limit" "$@"
}
set -Eeuo pipefail
set +x
umask 077
export LC_ALL=C HOME=/var/empty
cd /
mode="$1"
case "$mode" in import|cleanup) ;; *) exit 11;; esac
[ "$(/usr/bin/id -u)" = 0 ] && [ "$SUDO_USER" = rodadmin ] && [ "$SUDO_UID" = "$(/usr/bin/id -u rodadmin)" ] || exit 11
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || exit 11
readonly STATE_ROOT=/private/var/db/zeo-setup/golive-6-1-v2
readonly MUTEX=/private/var/db/zeo-setup/golive-6-1-v2/controller.lock
readonly OPLOCK=/private/var/db/zeo-setup/golive-6-1-v2/operation.lock
readonly PUBLIC=/Users/Shared/zeo-setup
readonly ROLE_SHA=f485905cbda9c177f7dadd6076e4ffc2784802f67041da1aaf325b7bdcf708e5
readonly JQHASH=b16bc93b2f3c69ce3134f20b796bb72aa3410b10166566ac2ca1bee5e4153ed5
trusted_dir() {
  local p="$1" m
  while [ "$p" != / ]; do
    [ -d "$p" ] && [ ! -L "$p" ] && [ "$(/usr/bin/stat -f '%u' "$p")" = 0 ] || return 1
    m=$(/usr/bin/stat -f '%Mp%Lp' "$p") || return 1
    if [ "$p" = /Users/Shared ]; then [ "$m" = 1777 ] || return 1
    else (( (8#$m & 0022) == 0 )) || return 1; fi
    [ "$(/bin/ls -lde "$p" | /usr/bin/wc -l | /usr/bin/tr -d ' ')" = 1 ] || return 1
    p=$(/usr/bin/dirname "$p")
  done
}
refuse() { printf 'RESULT held reason=%s; no credential change\n' "$1"; exit 14; }
trusted_dir "$STATE_ROOT" || refuse unsafe-controller-state
[ -f "$MUTEX" ] && [ ! -L "$MUTEX" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$MUTEX")" = 0:0600 ] || refuse controller-mutex-unavailable
exec 9>>"$MUTEX"
# The exact same BSD descriptor-lock primitive as the approved controller.
/usr/bin/lockf -s -t0 9 || refuse controller-still-running
[ ! -e "$OPLOCK" ] && [ ! -L "$OPLOCK" ] || refuse controller-recovery-still-pending
[ "$(/usr/bin/shasum -a256 /usr/bin/jq | /usr/bin/awk '{print $1}')" = "$JQHASH" ] || refuse jq-changed
IFS= read -r -d '' role_body <<'ZEO_AUTH_ROLE_BODY' || true
bounded() {
  local limit="$1"; shift
  /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C ZEO_GOLIVE_RECOVERY="${ZEO_GOLIVE_RECOVERY:-0}" /usr/bin/perl -MPOSIX -e '
    my $limit=shift @ARGV; $limit =~ /^\d+$/ && $limit>0 or exit 125;
    my $recover=$ENV{ZEO_GOLIVE_RECOVERY} // 0;
    my $pid=fork(); defined($pid) or exit 125;
    if (!$pid) {
      defined(POSIX::setpgid(0,0)) or POSIX::_exit(125);
      $SIG{$_}=$recover ? "IGNORE" : "DEFAULT" for qw(INT TERM HUP QUIT);
      exec {$ARGV[0]} @ARGV; POSIX::_exit(127);
    }
    POSIX::setpgid($pid,$pid);
    my $stop=sub {kill "TERM",-$pid; select undef,undef,undef,1; kill "KILL",-$pid;};
    for my $sig (qw(INT TERM HUP QUIT)) {
      $SIG{$sig}=$recover ? "IGNORE" : sub {$stop->(); exit 130;};
    }
    my $has_progress=open my $progress, ">&=4";
    my $remaining=$limit; my $elapsed=0; my $step=$remaining<30 ? $remaining : 30;
    $SIG{ALRM}=sub {
      $remaining-=$step; $elapsed+=$step;
      if ($remaining<=0) {$stop->(); exit 124;}
      if ($has_progress) {print $progress "waiting bounded-call elapsed=${elapsed}s deadline=${limit}s\n";}
      $step=$remaining<30 ? $remaining : 30; alarm $step;
    };
    alarm $step;
    my $rc;
    while (1) {
      my $w=waitpid($pid,0);
      if ($w==$pid) {$rc=$?; last;}
      next if $w==-1 && $!{EINTR};
      $stop->(); print STDERR "bounded: child wait failed; owned group stopped\n"; exit 125;
    }
    alarm 0;
    exit(($rc & 127) ? 128+($rc & 127) : $rc>>8);
  ' "$limit" "$@"
}
set -Eeuo pipefail
set +x
umask 077
export LC_ALL=C
cd /
readonly PROFILE=/Users/rodadmin/.config/gh
readonly AUTH=/Users/rodadmin/.local/share/zeo-golive-auth/v3
readonly GHHASH=db2578e119b888fa9ed294fbc9db7f25133954078529aed06e8c9d6ada11a8bc
readonly JQHASH=b16bc93b2f3c69ce3134f20b796bb72aa3410b10166566ac2ca1bee5e4153ed5
mode="$1"; policy="$2"; expected_nonce="$3"
case "$mode" in import|status|cleanup) ;; *) exit 11;; esac
[[ "$policy" =~ ^[0-9a-f]{64}$ ]] || exit 11
[ "$(/usr/bin/id -un)" = rodadmin ] || exit 11
uid=$(/usr/bin/id -u)
[ "$(/usr/bin/shasum -a256 /usr/bin/jq | /usr/bin/awk '{print $1}')" = "$JQHASH" ] || exit 11
sha() { /usr/bin/shasum -a256 "$1" | /usr/bin/awk '{print $1}'; }
regular() { [ -f "$1" ] && [ ! -L "$1" ]; }
owned_dir() {
  local p="$1" m
  [ -d "$p" ] && [ ! -L "$p" ] && [ "$(/usr/bin/stat -f '%u' "$p")" = "$uid" ] || return 1
  m=$(/usr/bin/stat -f '%Mp%Lp' "$p") || return 1
  (( (8#$m & 0022) == 0 ))
}
private_file() {
  regular "$1" && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$1")" = "$uid:0600" ]
}
ensure_dir() {
  if [ -e "$1" ] || [ -L "$1" ]; then owned_dir "$1"; else /bin/mkdir -m0700 "$1"; fi
}
for p in /Users/rodadmin /Users/rodadmin/.local /Users/rodadmin/.local/share /Users/rodadmin/.local/share/zeo-golive-auth "$AUTH"; do
  if [ "$mode" = import ]; then ensure_dir "$p" || exit 11; else owned_dir "$p" || exit 11; fi
done
[ "$(/usr/bin/stat -f '%d' "$AUTH")" = "$(/usr/bin/stat -f '%d' /private/var/db)" ] || exit 11
[ "$(/usr/bin/stat -f '%Mp%Lp' "$AUTH")" = 0700 ] || exit 11
if [ -e "$AUTH/guard.lock" ] || [ -L "$AUTH/guard.lock" ]; then private_file "$AUTH/guard.lock" || exit 11; fi
if [ "$mode" = status ]; then
  private_file "$AUTH/guard.lock" || exit 11
  exec 8<"$AUTH/guard.lock"
else
  exec 8>>"$AUTH/guard.lock"
  /bin/chmod 0600 "$AUTH/guard.lock"
fi
/usr/bin/lockf -s -t0 8 || { printf 'RESULT busy reason=auth-transaction-active\n'; exit 13; }
run= nonce= created=0 had_hosts=0 had_config=0 before_hosts=none before_config=none
possible_write=0 success=0 after_hosts=none after_config=none
read_active() {
  private_file "$AUTH/active.json" || return 1
  [ "$(/usr/bin/stat -f '%z' "$AUTH/active.json")" -le 8192 ] || return 1
  /usr/bin/jq -e --arg policy "$policy" '.schema=="zeo.attended-auth/v3" and .policy==$policy and
    (.nonce|test("^[A-F0-9-]{36}$")) and (.created|type)=="number" and .created>0 and
    ([.had_hosts,.had_config,.possible_write]|all(.==0 or .==1)) and
    (.phase=="PREPARED" or .phase=="POSSIBLE_WRITE" or .phase=="ACTIVE" or .phase=="CLEANED" or .phase=="UNKNOWN")' "$AUTH/active.json" >/dev/null || return 1
  nonce=$(/usr/bin/jq -r .nonce "$AUTH/active.json")
  created=$(/usr/bin/jq -r .created "$AUTH/active.json")
  run="$AUTH/$nonce"; owned_dir "$run" && [ "$(/usr/bin/stat -f '%Mp%Lp' "$run")" = 0700 ] || return 1
  had_hosts=$(/usr/bin/jq -r .had_hosts "$AUTH/active.json")
  had_config=$(/usr/bin/jq -r .had_config "$AUTH/active.json")
  before_hosts=$(/usr/bin/jq -r .before_hosts "$AUTH/active.json")
  before_config=$(/usr/bin/jq -r .before_config "$AUTH/active.json")
  after_hosts=$(/usr/bin/jq -r .after_hosts "$AUTH/active.json")
  after_config=$(/usr/bin/jq -r .after_config "$AUTH/active.json")
  possible_write=$(/usr/bin/jq -r .possible_write "$AUTH/active.json")
}
persist() {
  local phase="$1" tmp="$run/meta.tmp"
  [ ! -e "$tmp" ] && [ ! -L "$tmp" ] || return 1
  (set -C; /usr/bin/jq -n --arg policy "$policy" --arg nonce "$nonce" --arg phase "$phase" --argjson created "$created" \
    --argjson had_hosts "$had_hosts" --argjson had_config "$had_config" --argjson possible_write "$possible_write" \
    --arg before_hosts "$before_hosts" --arg before_config "$before_config" \
    --arg after_hosts "$after_hosts" --arg after_config "$after_config" \
    '{schema:"zeo.attended-auth/v3",policy:$policy,nonce:$nonce,phase:$phase,created:$created,
      had_hosts:$had_hosts,had_config:$had_config,possible_write:$possible_write,
      before_hosts:$before_hosts,before_config:$before_config,after_hosts:$after_hosts,after_config:$after_config}' > "$tmp") || return 1
  /bin/chmod 0600 "$tmp" && /bin/mv "$tmp" "$AUTH/active.json" && bounded 30 /bin/sync
}
stable_backup() {
  local name="$1" h
  [ ! -L "$PROFILE/$name" ] || return 1
  if [ ! -e "$PROFILE/$name" ]; then return 0; fi
  private_file "$PROFILE/$name" && [ "$(/usr/bin/stat -f '%z' "$PROFILE/$name")" -le 1048576 ] || return 1
  h=$(sha "$PROFILE/$name") || return 1
  /bin/cp -p "$PROFILE/$name" "$run/before-$name" || return 1
  private_file "$run/before-$name" && [ "$(sha "$run/before-$name")" = "$h" ] && [ "$(sha "$PROFILE/$name")" = "$h" ] || return 1
  case "$name" in hosts.yml) had_hosts=1; before_hosts="$h";; config.yml) had_config=1; before_config="$h";; esac
}
restore_one() {
  local name="$1" had="$2" expected="$3"
  [ ! -L "$PROFILE/$name" ] || return 1
  if [ "$had" = 1 ]; then
    private_file "$run/before-$name" && [ "$(sha "$run/before-$name")" = "$expected" ] || return 1
    /bin/cp -p "$run/before-$name" "$PROFILE/$name" || return 1
    private_file "$PROFILE/$name" && [ "$(sha "$PROFILE/$name")" = "$expected" ] || return 1
  else
    if [ -e "$PROFILE/$name" ]; then private_file "$PROFILE/$name" || return 1; /bin/rm -f "$PROFILE/$name" || return 1; fi
    [ ! -e "$PROFILE/$name" ] && [ ! -L "$PROFILE/$name" ] || return 1
  fi
}
restore_profile() {
  owned_dir "$PROFILE" || return 1
  restore_one hosts.yml "$had_hosts" "$before_hosts" || return 1
  restore_one config.yml "$had_config" "$before_config" || return 1
}
before_profile_unchanged() {
  local name had expected
  for name in hosts.yml config.yml; do
    if [ "$name" = hosts.yml ]; then had="$had_hosts"; expected="$before_hosts"; else had="$had_config"; expected="$before_config"; fi
    [ ! -L "$PROFILE/$name" ] || return 1
    if [ "$had" = 1 ]; then private_file "$PROFILE/$name" && [ "$(sha "$PROFILE/$name")" = "$expected" ] || return 1
    else [ ! -e "$PROFILE/$name" ] || return 1; fi
  done
}
release_record() {
  persist CLEANED || return 1
  /bin/cp -p "$AUTH/active.json" "$run/receipt.json" || return 1
  private_file "$run/receipt.json" || return 1
  # Backups are retired only after exact restoration and its durable receipt.
  /bin/rm -f "$run/before-hosts.yml" "$run/before-config.yml" || return 1
  /bin/rm -f "$AUTH/active.json" || return 1
  [ ! -e "$AUTH/active.json" ] && [ ! -L "$AUTH/active.json" ] || return 1
  possible_write=0
  return 0
}
unknown() {
  trap - EXIT ERR INT TERM HUP QUIT
  [ -z "$run" ] || persist UNKNOWN || true
  printf 'RESULT unknown reason=%s; retain protected state and reconcile before retry\n' "$1"
  exit 12
}
finish_import() {
  local rc=$?
  trap - EXIT ERR INT TERM HUP QUIT
  unset tok
  if [ "$success" = 1 ]; then return; fi
  if [ "$possible_write" = 1 ]; then
    if restore_profile && release_record; then printf 'RESULT undone reason=import-failed-rc-%s recovery=complete\n' "$rc"; exit 10
    else unknown restore-incomplete; fi
  fi
  if [ -f "$AUTH/active.json" ]; then
    before_profile_unchanged && release_record || unknown prepared-state-cleanup-incomplete
  fi
  printf 'RESULT refused reason=import-preflight-rc-%s; no credential import attempted\n' "$rc"
  exit 11
}
api() {
  local remaining=$((180-(SECONDS-network_started)))
  [ "$remaining" -gt 0 ] || return 1
  [ "$remaining" -le 45 ] || remaining=45
  bounded "$remaining" /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 "$GH" api --hostname github.com "$@" > "$run/api.out" 2> "$run/api.error"
}
if [ "$mode" != import ]; then
  read_active || unknown active-state-unreadable
  if [ "$mode" = status ]; then
    /usr/bin/jq '{schema,nonce,phase,created}' "$AUTH/active.json"
    exit 0
  fi
  [ "$nonce" = "$expected_nonce" ] || unknown changed-auth-attempt
  [ "$(/usr/bin/jq -r .phase "$AUTH/active.json")" = ACTIVE ] || unknown auth-state-not-active
  GH="$run/gh"
  regular "$GH" && [ "$(sha "$GH")" = "$GHHASH" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$GH")" = "$uid:0500" ] || unknown private-gh-changed
  private_file "$PROFILE/hosts.yml" && [ "$(sha "$PROFILE/hosts.yml")" = "$after_hosts" ] || unknown profile-changed-since-import
  if [ "$after_config" = none ]; then
    [ ! -e "$PROFILE/config.yml" ] && [ ! -L "$PROFILE/config.yml" ] || unknown config-changed
  else private_file "$PROFILE/config.yml" && [ "$(sha "$PROFILE/config.yml")" = "$after_config" ] || unknown config-changed; fi
  # Logout is a local effect. Its result is checked, and read errors never mean absent.
  bounded 45 /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 "$GH" auth logout --hostname github.com --user rodriveracom > "$run/logout.out" 2> "$run/logout.error" || unknown logout-failed
  if [ -L "$PROFILE/hosts.yml" ]; then unknown hosts-link-after-logout; fi
  if [ -e "$PROFILE/hosts.yml" ]; then
    private_file "$PROFILE/hosts.yml" || unknown hosts-unreadable-after-logout
    grep_rc=0
    /usr/bin/grep -Ei '^[[:space:]]*(user:[[:space:]]*rodriveracom[[:space:]]*$|rodriveracom:[[:space:]]*$)' "$PROFILE/hosts.yml" >/dev/null || grep_rc=$?
    case "$grep_rc" in 0) unknown target-still-configured;; 1) ;; *) unknown hosts-read-failed;; esac
  else owned_dir "$PROFILE" || unknown profile-absence-unverified; fi
  restore_profile || unknown prior-profile-restore-failed
  release_record || unknown cleanup-receipt-incomplete
  printf 'RESULT cleaned recovery=complete; prior profile restored; revoke this run token on github.com\n'
  exit 0
fi
[ ! -e "$AUTH/active.json" ] && [ ! -L "$AUTH/active.json" ] || unknown previous-auth-attempt-needs-reconciliation
for p in /Users/rodadmin/.config "$PROFILE"; do ensure_dir "$p" || exit 11; done
[ "$(/usr/bin/stat -f '%Mp%Lp' "$PROFILE")" = 0700 ] || { printf 'RESULT refused reason=profile-directory-must-be-0700\n'; exit 11; }
nonce=$(/usr/bin/uuidgen); created=$(/bin/date -u +%s)
[[ "$nonce" =~ ^[A-F0-9-]{36}$ ]] || exit 11
run="$AUTH/$nonce"; /bin/mkdir -m0700 "$run"
trap finish_import EXIT
trap 'exit 12' INT TERM HUP QUIT
stable_backup hosts.yml && stable_backup config.yml || exit 11
if [ "$had_hosts" = 1 ]; then
  grep_rc=0
  /usr/bin/grep -Ei '^[[:space:]]*(user:[[:space:]]*rodriveracom[[:space:]]*$|rodriveracom:[[:space:]]*$)' "$PROFILE/hosts.yml" >/dev/null || grep_rc=$?
  case "$grep_rc" in 0) printf 'Existing operator login is not replaced.\n' >&2; exit 11;; 1) ;; *) exit 11;; esac
fi
persist PREPARED || exit 11
/bin/cp /opt/homebrew/bin/gh "$run/gh" && /bin/chmod 0500 "$run/gh" || exit 11
GH="$run/gh"
regular "$GH" && [ "$(sha "$GH")" = "$GHHASH" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$GH")" = "$uid:0500" ] || exit 11
printf 'Enter this run classic token on the terminal (no echo); choose repo and read:org only, expiry tomorrow: ' >&2
IFS= read -r -s -t300 tok </dev/tty; printf '\n' >&2
[[ "$tok" =~ ^ghp_[A-Za-z0-9_]{20,200}$ ]] || exit 11
# Durable possible-write intent precedes every credential-storage effect.
possible_write=1; persist POSSIBLE_WRITE || unknown write-intent-not-durable
network_started=$SECONDS
printf '%s' "$tok" | bounded 45 /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 "$GH" auth login --hostname github.com --with-token --insecure-storage >/dev/null 2>&1
unset tok
private_file "$PROFILE/hosts.yml" || exit 10
after_hosts=$(sha "$PROFILE/hosts.yml")
if [ -e "$PROFILE/config.yml" ] || [ -L "$PROFILE/config.yml" ]; then private_file "$PROFILE/config.yml" || exit 10; after_config=$(sha "$PROFILE/config.yml"); fi
api --include -H 'X-GitHub-Api-Version: 2022-11-28' user || exit 10
/usr/bin/awk 'body {sub(/\r$/, "");print;next} /^\r?$/ {body=1}' "$run/api.out" > "$run/user.json"
/usr/bin/jq -e '.login=="rodriveracom" and .id==101320' "$run/user.json" >/dev/null || exit 10
scope_lines=$(/usr/bin/awk 'tolower($0) ~ /^x-oauth-scopes:/ {sub(/^[^:]*:[ \t]*/,"");sub(/\r$/,"");print}' "$run/api.out")
[ "$(printf '%s\n' "$scope_lines" | /usr/bin/wc -l | /usr/bin/tr -d ' ')" = 1 ] || exit 10
scopes=$(printf '%s\n' "$scope_lines" | /usr/bin/tr ',' '\n' | /usr/bin/awk '{$1=$1;print}' | /usr/bin/sort)
[ "$scopes" = "$(printf 'read:org\nrepo')" ] || { printf 'Token scopes must be exactly repo and read:org.\n' >&2; exit 10; }
# These are bounded samples, not a complete administrative snapshot.
for ep in \
  'repos/rodriveracom/zeo-operator/contents/veto-list.md?ref=main' \
  'repos/rodriveracom/zeo-operator/rules/branches/main' \
  'repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow351-20261013/operator-rulesets/SHA256SUMS?ref=57637010822a0e1d68d67e39a2712b7466263d65' \
  'repos/zeroemployeeorg/zeocore/pulls/121'; do api "$ep" || exit 10; done
for repo in profrodai/sovereign-agent rodriveracom/zeoconnect zeroemployeeorg/zeocore; do
  api "repos/$repo" || exit 10
  /usr/bin/jq -e '.permissions.admin==true' "$run/api.out" >/dev/null || exit 10
  api "repos/$repo/rulesets?includes_parents=true" || exit 10
done
# Only Core's collaborator read is required by the full snapshot; don't invent membership elsewhere.
api 'repos/zeroemployeeorg/zeocore/collaborators/matorclawson/permission' || exit 10
api 'repos/zeroemployeeorg/zeocore/collaborators?affiliation=direct' || exit 10
private_file "$PROFILE/hosts.yml" && [ "$(sha "$PROFILE/hosts.yml")" = "$after_hosts" ] || exit 10
persist ACTIVE || unknown active-receipt-write-failed
success=1; trap - EXIT ERR INT TERM HUP QUIT
printf 'RESULT ready bridge_nonce=%s; identity verified; exact repo/read:org; 12 sampled reads passed; full 19-repository snapshot still required in controller\n' "$nonce"
ZEO_AUTH_ROLE_BODY
[ "$(printf '%s' "$role_body" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')" = "$ROLE_SHA" ] || refuse role-program-pin
scratch=$(/usr/bin/mktemp -d /private/var/tmp/zeo-auth-guard.XXXXXXXX)
/bin/chmod 0755 "$scratch"
/usr/bin/install -d -o root -g wheel -m0700 "$scratch/private"
finish_guard() {
  local rc=$?
  trap - EXIT
  /bin/rm -f "$scratch/role.sh" "$scratch/private/status.json" "$scratch/private/controller.log"
  /bin/rmdir "$scratch/private" "$scratch" || { printf 'RESULT unknown reason=guard-scratch-cleanup\n'; exit 12; }
  exit "$rc"
}
trap finish_guard EXIT
printf '%s' "$role_body" > "$scratch/role.sh"
/bin/chmod 0755 "$scratch/role.sh"
[ "$(/usr/bin/shasum -a256 "$scratch/role.sh" | /usr/bin/awk '{print $1}')" = "$ROLE_SHA" ] || refuse captured-role-pin
if [ "$mode" = import ]; then
  # Root owns the controller fence; credentials are handled only by the native operator account.
  /usr/bin/sudo -n -H -u rodadmin /usr/bin/env -i HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh \
    GH_PROMPT_DISABLED=1 PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
    /bin/bash --noprofile --norc "$scratch/role.sh" import "$ROLE_SHA" none
  exit $?
fi
/usr/bin/sudo -n -H -u rodadmin /usr/bin/env -i HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh \
  GH_PROMPT_DISABLED=1 PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
  /bin/bash --noprofile --norc "$scratch/role.sh" status "$ROLE_SHA" none > "$scratch/private/status.json" || refuse auth-state-unreadable
/usr/bin/jq -e '.phase=="ACTIVE" and (.nonce|test("^[A-F0-9-]{36}$")) and .created>0' "$scratch/private/status.json" >/dev/null || refuse auth-state-not-active
nonce=$(/usr/bin/jq -r .nonce "$scratch/private/status.json")
created=$(/usr/bin/jq -r .created "$scratch/private/status.json")
trusted_dir "$PUBLIC" || refuse unsafe-controller-result-directory
log="$PUBLIC/golive-6-1.log"
[ -f "$log" ] && [ ! -L "$log" ] && [ "$(/usr/bin/stat -f '%u:%Mp%Lp' "$log")" = 0:0644 ] || refuse controller-result-unreadable
[ "$(/usr/bin/stat -f '%z' "$log")" -le 1048576 ] || refuse controller-result-oversize
# Capture a stable root-owned result while holding the controller fence.
before=$(/usr/bin/shasum -a256 "$log" | /usr/bin/awk '{print $1}')
/bin/cp "$log" "$scratch/private/controller.log"
[ "$(/usr/bin/shasum -a256 "$log" | /usr/bin/awk '{print $1}')" = "$before" ] &&
  [ "$(/usr/bin/shasum -a256 "$scratch/private/controller.log" | /usr/bin/awk '{print $1}')" = "$before" ] || refuse controller-result-changed
mtime=$(/usr/bin/stat -f '%m' "$log"); now=$(/bin/date -u +%s)
[ "$mtime" -ge "$created" ] && [ "$mtime" -le "$now" ] || refuse stale-or-future-controller-result
last=$(/usr/bin/tail -n1 "$scratch/private/controller.log")
# Only a final complete recovery or a final PROVED permits deletion/revocation guidance.
# An uncompleted result-pending line, UNKNOWN/incomplete recovery or MERGED-LATE does not.
case "$last" in
  *"merge_state=UNKNOWN"*|*"merge_state=MERGED"*) refuse controller-merge-state-unresolved;;
  *" phase=recovery PROVED merge_commit="*) ;;
  *" phase=recovery UNDONE recovery=complete "*) ;;
  *) refuse controller-recovery-not-proved-complete;;
esac
/usr/bin/grep -Fq 'sow=zeo-rt#359 ' "$scratch/private/controller.log" || refuse foreign-controller-result
# The controller mutex remains owned throughout credential cleanup.
/usr/bin/sudo -n -H -u rodadmin /usr/bin/env -i HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh \
  GH_PROMPT_DISABLED=1 PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C \
  /bin/bash --noprofile --norc "$scratch/role.sh" cleanup "$ROLE_SHA" "$nonce"
ZEO_AUTH_ROOT_PROGRAM
[ "$(printf '%s' "$root_program" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')" = f71abccb6c6b2833845fdac6b24478442b4121e4079a3b26e30fa3d6dd0e6175 ] || exit 11
printf -v root_cmd '%q ' /usr/bin/sudo /usr/bin/env -u BASH_ENV -u ENV /bin/bash --noprofile --norc -c "$root_program" zeo-auth-guard cleanup
printf -v admin_cmd '%q ' /usr/bin/env -i HOME=/Users/rodadmin PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C /bin/bash --noprofile --norc -c "$root_cmd"
printf 'Attended operator cleanup: rodadmin and sudo passwords on this terminal; never paste a token into chat.\n' >&2
rc=0
/usr/bin/su rodadmin -f -c "$admin_cmd" </dev/tty || rc=$?
case "$rc" in
  0|10|11|12|13|14) exit "$rc";;
  *) printf 'RESULT unknown reason=privileged-hop-or-result-lost rc=%s; do not infer token absence or retry work\n' "$rc"; exit 12;;
esac
ZEO_AUTH_PASTE
```

## Step 5 (any browser): delete the token

On github.com as rodriveracom: Settings, Developer settings, Personal access tokens, Tokens (classic), delete `zeo-6-1-rodadmin`. This is always possible and always right, whatever happened above.

## If any step ends refused, held or unknown: the manual fallback

1. **Revoke the token on github.com at once** (step 5). It is always possible, and it makes any token left on the Mac mini useless.
2. Tell the Architect the last line, word for word. **Do not retry** step 2 or step 4.
3. A separate, reviewed, attended step then restores or removes rodadmin's gh profile (the `hosts.yml` left by the import). This guide has no path for that, on purpose: when the cleanup itself refuses, for example when the controller left its state active and the token is still in rodadmin's profile, a person should look first. It is not a blanket deletion of credentials and nothing is run from Runtime as root.

## What the pastes are, exactly (pins)

| Piece | sha256 | Where |
|---|---|---|
| import v4 (step 2) | `7dbda1dc129097bb6425f55a7b39f4c4b47a4d314ccdec48010590f55cdc249b` | `projects/zero-employee/evidence/zeo-rt/sow417-20261013/operator-paste-rodadmin-token-v4.sh` at org `8f6b508b4f44702d7ae59e51889baf824ba35e53` |
| bootstrap v3.3f-revb (step 3) | `3299e47ae335eea6604a4eb3e07d248f9faed318c149b2101ea51f6952f6840a` | `…/sow449-20261014/operator-paste-v3.3f-revb.sh` at org `90f1d1c0c374358e229483338da75ff9c16676cb` |
| cleanup v3 (step 4) | `e88b4da04fab872975a286c31a72613f9f62d17060c9483a8469da487c60c788` | `…/sow417-20261013/operator-paste-rodadmin-token-clean-v3.sh` at org `8f6b508b4f44702d7ae59e51889baf824ba35e53` |
| controller v3.2f-revb, read by step 3 | `fca2803ca5d3eddae1a521aaada5a1c58b7d1d0c93115d10bd4bfe3e051f17a1` | `…/sow448-20261014/golive-6-1-v3.2f-revb.sh` at org `b2899a6729de29d2fd04e769bcc7a5d31cb12dd9` |

| role program inside import and cleanup | `f485905cbda9c177f7dadd6076e4ffc2784802f67041da1aaf325b7bdcf708e5` | `…/sow417-20261013/operator-auth-role-v4.sh` |
| root guard inside import and cleanup | `f71abccb6c6b2833845fdac6b24478442b4121e4079a3b26e30fa3d6dd0e6175` | `…/sow417-20261013/operator-auth-root-guard-v4.sh` |

The three blocks above are byte for byte these files, extracted from this page and compared. The import and the cleanup are the same program with a different mode word. The old v4 paste and the v3.3b, v3.3c, v3.3d and v3.3e bootstraps (and controllers v3.2d and v3.2e) are not used.

## What this guide does not say

- It has **not been run**. zeo-rt ran the pastes only against mocks (no real root, PAM or credential), and the council's rehearsal read the controller only, so the real attended hop is yours.
- Open LOWs stay open for the next controller: v3.2e vetoed no other open zeocore PR, and I did not re-check v3.2f-revb for that (the rulings above are what cover it); a second `RESULT unknown` can print after `ready` or `cleaned`; the register scan is fail-closed but I did not read the register.
- I did not trace how step 3 picks up what step 2 imported (the bridge) from the sources; the council and the Architect reviewed that.
- #125's state at this revision, read from GitHub's public API on 2026-10-14 after the Architect's request: open, head `df3746b8…`, base `816dc8e2…` (current main), `mergeable` true, `mergeable_state` clean, review `5509684910` APPROVED by rodriveracom with `commit_id` `df3746b8…`. It goes stale if anyone merges into zeocore or pushes to #125; the operator page's GO is what says it is still current.
