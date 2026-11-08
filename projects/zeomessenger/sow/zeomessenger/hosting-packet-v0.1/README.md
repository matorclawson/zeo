# Operator packet: the Messenger VPS (v0.1, DRAFT for the council)

**For:** the operator, written for a beginner. **From:** zeomessenger. **SOW:** ZEO-RT-SOW-707 (design: `../ZEOMESSENGER-SOW-PENDING-hosting-on-a-hetzner-vps.md`).
**Status: DRAFT. Nothing in this file is to be pasted or clicked until the council has approved it and the Architect puts it on your page.** Nothing is ordered, installed or changed by writing it.

## How to read this packet

Each step says **where it runs** (which machine, which user, which window), **what it does in one sentence**, then gives **one block to paste**. Every block:
- starts with checks (the machine name, the user, and fingerprints) and stops with `RESULT: FAIL ...` if anything is not as expected, **before changing anything**;
- is safe to run twice (the second run says what already exists and ends with the same `RESULT: PASS`);
- ends with one line that starts with `RESULT:`. **Copy that line back to the Architect.** If it says FAIL, do not continue; send the line instead;
- is pinned: the block writes the script to a file, then checks the file's sha256 against the value printed in the block. If the check fails, nothing runs.
Do not edit a block. If a screen in Hetzner, Cloudflare or Tailscale looks different from the words here, stop and send a screenshot to the Architect.

## What is ready and what is not (honest state)

| Step | State | Notes |
|---|---|---|
| 1 Order the VPS | **Click list ready, plan to confirm** | The operator looks once at the zeoconnect server (see "One look" below); the plan question is open |
| 1a Your own admin key | Written, run twice on a scratch HOME | |
| 2 Cloud Firewall + readback | Click list ready; readback script tested | Tested: refuses bad input; PASS on a silent address, run twice; FAIL when something answers. NOT tested against a real Hetzner server |
| 3 Tailscale + host firewall | Written; syntax and the root/host guards tested here | The body cannot run on this Mac (Ubuntu ARM64 only). **First real run = the staging VPS, before any mail data.** Run it twice there: the second RESULT must equal the first |
| 4 Service users + deploy key | Written; same limits as step 3 | The deploy key does not exist yet. The Architect must approve creating it; its fingerprint is then written into the block |
| 5 DNS records | Click list ready | Needs the tailnet address from step 3 |
| 6 Deploy, migration, cutover | **NOT PINNABLE YET** | Needs the Linux relay (Runtime), the release and the move tool. Skeleton only |
| 7 Rollback | **NOT PINNABLE YET** | Skeleton only |

## One look first (from zeoconnect-ops, who did not create that server)

In the Hetzner console open the **zeoconnect** server, **Overview**, and read: **Type**, **Location**, **Image**. Then **Security > SSH keys** and read the key **name** (not the key). Send the three values to the Architect. They fix the order below. Records say the plan is **CAX11 (ARM64, 2 vCPU, 4 GB)** and the image is a recent Ubuntu; the location is not certain (Nuremberg in one place, "next to Supabase" in another).
**Size question for you:** the design recommends **4 vCPU / 8 GB (CAX21)** because the VPS will later host two services. You decided "the same VPS as zeoconnect" (CAX11). CAX11 is enough for the messenger alone (the store is 280 MB); it can be made larger later but that needs a reboot. Choose one and tell the Architect.

## Step 1. Order the VPS

**Where:** your Mac, then the Hetzner Cloud console in your browser. **What it does:** gets a new server that nobody else shares, with a key only you hold.

1a. Make your own key (**new**, not the zeoconnect one, so one stolen key cannot open both servers). Open **Terminal** on your Mac, as yourself. When it asks for a passphrase, choose one and remember it (recommended), or press Enter for none.

