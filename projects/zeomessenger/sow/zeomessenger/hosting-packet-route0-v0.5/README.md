# ROUTE0 v0.5 for the NEW production host zeo-internal-production-03 (the address MUST be given: ROUTE0_ADDR; supersedes v0.4, which was for the build host -02) (supersedes v0.3 on the council's condition 2 of zc-zm-repin02-3337-v1: the RESULT also prints the server's hostname)
Run on the operator's iMac, it makes ONE connection to the Mac mini (the jump host) to scan the server's ED25519 host key, saves that key line in a NEW folder `~/route0-03-20261019`, prints its fingerprint, then makes ONE BatchMode login as **root** with the K1 key, pinned to exactly that scanned key (StrictHostKeyChecking=yes, a known_hosts file of that one line, no agent, no forwarding, no multiplexing), runs only `uname -m; hostname`, and prints ONE line:

`RESULT: ROUTE0 fingerprint=[256 SHA256:... <the address you gave> (ED25519)] UNVERIFIED-until-the-console-comparison auth=yes|no|error arch=aarch64|none hostname=<name>|none expected=zeo-internal-production-03 hostname_ok=yes|no known_hosts=<path>`

It writes nothing on the server, starts no service, copies no key, and never prints a key value. It refuses to run (and says so in one RESULT line) if `K1_KEY` is unset, points nowhere, or `~/route0-03-20261019` already exists, or `ROUTE0_ADDR` is unset or is not four dotted numbers (it is validated before ANY use; a `;`, a space or `$()` in it is refused and nothing runs).

## What the operator does
1. Set `ROUTE0_ADDR` to the new host's IPv4 from the Console, then paste the block below into Terminal on the iMac. `K1_KEY` must hold the PATH of the K1 key (the variable your other lines already export first); it is read, never printed. **If `K1_KEY` is not set in this Terminal window**, first run the same `export K1_KEY=...` line you use for your other K1 commands (the path of the K1 key file, not its contents). If it is unset or wrong, the script prints `NOT-RUN` and does nothing.
2. In the Hetzner Console for **zeo-internal-production-03**, open the server's **Console** (the boot output) and find the SSH host key fingerprints that cloud-init printed at first boot (the block between `BEGIN SSH HOST KEY FINGERPRINTS` and `END SSH HOST KEY FINGERPRINTS`; take the `ED25519` line; that cloud-init prints it on this image is UNVERIFIED). Compare its `SHA256:...` with the fingerprint in the RESULT line. **They must be identical.** Do NOT log in at the Console and do NOT use 'reset root password' to run `ssh-keygen`: a server created with an SSH key has no root password, and creating one would add a login path other than K1. If the block is not in the boot output, or the two differ, STOP and tell the Architect; do nothing else. Also check the RESULT shows `hostname_ok=yes`.
3. Send the Architect the RESULT line and the yes/no of the comparison.

## Reading the result
- fingerprint matches and `auth=yes arch=aarch64`: the route, the pinned host key and root key login are verified (the fingerprint still has to equal the Console boot-log value, step 2); stage 3 on this host can go ahead.
- `auth=error`: the login failed for a reason other than a refused key (network, timeout, host key); it does NOT mean K1 is unauthorized; see `~/route0-03-20261019/login.err`.
- fingerprint matches and `auth=no` (the server answered "Permission denied"): K1 is not authorized for root on that server. The next step is the provisioning owner's (the operator's) key install, which the Architect brings.
- fingerprint differs: the scan did not see the real server. Stop.
- `NO-HOSTKEY`: the Mac mini could not reach the server's port 22; nothing was tried.

## Disclosed limits (none hidden)
1. The jump login `rodbot@mac-mini.tail29b7b0.ts.net` is MY ASSUMPTION from the decision record ("through the Mac mini jump host"); it is not a verified fact. The first hop uses the operator's own ssh setup (no `-F none`), because I do not know his key or known_hosts for the Mac mini. If the hop fails, the RESULT line says NO-HOSTKEY or the login fails with the ssh error in `~/route0-03-20261019/*.err`; nothing else happens. Override: set `ROUTE0_JUMP` before pasting.
2. The scan runs on the Mac mini, so the scanned key is only as trustworthy as that hop. That is exactly why step 2 (the console comparison) exists. The root login is attempted before the comparison, pinned to the scanned key; a wrong key could only receive a public-key authentication attempt (no secret leaves the iMac), and a mismatch in step 2 stops everything.
3. The saved `known_hosts` is a one-line file in the new folder; no ssh config or `~/.ssh/known_hosts` is touched, and the folder can be deleted. A scan or login failure never prints `auth=no`.
4. The tests use stubs for `ssh` and `ssh-keygen` (29 checks in tests/route0-test.sh, 5 in tests/paste-test.sh: bash, zsh, interactive zsh, and a damaged paste caught by the hash). They prove the script's logic, not the real server; ROUTE0 itself is the real observation.


