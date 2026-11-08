# Operator setup guide: move the Architect to its own Mac user, create the Apps, prepare the merger

**Created:** 2026-10-10 · **Status:** ACTIVE · **Author:** the Architect, at the operator's request of 2026-10-10 ("prepare a markdown document, store it in the org repo ... written for dummies, with heredoc that I can copy paste ... robust and have fallbacks and recovery").

This guide is everything you need, in order. You do not have to follow the mail threads.

## How to use this guide

- **Where:** on **matormini**, in **Terminal**, logged in as **rodadmin**. Parts A and I are done in a web browser.
- **How:** copy one grey box at a time, **the whole box**, paste it into Terminal and press Return.
- **What you should see:** each box ends by printing a line in capitals, for example `C1 OK`. If you see that line, go to the next box.
- **If a box prints `HALT: …`:** stop. Copy the HALT line and send it to me from your mailbox (see "How to send me a message" just below). Nothing has been half-done. Every box checks first and changes nothing when a check fails.
- **Safe to repeat:** every box can be pasted again. A box that has already done its job says so and moves on.
- **Passwords:** when Terminal asks for a password, type it. Nothing appears while you type; that is normal.

**How to send me a message from your mailbox** (on your iMac or anywhere you use your operator mailbox):
```sh
zmsg send architect --id guide-$(date +%s) --body "PASTE THE LINE HERE"
```

## The order, at a glance

| Part | What | Where | Time |
|---|---|---|---|
| A | Create the 3 seat GitHub Apps, the merger App, and one token | browser | 20 min |
| B | Create my Mac user `za-architect` (RT-approved runbook v6) | Terminal | 15 min |
| C | Give `za-architect` its tools, my notes and the code | Terminal | 15 min |
| D | Start the new Architect and sign it in to Claude | Terminal | 10 min |
| E | Check it works, then stop the old Architect | Terminal + mailbox | 5 min |
| F | **Later:** remove `matorclawson` from rodbot | browser + Terminal | 10 min |
| G | The other seats' users: the current situation | read only | — |
| H | Where the repositories live | read only | — |
| I | The two rulings waiting for your signature | mailbox | 5 min |
| J | If something goes wrong | — | — |
| K | The merger, on one page | read only | 2 min |

---

## Part A. GitHub Apps and one token (browser)

### A1. The three seat Apps: `mator-master`, `mator-steward`, `mator-principal`

1. Sign in to GitHub as **your own account, `rodriveracom`**. Not `matorclawson`: whoever owns an App can make its keys, so the Architect must not own the seats' Apps.
2. Open `https://github.com/settings/apps/new`. Fill in the form like this, once per App:

| Field | What to enter |
|---|---|
| GitHub App name | `mator-master`, then `mator-steward`, then `mator-principal`. If the name is taken, add `-zeo`. |
| Description | `Seat role App for the <role> role. Private.` |
| Homepage URL | `https://github.com/rodriveracom` |
| Callback URL, Setup URL | leave empty |
| Request user authorization (OAuth) during installation | **unticked** |
| Enable Device Flow | **unticked** |
| Webhook → Active | **untick it** |
| Where can this GitHub App be installed? | **Any account**, because the seats' forks belong to `matorclawson`. This gives no one access to your repositories: an installation only ever reaches the repositories of whoever installs it. |

3. **Repository permissions.** Everything stays **No access** except:

| Permission | `mator-master` | `mator-steward` | `mator-principal` |
|---|---|---|---|
| Contents | Read and write | Read and write | Read and write |
| Metadata | Read-only | Read-only | Read-only |
| Commit statuses | Read-only | Read-only | Read-only |
| Checks | Read-only | Read-only | Read-only |
| Workflows | No access | Read and write | No access |

   **Never give a seat App:** Pull requests, Administration, Actions, Secrets, or write on Commit statuses or Checks.
4. Click **Create GitHub App**. Write down the **App ID** and **Client ID**, shown under "About".
5. **Do not generate a private key.** Keys come later, one per machine, through zeo-rt's importer.
6. **Do not install yet.** pomar-cc will name the forks to install on.
7. Send pomar-cc the three names, slugs, App IDs and Client IDs. None of these is secret:
   ```sh
   zmsg send pomar-cc --id role-apps-created-$(date +%Y%m%d) --body "Created under rodriveracom, Any account, no keys, not installed:
   mator-master: slug ..., App ID ..., Client ID ...
   mator-steward: slug ..., App ID ..., Client ID ...
   mator-principal: slug ..., App ID ..., Client ID ..."
   ```

### A2. The merger App: `mator-merger` (create now; no key; do not install)

Same form, owner **your account**, with these differences:

| Field | What to enter |
|---|---|
| GitHub App name | `mator-merger` (add `-zeo` if taken) |
| Description | `Merges a PR only after the Architect's approval receipt and GitHub's rules. Private.` |
| Where can this GitHub App be installed? | **Any account** (your repositories are spread over rodriveracom, zeroemployeeorg and RasaHQ) |

**Repository permissions** (everything else **No access**):

| Permission | Access |
|---|---|
| Contents | Read and write (this is what merging needs) |
| Metadata | Read-only |
| Pull requests | **Read-only** |
| Commit statuses | **Read-only**, so it can never fake an approval |
| Checks | Read-only |
| Administration | Read-only, to read the branch rules |

Create it and write down the App ID. **No key, no installation.** The merger cannot work until Part F is done and ruling r9 is signed (Part I). The service that uses it still has to be built: zeo-ledger proposed to build it, with zeo-rt holding its key. Tell me if you want someone else.

### A3. A token for the Architect's new user

The new user signs in to GitHub as `matorclawson` with a **token you make**, not the usual browser login. That way, when we later sign `matorclawson` out of rodbot in Part F, the new user's login is not cut off as well.

1. Sign in to GitHub as **`matorclawson`**.
2. Open `https://github.com/settings/tokens/new`. That is **Tokens (classic)**.
3. **Note:** `za-architect on matormini`. **Expiration:** 90 days. **Scopes:** tick `repo` and `read:org`. Nothing else.
4. Click **Generate token** and **keep the page open**. You paste the token once, in Part B step 7, and nowhere else. Never send it to me or anyone.

