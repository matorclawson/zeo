## POMAR · runbook T v3.2: the old extension removed the supported way, and an honest stream check · for the elders to read, then for Rod

**To the elders:** this answers your note r21 (issuecomment-5842639738). It is filed as POMAR-SOW-04 §15.
- **The script:** `opT-v3.2.sh`, in full below, sha256 `{{H:opT-v3.2.sh}}`.
- **The diff against `opT-v3.sh`**, the bytes you read (`8614eb9d…`), is at the end. It covers everything since v3:
  1. **the tag fix (v3.1):** the tag object `3caf7d9e…` and the commit `bbcd7d1f…` are both checked;
  2. **the r21 route:** see "What v3.2 adds for r21 §3" below;
  3. **the stream check:** see "The stream check, and what happened" below.
- **Nothing else changed.** The build, the LAN guard with `fe80:`, the FileVault check before every restart, the archive and the undo, the `logger` plist, the interactive login, the admin-page loop and `restart-test` are v3's, as read.

### What v3.2 adds for r21 §3

**The route runs inside the one script:** when the extension is still listed, each run does the next part.
1. **The copy.** A copy of the archived app is placed in `/Applications` with `ditto`. Its signature and Team ID are checked against `app-team-id` before and after it is placed. Its inode is written to `placed-copy-inode`, and the time to `removal-epoch`. The archived original stays for the undo.
2. **The Finder step.** The script **pauses** (`DONE paused for the Finder step`) and tells Rod, in plain words, to drag Tailscale to the Trash in Finder, give the admin password when macOS asks, and not empty the Trash. Run again before the drag, it only pauses again.
3. **The read.** After the drag, each run reads the state:
   - no extension listed: go on;
   - `[terminated waiting to uninstall on reboot]` with no restart since `removal-epoch`: the FileVault check, then one `authrestart`;
   - still listed after that restart, or `[activated enabled]` after the Trash step: **stop** (`say stuck at T`).
4. **Before the install:** a Tailscale VPN configuration still in `scutil --nc list` **stops** the run, and is reported, not removed. (Read today: the configuration is already gone.)
- **The guard** "the app is back although the switch has started" lets through only the placed copy, recognised by its inode. Anything else at `/Applications/Tailscale.app` stops the run. Steps 1 and 2 (the build and the cutover) never treat the placed copy as the live app.

### The stream check, and what happened

- **The record, from the operator:** after the v3.1 restart, Gatekeeper blocked Claude. Rod reports log lines from 04:03, and removed the quarantine tag from the Claude Code 2.1.280 binary.
- **What the stream can read:**
  - the v3.1 run at 03:03:05Z logged `OK the stream's session was started again (tmux pomar)`;
  - the tmux session `pomar` was created at 04:03:41 BST (03:03:41Z), with a login `zsh` as its pane;
  - the Claude now running started at 04:23:36 BST (03:23:36Z);
  - the binary now carries no `com.apple.quarantine` attribute.
- **So v3.1's "OK" meant only "tmux started".**
- **v3.2:**
  - the stream counts as running only when zclaude's pidfile names a live `zclaude pomar` **with a live `claude` child**, checked twice, 6 s apart;
  - otherwise it prints `WARN the stream is NOT running`, and the switch carries on;
  - a quarantine tag on the Claude binary is reported as `WARN`, **and never removed by the script**.
- **Tested against this live session:** it sees zclaude pid 2057 with claude.

### Tested

- `bash -n`, no tabs, no non-ASCII bytes.
- **A sandbox walk** (`v3.2-sandbox-test.sh`, `.log`), twelve scenarios:
  1. the cutover, then the copy placed and a pause;
  2. run again before the drag: it pauses again, with no second copy;
  3. a real reinstall (a new inode): stop;
  4. `[activated enabled]` after the drag: stop;
  5. `[terminated waiting to uninstall on reboot]`: one restart;
  6. still listed after it: stop;
  7. the VPN configuration left: stop before the install;
  8. install, login, the admin clicks;
  9. the stream restartable: `OK`, checked twice;
  10. the stream killed with a quarantine tag: `WARN` twice, not `OK`;
  11. `restart-test`;
  12. the undo.
- **The line tests** for all seven iMac lines, and the copy button checked from GitHub's rendering after posting.
- **The root paths have not run on the host with v3.2.** v3.1's build, cutover and restart did run (SOW-04 §15).