**What changed from v0.3 (diff check):** **v0.5 (2026-10-19, for the NEW production host `zeo-internal-production-03`; council ans_52ef0428fbd7bb57):** (1) there is NO default address: `ROUTE0_ADDR` must be set to the IPv4 read from the Hetzner Console, is validated as four dotted numbers (each 0 to 255) before any use, and is quoted in the remote command; (2) the output folder is the new `~/route0-03-20261019` (the -02 folder of v0.4 exists); (3) the RESULT prints `expected=zeo-internal-production-03 hostname_ok=yes|no`, so the hostname check is a printed comparison, not by eye. v0.4 (for the BUILD host -02) is unchanged beside this folder. Nothing else changed.

## The paste (zero double bars, zero exclamation marks, no comment lines, a hash check before it runs)
```
cat > "$HOME/route0.sh" <<'ROUTE0_EOF'
set -u
umask 077
JUMP="${ROUTE0_JUMP:-rodbot@mac-mini.tail29b7b0.ts.net}"
ADDR="${ROUTE0_ADDR:-}"
OUT="$HOME/route0-03-20261019"
fail() { echo "RESULT: ROUTE0 NOT-RUN $1"; exit 1; }
if [ -z "$ADDR" ]; then fail "ROUTE0_ADDR is not set (the new production host's public IPv4, read from the Hetzner Console); nothing was done"; fi
case "$ADDR" in
  ""|*[^0-9.]*) fail "ROUTE0_ADDR may contain only digits and dots (the IPv4 read from the Hetzner Console), not: $ADDR; nothing was done";;
esac
oldifs="$IFS"; IFS=.; set -- $ADDR; IFS="$oldifs"
if [ "$#" -eq 4 ]; then :; else fail "ROUTE0_ADDR must be four numbers separated by dots, not: $ADDR; nothing was done"; fi
for o in "$@"; do
  case "$o" in
    ""|????*) fail "ROUTE0_ADDR has an empty or too long part: $ADDR; nothing was done";;
    0?*) fail "ROUTE0_ADDR has a part with a leading zero (ssh-keyscan would read it as octal): $ADDR; nothing was done";;
  esac
  if [ "$o" -le 255 ]; then :; else fail "ROUTE0_ADDR has a part above 255: $ADDR; nothing was done"; fi
done
if [ -z "${K1_KEY:-}" ]; then fail "the environment variable K1_KEY is not set on this iMac (it must hold the PATH of the K1 key); nothing was done"; fi
if [ -f "$K1_KEY" ]; then :; else fail "the path in K1_KEY does not exist; nothing was done"; fi
if [ -e "$OUT" ]; then fail "$OUT already exists; move it away first; nothing was done"; fi
mkdir "$OUT"
scan="$OUT/scan.txt"
ssh -o BatchMode=yes -o ConnectTimeout=20 "$JUMP" "ssh-keyscan -T 15 -t ed25519 '$ADDR'" > "$scan" 2> "$OUT/scan.err"
if grep -q 'ssh-ed25519' "$scan"; then :; else
  echo "RESULT: ROUTE0 NO-HOSTKEY the jump host could not scan $ADDR (see $OUT/scan.err); no login was tried"
  exit 1
fi
grep 'ssh-ed25519' "$scan" > "$OUT/known_hosts"
chmod 600 "$OUT/known_hosts"
fp="$(ssh-keygen -lf "$OUT/known_hosts")"
auth=no
arch=none
host=none
if ssh -F none -o BatchMode=yes -o IdentitiesOnly=yes -o PreferredAuthentications=publickey -o PasswordAuthentication=no -o KbdInteractiveAuthentication=no -o NumberOfPasswordPrompts=0 -i "$K1_KEY" -o StrictHostKeyChecking=yes -o UserKnownHostsFile="$OUT/known_hosts" -o GlobalKnownHostsFile=/dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o ControlMaster=no -o ControlPath=none -o ConnectTimeout=20 -o ProxyCommand="ssh -o BatchMode=yes -o ConnectTimeout=20 -W %h:%p $JUMP" "root@$ADDR" "uname -m; hostname" > "$OUT/login.out" 2> "$OUT/login.err"; then
  auth=yes
  arch="$(sed -n 1p "$OUT/login.out")"
  host="$(sed -n 2p "$OUT/login.out")"
else
  auth=error
  if grep -q 'Permission denied' "$OUT/login.err"; then auth=no; fi
fi
want_host="zeo-internal-production-03"
host_ok=no
if [ "$host" = "$want_host" ]; then host_ok=yes; fi
echo "RESULT: ROUTE0 fingerprint=[$fp] UNVERIFIED-until-the-console-comparison auth=$auth arch=$arch hostname=$host expected=$want_host hostname_ok=$host_ok known_hosts=$OUT/known_hosts"
ROUTE0_EOF
if [ "$(shasum -a 256 < "$HOME/route0.sh")" = "237dfa7eba7314e7d818ee098c3eaf92b8d85cad681da5ccddfb7ae54ca1382a  -" ]; then bash "$HOME/route0.sh"; else echo "RESULT: ROUTE0 NOT-RUN the pasted script is damaged (hash mismatch)"; fi
```