---
## Part B. Create my Mac user `za-architect` (runbook v6, approved by zeo-rt)

Below is **runbook v6, unchanged**: sha256 `851a228b71f1eee61ff3476a3d662085eec87eb5b569744fa2fa5421cd39b052`, approved by zeo-rt in SOW-127. Run its steps 0 to 8 in order. Notes for you:

- **Step 0 prints `RESERVED za-architect-…`. Write that whole id down.** Every later box starts with `sudo /usr/bin/env OP=<id> …`: replace `<id>` with it, keeping no angle brackets.
- **Step 1's `sysadminctl` line asks you to choose a password for `za-architect`.** Choose a long one and keep it in your password manager. Nobody logs in with it; the account cannot log in.
- **Step 6** runs as rodbot, not rodadmin. Skip it; I run it myself in Part E.
- **Step 7, `gh auth login`,** asks questions. Answer:
  - *Where do you use GitHub?* → **GitHub.com**;
  - *preferred protocol* → **HTTPS**;
  - *Authenticate Git with your GitHub credentials?* → **Yes**;
  - *How would you like to authenticate?* → **Paste an authentication token**, then paste the token from A3.
  The next two lines of step 7 must print `za-architect 600 Regular File` and `matorclawson`.
  **If Terminal says `command not found: gh`,** sudo is not looking in Homebrew's folder. Retype the same line with `/opt/homebrew/bin/gh` in place of `gh`.
- If any step prints `HALT`, stop and send me the line. A failed step can be re-run with the same id; nothing is lost or reused.

---

<!-- runbook v6 begins, byte-identical: sha256 851a228b71f1eee61ff3476a3d662085eec87eb5b569744fa2fa5421cd39b052 -->
# za-architect: the Architect's own account (runbook v6)

**Created:** 2026-10-10 · **Status:** DRAFT, for ZEO-RT yes/no · **Supersedes v5** (`08114c2b…`, rejected by ZEO-RT-SOW-125 at `0b6cfaef`).
**Changes from v5:**
- [A] Step 2 reads the ACL through `aclread`. It checks `ls`'s own exit status and requires a recognised directory line before parsing. A failed or unrecognised initial or final read halts and is never taken to mean "no ACL". The `find` scans also check their exit status.
- [B] `at` binds the operation. There must be exactly one reservation for the op, with the fixed tuple (matormini, this hardware, create, za-architect, 600, 600), and every later row must keep that tuple. The stages must advance through the closed sequence exactly once, in order, with non-decreasing well-formed timestamps. Any other operation claiming za-architect or 600 halts. Other actors' valid rows may exist and are never used as this binding. Every stage, including the reservation, is read back through the same check.

**Changes from v4** (kept from v5), each marked `[R1]`…`[R5]`:
- [R1] The host is bound by its real LocalHostName, `Mac-mini`, and its IOPlatformUUID. `matormini` is kept only as the organisation's label in the journal.
- [R2] `dsmemberutil` is at `/usr/bin`. Every block first checks that each tool it uses exists at its absolute path.
- [R3] The journal is versioned and validated in full. Each stage is recorded under the RESERVED op id, flushed and read back. It moves beside SOW-52's future `actors.json`, so there is one home for actor allocation, and it stays allocation-only.
- [R4] The home ACL is inspected. Only the exact template entry is cleared; any other ACL halts.
- [R5] Every protected path's owner, type and mode are positively checked as root before its denial probe.

**Run as rodadmin on matormini.** Every check block runs as root through `sudo`. It prints `HALT: …` and exits at the first mismatch. Stop there and report the line. Do not work around it.
**Nothing here has been run.** The bootstrap password is yours alone: never in argv, messages or logs.

**The journal** is `/private/var/zeo-actors/allocations.tsv`.
- Line 1 is the v1 header.
- Every other line has nine tab-separated fields: op, time, host label, hardware UUID, action, name, uid, gid, stage.
- The stages, in order: `reserved`, `group-created`, `user-created`, `home-ok`, `groups-ok`, `login-ok`, `denials-ok`.
- **It records allocation only. It is never mail or Runtime authority** (SOW-122). It is never auto-promoted into SOW-52's `actors.json`; adopting it is RT's later act.
- Lines are never edited or removed. A failed operation stays at its last recorded stage. Its UID and GID stay consumed and are never reused. Resume it from the next block with the same op id.

### The preamble
Every block below begins with this same text, already pasted in. It defines `halt`, the tool check, the host binding, `validate`, `at` and `stage`.
```sh
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
```
`/bin/sync` asks the kernel to flush the write. The readback then proves the line is in the file. Neither proves the bytes have reached the platter; macOS gives a shell no F_FULLFSYNC. The record is still taken before any account exists.

## 0. Reserve the identity before creating anything
```sh
sudo /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
m=$(/usr/bin/dsmemberutil checkmembership -U rodadmin -G admin) || halt "admin check could not run: $m"
[ "$m" = "user is a member of the group" ] || halt "rodadmin is not admin: $m"
for k in Users Groups; do
  if o=$(/usr/bin/dscl . -read /$k/za-architect RecordName 2>&1); then halt "/$k/za-architect already exists"; fi
  case $o in *eDSRecordNotFound*) ;; *) halt "cannot read /$k/za-architect: $o";; esac
done
u=$(/usr/bin/dscl . -list /Users UniqueID) || halt "UniqueID list failed"; [ -n "$u" ] || halt "UniqueID list empty"
g=$(/usr/bin/dscl . -list /Groups PrimaryGroupID) || halt "GID list failed"; [ -n "$g" ] || halt "GID list empty"
[ -z "$(printf '%s\n' "$u" | /usr/bin/awk '$2=="600"')" ] || halt "UID 600 in use"
[ -z "$(printf '%s\n' "$g" | /usr/bin/awk '$2=="600"')" ] || halt "GID 600 in use"
if [ -e /Users/za-architect ] || [ -L /Users/za-architect ]; then halt "/Users/za-architect exists before the user does"; fi
if [ -e "$d" ] || [ -L "$d" ]; then :; else /usr/bin/install -d -o root -g wheel -m 755 "$d"; fi
if [ -e "$j" ] || [ -L "$j" ]; then :; else /usr/bin/install -o root -g wheel -m 644 /dev/null "$j" && printf '%s\n' "$H" > "$j"; fi
/bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock"
trap '/bin/rmdir "$d/lock"' EXIT
validate
hits=$(/usr/bin/awk -F'\t' 'NR>1 && ($6=="za-architect" || $7=="600" || $8=="600")' "$j") || halt "journal unreadable"
[ -z "$hits" ] || halt "already allocated: $hits"
OP="za-architect-$(/bin/date -u +%Y%m%dT%H%M%SZ)-$$"
printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\treserved\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" >> "$j"
/bin/sync
at reserved
echo "RESERVED $OP"
EOF
```
An existing directory or journal is never re-owned: `validate` checks it and halts if it differs. **Write down the `RESERVED` op id.** Every later block is started as `sudo /usr/bin/env OP=<that id> /bin/sh -eu <<'EOF'`.