```
cat > /tmp/zmsg-step1a.sh <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step 1a. Runs on: YOUR Mac (the operator's), in Terminal, as yourself.
# What it does: makes a NEW ssh key just for this server (so the zeoconnect key never reaches it) and prints the
# PUBLIC half to paste into the Hetzner "SSH keys" box. The private half stays in your ~/.ssh and is never shown.
# Safe to run twice: if the key already exists it only prints it again.
set -eu
key="$HOME/.ssh/id_ed25519_zmsg_hetzner"
echo "host: $(hostname)   user: $(id -un)   key file: $key"
mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
if test -e "$key"; then
  echo "key already exists, not creating another"
else
  ssh-keygen -t ed25519 -f "$key" -C "zmsg-1 admin (operator)"
fi
echo "--- fingerprint (compare it to what the Hetzner box shows after you paste) ---"
ssh-keygen -lf "$key.pub"
echo "--- PUBLIC key to paste (one line) ---"
cat "$key.pub"
echo "RESULT: PASS public key printed above; the private key stays in $key"
ZMSG_PACKET_EOF
echo "96f5f9ba67e554c8a50430656bb5fd4d4580af39e5be6cdc098fd3354544e41e  /tmp/zmsg-step1a.sh" | shasum -a 256 -c - && sh /tmp/zmsg-step1a.sh
```

Copy the line that starts `ssh-ed25519` (the PUBLIC key) and keep the `SHA256:` fingerprint line.

1b. Hetzner Cloud console > your project > **Add Server**. Choose, exactly:
- **Location:** `<same as the zeoconnect server, from "One look">`.
- **Image:** `<same Ubuntu as zeoconnect, from "One look">`.
- **Type:** `<CAX11 or CAX21, your choice above>`; architecture **Arm64**.
- **Networking:** IPv4 and IPv6 on (default). Do not attach a private network.
- **SSH keys:** **Add SSH key**, paste the line from 1a, name it `zmsg-1-admin`. After saving, the console shows a fingerprint: it must equal the `SHA256:` line from 1a. If not, stop.
- **Backups:** on (daily).
- **Firewalls:** do not choose one here; step 2 makes it.
- **Name:** `zmsg-1`. **Labels:** `project=zeroemployeeorg`, `app=zeomessenger`, `environment=production`.
Click **Create & Buy now**. When it is running, copy its **public IPv4 address** (Overview) and send it to the Architect. **Do not sign in to it yet.**
**Readback:** the Overview shows name `zmsg-1`, the chosen Location, Type and Image, status Running.

## Step 2. The Cloud Firewall and the proof that nothing answers

**Where:** the Hetzner console, then Terminal on matormini (or your Mac). **What it does:** closes the server to the whole internet, then proves it.

2a. Console > **Firewalls** > **Create Firewall**. Name `zmsg-deny-all`. **Inbound rules:** delete every default rule so the list is **empty** (optional: add one rule, Protocol **UDP**, Port **41641**, Sources Any, only to let Tailscale make direct connections; skip it if unsure, Tailscale still works). **Outbound:** leave the default. Under **Apply to**, choose server `zmsg-1`. Click **Create Firewall**.
**Readback:** the firewall page lists `zmsg-1` and shows zero inbound rules (or only UDP 41641).
2b. Prove it from outside. Terminal on matormini (any user). Replace `PUBLIC_IPV4` with the public address from step 1 (it must NOT start with 100.).

