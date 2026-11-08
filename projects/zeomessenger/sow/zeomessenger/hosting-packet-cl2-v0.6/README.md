# Packet CL2 v0.6: matormini as a client of the new Messenger server

sow: ZEO-RT-SOW-707 (ZEOMESSENGER-SOW-26). DRAFT for the council. The Architect's AGREE (ans_69ef4eaeb86c469f) has three conditions: (a) rehearse ONE test seat in remote mode against the new server, with the pin, and record the result; (b) the mode file is read only from `~/.config/zeo/messenger.mode`, holds the single word `remote`, anything else refuses loudly and never falls back; (c) the council reviews this packet before it reaches the operator.

## What changed since v0.5 (the council's verdict zc-zmsg-v07-2c4f-v1: one mechanical P2, the same in every packet; the erratum itself CLOSED)

- **The pin check no longer fails open if its own pipe is damaged.** Every block checked its script with `echo "<sha>  $d/NAME" | shasum -a 256 -c -`: if the operator's copy ever deleted that one `|`, the line became an `echo` that always succeeds and the rebuilt script ran UNVERIFIED (several run as root). The check is now **pipe-free and compares exact bytes**: `[ "$(shasum -a 256 < "$d/NAME")" = "<sha>  -" ]`, so ANY change to the line or to the file refuses. `tests/paste-test.sh` now asserts the check line has no pipe, runs each block under bash, zsh and an INTERACTIVE zsh, and carries its own mutations (a deleted `=` in the check line, a changed digit in a pinned sha256, a damaged marker, a deleted `&&` between two checks, an injected `||`): every one must be refused. It is pure shell and awk now (no python). If the Architect rules that a single `|` is also stripped, the pipes inside the scripts need a marker too; they already fail closed (the rebuilt hash would differ), and the council asked him.
- Code-side P3s from the same verdict, in the release branch (75186aa): the pin file is type-checked before it is read (a FIFO exits 6 instead of hanging every remote-mode call; a link is not followed); the runner clears its scratch variable after the signer removed the folder, so its exit trap never runs `rm -rf` inside a tree the signer owns.

## What changed since v0.4 (the council's ERRATUM to zc-zmsg-v05-1996-v1: the operator's copy strips "||")