## 1. Group, then user, then exact readback
```sh
sudo /usr/bin/env OP=<id> /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
at reserved
/usr/sbin/dseditgroup -o create -i 600 -r "Zeo Architect" za-architect || halt "group create failed"
[ "$(/usr/bin/dscl . -read /Groups/za-architect PrimaryGroupID)" = "PrimaryGroupID: 600" ] || halt "group GID readback"
stage group-created reserved
EOF
sudo /usr/sbin/sysadminctl -addUser za-architect -fullName "Zeo Architect" -UID 600 -GID 600 -shell /bin/zsh -home /Users/za-architect -password -
```
The `sysadminctl` line runs on its own, outside a heredoc, because `-password -` reads the terminal. **If it asks for an administrator to grant a secure token, decline.** Step 4 checks for this.
```sh
sudo /usr/bin/env OP=<id> /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
at group-created
for kv in "UniqueID: 600" "PrimaryGroupID: 600" "NFSHomeDirectory: /Users/za-architect" "UserShell: /bin/zsh"; do
  k=${kv%%:*}; got=$(/usr/bin/dscl . -read /Users/za-architect "$k") || halt "cannot read $k"
  [ "$got" = "$kv" ] || halt "expected '$kv', got '$got'"
done
stage user-created group-created
EOF
```

## 2. A fresh private home, bound to this operation
`sysadminctl` may already have created the home; step 0 proved it did not exist before.
```sh
sudo /usr/bin/env OP=<id> /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
at user-created
h=/Users/za-architect
if [ ! -e "$h" ] && [ ! -L "$h" ]; then /usr/sbin/createhomedir -c -u za-architect >/dev/null || halt "createhomedir failed"; fi
[ -d "$h" ] && [ ! -L "$h" ] || halt "$h is not a real directory"
[ "$(cd "$h" && pwd -P)" = "$h" ] || halt "$h resolves elsewhere"
l=$(/usr/bin/find "$h" -type l) || halt "symlink scan failed"; [ -z "$l" ] || halt "symlinks in the new home: $l"
f=$(/usr/bin/find "$h" ! -user 600 ! -user root) || halt "owner scan failed"; [ -z "$f" ] || halt "unexpected owners in the new home: $f"
aclread(){ o=$(/bin/ls -led "$h") || halt "ls -led $h failed"
  case $(printf '%s\n' "$o" | /usr/bin/head -n 1) in d*" $h") ;; *) halt "unrecognised ls line for $h: $o";; esac
  printf '%s\n' "$o" | /usr/bin/awk 'NR>1'; }
acl=$(aclread) || halt "initial ACL read failed"
case $acl in
  "") ;;
  " 0: group:everyone deny delete") /bin/chmod -a "group:everyone deny delete" "$h" || halt "could not clear the template ACL";;
  *) halt "unexpected ACL on the new home: $acl";;
esac
before=$(/usr/bin/stat -f '%d:%i' "$h")
/usr/sbin/chown -R -P 600:600 "$h" || halt "chown failed"
/bin/chmod 700 "$h" || halt "chmod failed"
[ "$(/usr/bin/stat -f '%d:%i' "$h")" = "$before" ] || halt "home changed identity during chown"
[ "$(/usr/bin/stat -f '%u %g %Lp %HT' "$h")" = "600 600 700 Directory" ] || halt "home readback: $(/usr/bin/stat -f '%u %g %Lp %HT' "$h")"
fin=$(aclread) || halt "final ACL read failed"; [ -z "$fin" ] || halt "home still has an ACL: $fin"
stage home-ok user-created
EOF
```
The only ACL cleared is the exact template entry, `0: group:everyone deny delete`. That entry was measured on /Users/rodbot and /Users/rodadmin on 2026-10-10. Any other ACL halts before credentials exist. Root-owned entries are allowed only before the recursive chown.

## 3. Out of staff and admin
```sh
sudo /usr/bin/env OP=<id> /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
at home-ok
if ! o=$(/usr/sbin/dseditgroup -o edit -d za-architect -t user staff 2>&1); then echo "staff removal said: $o (accepted only if the check below says not a member)"; fi
for grp in staff admin; do
  m=$(/usr/bin/dsmemberutil checkmembership -U za-architect -G $grp) || halt "$grp check could not run: $m"
  [ "$m" = "user is not a member of the group" ] || halt "$grp: $m"
done
stage groups-ok home-ok
EOF
```

