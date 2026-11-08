# Mail system upgrade: step-by-step

**Created:** 2026-10-10 · **For:** the operator · **From:** the Architect · **Status:** ACTIVE

**What this does.** It replaces the five mail programs on matormini with the reviewed version 8c0720c6. That version adds wake-ups and the install command the seats need.

**Safety.**
- Nothing is deleted.
- If anything goes wrong, the block puts the old version back by itself and tells you so.
- I ran the check part on matormini at 2026-10-10 ~20:00 UTC, and it passed.

**Where.** On **matormini**, in a Terminal **logged in as rodbot**. That is the same login as the seats' tmux, so a new window in that tmux is fine. Each block checks this itself.

**How.**
- Paste each grey block whole, then press Enter once.
- Wait until the line starting with `####` appears.
- Then compare that line with "You should see".

---

## Step 1: write the upgrade script and run its checks (changes nothing)

Paste this whole block:

```sh
cat > /Users/Shared/zeo-mail-upgrade-v1.sh <<'ZEO_UPGRADE_END'
set -u
say()  { printf '\n==== %s\n' "$*"; }
ok()   { printf '     OK: %s\n' "$*"; }
stop() { printf '\n#### STOP: %s\n#### Nothing more was changed. Copy this whole screen and send it to the Architect.\n' "$*"; exit 1; }
S=/Volumes/ZeoWork/zeo-messenger
P=/Volumes/ZeoWork/zeo-messenger.pre-9890de5e-181112
B=$HOME/.local/share/zeo/messenger/bin
fp() { /usr/bin/shasum -a 256 "$1" 2>/dev/null | /usr/bin/cut -c1-64; }
OLD="zmsgd=cc1a8b649a2f28bd42307d1e310064a705beb66a71726da035328502ff82ef50 zmsg=61cf7a866a108b2e00f254681f82a84bdd766c88f9abcfd02102e4df27aea3bf zmsg-remote=80bff8450e78a5884767486bf8ed479d0ed6c7e431ea490a77646113f31c41be zmsg-backup=f1c3348370a8363d86c007836956496f88757e5756fd3f8b50f4b1e82c640b1b zmsg-codex-wake=eb078b9ccedf505ccb4eb731d0d1f116f27162cb69af44381307d2569cc0c4e2"
NEW="zmsgd=70310fb7d848ae94f2ecc76c859bcfca0e993c505b4f8567bdb5fc46bce2e963 zmsg=081dc2b7d2f08179b70abfea1e2156035bc7dadd9d511ce2e94d1ce6e3eca8a1 zmsg-remote=a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68 zmsg-backup=174e38317ff8fe59148cd452742483613b137f3ebbec27f588aef35394d9b3ed zmsg-codex-wake=3f11901b52640bbabbd3178303c419b11de9ec77be3f620b0116e9a139869967"
CLIENT_NEW=a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68
# matches LIST: every program's installed fingerprint equals LIST's value
matches() { for pair in $1; do n=${pair%%=*}; want=${pair#*=}; [ "$(fp "$B/$n")" = "$want" ] || return 1; done; return 0; }
show() { for pair in $NEW; do n=${pair%%=*}; printf '       %-16s %s\n' "$n" "$(fp "$B/$n" | /usr/bin/cut -c1-16)"; done; }

rollback() {
  say "UNDO: putting the previous version back"
  stamp=$(/bin/date -u +%Y%m%dT%H%M%SZ)
  /bin/mv "$S" "$S.failed-$stamp" || { printf '#### UNDO could not move the new version aside. Send this screen to the Architect.\n'; exit 2; }
  /bin/cp -R "$P" "$S" || { printf '#### UNDO could not copy the previous version back. Send this screen to the Architect.\n'; exit 2; }
  /bin/bash "$S/deploy/install-v5.sh" || { printf '#### UNDO install did not finish. Send this screen to the Architect.\n'; exit 2; }
  if matches "$OLD"; then
    printf '\n#### UNDONE: the previous version is back and running. Mail works as before.\n#### The failed new version is kept at %s. Send this screen to the Architect.\n' "$S.failed-$stamp"
  else
    printf '\n#### UNDO finished but the fingerprints are not the old ones:\n'; show
    printf '#### Send this screen to the Architect.\n'
  fi
  exit 1
}

say "1 of 5: are you in the right place?"
[ "$(/bin/hostname -s)" = Mac-mini ] || stop "this is not matormini (this machine is $(/bin/hostname -s)). Run it on matormini."
[ "$(/usr/bin/id -un)" = rodbot ] || stop "you are logged in as $(/usr/bin/id -un), not rodbot. Use the terminal you use for the seats' tmux."
ok "matormini, user rodbot"

if [ "${UNDO_ONLY:-0}" = 1 ]; then
  [ -f "$P/deploy/install-v5.sh" ] || stop "the undo copy has no installer."
  ( cd "$P" && /usr/bin/shasum -a 256 -c SHA256SUMS >/dev/null 2>&1 ) || stop "the undo copy's files do not match their checksums."
  if matches "$OLD"; then printf '\n#### NOTHING TO UNDO: the previous version is already installed.\n'; show; exit 0; fi
  rollback
fi

say "2 of 5: is the new version complete?"
( cd "$S" && /usr/bin/shasum -a 256 -c SHA256SUMS >/dev/null 2>&1 ) || stop "the new version's files do not match their checksums."
[ "$(/bin/cat "$S/BUILD-HEAD" 2>/dev/null)" = 8c0720c6b72382d9668b381b29be28a0e1cf6f55 ] || stop "the waiting version is not the one that was reviewed (8c0720c6)."
ok "new version 8c0720c6, every file checks out"

say "3 of 5: is the undo copy complete?"
[ -f "$P/deploy/install-v5.sh" ] || stop "the undo copy has no installer."
( cd "$P" && /usr/bin/shasum -a 256 -c SHA256SUMS >/dev/null 2>&1 ) || stop "the undo copy's files do not match their checksums."
ok "undo copy present and complete"

say "4 of 5: what is installed right now?"
if matches "$NEW"; then
  printf '\n#### ALREADY DONE: the new version is already installed. Nothing to do.\n'; show; exit 0
fi
matches "$OLD" || { printf '     installed now:\n'; show; stop "the installed programs are neither the old nor the new version. Something changed outside this upgrade."; }
ok "the old version is installed, as expected"

if [ "${CHECK_ONLY:-0}" = 1 ]; then printf '\n#### CHECKS PASSED (check-only run, nothing installed).\n'; exit 0; fi

say "5 of 5: installing. This takes about a minute."
printf '     If it seems stuck for more than a minute, look at matormini'"'"'s screen for a macOS permission\n     question and answer Yes. If macOS asks about zmsg-backup or zmsg-codex-wake reaching files, answer Yes.\n'
/bin/bash "$S/deploy/install-v5.sh" || { printf '#### the installer reported a problem.\n'; rollback; }
matches "$NEW" || { printf '#### installed fingerprints are not the new ones:\n'; show; rollback; }
served=$(/usr/bin/curl -fsS --max-time 20 http://messenger.zeo.ac:7743/v1/client | /usr/bin/shasum -a 256 | /usr/bin/cut -c1-64)
[ "$served" = "$CLIENT_NEW" ] || { printf '#### the mail server does not hand out the new client (%s).\n' "${served:-no answer}"; rollback; }
ZMAIL_INSTANCE=operator "$HOME/.local/bin/zmsg" whoami >/dev/null 2>&1 || { printf '#### mail did not answer after the upgrade.\n'; rollback; }
printf '\n#### DONE: the mail system is upgraded and answering.\n'; show
printf '#### Tell the Architect "mail upgrade done".\n'
ZEO_UPGRADE_END
[ "$(shasum -a 256 /Users/Shared/zeo-mail-upgrade-v1.sh | cut -c1-64)" = d784903f57990d9c6ce27fdea0aeb00cbda43b92069d5ecaadc8bf4695dc9f81 ] && echo "PASTE OK" && CHECK_ONLY=1 bash /Users/Shared/zeo-mail-upgrade-v1.sh || echo "#### PASTE DAMAGED or a check stopped: read the lines above, then see Step 1b"
```