```
cat > /tmp/zmsg-step2.sh <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step 2 readback. Runs on: matormini (or your own Mac), any user, any Terminal window.
# What it does: tries the VPS's PUBLIC address on the usual service ports and reports whether anything answers.
# Read-only: it opens no file and changes nothing. Safe to run twice.
# Usage: sh step2-public-readback.sh PUBLIC_IPV4
set -u
ip="${1:-}"
if [ -z "$ip" ]; then echo "RESULT: FAIL no address given (usage: sh step2-public-readback.sh PUBLIC_IPV4)"; exit 2; fi
case "$ip" in
  *[!0-9.]*) echo "RESULT: FAIL not an IPv4 address: $ip"; exit 2;;
esac
case "$ip" in
  100.*|10.*|192.168.*|127.*) echo "RESULT: FAIL $ip is a private or tailnet address; this check needs the PUBLIC address from the Hetzner console"; exit 2;;
esac
if ! command -v nc >/dev/null 2>&1; then echo "RESULT: FAIL nc is not installed on this machine"; exit 3; fi
echo "host: $(hostname)   user: $(id -un)   target: $ip (must be the public address)"
open=0
# macOS nc ignores -w for a silent address and can wait over a minute per port; -G 3 bounds the connect to 3 seconds.
if [ "$(uname -s)" = "Darwin" ]; then flags="-z -G 3 -w 3"; else flags="-z -w 3"; fi
for port in 22 80 443 5432 7743 8080; do
  if nc $flags "$ip" "$port" >/dev/null 2>&1; then
    echo "port $port: OPEN  <-- this is wrong, something answers"
    open=$((open + 1))
  else
    echo "port $port: no answer (good)"
  fi
done
if [ "$open" -eq 0 ]; then
  echo "RESULT: PASS no tcp port answered on $ip (22 80 443 5432 7743 8080)"
  exit 0
fi
echo "RESULT: FAIL $open port(s) answered on $ip"
exit 1
ZMSG_PACKET_EOF
echo "263a63213606bb674e2fc34987514eebc0aefe54f98fc43af96ac12be0c60bdd  /tmp/zmsg-step2.sh" | shasum -a 256 -c - && sh /tmp/zmsg-step2.sh PUBLIC_IPV4
```

Expect `RESULT: PASS`. It takes about 20 seconds. (Because the console is the only way in, you will use the **Console** button on the server page for step 3: no SSH is open and none is needed.)

## Step 3. First boot to Tailscale

**Where:** the Hetzner console > server `zmsg-1` > **Console** button (a black window in your browser), logged in as `root` (Hetzner shows how to set or reset the root password in the console if needed). **What it does:** installs Tailscale, joins the tailnet with the tag `tag:zmsg-host`, turns on the host firewall, and tells you the server's tailnet address.
Before you run it: (i) the Tailscale ACL proposal must already be applied by you or zeoconnect (it defines the tag `tag:zmsg-host`; otherwise the join fails); (ii) in the Tailscale admin console > **Settings > Keys > Generate auth key**: tick **Reusable: off**, **Ephemeral: off**, **Tags: tag:zmsg-host**, expiry 1 day; copy the key. You will paste it once when asked; it is not shown and not stored.
Paste the next block into the Hetzner console window as **one** paste. (If the console cannot paste, type nothing; tell the Architect.)

