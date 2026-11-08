# GUIDE Part 2 step 6.1 v5: merger live, with a minutes-lived rodriveracom token for rodadmin

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 (rev b: council ans_237b7d31 and its correction; classic token, snapshot-grade pre-check, EXIT-trap undo, mandatory removal) · **Status:** DRAFT until the council's exact verdict · supersedes [v4](GUIDE-part2-step6-1-merger-live-operator-v4-2026-10-13.md) (stopped 16:16 UTC: `UNDONE recovery=complete reason=operator-auth-unavailable merge_state=NOT_ATTEMPTED`; nothing changed) · **Author:** the Architect, at the operator's request ("let's do the option A", 16:22 UTC)

## Why v4 stopped, and why the token must be broad

The controller (e5ace672, sha 97e5ccbd) makes every GitHub call as `rodadmin`'s gh and requires that to be `rodriveracom` (id 101320), which so far exists only on the iMac. Its calls include:
- writing the temporary safety block in `rodriveracom/zeo-operator`;
- reading zeocore #120;
- a read-only "7a snapshot" of rulesets, branch protection and collaborators on 19 repositories under profrodai, rodriveracom and zeroemployeeorg.

A narrow token cannot do the snapshot reads, so this run needs a **classic** token with your normal reach. It is created just before step 2 and **deleted right after step 3, whatever the result**. It lives for minutes.

## Step 1 (iMac, about 2 minutes): create the token

On github.com, signed in as **rodriveracom**:
1. Go to Settings, then Developer settings, then Personal access tokens, then **Tokens (classic)**, then **Generate new token (classic)**.
2. Note: `zeo-6-1-rodadmin`. Expiration: **Custom**, tomorrow's date.
3. Scopes: tick **repo** (the whole group) and **read:org** (under admin:org). Nothing else.
4. Generate the token and copy it (it starts `ghp_`). Keep the page open.

## Step 2 (Mac mini, as rodbot): store it for rodadmin, and prove it works

Paste this block. It asks for the rodadmin password and then the token, and shows neither. It stores the token in `/Users/rodadmin/.config/gh/hosts.yml` (0600, in a 0700 folder). Then it proves:
- the token is rodriveracom;
- the controller's 4 reads work;
- 12 snapshot-grade reads work, on one repository of each owner.

On any failure after storing, it undoes itself. The last line is the result.