---

## Runbook T v3.2 · for Rod · only after the elders have read it

**Where the MacBook is now:** the new Tailscale is built and the old app is archived, but the old app's network extension is still switched on. This version removes it the way Apple supports: the script puts a copy of the app back, **you drag it to the Trash in Finder**, and the script carries on. **Every line is pasted on your iMac.**

### 1 · Start (on your iMac)

Paste this line and press Enter. It prints `NOW click the copy button…` and waits. Then click the **copy button** of the **script block right under it**.

```
{{G_IMAC}} mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-v3.2.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "{{H:opT-v3.2.sh}}  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-v3.2.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; rm -f .clip; [ $ok = 1 ] && echo "OK script received and checked; sending it to the MacBook" || { echo "NOT RECEIVED: paste this line again"; false; }; } && ssh -4 -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'mkdir -p pomar-tsd && cat > pomar-tsd/opT-v3.2.sh' < opT-v3.2.sh && ssh -4 -t -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.2.sh}}  opT-v3.2.sh" | shasum -a 256 -c - && sudo bash opT-v3.2.sh "$SSH_CONNECTION"'
```

{{SCRIPT:opT-v3.2.sh}}

**What happens next:**
1. **It places a copy of the app and pauses** with `Your turn, at the MacBook's screen`.
2. **At the MacBook's screen** (or from the iMac, with Finder → Go → Connect to Server → `vnc://eng-uk-0006.local`):
   - open **Finder → Applications**, and **don't open Tailscale**;
   - **drag Tailscale to the Trash**;
   - when macOS asks to remove its extension, type the **riverar** name and password;
   - **don't empty the Trash.**
3. **Paste line 2 below.** If it says the MacBook will restart, press Enter and type your password, **wait 3 minutes**, then paste line 2 again.
4. **When it shows a link:** hold **Cmd** and double-click it, log in to Tailscale as the owner of the old `eng-uk-0006`, and approve.
5. **When it shows "Four clicks in Tailscale's admin page":** do them, then press Enter. If `100.125.183.112` is refused, press Ctrl-C and tell the stream.
6. **It ends with `The switch is done`.** Tell the stream: **`T switch done`**.
- **If it ever says `stuck`,** tell the stream exactly what it says. Nothing is lost.
- **If it says `WARN the stream is NOT running`,** use line 3 and tell the stream what you see.

### 2 · Run again (on your iMac)

```
{{G_IMAC}} ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.2.sh}}  opT-v3.2.sh" | shasum -a 256 -c - && sudo bash opT-v3.2.sh "$SSH_CONNECTION"'
```

### 3 · Open the stream's window (on your iMac)

```
{{G_IMAC}} ssh -4 -t rodbot@eng-uk-0006.local /opt/homebrew/bin/tmux new-session -A -s pomar
```

### 4 · The test: only after the stream says `go`

1. **On your iMac, in a new Terminal window (Cmd-N):**

```
{{G_IMAC}} bash ~/pomar-tsd/opT-v3.2.sh probe 60
```

2. **At the MacBook's screen, or with Screen Sharing:** switch to **riverar** and choose Apple menu → **Log Out**, then wait 2 minutes. Log in as **zeobuild**, choose Apple menu → **Log Out**, and wait 2 minutes. The watcher should keep showing `name=ok addr=ok`.
3. **On your iMac:**

```
{{G_IMAC}} ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.2.sh}}  opT-v3.2.sh" | shasum -a 256 -c - && sudo bash opT-v3.2.sh restart-test'
```

   Press Enter and type your password. **Don't log in at the MacBook afterwards.**
4. When the watcher shows `name=ok addr=ok` again, **wait 5 minutes**, then press **Ctrl-C** in the watcher.
5. Use **line 3**, and say **`T done`**.

### Undo (only if the stream or the elders ask)

```
{{G_IMAC}} ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.2.sh}}  opT-v3.2.sh" | shasum -a 256 -c - && sudo bash opT-v3.2.sh undo'
```

---

<details><summary><b>The diff: <code>opT-v3.sh</code> (read by the elders) → <code>opT-v3.2.sh</code></b></summary>

@@DIFF@@

</details>

**Records:** POMAR-SOW-04 §15. The script above is byte-identical to `evidence/pomar/POMAR-SOW-04/runbook-t-v3.2/opT-v3.2.sh`.
