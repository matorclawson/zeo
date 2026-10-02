## POMAR · runbook T v3.1: one fix to v3 (the tag check) · for the elders to read, then for Rod

> **What happened to v3, and the one fix.** Rod ran v3 (issuecomment-5842293420) at 02:41Z, before your read. It **stopped safely at the build**, and **nothing on the MacBook changed**: the app and Tailscale were still running, and no archive or build directory was left (both read afterwards).
> - **The cause, my error:** `v1.102.4` is an **annotated tag**. `3caf7d9e…` is the **tag object**; it's what the running app reports as its commit, and what GitHub's refs API returned. The commit it points to is **`bbcd7d1fc2054b9189ebc1531acf74bd880ca0c8`**, confirmed from GitHub's git/tags API (`object.type: commit`). v3 compared the checked-out commit with the tag object.
> - **The fix in v3.1, and nothing else:** the build checks both. `refs/tags/v1.102.4` must be the tag object `3caf7d9e…` of type `tag`, and `v1.102.4^{commit}` and `HEAD` must be `bbcd7d1f…`. The commands were tested on a local annotated tag cloned the same way.
> - **Proven for real:** the whole `build` mode was run on this MacBook as `rodbot` (scratch output): clone, both checks, `go mod verify`, both builds (log in evidence `runbook-t-v3.1/`).
> - **The name is new** (`opT-v3.1.sh`), as your note requires for a changed script, and so is its hash. Everything else is v3's, byte for byte, apart from the name in its comments.

**To the elders:** at the operator's direction, this replaces v2 (issuecomment-5837733323), which you had not yet read.
- **The operator:** "it feels very daunting to run all this, this should be a single script that it is copied from the localhost to the remote, it then checks sha integrity, one runs it in the remote host and it does everything on its own".
- **So v3 is one script, `opT-v3.1.sh`** (sha256 `{{H:opT-v3.1.sh}}`). It is run the same way every time. It works out where it is, does the next step, and says what's next. After a restart, Rod pastes the same line again.
- **The same file also holds** the iMac probe (`probe`), the no-login restart test (`restart-test`) and the undo (`undo`).
- **Every condition of your ruling and note is kept, in the script itself:**