**You should see:** `PASTE OK`, then five numbered checks each with `OK:`, and at the end:
`#### CHECKS PASSED (check-only run, nothing installed).`

Other outcomes:
- **`#### ALREADY DONE`.** The upgrade is already in. Stop here and tell me.
- **`#### STOP: ...`.** Nothing was changed. Send me the screen.
- **`#### PASTE DAMAGED` with no `STOP` line above it.** Do Step 1b.

### Step 1b (fallback, only if the paste was damaged)

The same script is already saved on matormini. This short block copies it into place and runs the same checks:

```sh
cp /Users/Shared/zeo-mail-upgrade-v1.body.sh /Users/Shared/zeo-mail-upgrade-v1.sh && [ "$(shasum -a 256 /Users/Shared/zeo-mail-upgrade-v1.sh | cut -c1-64)" = d784903f57990d9c6ce27fdea0aeb00cbda43b92069d5ecaadc8bf4695dc9f81 ] && echo "COPY OK" && CHECK_ONLY=1 bash /Users/Shared/zeo-mail-upgrade-v1.sh || echo "#### COPY FAILED or a check stopped: send this screen to the Architect"
```

You should see the same `#### CHECKS PASSED` line.

---

## Step 2: install (about one minute)

Only after Step 1 said `CHECKS PASSED`. Paste:

```sh
bash /Users/Shared/zeo-mail-upgrade-v1.sh 2>&1 | tee "/Users/Shared/zeo-mail-upgrade-log-$(date -u +%Y%m%dT%H%M%SZ).txt"
```

Mail stops for a few seconds while it restarts. That is normal.

If nothing moves for more than a minute, look at matormini's screen. A macOS window may be asking for permission; answer **Allow** or **Yes**.

**You should see** at the end:
`#### DONE: the mail system is upgraded and answering.`

Then tell me **"mail upgrade done"**. I verify from my side and tell Pomar to upgrade ENG-UK.

Other outcomes:
- **`#### UNDONE: the previous version is back and running`.** The new version failed a check after installing. The block put the old one back, so mail works as before. Nothing is lost: the failed copy is kept. Tell me; the log file in /Users/Shared has everything I need.
- **`#### STOP`, or a line saying UNDO could not finish.** Do Step 3, then send me the screen.

---

## Step 3: undo by hand (only if Step 2 was interrupted or did not finish its undo)

Use this if:
- the Terminal closed or the Mac restarted during Step 2; or
- Step 2 printed an UNDO problem; or
- mail is broken after Step 2.

```sh
UNDO_ONLY=1 bash /Users/Shared/zeo-mail-upgrade-v1.sh 2>&1 | tee "/Users/Shared/zeo-mail-undo-log-$(date -u +%Y%m%dT%H%M%SZ).txt"
```

**You should see** one of these:
- `#### UNDONE: the previous version is back and running`.
- `#### NOTHING TO UNDO: the previous version is already installed.`

Either way, mail works as it did before today.

Send me the screen if you see any other line, or if the script file itself is missing because Step 1 never ran. In that case run Step 1b first, then this step.

---

## What the block checks, for the record

**Before installing**, in order:
1. matormini, as user rodbot.
2. The new version's 9 files match their checksums, and its build is 8c0720c6b72382d9668b381b29be28a0e1cf6f55.
3. The undo copy (`/Volumes/ZeoWork/zeo-messenger.pre-9890de5e-181112`) has its installer and matches its checksums.
4. The five installed programs are exactly the old version.

**After installing:**
- the five programs are exactly the new version;
- the mail server hands out the new client (a121106a...);
- `zmsg whoami` answers.

Any failure after installing triggers the automatic undo.

**What has not been tested.** The undo itself was not run for real, because that would restart mail. Its check-only path was run and reported "nothing to undo".

Script fingerprint: `d784903f57990d9c6ce27fdea0aeb00cbda43b92069d5ecaadc8bf4695dc9f81`