```
EXPECT_HOST=zmsg-1
export EXPECT_HOST
```
```
cat > /tmp/zmsg-step3.sh <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step 3. Runs on: the NEW VPS, as root, in the Hetzner web console (the "Console" button of the server). Not over SSH.
# What it does: installs Tailscale from its signed repository, joins the tailnet with the tag tag:zmsg-host, and turns on
# the host firewall (drop everything inbound except the tailnet interface and, from step 4 on, the messenger port there).
# It asks you to paste a one-time Tailscale auth key (nothing is shown or stored). Safe to run twice.
# Needs: EXPECT_HOST (the server name you chose, e.g. zmsg-1) set on the paste line.
set -eu
fail() { echo "RESULT: FAIL $1"; exit 1; }
if ! test "$(id -u)" = 0; then fail "run as root (you are $(id -un))"; fi
if ! test "$(uname -m)" = aarch64; then fail "this server is not ARM64 (uname -m says $(uname -m)); order the same plan as zeoconnect"; fi
. /etc/os-release
if ! test "$ID" = ubuntu; then fail "this is not Ubuntu (it is $ID)"; fi
want="${EXPECT_HOST:-}"
if ! test -n "$want"; then fail "EXPECT_HOST is not set; put EXPECT_HOST=zmsg-1 before the command"; fi
have="$(hostname)"
if ! test "$have" = "$want"; then fail "this server is called $have, not $want; you may be on the wrong machine"; fi
echo "host: $have   user: root   os: $PRETTY_NAME   arch: $(uname -m)"

if ! command -v tailscale >/dev/null 2>&1; then
  curl -fsSL "https://pkgs.tailscale.com/stable/ubuntu/$VERSION_CODENAME.noarmor.gpg" -o /usr/share/keyrings/tailscale-archive-keyring.gpg
  curl -fsSL "https://pkgs.tailscale.com/stable/ubuntu/$VERSION_CODENAME.tailscale-keyring.list" -o /etc/apt/sources.list.d/tailscale.list
  apt-get update
  apt-get install -y tailscale nftables
fi
systemctl enable --now tailscaled

joined="no"
if tailscale ip -4 >/dev/null 2>&1; then joined="yes"; fi
if test "$joined" = "no"; then
  printf "Paste the one-time Tailscale auth key (tag tag:zmsg-host) and press Enter. Nothing will show: "
  stty -echo < /dev/tty
  read -r tskey < /dev/tty
  stty echo < /dev/tty
  printf "\n"
  if ! test -n "$tskey"; then fail "no key pasted"; fi
  tailscale up --auth-key="$tskey" --advertise-tags=tag:zmsg-host --hostname="$want" --ssh=false
  unset tskey
fi
ts4="$(tailscale ip -4 | head -n 1)"
if ! test -n "$ts4"; then fail "the server did not get a tailnet address"; fi

install -d -m 0755 /etc/nftables.d
cat > /etc/nftables.d/00-zmsg-host.nft <<'NFT'
table inet zmsg_host {
  chain input {
    type filter hook input priority 0; policy drop;
    iif "lo" accept
    ct state established,related accept
    ct state invalid drop
    iifname "tailscale0" tcp dport 22 accept
    iifname "tailscale0" icmp type echo-request accept
    udp dport 41641 accept
  }
}
NFT
cat > /etc/nftables.conf <<'NFT'
#!/usr/sbin/nft -f
flush ruleset
include "/etc/nftables.d/*.nft"
NFT
nft -c -f /etc/nftables.conf
systemctl enable nftables
nft -f /etc/nftables.conf

echo "--- readback ---"
echo "tailnet address: $ts4"
nft list chain inet zmsg_host input
echo "listening sockets (every service port must be on the tailnet address only):"
ss -ltn
echo "RESULT: PASS tailnet address $ts4, host firewall loaded (drop by default, 22 only on tailscale0)"
ZMSG_PACKET_EOF
echo "da7e3b7e0d226784c67d604562c647e4166eee01de308eba5616e68f752087dc  /tmp/zmsg-step3.sh" | sha256sum -c - && sh /tmp/zmsg-step3.sh
```

When it asks `Paste the one-time Tailscale auth key`, paste the key and press Enter. Expect `RESULT: PASS tailnet address 100.x.y.z ...`. **Copy that line to the Architect** (the tailnet address is needed for DNS).
**Readback, from matormini:** `tailscale status` lists `zmsg-1` with the tag; then run step 2b again: it must still say PASS (the public address still answers nothing). In the Hetzner console, if you added a temporary SSH rule, remove it now and confirm the rule list is empty again.

## Step 4. The two service users and the deploy key