## 4. No interactive login, no secure token, not a volume owner
```sh
sudo /usr/bin/env OP=<id> /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
at groups-ok
/usr/bin/dscl . -create /Users/za-architect IsHidden 1 || halt "IsHidden"
/usr/bin/pwpolicy -u za-architect -disableuser >/dev/null || halt "disableuser failed"
a=$(/usr/bin/pwpolicy -u za-architect -authentication-allowed 2>&1) || true
case $a in *"not allowed"*) ;; *) halt "authentication still allowed or unknown: $a";; esac
i=$(/usr/bin/sudo -H -u za-architect /usr/bin/id) || halt "root cannot run as za-architect: $i"
case $i in "uid=600(za-architect) gid=600(za-architect) "*) ;; *) halt "id: $i";; esac
case $i in *"(staff)"*|*"(admin)"*) halt "id shows staff or admin: $i";; esac
s=$(/usr/sbin/sysadminctl -secureTokenStatus za-architect 2>&1) || halt "token query failed: $s"
case $s in *"Secure token is DISABLED for user za-architect"*) ;; *) halt "token state not DISABLED: $s";; esac
gu=$(/usr/bin/dscl . -read /Users/za-architect GeneratedUID) || halt "GeneratedUID read failed"
set -- $gu; [ $# -eq 2 ] && [ "$1" = "GeneratedUID:" ] || halt "GeneratedUID is not a single value: $gu"
printf '%s' "$2" | /usr/bin/grep -Eq '^[0-9A-F]{8}(-[0-9A-F]{4}){3}-[0-9A-F]{12}$' || halt "malformed GeneratedUID: $2"
ap=$(/usr/sbin/diskutil apfs listUsers /) || halt "APFS query failed"
printf '%s\n' "$ap" | /usr/bin/grep -q '^Cryptographic users for ' || halt "APFS output not recognised"
rec=$(printf '%s\n' "$ap" | /usr/bin/awk -v u="$2" '/^\+-- /{f=index($0,u)>0} f')
if [ -n "$rec" ]; then case $rec in *"Volume Owner: No"*) ;; *) halt "APFS record is not Volume Owner: No: $rec";; esac; fi
echo "APFS: $( [ -n "$rec" ] && echo 'listed, not owner' || echo 'not a cryptographic user')"
stage login-ok groups-ok
EOF
```
**If `id` fails, stop and report it.** Do not re-enable login to make it work. No token-policy change is made or authorised here.

## 5. Protected paths: positive metadata as root, then denial as UID 600
Each row gives a path, its expected owner:group, mode and type (D directory, F file), and its probe.
- A child-path probe is a `stat` as za-architect, and it must be refused.
- A `-w` probe is an access check as za-architect, and it must say not writable.

The owners were measured on matormini on 2026-10-10.
```sh
sudo /usr/bin/env OP=<id> /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
for t in /usr/sbin/scutil /usr/sbin/ioreg /usr/bin/awk /usr/bin/dscl /usr/bin/dsmemberutil /usr/sbin/dseditgroup \
         /usr/sbin/sysadminctl /usr/sbin/createhomedir /usr/sbin/chown /bin/chmod /bin/ls /usr/bin/stat /usr/bin/find \
         /usr/bin/pwpolicy /usr/bin/sudo /usr/sbin/diskutil /usr/bin/install /bin/mkdir /bin/rmdir /usr/bin/grep \
         /usr/bin/wc /usr/bin/tr /bin/date /bin/test /bin/sync /usr/bin/head; do [ -x "$t" ] || halt "tool missing: $t"; done
[ "$(/usr/sbin/scutil --get LocalHostName)" = Mac-mini ] || halt "LocalHostName is not Mac-mini"
HW=D472ECF5-C8EC-50C9-B503-678EBC5DD8DE
[ "$(/usr/sbin/ioreg -rd1 -c IOPlatformExpertDevice | /usr/bin/awk -F'"' '/IOPlatformUUID/{print $4}')" = "$HW" ] || halt "not matormini's hardware"
[ "${SUDO_USER:-}" = rodadmin ] || halt "run as rodadmin via sudo, got '${SUDO_USER:-}'"
d=/private/var/zeo-actors; j=$d/allocations.tsv
H=$(printf '#zeo-allocation-journal/v1\top\ttime\thost\thardware\taction\tname\tuid\tgid\tstage')
validate(){
  [ -d "$d" ] && [ ! -L "$d" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$d")" = "root:wheel 755" ] || halt "$d is not a root:wheel 755 directory"
  [ -f "$j" ] && [ ! -L "$j" ] && [ "$(/usr/bin/stat -f '%Su:%Sg %Lp' "$j")" = "root:wheel 644" ] || halt "$j is not a root:wheel 644 regular file"
  [ "$(/usr/bin/head -n 1 "$j")" = "$H" ] || halt "journal header is not v1"
  /usr/bin/awk -F'\t' -v hw="$HW" 'NR==1{next} NF!=9 || $1!~/^za-[a-z0-9-]+-[0-9]+T[0-9]+Z-[0-9]+$/ || $3!="matormini" ||
    $2!~/^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$/ || $4!=hw || $5!="create" || $7!~/^6[0-9][0-9]$/ || $8!~/^6[0-9][0-9]$/ ||
    $9!~/^(reserved|group-created|user-created|home-ok|groups-ok|login-ok|denials-ok)$/ {print "malformed line " NR ": " $0; bad=1}
    END{exit bad}' "$j" || halt "journal has malformed or other-version records"
}
SEQ="reserved group-created user-created home-ok groups-ok login-ok denials-ok"
at(){ validate
  b=$(/usr/bin/awk -F'\t' -v op="$OP" -v hw="$HW" -v want="$1" -v seq="$SEQ" 'BEGIN{split(seq,S," ")} NR==1{next}
    $1==op {k++; if($3!="matormini"||$4!=hw||$5!="create"||$6!="za-architect"||$7!="600"||$8!="600"){print "line " NR " contradicts the reservation tuple"; bad=1}
      if($9!=S[k]){print "line " NR " stage " $9 " is out of sequence, expected " S[k]; bad=1}
      if($2<t){print "line " NR " time regresses"; bad=1}; t=$2; cur=$9; next}
    $6=="za-architect"||$7=="600"||$8=="600" {print "line " NR " another operation claims za-architect or 600: " $1; bad=1}
    END{if(!k){print "no reservation for this operation"; bad=1} else if(cur!=want){print "operation is at " cur ", expected " want; bad=1}; exit bad}' "$j") \
    || halt "operation $OP binding: $b"; }
stage(){ /bin/mkdir "$d/lock" 2>/dev/null || halt "journal lock held: $d/lock (another run, or a stale lock to report)"
  trap '/bin/rmdir "$d/lock"' EXIT; at "$2"
  printf '%s\t%s\tmatormini\t%s\tcreate\tza-architect\t600\t600\t%s\n' "$OP" "$(/bin/date -u +%FT%TZ)" "$HW" "$1" >> "$j"
  /bin/sync
  at "$1"
  /bin/rmdir "$d/lock"; trap - EXIT; echo "STAGE $OP $1"; }
at login-ok
as(){ /usr/bin/sudo -H -u za-architect "$@"; }
while read -r p own mode typ probe; do
  [ -n "$p" ] || continue
  if [ "$typ" = D ]; then [ -d "$p" ] && [ ! -L "$p" ] || halt "$p is not a real directory"
  else [ -f "$p" ] && [ ! -L "$p" ] || halt "$p is not a regular file"; fi
  got=$(/usr/bin/stat -f '%Su:%Sg %Lp' "$p") || halt "cannot stat $p as root"
  [ "$got" = "$own $mode" ] || halt "$p is '$got', expected '$own $mode'"
  if [ "$probe" = -w ]; then
    if as /bin/test -w "$p"; then halt "za-architect can write $p"; fi; echo "not writable: $p ($got)"
  else
    if o=$(as /usr/bin/stat -f %Lp "$probe" 2>&1); then halt "za-architect can stat $probe"; fi
    case $o in *"Permission denied"*) echo "denied: $probe ($p $got)";; *) halt "not a denial for $probe: $o";; esac
  fi
done <<'P'
/Users/rodbot rodbot:staff 750 D /Users/rodbot/.zshrc
/Users/rodadmin rodadmin:staff 700 D /Users/rodadmin/.zshrc
/Users/rodbot/.local/share/zeo rodbot:staff 700 D /Users/rodbot/.local/share/zeo/messenger
/Volumes/ZeoWork rodbot:staff 750 D /Volumes/ZeoWork/zeo-mailbox
/Volumes/ZeoWork/zeo-mailbox rodbot:staff 755 D /Volumes/ZeoWork/zeo-mailbox/org
/Volumes/ZeoWork/zeo-evidence rodbot:staff 755 D /Volumes/ZeoWork/zeo-evidence/architect
/Users/zeo-runtime/runtime zeo-runtime:zeo-runtime 700 D /Users/zeo-runtime/runtime/.
/Users/zeo-runtime/logs zeo-runtime:zeo-runtime 700 D /Users/zeo-runtime/logs/.
/Library/LaunchDaemons/org.zeroemployee.zeo.operator.plist root:wheel 644 F -w
/private/var/zeo-actors root:wheel 755 D -w
/private/var/zeo-actors/allocations.tsv root:wheel 644 F -w
P
s=$(/usr/bin/sudo -l -U za-architect 2>&1) || true
case $s in *"is not allowed to run sudo"*) echo "no sudo authority";; *) halt "sudo authority: $s";; esac
stage denials-ok login-ok
EOF
```
A `No such file` result halts on purpose: it means the parent was traversable. If RT's protected Runtime boundary includes paths that are not listed, they are added as rows here, measured, not guessed.

