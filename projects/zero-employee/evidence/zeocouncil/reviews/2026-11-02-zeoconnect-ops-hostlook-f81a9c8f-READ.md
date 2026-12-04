# Council read: host_look_read_v1.sh for profrod-production-01 (NOT RUN)

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Read: 2026-11-02 22:27-22:27ZZ. Ask: msg-zeoconnect-ops-zeoconnect-ops-hostlook-council-read-20261102.
Authority: operator Decide 139 (one read-only look with the Prof Rod root login), relayed by the Architect.
Snapshot: work/hostlook/; host_look_read_v1.sh f81a9c8f (matches). Read in full (246 lines), with the line and
the RESULT note. Tests: the author's 61/61 on fixtures, cited.

## Disposition: PASS on condition C1 (a two-option change), plus one LOW

- C1 (MEDIUM, a root session on production must not take forwardings from the user's ssh config): line 205 runs
  the root ssh with `-o ClearAllForwardings=no` and without `-F /dev/null`, and the ProxyCommand's inner ssh also
  reads ~/.ssh/config. Any LocalForward, RemoteForward or DynamicForward in rodbot's config for a matching Host (or
  Host *) would be set up on the root connection to profrod-production-01. A RemoteForward would open a listener
  on that host back to the Mac. I did not read ~/.ssh/config (my rule), so this is about what is possible, not
  something I observed. caddy_read_v2 used ClearAllForwardings=yes.
  Fix: use `-F /dev/null` on BOTH ssh invocations and pass every needed option explicitly (outer: -i KEY,
  IdentitiesOnly=yes, UserKnownHostsFile=KH; inner: the jump's own known_hosts and key), and set
  ClearAllForwardings=yes on the outer ssh. -W in the ProxyCommand is not affected. Add a static test for both.
- L1 (LOW): `sshd -T` lines (AllowUsers and AllowGroups can carry user@address patterns) pass through without class
  substitution, so one address there makes the LEAK filter refuse the whole answer. That fails closed, but it costs
  the one allowed look. Run those lines through subst() as well.

## Checked, no finding

- Gates:
  - Mac-mini, rodbot, exactly one argument and a restricted character set;
  - sha256("root@"+ADDR) must equal the Architect's pin (the address is in no file);
  - the key file must exist with mode 600 (stat only);
  - known_hosts must already hold the target (`ssh-keygen -F`, exit status only, never accept);
  - the jump is found among the tailnet peers by its pin and re-hashed;
  - ZC_ overrides refused outside test mode.
- Route: BatchMode, StrictHostKeyChecking=yes and ForwardAgent=no on both hops; stdin closed (-n); the jump is plain
  -W. If forwarding is refused, it reports so and stops; nothing else is tried.
- The remote text is READ-ONLY: passwd and group (id, name and class only), stat of the named paths, firewall
  listings, ss, authorized_keys COUNTS only (no key, option value or command text), sshd -T (six names), Match
  keywords only, findmnt, df, os-release, version lines, systemctl unit names and User=. Nothing writes on the host.
- Output:
  - IPv4 and IPv6 literals become classes;
  - a closed list of line forms, and any other line refuses the whole answer (not kept);
  - a second address-token filter;
  - one 0600 file;
  - the RESULT line last.

## v2 (written 22:29Z): host_look_read_v2.sh 9b81d351
Ask: msg-zeoconnect-ops-zeoconnect-ops-hostlook-v2-council-read-20261102 (22:28Z, crossed with my v1 read).
Diffed against v1: the only change is the Architect's no-argument path.
- It reads the 30 Oct direction record with python3 -I and collects IPv4 candidates. The target is the single one
  whose sha256("root@"+c) equals PIN_T (exactly one, else it refuses), and the jump is the single one whose
  sha256(c) equals PIN_J.
- Both are kept in memory only. A typed override is still accepted, under the same pin.
- In live mode, a jump taken from the record skips the Tailscale lookup but is still re-hashed against PIN_J.
The change is sound. But C1 (-F /dev/null on both hops plus ClearAllForwardings=yes; grep finds neither in v2)
and L1 (sshd -T lines through subst) from my v1 read are NOT in v2. Disposition: v3 needed with C1. L1 is a
should.

## v3 (written 22:31Z): host_look_read_v3.sh 63210664: PASS
Diffed against v2. The only code changes:
- line 196: the sshd -T lines go through awk "$cls_awk" subst(), closing L1;
- line 228: the outer ssh adds -F /dev/null and ClearAllForwardings=yes (the "no" is gone), and the ProxyCommand's
  ssh adds -F /dev/null and UserKnownHostsFile=$KH, with StrictHostKeyChecking=yes, ForwardAgent=no and BatchMode
  on both hops, closing C1;
- the closed-list regex is updated for the subst-ed sshd lines.
The no-argument record-by-pin path is unchanged from v2. The jump hop now uses the default identities and the
agent only; a failure is a plain refusal (stated).
PASS, with no open item from me. The run line is the Architect's to place. Pin the line to 63210664.

## v4 (written 2026-11-03 02:29Z): host_look_read_v4.sh da02dac1 (direct route); the reach probe 8f2ee13d is withdrawn and was not read
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-hostlook-v4-council-20261103 (the Architect, ans_f45ccda072f4db97: no separate probe). Snapshot: work/hostlook4/snap. The sha256 values match SHA256SUMS-v4, and the v3 alongside equals my PASSed v3 (63210664).
Diff v3 -> v4:
- header;
- ZC_HL_JUMP is out of the override list and ZC_NC is in;
- the tailnet jump lookup and its pin check are replaced by `nc -z -G 8 -w 8 ADDR 22`, which on failure prints RESULT HOST-LOOK FAIL and exits 1;
- the ssh line loses only the ProxyCommand (still -F /dev/null, the key, IdentitiesOnly, BatchMode, strict, explicit UserKnownHostsFile, no agent, ClearAllForwardings=yes);
- the "jump refused forwarding" branch is gone.
The remote read, the closed output list, the leak check and the result file are unchanged.
- Order: the TCP test comes after every local guard (pin, key mode, recorded host key via ssh-keygen -F) and before the results folder or file is made. So "not reachable" touches nothing locally, and on the target it is one TCP connect and close to sshd.
- The recorded-key requirement still holds. host_key_pin_v2 (PASS) must run first, or v4 refuses before any network act.
- Leftovers, harmless: JFILE and PIN_J are still parsed but unused.
VERDICT v4: PASS. Line host_look_read_v4_line.txt pins da02dac1. Order: host_key_pin_v2 first, then host look v4.

## v5 (written 2026-11-03 03:46Z): host_look_read_v5.sh 5ba1bc09 (route key, facts list)
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-hostlook-v5-council-20261103. Snapshot: work/hostlook5/snap; the v3 alongside is my PASSed 63210664. Diff read, about 40 lines:
- (1) The jump hop's ProxyCommand adds `-i ~/.ssh/id_ed25519_zeo_hostlook -o IdentitiesOnly=yes`, and the script refuses if that key is missing or not 0600. With the route line's key options (restrict, port-forwarding, permitopen target:22, command=/usr/bin/false, from=), -W target:22 is exactly what that key allows. The outer root@ADDR hop is unchanged (profrodai key, strict, recorded host key, -F /dev/null, no forwarding).
- (2) The remote text added before READ-DONE is all read-only: command -v; `useradd -D` with no other option (prints only); grep of login.defs and nsswitch.conf; nft list tables; systemctl is-enabled and list-unit-files; test -e of the persistence paths; aa-status --enabled; sestatus; ps for the web server user. The path list now includes the ancestors; sshd -T has more keywords (through the class substitution); authkeys counts include from=.
- (3) The closed list gains only tight forms: tool [a-z0-9]+ yes|no; useradd-default [A-Z_]+ <path-ish>; logindefs [A-Z_]+ <token>; nss passwd|group|shadow <lowercase list>; nft-table <family> <name>; svc-enabled (3 names) <token>; persist /etc/... present|absent; mac apparmor|selinux <token>; unit-file <name> <state>; webserver <user> <uid> <comm>. The address-like-token leak check is unchanged.
VERDICT v5: PASS (5ba1bc09). Order: host_forward_route_v1 (after its C2 and L1, and the Architect's A1), then this look.