- **No "||" in anything you paste.** Your copy deletes "||" (the Architect's rule of 2026-10-16), which silently changes what a script does. Every script is now pasted with its "||" written as the marker `@OR@`, and the block rebuilds the real file with `sed "s/@OR@/$(printf '\174\174')/g"` (the bar is octal 174, so the block itself has no "||") BEFORE the sha256 check; the pin is on the REAL bytes, so a damaged marker or a stripped bar is refused with "does not match its pinned sha256; nothing was run". The scripts themselves are unchanged. `tests/paste-test.sh` asserts, for every fenced block of this README: zero "||", pure ASCII, no carriage return; an A/A test (the copy filter changes nothing, byte for byte); every block rebuilds and passes its own hash under bash AND zsh; and teeth (stripping "||" from the real scripts changes their sha256). Mutations: an injected "||" and a damaged marker both fail it.

## What changed since v0.3 (the council's verdict zc-zmsg-v05-1996-v1: ADEQUATE; P3s)

- **Remote mode is pinned by the MODE, not by a file a seat can delete.** `bin/zmsg` now refuses remote mode (exit 6, loud) when there is no TLS pin (`ZMAIL_PIN` or one `sha256//...` line in the pin file): before, a seat deleting the pin file would have turned remote mode into plain http. Tested in `remote-mode-v1` (48).
- **`off`'s "the server is quiet" test** accepts curl exit 28 only when no connection was made at all (connect time zero), as M9 now does; a slow live server is not quiet. The typed `EXPECT_CONFIRM=server-quiet` stays the real control.

## What changed since v0.2 (the council's verdict zc-zmsg-v04-cde7-v1: three P2s, and the Architect's amendment)

- **The Architect amended condition (a):** the rehearsal runs after M3 and before `on`, in a scratch HOME, as the dedicated test-only identity **`zmsg-rehearsal`** (registered first, per the operator's rule "register first, then run"; no repos, no PR rights; removed after the cutover). It is registered in `deploy/seats.json` on the release branch. The rehearsal sends one p2 message to itself on the server: that write is the test seat's and is exempt from the "NO WRITES" statement the operator makes before `off`.
- **P2-1, the paste block under the operator's zsh.** macOS Terminal's zsh is interactive with `INTERACTIVE_COMMENTS` off, so a `#` comment on the `set -- check` line became a pipeline. The block has **no comment on any command line**; the help is in the prose above it. (The watch packet had the same flaw on its run line; fixed there too. A scan of all the READMEs finds no other command line with a `#` comment.)
- **P2-2, `off` after M9 could lock the operator out.** **M9 now removes the mode file itself** (cutover packet v0.4), right after the store is back and before the local zmsgd starts, so there is no window. `off` stays for the case where the file was left behind; with no file it passes at once; when its re-verification fails it says how to remove the file by hand. `off` also binds the freeze manifest to the hash M1 printed (`EXPECT_MANIFEST_SHA`, 64 hex; the file is seat-writable) and accepts only curl exit 7 (refused) or 28 (no answer) as "the server is quiet": a failed name lookup, a TLS error or a typo proves nothing.
- **P2-3, what the client actually connects to.** `check` now proves the INSTALLED `zmsg-remote` has the TLS pin (`pinnedpubkey`) as well as `--json`, and prints the URL it will use (`https://messenger.zeo.ac:7743`, pinned, or a warning that there is no pin file). **The release this needs is the integrated branch `zeomessenger/hosting-release-20261017`** (the mode switch, remote `--json` and the pinned client were three branches that all edit `bin/zmsg-remote`; they are merged there and gated as one). The pin path is the one `zmsg-remote` reads (`${XDG_CONFIG_HOME:-$HOME/.config}/zeo/messenger.pin`), while the mode file stays `$HOME/.config/zeo/messenger.mode` exactly as `bin/zmsg` reads it. The rehearsal takes the server's own tailnet name as its third argument and speaks to `https://<that name>:7743` pinned, so it works before the DNS flip; `on` uses the real name, so the DNS flip comes first (the script says so when `on` fails).
- **P3:** the hook scan is called what it is, a best effort (`~/.claude` settings, LaunchAgents and LaunchDaemons that name a verb; not wrappers, `~/.codex` hooks or cron); the `--json` check is a text search of `zmsg-remote`, plus the pin check, plus the behavioural probe of the mode switch.
- **Measured inventory (rodbot's own settings, read now, 2026-10-17):** the hooks call `zmsg wake --interval 60` (twice) and `zmsg notify --hook SessionStart --tmux`, both mail verbs with a remote form, and a UserPromptSubmit hook that checks the sha256 of `~/.local/share/zeo/messenger/bin/zmsg-remote` against a pin and BLOCKS the prompt (exit 2) on a mismatch: **installing the new `zmsg-remote` must update that pin in the same act**, which `zmsg upgrade --install` already does for the pinnable files; no local-only verb is called by those hooks.

## What changed since v0.1 (the council's verdict zc-zmsg-cl2-c171-v1: two P1s, four P2s)

- **P1-a, the rehearsal could not run where it was ordered.** Before M1 the server has no store (CD2 starts nothing; M3 refuses a non-empty server state), so there is nothing to rehearse against. **The rehearsal now runs AFTER M3 and BEFORE `on`**, with a dedicated test seat, in a scratch HOME. **This moves condition (a) from "before M1" to "after M3, before `on`": the Architect is asked to AMEND it** (sent with this packet). If the rehearsal fails there, the cutover is rolled back with Step R/M9 as for any M3 failure. Before M1 only `check` can run, and it needs no server.
- **P1-b, `off` could strand mail.** `off` now applies M9's own machine checks and more: the typed word `EXPECT_CONFIRM=server-quiet` (the operator's statement after Step R said NO WRITES), the server must NOT answer on 7743 from here, the store must be back (`posts` present, no `org.frozen-*` left) and must still EQUAL the freeze manifest (`zmsg-manifest verify`). Mail written on the server since M1 is not on matormini and there is no reverse copy: that is exactly why the typed word is required.
- **P2-a, path mismatch.** The script now uses `$HOME/.config/zeo/messenger.mode` exactly as `bin/zmsg` does; `XDG_CONFIG_HOME` is ignored by both (tested).
- **P2-b, `on` had no "after M1" guard.** `on` now REFUSES while `$ROOT` exists (the local store is live: split brain) and requires exactly one `org.frozen-*` aside.
- **P2-c, the pin on matormini was unproven.** New verb `pin SERVER_ADDR PIN`: the CL1 proof (a pinned connection to the server's own tailnet name, `/v1/health` must answer 200) and only then the file is written (kept as `.before`). CL1 itself still refuses matormini.
- **P2-d, `--json` in remote mode was an outage for agents.** Fixed at the source, not by a note: the server API now takes an optional `json` flag (the server appends the CLI's own `--json`; it builds no JSON itself) and `zmsg-remote` takes `--json` on whoami, seats, inbox, show, read, send and reply. Code on branch `zeomessenger/remote-json-20261017` (Go test `TestJSONFormOverREST`, shell test `remote-json-v1`); additive, strict decoding unchanged for every existing client. `check` verifies the installed `zmsg-remote` knows it and **scans the user's hooks and launchd jobs for local-only verbs** (doctor export receipts focus busy attention wake-reload-map council), which would exit 7 after the switch.
- **P3s:** a pinned zsh-safe paste block (below); `on SEAT` proves the switch with an explicit identity; the rehearsal also proves the **tmux-derived identity** real seats use; the deployment check is **behavioural** (the installed `zmsg` must refuse a bad mode file with exit 6), not a word in a file; the mode file's type is now checked before it is read (a FIFO exits 6, tested); the doubled comment is fixed.

## The mechanism (code: branch zeomessenger/matormini-client-mode-20261017, pushed, not merged or released)

`~/.config/zeo/messenger.mode` holds the single word `remote`. When it exists, `bin/zmsg` hands the mail verbs (inbox show read ack send reply watch notify wake doorbell whoami seats version check) with exec, unchanged, to the `zmsg-remote` beside it; the decision is made before the local "no mailbox" refusal. Tested by `remote-mode-v1` (44 cases, 6 mutations killed): exact word only (a trailing newline allowed); any other content, a symlink, a directory, a FIFO, an unreadable file or a missing/symlinked `zmsg-remote` is **exit 6, loud, never a fall back**; no file = today's behaviour; verbs that read or change the local store or install exit 7 by name; `upgrade` and `help` stay local.

## The script: `cl2-matormini-client.sh`

Runs on matormini only (case-insensitive host check), in the Terminal as the seats' user, never root.

| verb | when | does |
|---|---|---|
| `check` | any time, no server | installed `zmsg` refuses a bad mode file (behaviour); a regular `zmsg-remote` beside it that knows `--json`; no hook or launchd job calls a local-only verb |
| `pin SERVER_ADDR PIN` | after M3, server serving | proves the pin against the server, then writes `~/.config/zeo/messenger.pin` |
| `rehearse SEAT SERVER_ADDR` | after M3, before `on`; SEAT is **`zmsg-rehearsal`** | scratch HOME with its own mode file and a copy of the pin, speaking to `https://SERVER_ADDR:7743` (pinned), `ZMAIL_ROOT` pointing at nothing: `whoami --json` (the server must answer as SEAT), `send --json` to itself, `inbox --json`, `read --json`, inbox no longer shows it, `doorbell --should-ring` exits 0 or 1, and the **tmux-derived identity** (a throwaway tmux session named SEAT, no ZMAIL_INSTANCE). Fails if a local receipt is written. Nobody is switched |
| `on SEAT` | after M1 and M3 | refuses unless the local store is aside (`org` absent, one `org.frozen-*`) and the pin is present; writes `remote` (600) atomically, reads it back, runs `whoami --json` as SEAT; if that fails it removes the file again |
| `off` | only if M9 did not already switch back (it does) | typed `server-quiet`, the server silent (curl exit 7 or 28), `EXPECT_MANIFEST_SHA`, store back and equal to the manifest; with no mode file it passes at once |
| `status` | any time | prints the state, no secret |

Every run ends in one `RESULT: PASS ...` or `RESULT: FAIL cl2: reason` line. Tested (`tests/cl2-test.sh`, 41 cases) against stubs for hostname `Mac-mini`, curl, tmux, zmsg-manifest and a stub deployment.

## Run order

`check` (before M1) -> M1 ... M3 -> `pin` -> `rehearse zmsg-rehearsal SERVER_ADDR` (record the PASS line) -> the operator's DNS flip -> `on SEAT` -> ... -> Step R / M9 (which switches the seats back itself; `off` is only the fallback). The old Codex waker and local services on matormini are handled by M1/M9 and `zmsg-remote install --codex-waker`, not here.

## What the council is asked

1. Is moving the rehearsal to "after M3, before `on`" acceptable given that the server has no store before M3? (The Architect is asked to amend condition (a) accordingly.)
2. Is `off` now safe: typed word + server silent + store restored + manifest equal? Anything else that could strand mail?
3. Does the scratch-HOME rehearsal now prove the real path (same installed `zmsg` and `zmsg-remote`, a copy of the same pin, `--json`, doorbell, tmux identity), and what could still pass while live seats fail?
4. The `json` flag on the server API: is "additive optional field, strict decoding unchanged" enough for zeo-rt's consumers, and are `ack` and `version` rightly excluded?
5. Seats can create or delete the mode file and the pin file (same user); the council's condition (a)/(b) on the nodes file mapping stands (matormini's node maps to exactly matormini's seats).

## The script, to paste (zsh- and bash-safe; the hash is checked before anything runs)

```
set -- check
d=$(mktemp -d)
cat > "$d/cl2-matormini-client.sh.raw" <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step CL2 (matormini as a client of the new Messenger server). Runs on: matormini ONLY, in the Terminal as the user the seats run as (rodbot),
# never root. One script, six verbs:
#   sh cl2-matormini-client.sh check                          any time, no server needed: is this machine ready, and what would break
#   sh cl2-matormini-client.sh pin SERVER_ADDR PIN            after M3, server serving: prove the pin against the server, then write it
#   sh cl2-matormini-client.sh rehearse SEAT SERVER_ADDR      after M3, BEFORE on: the dedicated test seat zmsg-rehearsal, in a scratch HOME, by the server's own tailnet name; nobody is switched
#   sh cl2-matormini-client.sh on SEAT                        after M1+M3, store frozen aside: every seat of this user uses the server
#   EXPECT_SERVER=NAME EXPECT_CONFIRM=server-quiet EXPECT_MANIFEST_SHA=HEX sh cl2-matormini-client.sh off     only if M9 did not already do it (M9 removes the mode file itself)
#   sh cl2-matormini-client.sh status
# The switch is ONE file, $HOME/.config/zeo/messenger.mode (exactly the path bin/zmsg reads; XDG_CONFIG_HOME is NOT honoured, by either side),
# holding the single word remote. Any other content makes zmsg refuse loudly (exit 6); it never falls back to the local store.
# The PIN file is the other one: zmsg-remote reads it from ${XDG_CONFIG_HOME:-$HOME/.config}/zeo/messenger.pin, so this script uses exactly that path for the pin.
STEP="cl2"; DONE=0; REASON="not finished"; SCRATCH=""
on_exit() { rc=$?; set +e; [ -n "$SCRATCH" ] && rm -rf "$SCRATCH"; if [ "$DONE" != 1 ]; then echo "RESULT: FAIL $STEP: $REASON (exit $rc)"; fi; }
trap on_exit EXIT
trap 'exit 130' INT HUP TERM
set -eu
fail() { REASON="$1"; exit 1; }
[ "$(id -u)" != 0 ] @OR@ fail "run as the seat user, not root"
[ "$(hostname -s 2>/dev/null | tr 'A-Z' 'a-z')" = mac-mini ] @OR@ fail "this is not matormini; the other hosts use CL1"
[ "$#" -ge 1 ] @OR@ fail "usage: sh cl2-matormini-client.sh check | pin SERVER_ADDR PIN | rehearse SEAT | on SEAT | off | status"
verb="$1"
cfg="$HOME/.config/zeo"; mode="$cfg/messenger.mode"
pincfg="${XDG_CONFIG_HOME:-$HOME/.config}/zeo"; pinf="$pincfg/messenger.pin"
ZMSG="${ZMSG_BIN:-$HOME/.local/bin/zmsg}"
LOCAL_ROOT="${ZMAIL_ROOT:-/Volumes/ZeoWork/zeo-mailbox/org}"; PARENT="$(dirname "$LOCAL_ROOT")"
FROZEN_MANIFEST="$HOME/.local/share/zeo/messenger/move/frozen.manifest"
LOCAL_ONLY="doctor|export|receipts|focus|busy|attention|wake-reload-map|council"
seatname() { case "${1:-}" in ""|-*|*[!a-z0-9-]*) fail "SEAT must be a seat name (lowercase letters, digits, dashes)";; esac; }
need_pin() {
  [ -f "$pinf" ] && [ ! -L "$pinf" ] @OR@ fail "no $pinf: run the pin verb first (it proves the pin against the server, then writes it)"
  case "$(head -n 1 "$pinf")" in sha256//?*) ;; *) fail "$pinf does not hold a sha256//BASE64 pin";; esac
}
need_deployment() {
  [ -x "$ZMSG" ] @OR@ fail "no zmsg at $ZMSG"
  d="$(dirname "$(readlink -f "$ZMSG")")"
  [ -f "$d/zmsg-remote" ] && [ ! -L "$d/zmsg-remote" ] @OR@ fail "no regular zmsg-remote beside the installed zmsg ($d): install the release that carries the mode switch (make stage, zmsg upgrade --install) first"
  # behaviour, not a word in a file: a mode file with other content must make the INSTALLED zmsg refuse with exit 6
  p="$(mktemp -d "${TMPDIR:-/tmp}/cl2-probe.XXXXXX")"; mkdir -p "$p/.config/zeo"; printf 'not-remote\n' > "$p/.config/zeo/messenger.mode"
  prc=0; HOME="$p" ZMAIL_INSTANCE=probe ZMAIL_ROOT="$p/none" "$ZMSG" inbox >/dev/null 2>&1 </dev/null @OR@ prc=$?; rm -rf "$p"
  [ "$prc" = 6 ] @OR@ fail "the installed zmsg ($d/zmsg) does not refuse a bad mode file (exit $prc, wanted 6): it does not carry the mode switch; install the release that does first"
  grep -q 'json=1' "$d/zmsg-remote" @OR@ fail "the installed zmsg-remote ($d) does not know --json: install the release that carries remote --json first (seats use zmsg ... --json)"
  grep -q 'pinnedpubkey' "$d/zmsg-remote" @OR@ fail "the installed zmsg-remote ($d) has no TLS pin (pinnedpubkey): it would speak plain http to whatever the name resolves to; install the release that carries the pinned client first"
}
frozen_state() { # the local store is aside: no org, exactly one org.frozen-*
  [ ! -e "$LOCAL_ROOT" ] @OR@ fail "$LOCAL_ROOT exists: the local store is live, so switching to the server now would split the mail; run M1 first"
  n="$(ls -d "$PARENT"/org.frozen-* 2>/dev/null | wc -l | tr -d ' ')"
  [ "$n" = 1 ] @OR@ fail "expected exactly one org.frozen-* folder in $PARENT (M1's freeze), found $n"
}
case "$verb" in
  status)
    if [ -L "$mode" ]; then echo "mode file is a LINK (zmsg refuses it)"; elif [ -f "$mode" ]; then echo "mode file holds: $(head -c 64 "$mode" | tr -c 'A-Za-z0-9\n' '?')"; else echo "no mode file: this host uses the local store"; fi
    if [ -f "$pinf" ]; then echo "pin file present"; else echo "no pin file"; fi
    if [ -d "$LOCAL_ROOT" ]; then echo "local store: live"; elif ls -d "$PARENT"/org.frozen-* >/dev/null 2>&1; then echo "local store: frozen aside"; else echo "local store: absent"; fi
    DONE=1; echo "RESULT: PASS status printed";;
  check)
    need_deployment
    [ ! -e "$pinf" ] @OR@ need_pin
    bad=""
    # who calls zmsg with a verb that has no remote form: it would exit 7 after the switch. Hooks first, then launchd jobs.
    for f in "$HOME"/.claude/settings*.json "$HOME"/.claude/*/settings*.json; do
      [ -f "$f" ] @OR@ continue
      grep -E "zmsg[^\"]* ($LOCAL_ONLY)( |\"|\\\\)" "$f" >/dev/null 2>&1 && bad="$bad $f"
    done
    for f in "$HOME"/Library/LaunchAgents/*.plist /Library/LaunchAgents/*.plist /Library/LaunchDaemons/*.plist; do
      [ -f "$f" ] @OR@ continue
      # launchd lists every argument in its own <string>: the job calls zmsg and has a local-only verb as an argument
      if grep -q 'zmsg' "$f" 2>/dev/null && grep -E "<string>($LOCAL_ONLY)</string>" "$f" >/dev/null 2>&1; then bad="$bad $f"; fi
    done
    [ -z "$bad" ] @OR@ fail "these call zmsg with a verb that has no remote form and would exit 7 after the switch:$bad (decide each: move it to the server host, or retire it)"
    if [ -f "$pinf" ]; then url="${ZMAIL_URL:-https://messenger.zeo.ac:7743} (pinned to the key in $pinf)"; else url="${ZMAIL_URL:-http://messenger.zeo.ac:7743} (NO PIN FILE yet: run the pin verb before on)"; fi
    echo "the client will connect to: $url"
    DONE=1; echo "RESULT: PASS check: the installed zmsg and zmsg-remote carry the mode switch, --json and the TLS pin; no hook or launchd job in the places this script looks (~/.claude settings, LaunchAgents, LaunchDaemons: a best effort, not wrappers, ~/.codex or cron) calls a local-only verb ($LOCAL_ONLY)";;
  pin)
    [ "$#" = 3 ] @OR@ fail "usage: sh cl2-matormini-client.sh pin SERVER_ADDR PIN"
    addr="$2"; pin="$3"
    case "$addr" in ""|-*|*[!A-Za-z0-9._-]*) fail "SERVER_ADDR has characters that do not belong in a host name";; esac
    case "$pin" in sha256//?*) ;; *) fail "PIN must look like sha256//BASE64";; esac
    case "$pin" in *[!A-Za-z0-9+/=_-]*) fail "PIN has a character that is not allowed";; esac
    code="$(curl -sS -4 -o /dev/null -w '%{http_code}' --max-time 10 --insecure --pinnedpubkey "$pin" "https://$addr:7743/v1/health" 2>&1)" @OR@ fail "the pinned connection to $addr:7743 failed ($code); nothing was written"
    [ "$code" = 200 ] @OR@ fail "$addr:7743 answered '$code' to /v1/health over the pinned connection; nothing was written"
    mkdir -p "$pincfg"; chmod 700 "$pincfg"
    if [ -f "$pinf" ]; then cp -p "$pinf" "$pinf.before"; fi
    printf '%s\n' "$pin" > "$pinf.new"; chmod 600 "$pinf.new"; mv -f "$pinf.new" "$pinf"
    [ "$(head -n 1 "$pinf")" = "$pin" ] @OR@ fail "the pin file does not read back"
    DONE=1; echo "RESULT: PASS $pinf holds the pin the server at $addr proved (previous kept as messenger.pin.before)";;
  rehearse)
    [ "$#" = 3 ] @OR@ fail "usage: sh cl2-matormini-client.sh rehearse SEAT SERVER_ADDR   (SEAT is zmsg-rehearsal; SERVER_ADDR the server's tailnet name, the one the pin verb proved)"
    seat="$2"; seatname "$seat"; raddr="$3"
    case "$raddr" in ""|-*|*[!A-Za-z0-9._-]*) fail "SERVER_ADDR has characters that do not belong in a host name";; esac
    need_pin; need_deployment
    SCRATCH="$(mktemp -d "${TMPDIR:-/tmp}/cl2-rehearse.XXXXXX")"
    mkdir -p "$SCRATCH/.config/zeo"; chmod 700 "$SCRATCH/.config/zeo"
    cp "$pinf" "$SCRATCH/.config/zeo/messenger.pin"; printf 'remote\n' > "$SCRATCH/.config/zeo/messenger.mode"
    # a HOME of its own: nobody else is switched. ZMAIL_ROOT points at nothing, so any fall back to the local store would fail loudly.
    # the scratch run speaks to the server by ITS tailnet name (the DNS flip may not have happened yet), pinned; the pin file is copied under the scratch HOME
    mkdir -p "$SCRATCH/.config/zeo"; cp "$pinf" "$SCRATCH/.config/zeo/messenger.pin"
    z() { HOME="$SCRATCH" XDG_CONFIG_HOME="$SCRATCH/.config" ZMAIL_URL="https://$raddr:7743" ZMAIL_INSTANCE="$seat" ZMAIL_ROOT="$SCRATCH/no-local-store" ZMSG_RECEIPTS="$SCRATCH/receipts.jsonl" "$ZMSG" "$@"; }
    w="$(z whoami --json)" @OR@ fail "whoami --json as $seat through the server failed: $w"
    case "$w" in *"\"seat\":\"$seat\""*|*"\"seat\": \"$seat\""*) ;; *) fail "the server did not answer as seat $seat: $w";; esac
    id="cl2-rehearsal-$(date -u +%Y%m%dT%H%M%SZ)-$$"
    z send "$seat" --id "$id" --subject "CL2 rehearsal" --p2 --body "rehearsal of matormini in remote mode; read, then ignore" --json >/dev/null @OR@ fail "send --json to $seat failed"
    z inbox --json | grep -q "$id" @OR@ fail "the rehearsal message $id is not in $seat's inbox --json through the server"
    z read "$id" --json >/dev/null @OR@ fail "read --json $id failed"
    if z inbox --json | grep -q "$id"; then fail "the rehearsal message is still unread after read"; fi
    rc=0; z doorbell --should-ring >/dev/null 2>&1 @OR@ rc=$?
    [ "$rc" = 0 ] @OR@ [ "$rc" = 1 ] @OR@ fail "doorbell --should-ring answered exit $rc (0 ring, 1 do not ring are the only valid answers)"
    # the identity real seats use: the tmux session name, with no ZMAIL_INSTANCE at all
    tm="skipped (no tmux)"
    if command -v tmux >/dev/null 2>&1; then
      if tmux has-session -t "$seat" 2>/dev/null; then fail "a tmux session named $seat already exists; the rehearsal seat must be a dedicated test seat"; fi
      tmux new-session -d -s "$seat" "env -u ZMAIL_INSTANCE HOME='$SCRATCH' XDG_CONFIG_HOME='$SCRATCH/.config' ZMAIL_URL='https://$raddr:7743' ZMAIL_ROOT='$SCRATCH/no-local-store' '$ZMSG' whoami > '$SCRATCH/tmux.out' 2>&1" @OR@ fail "could not start a tmux session"
      i=0; while [ "$i" -lt 20 ] && [ ! -s "$SCRATCH/tmux.out" ]; do sleep 1; i=$((i+1)); done
      tmux kill-session -t "$seat" 2>/dev/null @OR@ true
      case "$(cat "$SCRATCH/tmux.out" 2>/dev/null)" in "$seat "*) tm="passed";; *) fail "the tmux-derived identity did not answer as $seat: $(cat "$SCRATCH/tmux.out" 2>/dev/null)";; esac
    fi
    [ ! -e "$SCRATCH/receipts.jsonl" ] @OR@ fail "a local receipt was written: some verb used the local store"
    DONE=1; echo "RESULT: PASS rehearsal as $seat: whoami/send/inbox/read with --json, doorbell, and the tmux identity ($tm) all went through the server; nothing local was touched; nobody was switched";;
  on)
    [ "$#" = 2 ] @OR@ fail "usage: sh cl2-matormini-client.sh on SEAT   (any seat this machine's node may act as; it is only used to prove the switch)"
    seat="$2"; seatname "$seat"
    frozen_state; need_pin; need_deployment
    [ ! -e "$mode" ] @OR@ [ "$(head -c 64 "$mode")" = remote ] @OR@ fail "$mode exists with other content; look at it, do not overwrite"
    mkdir -p "$cfg"; chmod 700 "$cfg"
    printf 'remote\n' > "$mode.new"; chmod 600 "$mode.new"; mv -f "$mode.new" "$mode"
    [ "$(head -c 64 "$mode")" = remote ] @OR@ fail "the mode file does not read back"
    w="$(ZMAIL_INSTANCE="$seat" "$ZMSG" whoami --json 2>&1)" @OR@ { rm -f "$mode"; fail "the switch did not work (whoami as $seat failed: $w); the mode file was removed again. The name the client uses (messenger.zeo.ac unless ZMAIL_URL says otherwise) must already point at the server: that is the operator's DNS flip, before this step"; }
    DONE=1; echo "RESULT: PASS $mode holds remote; every seat of this user now uses the server. Back: M9, then EXPECT_SERVER=... EXPECT_CONFIRM=server-quiet sh cl2-matormini-client.sh off";;
  off)
    # M9 already removes the mode file itself, right after it puts the store back and before the local zmsgd starts. This verb is for the case where it did not,
    # and for a mode file left behind; with no file it says so and passes. By hand it is only: rm "$HOME/.config/zeo/messenger.mode"
    if [ ! -e "$mode" ] && [ ! -L "$mode" ]; then DONE=1; echo "RESULT: PASS there is no mode file: every seat of this user already uses the local store"; exit 0; fi
    # the same machine checks as M9, because the way back must never strand mail on the server
    server="${EXPECT_SERVER:-}"; case "$server" in ""|-*|*[!A-Za-z0-9._-]*) fail "EXPECT_SERVER must be the server's tailnet name";; esac
    [ "${EXPECT_CONFIRM:-}" = server-quiet ] @OR@ fail "type EXPECT_CONFIRM=server-quiet yourself, after Step R said NO WRITES with the server's messenger stopped: mail written on the server since M1 is NOT on this machine and there is no reverse copy"
    [ -d "$LOCAL_ROOT/posts" ] @OR@ fail "the local store ($LOCAL_ROOT/posts) is not there: run M9 first"
    n="$(ls -d "$PARENT"/org.frozen-* 2>/dev/null | wc -l | tr -d ' ')"; [ "$n" = 0 ] @OR@ fail "$n org.frozen-* folder(s) are still in $PARENT: M9 has not finished"
    crc=0; tc="$(curl -sS --connect-timeout 5 --max-time 8 --insecure -o /dev/null -w '%{time_connect}' "https://$server:7743/v1/health" 2>/dev/null)" @OR@ crc=$?
    [ "$crc" != 0 ] @OR@ fail "the server still ANSWERS on port 7743: it is not quiet; switching back now would strand its mail"
    # only "connection refused" (7), or 28 with NO connection made at all (connect time zero), prove silence; a failed name lookup (6), a TLS error, or a
    # timeout after a connection was made (a slow live server) prove nothing
    case "$crc" in
      7) ;;
      28) [ "$(awk -v t="$tc" 'BEGIN { print (t + 0 == 0) ? "none" : "some" }')" = none ] @OR@ fail "something ACCEPTED a connection to $server:7743 (connect time $tc) and was only slow: it is not proven quiet";;
      *) fail "curl exit $crc is not proof that the server is quiet (only 7, connection refused, or 28 with no connection at all, are): check EXPECT_SERVER and DNS";;
    esac
    MAN="${ZMSG_MANIFEST_BIN:-$HOME/.local/share/zeo/messenger/bin/zmsg-manifest}"; [ -x "$MAN" ] @OR@ MAN="$(command -v zmsg-manifest @OR@ true)"
    [ -n "$MAN" ] && [ -x "$MAN" ] @OR@ fail "zmsg-manifest is not installed on this machine"
    [ -s "$FROZEN_MANIFEST" ] @OR@ fail "$FROZEN_MANIFEST is missing: the restored store cannot be proven equal to the freeze"
    # the manifest file is the seats' user's to write: it is bound to the hash M1 printed (EXPECT_MANIFEST_SHA, which the Architect wrote down)
    want="${EXPECT_MANIFEST_SHA:-}"; printf '%s' "$want" | grep -Eq '^[0-9a-f]{64}$' @OR@ fail "EXPECT_MANIFEST_SHA must be the 64-hex manifest sha256 M1 printed"
    have="$(grep '^# manifest-sha256 ' "$FROZEN_MANIFEST" | cut -d' ' -f3)"
    [ "$have" = "$want" ] @OR@ fail "$FROZEN_MANIFEST says manifest-sha256 '$have', not the $want M1 printed: it was changed; do NOT switch back on its word"
    "$MAN" verify "$FROZEN_MANIFEST" "$LOCAL_ROOT" >/dev/null @OR@ fail "the local store no longer equals the freeze manifest (something wrote to it since M9 started the local zmsgd). Seats stay in remote mode. If the server is quiet and you accept the local store as it is, remove the file by hand: rm $mode"
    rm -f "$mode"; [ ! -e "$mode" ] @OR@ fail "the mode file is still there"
    DONE=1; echo "RESULT: PASS no mode file: every seat of this user uses the local store again (the store equals the freeze manifest, the server does not answer)";;
  *) fail "usage: sh cl2-matormini-client.sh check | pin SERVER_ADDR PIN | rehearse SEAT | on SEAT | off | status";;
esac
ZMSG_PACKET_EOF
for n in cl2-matormini-client.sh; do sed "s/@OR@/$(printf '\174\174')/g" "$d/$n.raw" > "$d/$n"; done
if [ "$(shasum -a 256 < "$d/cl2-matormini-client.sh")" = "e45fc4868aaebef8428a90bde187b7dee2f6f3a3514bdfab5c8d0c913c57b8a8  -" ]; then
  sh "$d/cl2-matormini-client.sh" "$@"
else
  echo "RESULT: FAIL cl2: the pasted script does not match its pinned sha256; nothing was run"
fi
```

Script sha256: `e45fc4868aaebef8428a90bde187b7dee2f6f3a3514bdfab5c8d0c913c57b8a8`.