## 6. Read back from a seat (rodbot)
```sh
zeoarchitect onboard status --account za-architect
```
Expect PASS on `account-ids`, `account-hidden`, `home-owner-mode-acl`, `not-in-admin` and `not-in-staff`. **`custody-outside-denial` is already active here, because the account exists.** A PASS at this point is **unestablished as custody**: it proves only that rodbot was refused at the 0700 home at that moment. No credential exists yet. The check is not weakened; the two-sided proof completes at step 7.

## 7. matorclawson, only after 0 to 6 hold
```sh
sudo -H -u za-architect gh auth login --hostname github.com --git-protocol https --insecure-storage
sudo -H -u za-architect /usr/bin/stat -f '%Su %Lp %HT' /Users/za-architect/.config/gh/hosts.yml   # INSIDE: expect za-architect 600 Regular File
sudo -H -u za-architect gh api user --jq .login                                                    # expect exactly: matorclawson
```
The identity readback is that one selected field. **Do not paste `gh auth status` output** or any line with token contents or scopes. Then from rodbot, `zeoarchitect onboard status` should show **custody-outside-denial: PASS**. That is the outside half, at that moment. The stat above is the inside half.

## 8. Messenger, as za-architect, through the network client and NOT the store
```sh
sudo -H -u za-architect /bin/zsh -euc '
  b=$HOME/.local/bin; t=$(mktemp "$HOME/.zmsg-remote.XXXXXX")
  [ -L "$b/zmsg" ] && { echo "HALT: $b/zmsg is a symlink; refusing to install through it"; exit 1; }
  install -d "$b"
  curl -fsS http://messenger.zeo.ac:7743/v1/client -o "$t"
  install -m 755 "$t" "$b/zmsg" && rm -f "$t"
  ZMAIL_INSTANCE=architect "$b/zmsg" whoami'
```
`install` replaces the destination rather than writing through it, and the symlink refusal runs first. Once Messenger PR 18 is merged and served, the client also refuses on its own. Check that with `curl -fsS http://messenger.zeo.ac:7743/v1/client | grep -q 'cmd" = install'`. Both refusals stay.
- **Never run this as rodbot.** On rodbot, `~/.local/bin/zmsg` is a symlink to the installed CLI that zmsgd pins; writing through it took Messenger down for about two minutes on 2026-10-10.
- **Do not give za-architect group access to the store** (zeomessenger measured four barriers).
- **Known limit:** this isolates the GitHub credential, not the mail. The node may act as ten seats.

## Not in this runbook, and not done until proven
- Claude Code sign-in as za-architect: yours.
- Moving the Architect session itself.
- Re-owning the evidence folder. Step 5 shows za-architect cannot reach it today; that is intended until this step.
- **Keep the current Architect session running until the new one is proven working.**
- Signing matorclawson out of rodbot: last, after the seats push as Apps.
<!-- runbook v6 ends -->

---

## Part C. Give `za-architect` its tools, my notes and the code

Do this only after Part B's steps 0 to 8 all succeeded.

### C0. Tell the old Architect to pause

From your mailbox:
```sh
zmsg send architect --id guide-pause-$(date +%s) --body "PAUSE: I am copying your notes now."
```
Wait for my reply, `PAUSED`. I then stop writing to my notes, so the copy in C1 is complete.

### C1. Copy my notes and memory into the new user (as rodadmin)

