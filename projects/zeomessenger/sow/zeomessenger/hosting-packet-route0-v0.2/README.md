# ROUTE0 v0.2 (supersedes v0.1 before review; changes: auth=error vs auth=no, password and interactive fallback forbidden, UNVERIFIED marker) - a read-only probe of the route to zeo-internal-production-01

**For:** the council (C3 review), then the operator through the Architect. **From:** zeomessenger. **SOW:** ZEOMESSENGER-SOW-26 / ZEO-RT-SOW-707. **Asked by:** the Architect (msg-architect-arch-route0-probe-20261018). **Script sha256:** `bbd273fb7cae558dbd8f9ef807799864dff9d881e646b72ae81765ae1a47720f`.

## What it does (and nothing else)
Run on the operator's iMac, it makes ONE connection to the Mac mini (the jump host) to scan the server's ED25519 host key, saves that key line in a NEW folder `~/route0-20261018`, prints its fingerprint, then makes ONE BatchMode login as **root** with the K1 key, pinned to exactly that scanned key (StrictHostKeyChecking=yes, a known_hosts file of that one line, no agent, no forwarding, no multiplexing), runs only `uname -m`, and prints ONE line:

`RESULT: ROUTE0 fingerprint=[256 SHA256:... 2.31.38.53 (ED25519)] UNVERIFIED-until-the-console-comparison auth=yes|no|error arch=aarch64|none known_hosts=<path>`

It writes nothing on the server, starts no service, copies no key, and never prints a key value. It refuses to run (and says so in one RESULT line) if `K1_KEY` is unset, points nowhere, or `~/route0-20261018` already exists.

## What the operator does
1. Paste the block below into Terminal on the iMac. `K1_KEY` must hold the PATH of the K1 key (the variable the BUILD0 packet already uses); it is read, never printed.
2. In the Hetzner Cloud console for **zeo-internal-production-01**, open Console and run `ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub`. Compare its SHA256:... with the fingerprint in the RESULT line. **They must be identical.** If they differ, stop and tell the Architect; do nothing else.
3. Send the Architect the RESULT line and the yes/no of the comparison.

## Reading the result
- fingerprint matches and `auth=yes arch=aarch64`: the route, the pinned host key and root key login are verified; BUILD0 can be bound.
- `auth=error`: the login failed for a reason other than a refused key (network, timeout, host key); it does NOT mean K1 is unauthorized; see `~/route0-20261018/login.err`.
- fingerprint matches and `auth=no` (the server answered "Permission denied"): K1 is not authorized for root on that server. The next step is the provisioning owner's (the operator's) key install, which the Architect brings.
- fingerprint differs: the scan did not see the real server. Stop.
- `NO-HOSTKEY`: the Mac mini could not reach the server's port 22; nothing was tried.

## Disclosed limits (none hidden)
1. The jump login `rodbot@mac-mini.tail29b7b0.ts.net` is MY ASSUMPTION from the decision record ("through the Mac mini jump host"); it is not a verified fact. The first hop uses the operator's own ssh setup (no `-F none`), because I do not know his key or known_hosts for the Mac mini. If the hop fails, the RESULT line says NO-HOSTKEY or the login fails with the ssh error in `~/route0-20261018/*.err`; nothing else happens. Override: set `ROUTE0_JUMP` before pasting.
2. The scan runs on the Mac mini, so the scanned key is only as trustworthy as that hop. That is exactly why step 2 (the console comparison) exists. The root login is attempted before the comparison, pinned to the scanned key; a wrong key could only receive a public-key authentication attempt (no secret leaves the iMac), and a mismatch in step 2 stops everything.
3. The saved `known_hosts` is a one-line file in the new folder; no ssh config or `~/.ssh/known_hosts` is touched, and the folder can be deleted. A scan or login failure never prints `auth=no`.
4. The tests use stubs for `ssh` and `ssh-keygen` (15 checks in tests/route0-test.sh, 5 in tests/paste-test.sh: bash, zsh, interactive zsh, and a damaged paste caught by the hash). They prove the script's logic, not the real server; ROUTE0 itself is the real observation.

## The paste (zero double bars, no comment lines, a hash check before it runs)
```
cat > "$HOME/route0.sh" <<'ROUTE0_EOF'
set -u
umask 077
JUMP="${ROUTE0_JUMP:-rodbot@mac-mini.tail29b7b0.ts.net}"
ADDR="${ROUTE0_ADDR:-2.31.38.53}"
OUT="$HOME/route0-20261018"
fail() { echo "RESULT: ROUTE0 NOT-RUN $1"; exit 1; }
if [ -z "${K1_KEY:-}" ]; then fail "the environment variable K1_KEY is not set on this iMac (it must hold the PATH of the K1 key); nothing was done"; fi
if [ ! -f "$K1_KEY" ]; then fail "the path in K1_KEY does not exist; nothing was done"; fi
if [ -e "$OUT" ]; then fail "$OUT already exists; move it away first; nothing was done"; fi
mkdir "$OUT"
scan="$OUT/scan.txt"
ssh -o BatchMode=yes -o ConnectTimeout=20 "$JUMP" "ssh-keyscan -T 15 -t ed25519 $ADDR" > "$scan" 2> "$OUT/scan.err"
if ! grep -q 'ssh-ed25519' "$scan"; then
  echo "RESULT: ROUTE0 NO-HOSTKEY the jump host could not scan $ADDR (see $OUT/scan.err); no login was tried"
  exit 1
fi
grep 'ssh-ed25519' "$scan" > "$OUT/known_hosts"
chmod 600 "$OUT/known_hosts"
fp="$(ssh-keygen -lf "$OUT/known_hosts")"
auth=no
arch=none
if ssh -F none -o BatchMode=yes -o IdentitiesOnly=yes -o PreferredAuthentications=publickey -o PasswordAuthentication=no -o KbdInteractiveAuthentication=no -o NumberOfPasswordPrompts=0 -i "$K1_KEY" -o StrictHostKeyChecking=yes -o UserKnownHostsFile="$OUT/known_hosts" -o GlobalKnownHostsFile=/dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o ControlMaster=no -o ControlPath=none -o ConnectTimeout=20 -o ProxyCommand="ssh -o BatchMode=yes -o ConnectTimeout=20 -W %h:%p $JUMP" "root@$ADDR" "uname -m" > "$OUT/login.out" 2> "$OUT/login.err"; then
  auth=yes
  arch="$(cat "$OUT/login.out")"
else
  auth=error
  if grep -q 'Permission denied' "$OUT/login.err"; then auth=no; fi
fi
echo "RESULT: ROUTE0 fingerprint=[$fp] UNVERIFIED-until-the-console-comparison auth=$auth arch=$arch known_hosts=$OUT/known_hosts"
ROUTE0_EOF
if [ "$(shasum -a 256 < "$HOME/route0.sh")" = "bbd273fb7cae558dbd8f9ef807799864dff9d881e646b72ae81765ae1a47720f  -" ]; then bash "$HOME/route0.sh"; else echo "RESULT: ROUTE0 NOT-RUN the pasted script is damaged (hash mismatch)"; fi
```