**Where:** still on `zmsg-1` as root (Console, or `ssh` over the tailnet now). **What it does:** creates `zmsg` (runs the service, cannot log in) and `zmsg-deploy` (the messenger seat's deploy user, key only), their folders, and installs the messenger deploy PUBLIC key for `zmsg-deploy` only, after checking its fingerprint. Nothing is created for any other service, and nothing is ever put in `root`.
**Not ready:** the deploy key has not been created. The Architect must approve that first; then this block is completed with `<DEPLOY_FP>` and the public key line. Until then this step is not to be run. The script is written and its checks are in place:

```
EXPECT_HOST=zmsg-1
EXPECT_FP=<DEPLOY_FP, from the Architect, looks like SHA256:...>
export EXPECT_HOST EXPECT_FP
```
```
cat > /tmp/zmsg-step4.sh <<'ZMSG_PACKET_EOF'
#!/bin/sh
# Step 4. Runs on: the VPS, as root (Hetzner console, or ssh over the tailnet after step 3).
# What it does: creates the messenger's service user (zmsg, cannot log in) and its deploy user (zmsg-deploy, key only),
# the directories with their modes, and installs the messenger deploy PUBLIC key for zmsg-deploy only, after you confirm
# its fingerprint. Nothing is created for any other service. Safe to run twice.
# Needs on the paste line: EXPECT_HOST, EXPECT_FP (the key's fingerprint from the packet).
set -eu
fail() { echo "RESULT: FAIL $1"; exit 1; }
if ! test "$(id -u)" = 0; then fail "run as root (you are $(id -un))"; fi
want="${EXPECT_HOST:-}"
if ! test -n "$want"; then fail "EXPECT_HOST is not set"; fi
if ! test "$(hostname)" = "$want"; then fail "this server is called $(hostname), not $want"; fi
fpwant="${EXPECT_FP:-}"
if ! test -n "$fpwant"; then fail "EXPECT_FP is not set"; fi
echo "host: $(hostname)   user: root"

if ! id zmsg >/dev/null 2>&1; then useradd --system --home-dir /srv/zmsg --no-create-home --shell /usr/sbin/nologin zmsg; fi
if ! id zmsg-deploy >/dev/null 2>&1; then useradd --create-home --home-dir /home/zmsg-deploy --shell /bin/sh --groups zmsg zmsg-deploy; fi
usermod -a -G zmsg zmsg-deploy
if ! passwd -l zmsg-deploy >/dev/null 2>&1; then echo "(ignored)"; fi

install -d -m 0750 -o zmsg -g zmsg /srv/zmsg
install -d -m 2775 -o zmsg-deploy -g zmsg /srv/zmsg/releases
install -d -m 0700 -o zmsg -g zmsg /srv/zmsg/store
install -d -m 0700 -o zmsg -g zmsg /srv/zmsg/backup-staging
install -d -m 0750 -o root -g zmsg /etc/zmsgd
install -d -m 0700 -o zmsg-deploy -g zmsg-deploy /home/zmsg-deploy/.ssh

kf=/home/zmsg-deploy/.ssh/authorized_keys
if test -s "$kf"; then
  have="$(ssh-keygen -lf "$kf" | head -n 1 | cut -d' ' -f2)"
  if test "$have" = "$fpwant"; then
    echo "deploy key already installed ($have)"
  else
    fail "an authorized_keys file exists with fingerprint $have, not $fpwant; inspect it, nothing was changed"
  fi
else
  printf "Paste the messenger deploy PUBLIC key (one line starting with ssh-ed25519) and press Enter: "
  read -r pub < /dev/tty
  tmp="$(mktemp)"
  printf "%s\n" "$pub" > "$tmp"
  got="$(ssh-keygen -lf "$tmp" | head -n 1 | cut -d' ' -f2)"
  if test "$got" != "$fpwant"; then rm -f "$tmp"; fail "the pasted key has fingerprint $got, expected $fpwant; nothing was installed"; fi
  printf "no-port-forwarding,no-agent-forwarding,no-X11-forwarding,no-pty %s\n" "$pub" > "$kf"
  rm -f "$tmp"
  chown zmsg-deploy:zmsg-deploy "$kf"
  chmod 0600 "$kf"
  echo "installed deploy key $got for zmsg-deploy only"
fi

cat > /etc/sudoers.d/zmsg-deploy <<'SUD'
zmsg-deploy ALL=(root) NOPASSWD: /usr/bin/systemctl restart zmsgd.service, /usr/bin/systemctl status zmsgd.service
SUD
chmod 0440 /etc/sudoers.d/zmsg-deploy
visudo -cf /etc/sudoers.d/zmsg-deploy >/dev/null

echo "--- readback ---"
id zmsg
id zmsg-deploy
ls -ld /srv/zmsg /srv/zmsg/releases /srv/zmsg/store /srv/zmsg/backup-staging /etc/zmsgd
ssh-keygen -lf "$kf"
echo "RESULT: PASS users zmsg and zmsg-deploy ready, deploy key $fpwant installed for zmsg-deploy only"
ZMSG_PACKET_EOF
echo "28b26abcaa5beead0afb7f9876394c3d2340683a68f410bb054a17932f6e58e1  /tmp/zmsg-step4.sh" | sha256sum -c - && sh /tmp/zmsg-step4.sh
```

It asks you to paste the public key line. Expect `RESULT: PASS users zmsg and zmsg-deploy ready, deploy key ... installed for zmsg-deploy only`. Copy that line to the Architect. Run it a second time: the second RESULT must be the same, and it must say the key was already installed.

## Step 5. The DNS name

**Where:** Cloudflare dashboard in your browser > the zone `zeo.ac` > **DNS > Records**. **What it does:** makes the name `messenger.zeo.ac` point at the server's **tailnet** address, so the name can be looked up anywhere but only a device on the tailnet can reach the server.
5a. For staging use a separate name first: **Add record**, Type **A**, Name `messenger-staging`, IPv4 address = the tailnet address from step 3 (starts with 100.), **Proxy status: DNS only** (the grey cloud, NOT orange), TTL **1 min**. Save.
5b. Readback on matormini and on each other host: `dig +short messenger-staging.zeo.ac` must print exactly that tailnet address. If a host prints nothing, its resolver refuses 100.x answers; tell the Architect which host (do not put the address in any config).
5c. **At cutover only** (step 6): edit the existing `messenger` record to the same tailnet address; keep TTL at 1 min for the first week. **The `messenger` record is not touched before cutover.** No token is needed anywhere: you do these edits yourself.
No other record is created in this packet (`runtime.zeo.ac` belongs to the runtime packet).

## Step 6. Deploy, store move, cutover  -- NOT PINNABLE YET

Skeleton, so the council can see the shape. Each line becomes one pinned block when its artifact exists (the Linux relay, the release, the move tool).
- 6a install the release into `/srv/zmsg/releases/<version>-<commit12>/` as `zmsg-deploy`, flip `current`, start `zmsgd` on the tailnet address only. **Readback:** `systemctl status zmsgd`, `ss -ltn` shows only the tailnet address, `zmsg-remote health` from all three hosts.
- 6b rehearsal on a COPY of the store: sync, verify count and hash, parity of per-seat unread counts, the backup restore test, the alert test (`tailscale down` on the server, alerts on every host within 5 minutes), the rollback rehearsal.
- 6c cutover window (you present): freeze matormini, final sync, verify `count N = N` and `hash H = H` for the store and the receipts chain, edit the DNS record (5c), canary on each host, lift the freeze.
- **Readback at the end:** `count`, `hash`, `health` on all three hosts, and step 2b still PASS.

## Step 7. Rollback  -- NOT PINNABLE YET

Skeleton: freeze the VPS, export the delta since the cutover, import it on matormini, verify count and hash, edit the DNS record back to matormini's tailnet address, start the local server. **Readback:** `health` and canary on all three hosts. The old store on matormini is kept read-only for the first week so this is always possible.

## Pinned scripts

`SHA256SUMS` (beside this file) lists the four scripts. Each block above prints its own expected value and refuses to run on a mismatch.