```sh
sudo /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
h=/Users/za-architect
[ -d "$h" ] && [ "$(/usr/bin/stat -f '%u %Lp' "$h")" = "600 700" ] || halt "the za-architect home is not ready: finish Part B first"
src=/Volumes/ZeoWork/zeo-evidence/architect
[ -d "$src/threads" ] || halt "cannot find the Architect's notes at $src"
if [ -e "$h/evidence" ]; then echo "notes were already copied; leaving them as they are"
else /usr/bin/ditto "$src" "$h/evidence" || halt "copying the notes failed"; fi
msrc=/Users/rodbot/.claude/projects/-Users-rodbot-code-zeroemployeeorg-org/memory
mdst=$h/.claude/projects/-Users-za-architect-code-org-architect/memory
if [ -e "$mdst" ]; then echo "memory was already copied"
else /bin/mkdir -p "$(/usr/bin/dirname "$mdst")" && /usr/bin/ditto "$msrc" "$mdst" || halt "copying the memory failed"; fi
/bin/mkdir -p "$h/code" "$h/.local/bin"
/usr/sbin/chown -R 600:600 "$h/evidence" "$h/.claude" "$h/code" "$h/.local"
/bin/chmod 700 "$h/evidence" "$h/.claude" "$h/code"
[ "$(/usr/bin/stat -f '%u' "$h/evidence/threads")" = 600 ] || halt "ownership did not change"
echo "C1 OK: $(/bin/ls "$h/evidence/threads" | /usr/bin/wc -l | /usr/bin/tr -d ' ') note files copied"
EOF
```
The originals stay where they are, untouched. That is your backup.

### C2. Settings, Git identity and Claude Code (as the new user)

```sh
sudo -u za-architect -H /bin/zsh -eu <<'EOF'
halt(){ print -u2 "HALT: $*"; exit 1; }
cd "$HOME" || halt "no home"
[ "$(/usr/bin/id -u)" = 600 ] || halt "not running as za-architect"
if ! /usr/bin/grep -q 'zeo-architect environment' "$HOME/.zprofile" 2>/dev/null; then
  cat >> "$HOME/.zprofile" <<'P'
# zeo-architect environment
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"
export ZMAIL_INSTANCE=architect
export GH_ARCHITECT_LOG="$HOME/evidence/gh-architect-calls.tsv"
P
fi
source "$HOME/.zprofile"
/opt/homebrew/bin/git config --global user.name "Mator Clawson"
/opt/homebrew/bin/git config --global user.email "261499607+matorclawson@users.noreply.github.com"
/bin/mkdir -p "$HOME/.claude"
if [ ! -e "$HOME/.claude/settings.json" ]; then
  cat > "$HOME/.claude/settings.json" <<'J'
{
  "env": { "ZMAIL_INSTANCE": "architect", "GH_ARCHITECT_LOG": "/Users/za-architect/evidence/gh-architect-calls.tsv" },
  "hooks": {
    "SessionStart": [ { "hooks": [
      { "type": "command", "command": "/Users/za-architect/.local/bin/zmsg notify --hook SessionStart", "timeout": 20 },
      { "type": "command", "command": "/Users/za-architect/.local/bin/zmsg wake", "timeout": 86400, "asyncRewake": true } ] } ],
    "Stop": [ { "hooks": [
      { "type": "command", "command": "/Users/za-architect/.local/bin/zmsg wake", "timeout": 86400, "asyncRewake": true } ] } ],
    "UserPromptSubmit": [ { "hooks": [
      { "type": "command", "command": "/Users/za-architect/.local/bin/zmsg notify --hook UserPromptSubmit", "timeout": 20 } ] } ]
  }
}
J
fi
/opt/homebrew/bin/jq -e . "$HOME/.claude/settings.json" >/dev/null || halt "settings.json is not valid JSON"
if ! command -v claude >/dev/null 2>&1; then
  t=$(/usr/bin/mktemp -d "$HOME/.install.XXXXXX")
  if /usr/bin/curl -fsSL https://claude.ai/install.sh -o "$t/install.sh" && /bin/bash "$t/install.sh"; then
    echo "Claude Code installed with the official installer"
  else
    echo "The official installer did not work. Run box C2b next."
  fi
  /bin/rm -rf "$t"
fi
command -v claude >/dev/null 2>&1 && echo "C2 OK: $(claude --version 2>/dev/null | head -1)" || echo "C2 PARTLY OK: settings done; Claude Code missing, run box C2b"
EOF
```

**C2b, only if C2 said to run it.** This copies the Claude Code that rodbot already has (as rodadmin):
```sh
sudo /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
v=$(/usr/bin/readlink /Users/rodbot/.local/bin/claude) || halt "rodbot has no Claude Code link"
[ -f "$v" ] || halt "rodbot's Claude Code file is missing"
d=/Users/za-architect/.local/share/claude/versions
/bin/mkdir -p "$d" /Users/za-architect/.local/bin
/bin/cp "$v" "$d/" || halt "copy failed"
/bin/ln -sf "$d/$(/usr/bin/basename "$v")" /Users/za-architect/.local/bin/claude
/usr/sbin/chown -R 600:600 /Users/za-architect/.local
/usr/bin/sudo -u za-architect -H /Users/za-architect/.local/bin/claude --version >/dev/null 2>&1 || halt "the copied Claude Code does not start"
echo "C2b OK"
EOF
```

### C3. Get the code and build my tool (as the new user)

This needs Part B step 7, the GitHub sign-in, to have succeeded.
```sh
sudo -u za-architect -H /bin/zsh -eu <<'EOF'
halt(){ print -u2 "HALT: $*"; exit 1; }
source "$HOME/.zprofile"
[ "$(gh api user --jq .login 2>/dev/null)" = matorclawson ] || halt "GitHub is not signed in as matorclawson: redo Part B step 7"
gh auth setup-git >/dev/null || halt "gh could not set up git"
cd "$HOME/code"
if [ ! -d org-architect/.git ]; then gh repo clone rodriveracom/org-zeroemployeeorg org-architect -- --filter=blob:none || halt "cloning the org repository failed"; fi
if [ ! -d zeoarchitect/.git ]; then gh repo clone rodriveracom/zeoarchitect zeoarchitect || halt "cloning zeoarchitect failed"; fi
cd zeoarchitect && git pull --ff-only -q || true
make verify >/dev/null || halt "zeoarchitect's tests failed"
go build -o bin/zeoarchitect ./cmd/zeoarchitect || halt "building zeoarchitect failed"
"$HOME/.local/bin/zmsg" whoami 2>&1 | /usr/bin/grep -q '^architect' || halt "mail does not answer as architect: redo Part B step 8"
echo "C3 OK: code cloned, tool built, mail answers as architect"
EOF
```
If the org repository clone is slow, that is normal: it is large. If it fails half-way, paste the box again; it starts over cleanly.