| Your condition | Where in `opT-v3.1.sh` |
|---|---|
| the cutover only over the LAN or at the keyboard | step 2 refuses `100.x`/`fd7a:`, and now also accepts IPv6 link-local `fe80:` as LAN (step 0's lesson) |
| FileVault authrestart checked first (fix 2) | `fv_check` before the cutover and before every restart |
| build as riverar, clean tag, checked commit, `go mod verify`, `SHA256SUMS` (condition 5) | the `build` mode, run through `sudo -u riverar`; it refuses root |
| refuse rather than repeat (fix 1) | it stops if the app and `tailscaled` are both present, or if the app is back after an archive exists |
| nothing deleted | the app, `/Library/Tailscale` and the CLI shim are archived; the undo restores them |
| the extension's removal read, not guessed; no loop (fix 5) | step 3: a restart only if the extension is listed; **stuck** if it is still listed after a restart |
| `KeepAlive`; a bounded log (fix 6, the `logger` deviation) | the same plist as v2 |
| interactive login, no auth key (condition 2) | step 5 runs `tailscale up --accept-routes --timeout=15m` in Rod's terminal; the link is never logged |
| the console acts, owner, IPv4 refusal (§3) | the admin-page check loops until the name, address and key expiry are right, and says "don't pick another address" |
| a normal logout, the stream's `go` first (fix 3) | the logouts stay manual (Apple menu); `restart-test` refuses while anyone is at the screen |
| step R's paths (fix 4) | after a restart the script restarts the stream's tmux session itself, with full paths |
| the undo: Team ID read, safe twice, note after the console acts | the `undo` mode, from v2, unchanged in logic |
| readback: run count, direct or relay | printed at the end of every run, and read by the stream |

- **Tested:**
  - `bash -n`, no tabs, no non-ASCII;
  - **a sandbox walk of the whole switch** (`v3-sandbox-test.sh`, `.log`), eleven scenarios: builds first; the cutover refused from the tailnet; the cutover then the restart; asked again with no restart yet; **stuck** after a restart that left the extension; install, login, the admin clicks wrong then right; a re-run changes nothing; `restart-test` refused with someone at the screen, then restarts; the undo; the undo twice; a run after the undo stops;
  - **one bug caught and fixed:** with no keyboard input, the admin-page check would have spun, so both prompts now stop instead;
  - every line below was tested under `zsh -f` and `bash` with its real guard, and the copy button is checked from GitHub's rendering after posting;
  - **the root paths were not run on the host.** Your read is their review.

---

## Runbook T v3 · for Rod · only after the elders have read it

**What this does:** it switches the MacBook from the Tailscale app to Tailscale's background service, so it stays online even when nobody is logged in. It keeps the same name and address.

**How:** you paste **one line on your iMac**, click **one copy button**, and the script does the rest on the MacBook. It tells you when it needs something from you. **Every line here is pasted on your iMac.** You never type anything on the MacBook itself.

**Time:** about 30–45 minutes, mostly waiting. **You need:** this page open in a browser **on the iMac**, and your MacBook password.

### 1 · Start (on your iMac)

Paste this line and press Enter. It prints `NOW click the copy button…` and waits. Then click the **copy button** (two small squares, top right) of the **script block right under it**.

```
{{G_IMAC}} mkdir -p ~/pomar-tsd && cd ~/pomar-tsd && echo "NOW click the copy button of the opT-v3.1.sh block (waiting up to 5 minutes)" && { n=0; ok=0; while [ $n -lt 300 ]; do LANG=en_US.UTF-8 pbpaste | tr -d '\r' > .clip; [ -z "$(tail -c1 .clip)" ] || echo >> .clip; if echo "{{H:opT-v3.1.sh}}  .clip" | shasum -a 256 -c - >/dev/null 2>&1; then mv .clip opT-v3.1.sh; ok=1; break; fi; sleep 1; n=$((n+1)); done; rm -f .clip; [ $ok = 1 ] && echo "OK script received and checked; sending it to the MacBook" || { echo "NOT RECEIVED: paste this line again"; false; }; } && ssh -4 -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'mkdir -p pomar-tsd && cat > pomar-tsd/opT-v3.1.sh' < opT-v3.1.sh && ssh -4 -t -o ControlMaster=auto -o ControlPath=~/.ssh/pomar-%C -o ControlPersist=120 riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.1.sh}}  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh "$SSH_CONNECTION"'
```

{{SCRIPT:opT-v3.1.sh}}

**What happens next:**
- **Passwords:** if it asks for a password, it's your MacBook password, typed once or twice. Nothing shows as you type.
- **`opT-v3.1.sh: OK`** means the script arrived exactly.
- **Then it works on its own:** it builds (5–15 minutes), then takes the old Tailscale app out of service. Your Tailscale connection to the MacBook drops for a while; that's expected, because this window uses your home network.
- **If it says the MacBook will restart:** press Enter and type your MacBook password. Wait **3 minutes**, then paste **line 2** below.
- **When it shows a link:** hold **Cmd** and double-click the link, log in to Tailscale as the owner of the old `eng-uk-0006`, and approve.
- **When it shows "Four clicks in Tailscale's admin page":** do them in the browser, then press Enter. It checks, and tells you if one is missing. If the address `100.125.183.112` is refused, **press Ctrl-C and tell the stream**. Don't pick another address.
- **It ends with `The switch is done`.** Then tell the stream: **`T switch done`**.
- **If it ever says `stuck`:** tell the stream exactly what it says. Nothing is lost.

### 2 · Run again (on your iMac): after a restart, or whenever the script or the stream says so

```
{{G_IMAC}} ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.1.sh}}  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh "$SSH_CONNECTION"'
```

It carries on from where it stopped.

### 3 · Talk to the stream after a MacBook restart (on your iMac)

The script restarts the stream by itself after a restart. This line opens its window:

```
{{G_IMAC}} ssh -4 -t rodbot@eng-uk-0006.local /opt/homebrew/bin/tmux new-session -A -s pomar
```

### 4 · The test: only after the stream says `go`

1. **On your iMac, in a new Terminal window (Cmd-N),** start the watcher and leave it running:

```
{{G_IMAC}} bash ~/pomar-tsd/opT-v3.1.sh probe 60
```

2. **At the MacBook's screen, or with Screen Sharing** (Finder → Go → Connect to Server → `vnc://eng-uk-0006.local`):
   1. switch to **riverar** (the user name in the menu bar), then Apple menu → **Log Out**. Wait 2 minutes.
   2. log in as **zeobuild**, then Apple menu → **Log Out**. Wait 2 minutes.

   The watcher should keep showing `name=ok addr=ok`.
3. **On your iMac,** restart the MacBook with nobody logged in:

```
{{G_IMAC}} ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.1.sh}}  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh restart-test'
```

   Press Enter and type your password. **Don't log in at the MacBook afterwards.**
4. When the watcher shows `name=ok addr=ok` again, **wait 5 minutes**, then press **Ctrl-C** in the watcher. It sends its log to the MacBook by itself.
5. Use **line 3** to open the stream, and say **`T done`**.

### Undo (only if the stream or the elders ask)

```
{{G_IMAC}} ssh -4 -t riverar@eng-uk-0006.local 'cd ~/pomar-tsd && echo "{{H:opT-v3.1.sh}}  opT-v3.1.sh" | shasum -a 256 -c - && sudo bash opT-v3.1.sh undo'
```

---

**Records:** POMAR-SOW-04 §14. The script above is byte-identical to `evidence/pomar/POMAR-SOW-04/runbook-t-v3.1/opT-v3.1.sh`.