```bash
/bin/bash <<'ZEO_TOKEN'
# v2 (council ans_237b7d31 and its correction): a classic rodriveracom token
# (repo, read:org), stored for rodadmin's gh in a form the 6.1 controller can use
# headless, then proven against every read the controller AND its 7a snapshot make.
# Runs as rodbot on the Mac mini; the token step runs as rodadmin (no sudo).
# Undo is automatic on any failure after the token is stored. One result line.
set -euo pipefail
r() { printf 'RESULT %s\n' "$*"; }
[ "$(/usr/bin/id -u)" = 501 ] && [ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || { r "refused: run this as rodbot on the Mac mini"; exit 2; }
[ "$(/usr/bin/shasum -a256 /opt/homebrew/bin/gh | /usr/bin/awk '{print $1}')" = db2578e119b888fa9ed294fbc9db7f25133954078529aed06e8c9d6ada11a8bc ] || { r "refused: gh is not the reviewed binary"; exit 2; }
/usr/bin/dscl . -read /Users/rodadmin UserShell | /usr/bin/grep -Fxq 'UserShell: /bin/zsh' || { r "refused: unexpected rodadmin shell"; exit 2; }
IFS= read -r -d '' prog <<'ZEO_RODADMIN' || true
set -euo pipefail
unset GH_TOKEN GITHUB_TOKEN GH_HOST GH_ENTERPRISE_TOKEN XDG_CONFIG_HOME XDG_STATE_HOME XDG_DATA_HOME
export HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh GH_PROMPT_DISABLED=1 PATH=/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C
GH=/opt/homebrew/bin/gh
umask 077
[ "$(/usr/bin/id -un)" = rodadmin ] || { echo "RESULT refused: not running as rodadmin"; exit 11; }
/bin/mkdir -p "$GH_CONFIG_DIR"; /bin/chmod 700 "$GH_CONFIG_DIR"
hosts="$GH_CONFIG_DIR/hosts.yml" bak="$GH_CONFIG_DIR/hosts.yml.bak-zeo-6-1"
[ ! -e "$bak" ] || { echo "RESULT refused: $bak exists from an earlier run; check it, then remove it; nothing changed"; exit 11; }
if [ -e "$hosts" ]; then /bin/cp -p "$hosts" "$bak"; had=1; else had=0; fi
stored=0
undo() { if [ "$had" = 1 ]; then /bin/cp -p "$bak" "$hosts"; /bin/rm -f "$bak"; else /bin/rm -f "$hosts"; fi; }
fail() { stored=0; undo; echo "RESULT undone reason=$1"; exit 10; }
trap 'rc=$?; if [ "$stored" = 1 ]; then undo; echo "RESULT undone reason=unexpected-error-rc-$rc"; exit 10; fi' EXIT
printf 'Now paste the new rodriveracom classic token (nothing shows), then press Enter: ' >&2
IFS= read -rs tok </dev/tty; echo >&2
case "$tok" in ghp_?*) ;; *) unset tok; echo "RESULT refused: that is not a classic token (it must start ghp_); nothing changed"; exit 11;; esac
if ! printf '%s' "$tok" | "$GH" auth login --hostname github.com --with-token --insecure-storage >/dev/null 2>&1; then
  unset tok; fail gh-login-refused-the-token
fi
unset tok
stored=1
/bin/chmod 600 "$hosts"
who=$("$GH" api --hostname github.com user --jq '.login+" "+(.id|tostring)' 2>/dev/null || true)
[ "$who" = "rodriveracom 101320" ] || fail token-is-not-rodriveracom
# The controller's own reads.
for ep in \
  'repos/rodriveracom/zeo-operator/contents/veto-list.md?ref=main' \
  'repos/rodriveracom/zeo-operator/rules/branches/main' \
  'repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow351-20261013/operator-rulesets/SHA256SUMS?ref=57637010822a0e1d68d67e39a2712b7466263d65' \
  'repos/zeroemployeeorg/zeocore/pulls/120'; do
  "$GH" api --hostname github.com "$ep" >/dev/null 2>&1 || fail "cannot-read:$ep"
done
# Snapshot-grade reads (snapshot-7a): one repository of each of the three owners.
for repo in profrodai/sovereign-agent rodriveracom/zeoconnect zeroemployeeorg/zeocore; do
  for ep in "repos/$repo" "repos/$repo/rulesets?includes_parents=true" "repos/$repo/collaborators?affiliation=direct" "repos/$repo/collaborators/matorclawson/permission"; do
    "$GH" api --hostname github.com "$ep" >/dev/null 2>&1 || fail "snapshot-read-refused:$ep"
  done
done
[ "$(/usr/bin/stat -f %Lp "$hosts")" = 600 ] && [ "$(/usr/bin/stat -f %Lp "$GH_CONFIG_DIR")" = 700 ] || fail wrong-file-mode
/bin/rm -f "$bak"
stored=0; trap - EXIT
echo "RESULT ok rodadmin gh is rodriveracom (101320); 4 controller reads and 12 snapshot reads pass; token 0600 in /Users/rodadmin/.config/gh; now run step 3"
ZEO_RODADMIN
printf -v cmd '%q ' /bin/bash --noprofile --norc -c "$prog" zeo-rodadmin-token
echo 'Type the rodadmin password (nothing shows), then press Enter:' >&2
rc=0; /usr/bin/su rodadmin -f -c "$cmd" </dev/tty || rc=$?
case "$rc" in
  0|10|11) exit "$rc";;
  1) r "refused: the rodadmin password was not accepted, or a setup step failed before the token was read; no token stored"; exit 1;;
  *) r "result unknown (rc $rc): check /Users/rodadmin/.config/gh before re-running"; exit "$rc";;
esac
ZEO_TOKEN
```

Result lines:
- `RESULT ok ...`: go to step 3.
- `RESULT refused: ...`: nothing stored.
- `RESULT undone reason=...`: the token was removed again. Send me the line, and delete the token on github.com.
- `RESULT result unknown ...`: run step 4, delete the token on github.com, and send me the line.

## Step 3 (Mac mini, as rodbot): the proof merge

Paste the block from [guide v4](GUIDE-part2-step6-1-merger-live-operator-v4-2026-10-13.md), unchanged (paste 0560289b, controller 97e5ccbd). It asks for the rodadmin and sudo passwords, then runs on its own. Send me its last line: `PROVED`, or `UNDONE ...`.

## Step 4 (right after step 3, whatever the result): remove the token

1. On github.com: Tokens (classic), then `zeo-6-1-rodadmin`, then **Delete**.
2. On the Mac mini, as rodbot, paste:

```bash
/bin/bash <<'ZEO_CLEAN'
# Step 4: remove the rodriveracom token from rodadmin's gh. Run right after step 3, whatever its result.
set -uo pipefail
[ "$(/usr/bin/id -u)" = 501 ] && [ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || { echo "RESULT refused: run this as rodbot on the Mac mini"; exit 2; }
echo 'Type the rodadmin password (nothing shows), then press Enter:' >&2
/usr/bin/su rodadmin -f -c 'export HOME=/Users/rodadmin GH_CONFIG_DIR=/Users/rodadmin/.config/gh GH_PROMPT_DISABLED=1; unset GH_TOKEN GITHUB_TOKEN; /opt/homebrew/bin/gh auth logout --hostname github.com --user rodriveracom >/dev/null 2>&1; if /usr/bin/grep -q rodriveracom "$GH_CONFIG_DIR/hosts.yml" 2>/dev/null; then echo "RESULT failed: rodriveracom is still in rodadmin hosts.yml"; exit 1; else echo "RESULT ok rodriveracom token removed from rodadmin; now delete the token on github.com if you have not yet"; fi' </dev/tty
ZEO_CLEAN
```

If you run step 3 again straight away after an UNDONE, you may keep the token for that one re-run. Otherwise delete it.