---

## Part D. Start the new Architect and sign it in to Claude

### D1. Start a terminal session for it (as rodadmin)

```sh
sudo -u za-architect -H /bin/zsh -lc 'tmux has-session -t architect 2>/dev/null && echo "the architect session already exists" || { tmux new-session -d -s architect -c "$HOME/code/org-architect" && echo "D1 OK: session started"; }'
```

### D2. Go into it

```sh
sudo -u za-architect -H /bin/zsh -lc 'tmux attach -t architect'
```
You are now inside the new Architect's terminal. To leave without stopping it, press **Ctrl-b**, let go, then press **d**.

### D3. Start Claude and sign in

Inside that session, type `claude` and press Return. Follow the sign-in it shows, with your usual Anthropic account in the browser. **If no browser opens,** copy the link Claude prints into your browser, sign in, and paste the code it gives you back into Terminal.

**If the sign-in finishes but Claude says it cannot save it** (the new user has no keychain), do this inside the same session:
1. Type `claude setup-token` and follow it. It prints a long token.
2. Type `cat > ~/.claude-token`, press Return, paste the token, press Return, then press **Ctrl-d**.
3. Then run these three lines:
   ```sh
   chmod 600 ~/.claude-token
   echo 'export CLAUDE_CODE_OAUTH_TOKEN="$(cat ~/.claude-token)"' >> ~/.zprofile
   source ~/.zprofile && claude
   ```

### D4. Give it its first instruction

When Claude is running, paste this as the first message:

```text
You are the ARCHITECT of zeroemployeeorg, moved today to your own macOS user za-architect on matormini. Your previous session ran as rodbot.
Orient from your notes, not from memory:
- ~/evidence/threads is your durable record. The newest files are the last state.
- ~/evidence/pr-tracker holds tracked-prs-v1.tsv and check-merges-v3.sh.
- ~/evidence/stage-a-kit-v1 holds the GitHub wrapper. Use gh-architect-v4.sh for GitHub. Never call gh directly for writes.
Mail is ~/.local/bin/zmsg, as ZMAIL_INSTANCE=architect, and goes through the network client.
Standing rules: review every actor PR and report merges in a table. Never merge, approve, deploy or tag. Report to the operator through his mailbox (zmsg send operator ...). Never python3.
First: run 'zmsg whoami', 'gh api user --jq .login' and '~/code/zeoarchitect/bin/zeoarchitect onboard status --account za-architect'. Send the operator one line saying whether all three are right. Then restart the merge monitor, which needs the check-merges script path updated to ~/evidence, and carry on.
```

Press **Ctrl-b** then **d** to leave it running.

---

## Part E. Check it works, then stop the old Architect

1. Within a few minutes your mailbox should get the new Architect's line: `whoami architect, GitHub matorclawson, custody PASS`.
2. Then tell the old one to stop, from your mailbox:
   ```sh
   zmsg send architect --id guide-handover-$(date +%s) --body "HANDOVER: the za-architect session is up. Stop now."
   ```
   The old session (rodbot's tmux window `architect`) writes a last note and stops. You can then close that window with `tmux kill-session -t architect`, run as rodbot.
3. **If the new one does not answer within 15 minutes:** do nothing drastic. The old one still runs. Send me the last thing you saw, from your mailbox, and I will tell you which box to repeat.

---

## Part F. LATER: remove `matorclawson` from rodbot

**Do NOT do this yet.** Today every seat pushes its work as `matorclawson`, from rodbot. Removing it now stops all seats. Do it only when **both** of these are true:
1. The new Architect has worked for at least a day.
2. pomar-cc tells you, in your mailbox, that **every seat pushes through its own App**.

What is there today, measured 2026-10-10:
- `matorclawson`'s GitHub login sits in rodbot's `~/.config/gh`, `~/.config/gh-master` and `~/.config/gh-matorclawson`.
- Its SSH key is rodbot's `~/.ssh/id_ed25519`, used as `github-matorclawson`.

### F1. On GitHub, signed in as `matorclawson`

1. **Settings → Applications → Authorized OAuth Apps → GitHub CLI → Revoke.** This signs out rodbot's three logins. The new user is not affected, because it uses the token from A3.
2. **Settings → SSH and GPG keys:** delete the key whose fingerprint matches this one. Print the fingerprint with:
   ```sh
   sudo -u rodbot -H /usr/bin/ssh-keygen -lf /Users/rodbot/.ssh/id_ed25519.pub
   ```

### F2. Remove the files from rodbot (as rodadmin)

They are moved into one locked folder first, not deleted, so they can be recovered for a week.
```sh
sudo /bin/sh -eu <<'EOF'
halt(){ echo "HALT: $*" >&2; exit 1; }
q=/Users/rodbot/matorclawson-removed-$(/bin/date +%Y%m%d)
/bin/mkdir -p "$q" && /usr/sbin/chown rodbot:staff "$q" && /bin/chmod 700 "$q"
for p in /Users/rodbot/.config/gh-matorclawson /Users/rodbot/.config/gh-master /Users/rodbot/.config/gh/hosts.yml /Users/rodbot/.ssh/id_ed25519 /Users/rodbot/.ssh/id_ed25519.pub; do
  if [ -e "$p" ]; then /bin/mv "$p" "$q/" && echo "moved $p"; else echo "already gone: $p"; fi
done
if /usr/bin/sudo -u rodbot -H /usr/bin/ssh -o BatchMode=yes -o ConnectTimeout=10 -T git@github-matorclawson 2>&1 | /usr/bin/grep -q 'successfully authenticated'; then halt "rodbot can still reach GitHub as matorclawson: check F1"; fi
echo "F2 OK: matorclawson removed from rodbot; kept for one week in $q"
EOF
```
**After a week, if nothing broke,** delete the folder:
```sh
sudo rm -rf /Users/rodbot/matorclawson-removed-*
```
**If something broke** and you need it back today:
```sh
sudo /bin/sh -c 'q=$(ls -d /Users/rodbot/matorclawson-removed-* | tail -1); mv "$q/gh-matorclawson" "$q/gh-master" /Users/rodbot/.config/; mv "$q/hosts.yml" /Users/rodbot/.config/gh/; mv "$q"/id_ed25519* /Users/rodbot/.ssh/; echo restored'
```
The files come back, but the logins you revoked in F1 stay revoked. Sign rodbot in again only if pomar-cc says you must.

---

## Part G. The other seats' Mac users: the current situation

Measured on matormini, 2026-10-10:

| What | State |
|---|---|
| Service users `zeo-runtime` (451) and `zeo-gateway` (450) | **exist**, made earlier for the Runtime |
| Group `zeo-seats` (452) | **exists**, but its only member is rodbot |
| Per-seat Mac users (`za-<seat>`) | **none** |
| The automatic seat-user maker, `zeo-provision` (zeo-rt's SOW-52) | **designed, never built**. zeo-rt confirmed today that it is still on hold, before build. |
| Where the 9 seats run | all as **rodbot**, in tmux |

What was decided: on 2026-10-09 you chose that the seats live in **Pomar guests** (isolated virtual machines), and only the Architect gets a Mac user (this guide). zeo-rt confirms that Pomar guests are a valid isolation boundary, and that its answer does not authorise creating Mac users for every seat.

**What is missing, and who owns it:**
1. **Moving the seats into Pomar guests.** That belongs to pomar and pomar-cc; I asked them today for its status and your next step, and will send you their answer in your mailbox.
2. **The seats' own GitHub identities:** the three Apps from A1, plus their keys through zeo-rt's importer. pomar-cc sends you that one line when the importer is ready.

**Nothing for you to run in this part today.** I will not hand you blocks to create Mac users for the other seats: zeo-rt has not reviewed any, and your plan is Pomar guests.

---

## Part H. Where the repositories live

**GitHub is the one place every user can reach, from anywhere.** Each user keeps its own copies in its own home: `za-architect` in `~/code`, made in C3, and later each seat in its own guest. They exchange work only through GitHub branches and PRs.

Why not one shared folder for all users: today `/Volumes/AIPEMedia1/code` belongs to rodbot. Opening it to every user would let every user change every other user's work. It would also expose the `.env` files with keys that some working copies hold, which is the separation we are building. If you ever want a shared read-only copy anyway, tell me and I will write that box with its undo.

---

## Part I. Two rulings waiting for your signature

Signing means sending the word `signed` with the file's exact fingerprint. Read each one first:

1. **Storage discipline r2.** `mem-` holds documents only; `art-` holds cited files and no secrets; `tools-` holds tooling. Ready to sign.
   - File: `projects/zero-employee/design/RULING-DRAFT-org-storage-discipline-r2.md` on `records/zeo-ledger`.
   - sha256 `a7c9e43f7c7d0835710991405e1f741d160c04aedd7233b01a7ef3a658c6d179`.
   ```sh
   zmsg send zeo-ledger --id sign-storage-r2 --body "signed RULING-DRAFT-org-storage-discipline-r2.md sha256 a7c9e43f7c7d0835710991405e1f741d160c04aedd7233b01a7ef3a658c6d179"
   ```
2. **The merger, RULING-467 amendment 3 r9.** I approve and the merger App merges; it stays switched off until Part F and its tests are done. Ready to sign.
   - File: `projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r9.md` on `records/zeo-ledger`.
   - sha256 `2d13116123b3f87646525dfa3e3482bc1eaa19443a34f90feaf97b49d0b20c58`.
   ```sh
   zmsg send zeo-ledger --id sign-amendment3-r9 --body "signed RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r9.md sha256 2d13116123b3f87646525dfa3e3482bc1eaa19443a34f90feaf97b49d0b20c58"
   ```
   **Do not sign r6, r7 or r8.** r9 replaces them.

---

## Part J. If something goes wrong

| Situation | What to do |
|---|---|
| A box printed `HALT: …` | Send me the line from your mailbox. Do not change anything by hand. |
| A box stopped half-way (network, typo) | Paste it again. Every box checks what is already done. |
| You lost the `RESERVED` id from Part B step 0 | Run `sudo /usr/bin/awk -F'\t' '$6=="za-architect"' /private/var/zeo-actors/allocations.tsv`. The first column is the id. |
| You want to stop the new Architect | Run `sudo -u za-architect -H /bin/zsh -lc 'tmux kill-session -t architect'`. Nothing is deleted. The old Architect keeps working until Part E. |
| You want to undo everything from Parts B to D | Do not delete the user, and never reuse UID 600. Send me the request and I will write you the exact steps. |
| The new Architect cannot use GitHub | Check the A3 token has not expired, after 90 days. Make a new one and redo Part B step 7. |

---

*Questions: send them to `architect` from your mailbox. I answer there.*

---

## Part K. The merger, on one page

zeo-ledger, zeo-rt and zeomessenger agreed on this design. It is ruling draft r9 (Part I).

**How it will work:** I review a PR. When it is ready, I put a mark called `architect/approve` on its exact last commit; the mark names the repository, the PR, that commit and the base. The merger checks for my mark and for GitHub's own rules (tests green, no change since my mark), then merges. You no longer click Merge.

**Why it cannot go live today:**
1. Every seat currently works as `matorclawson`, the same login I use. Any seat could therefore fake my mark. The fix is the seats' own Apps (A1) and Part F.
2. The merger service itself still has to be built, in its own repository `rodriveracom/zeomerger`, and run under its own Mac user with its own key.

**Your steps, in order:**

| # | Step | Where in this guide |
|---|---|---|
| 1 | Create the `mator-merger` App, with no key and no installation | A2 |
| 2 | Sign r9 | Part I |
| 3 | Seats move to their own Apps, then `matorclawson` is removed from rodbot | A1, then Part F |
| 4 | The merger service is built and reviewed. I will mail you who builds it, for your yes. | your mailbox |
| 5 | Install the App on the repositories, give it a key, and add the GitHub branch rules | I send you that guide when step 4 is done |

Until step 5, nothing changes: I keep sending you the table of PRs ready to merge, and you merge them.
