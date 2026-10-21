---
branch: zeomessenger/codex-waker-daemon-20261021
cites: ZEOMESSENGER-SOW-23 (mail store v2); ZEOMESSENGER-SOW-25 (threads); the council's verdicts zc-zmsg-hosting-v06-v01-v1 and zc-vps-decision-v2-early-v1; zeoconnect's deploy/hetzner templates; bin/zmsg-manifest on zeomessenger/hosting-manifest-20261017
coordinates: ZEO-RT-SOW-707
created: 2026-10-17T00:00:00Z
done_when: the council approves this design and the operator packet for these exact bytes, the operator completes the packet's bootstrap, and a later packet (deploy, store move, cutover, rollback) is approved and run with its readbacks passing
genre: sow
issue_first: true
last_head_work_repo: 7543401ee9a19c561b5cdbd41d0fb2b9479e0b72
last_host: matormini
lifecycle: DECISION-RECORD
"n": 26
next_three_acts:
  - 'zeocouncil: review SOW v0.7 and operator packet v0.2 (the bootstrap through step R); the deploy key custody is a decision for the Architect and Council'
  - 'zeo-rt: the Linux arm64 build of the zeo relay (D1) and the shared client contract (709); without D1 there is no deploy'
  - 'me: after the verdict, finish step 4 and the later packet (deploy, store move with bin/zmsg-manifest, cutover as a DNS flip, rollback); no act on the server before the council''s verdict'
project: zeomessenger
requested_by: operator directive original26 hosting/ops; maintainer daemon-coverage20261021 transports Architect ans_b7b2f81260401227 and Council ans_3a6929d72fad0ced
restaufwand: 30
rev: ab
schema_rev: 17
sow: zeomessenger
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
status: HELD
supersedes: aa
supersedes_in_part: ZEOMESSENGER-SOW-26 rev a (the body is brought into line with section 0; where section 0 and the body differ, section 0 wins)
updated: "2026-10-21"
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/ZeoWork/zeomessenger/wt-daemon
your_next: Exact threepath daemon source contribution; full isolated gates and independent Council/Architect review; no sudo/install/host operation from amendment
---

# The Zeo Messenger software moves to its own Hetzner VPS

## 1. What was decided, and what this document is

The operator decided that the Messenger **software** (server, store, delivery), not the seat, moves to a small dedicated Hetzner VPS, so that the iMac (zeoapp), matormini and ENG-UK reach each other even when one host fails. Both of today's outages took mail down because the store sits on the ZeoWork USB drive. ENG-UK seats still get curl 403.

This is the design, the VPS order spec, and the operator's steps as templates with readbacks. It is for the council before any act. The Architect puts the VPS order on the operator's page only after the council approves.

Requirements from the Architect, and where each is answered:

| # | Requirement | Section |
|---|---|---|
| 1 | Tailnet only; no public port or DNS unless a need is shown | 5 |
| 2 | Store moves with no mail lost: export, import, count and hash match, then cut over; no double delivery | 6 |
| 3 | Encrypted off-host backups with a tested restore | 7 |
| 4 | Clients on all three hosts, including the ENG-UK access that ends the 403 | 8 |
| 5 | A health readback every host can run | 9 |
| 6 | Rollback to matormini | 10 |
| 7 | No secrets in any repo; keys only from a named file or the Keychain | 11 |

## 0. Changes in v0.7 (what moved since v0.6, and why)

Sources: the Architect's rulings (`ans_2492b7519b5fba02`, `ans_9b96a71118727e56`, the CAX11 and server messages), the council's verdict on v0.6 and the packet (`ans_5669c0e12611bcba`, record `zc-zmsg-hosting-v06-v01-v1`), its starting-state review of the server (`msg-zeocouncil-zc-zeo-internal-01-start-v1-cc`) and its port-impersonation finding (`msg-zeocouncil-zc-rtseats-v5-v2-server-identity-fyi`).

1. **The server exists.** `zeo-internal-production-01`, CAX11, **Falkenstein (fsn1)** (no CAX capacity in Nuremberg; same eu-central zone as zeoconnect), Ubuntu 26.04, public IPv4 `2.31.38.53`, firewall `zeo-internal-tailnet-only`, Backups on, labels `role=zeo-internal`, `env=production`. The server is shared by name (`zeo-internal`), not named for the messenger. The packet starts after the order.
2. **Root key.** The server was created with the existing key `zeoconnect-admin-matormini`, whose private half is readable by every seat on matormini (UID 501), so every seat could have root. The packet therefore (a) pins the host key before the first login, (b) installs a NEW admin key held only by the operator (passphrase, Keychain), proved by a login test, (c) removes the old key from root with a readback, (d) deletes the temporary port-22 rule and proves silence from TWO vantage points. Its sshd drop-in and key file are root-owned.
3. **Host firewall (council D-6, P2 of step 3).** nftables accepts a packet only if every base chain on the hook accepts it, so one table per service would drop tailnet traffic as soon as a second service's table is loaded. v0.7 has ONE host-owned base chain (policy drop) with a `services` jump chain; each service adds rules to that chain from its own file (`10-zmsg.nft`, the runtime's `20-*.nft`). Only the table `zmsg_host` is flushed, so Tailscale's own chains are never wiped. IPv6 neighbour discovery is allowed.
4. **Deploy key (council P1 of step 4, and a conflict I must surface).** v0.6's key line was an arbitrary shell as the deploy user, which could run any code as `zmsg` and so read and forge all mail. v0.7: the key is forced to a root-owned **deploy gate** (verbs `status`, `stage VERSION`, `activate VERSION`, `rollback VERSION`; strict version regex; no shell; verifies each release against a reviewed pin in `/etc/zmsgd/release-pins`; logs every call), `restrict` and `from=` matormini's tailnet address; the key file is root-owned (`/etc/ssh/authorized_keys/%u`) so the deploy user cannot edit its own restrictions; the second run compares the whole line; `/srv/zmsg` is root-owned, `releases/` belongs to the deploy user with no group write, so the network-facing `zmsg` user cannot plant binaries; sudo is exactly `systemctl restart zmsgd.service`. The gate's logic is tested (13 cases).
   **Conflict:** the Architect approved creating the key on matormini with the private half "in a 0400 file under the rodbot home or the Keychain". Council requires it NOT in `rodbot`'s `~/.ssh`, readable only by a dedicated non-501 user, or held by the operator in the Keychain for attended deploys, and passphrase- or Keychain-protected. No such non-501 user exists on matormini yet. **I have not created the key.** My recommendation: the operator creates it on his own Mac with a passphrase (the same step K1 pattern) and deploys of the messenger are attended, consistent with `zmsg upgrade --install` already being attended; `from=` then names his device, not matormini. The Architect decides.
5. **Backup pull credential (council D-7).** A credential from matormini that pulls the encrypted backup gets the same constraints as the deploy key: its own key, `restrict`, `from=`, a forced read-only command that streams only the already-encrypted backup file, no shell, logged.
6. **Migration and freeze (council D-1, D-2, E9).** (a) The spool-capable client pointed at the NAME is installed on every host BEFORE the freeze, so a post during the freeze is spooled, not refused. (b) Freeze means stop `zmsgd` AND the relay AND the wakers and hooks' writers; the manifest is taken TWICE and must be equal before the final sync; the exclusion set (lock directories, `principal.lock`) is explicit in the tool's help and README. (c) The rollback delta covers DELETED files too (`zmsg-manifest verify` already reports missing as well as extra and changed). (d) matormini's local writer is disabled for good before the freeze is lifted; S9 (clients become remote) comes before the cutover, not after. (e) The dedup state travels with the migration and with the rollback delta.
7. **Spool details (council E6).** Without `--id` the client mints the id at enqueue and persists it before the first attempt; server dedup is keyed by (sender, id); draining an identical already-stored reply is success and is removed, not parked as a conflict (only a different body is exit 8); an outbox lock serialises concurrent drains so per-sender order holds, and the tests cover concurrent drains.
8. **Identity, E5.** zmsgd binds each request to the NODE by a Tailscale whois of the connection's peer, never to a header or an asserted name. Until the Architect picks option a or b, the interim identity of a matormini seat is "this device"; any messenger credential kept on matormini is not readable by UID 501.
9. **Server impersonation on a shared VPS (council FYI).** With the runtime and the messenger on unprivileged ports, one service could bind the other's port while it restarts, receive clients' host credentials and return forged reads: tailnet ACLs authenticate the node, not which service answers. Required before admission: hold the port across restarts with a systemd socket owned by the service's unit; authenticate the server at the application layer (signed responses or TLS with a pinned server key); a test that one service cannot impersonate the other. v0.7 adopts all three. Which of "signed responses" or "TLS with a pinned key" is the cheaper for the existing client is an open design question for the shared client contract (zeocore 709); I will not decide it alone, and I will not claim "no certificate needed" any more (section 5 is amended).
10. **Alerting (council E8).** The rehearsal gate requires the VPS-off-tailnet test to pass on ALL THREE hosts with the operator's chosen channel; the cutover is gated on it. Still open: the channel for matormini and ENG-UK.
11. **Steps 6 and 7 stay out of the operator packet** until the Linux relay, the release and the move tool exist (the Architect's rule). The packet ends at the shared server's bootstrap.
12. **D1 (Linux arm64 relay).** zeo-rt has asked for the pinned relay's exact SHA and source commit, its argv and storage schema and conformance fixtures; I answer with what I can measure (the pin in `bin/zmsg`, the subcommands `zmsg` calls, the store layout) and say what I do not own (the source commit and build manifest are Runtime's).
13. **Read-only manifest tool (built, gated, not installed).** `bin/zmsg-manifest` (branch `zeomessenger/hosting-manifest-20261017`, 21 tests, 8 mutations killed, `make verify` rc=0): the base of "count and hash match".

### v0.8: the council's re-review of SOW-26 and packet v0.2 (verdict zc-zmsg-hosting-sow26-v02-v1) applied

14. **Withdrawn** (the operator's ruling, item 27: no recreate and no rehearsal). The text is in git history.
15. **Step 3 is split (council P2, lockout ordering).** 3a joins the tailnet and touches no firewall; 3d loads the firewall and REFUSES to run unless its own session arrived over the tailnet, which proves the tailnet ssh path before the public path is closed. Table renamed `zeo_host` (shared host); nftables.service's ExecStop flushes the whole ruleset at stop, so the post-boot check (step P) proves the rules and Tailscale come back by themselves.
16. **Traps (council P2).** Every trap starts with `set +e`, removes its scratch folder only through `${tmpd:-/nonexistent}`, and `INT HUP TERM` are trapped to `exit 130` so dash runs the EXIT trap; the runner copies the script into a private folder BEFORE hashing and sends the copy; the runner echoes an exit marker so a dropped connection is a `RESULT: FAIL`, never a pass; `grep -F` for the pin lookup.
17. **Key swap (3b, K2, 3c, V).** The key regex accepts comments with spaces (K1's own key had one: the council confirmed 3b refused it). K2 ignores the operator's ssh config (`-F /dev/null`) and asserts the key's own fingerprint. 3c refuses unless the server's ssh log shows the new key logged in within the last hour, and PASS now means: exactly one line, the admin key; no `authorized_keys2`; sshd's AuthorizedKeysFile is the default; only known sshd drop-ins; no user crontabs. V (production) additionally fails on ANY public-key login since boot by another key.
18. **Deploy gate (council P2s).** The pins live in `/etc/zmsg-deploy/` (root 0755), not under `/etc/zmsgd` (which the deploy user cannot read, so staging could never succeed); the command is checked character by character (a newline in `SSH_ORIGINAL_COMMAND` no longer passes); the gate runs under `set -eu` with `LC_ALL=C` and a fixed PATH, removes a stale `.current.new`, verifies `current` after the switch and the unit after the restart, requires every extracted file to be listed in `SHA256SUMS`, and serialises concurrent stages. The sshd drop-in is `99-`, ends with `Match all`, is read back with `sshd -T -C`, and is removed again if `sshd -t` or the readback is wrong. 20 tests, 7 mutations killed.
19. **Deploy key custody (the council's decision 1, accepted).** A 0400 file in rodbot's home is not acceptable (file modes do not separate same-UID processes) and neither is rodbot's login Keychain. The key is a SEPARATE ed25519 key (K3), generated on the operator's Mac with a passphrase and his Keychain, never copied; the server accepts it only `from=` his device's tailnet IPv4 and IPv6, forced to the gate; deploys are attended; the pins are written only by a reviewed root paste. The ACL no longer gives matormini any port 22 path (a separate time-boxed rehearsal file does, removed afterwards). **The Architect still has to say yes to K3.**
20. **Root as the admin login (D-8) is a recorded DEVIATION** for the bootstrap only: root's one key is the operator's K1 key, key-only; a `from=` restriction to his device and `PermitRootLogin prohibit-password` are to be added and read back before the later packet, which will also create a named admin user.
21. **R (readback).** The IPv6 address is validated and has its own control; the script prints this machine's internet address so a second vantage can be shown to be different (the iMac usually shares matormini's NAT, so ENG-UK or a phone hotspot is the second vantage); the Cloud Firewall rule itself is evidenced by a console screenshot, because after 3d the host firewall drops public 22 anyway and R cannot see the rule.

### v0.9: the council's second re-review (verdict zc-zmsg-hosting-sow26b-v03-v1) applied in packet v0.4

22. **Withdrawn** (the operator's ruling, item 27: no recreate and no rehearsal). The text is in git history.
23. **Withdrawn** (the operator's ruling, item 27: no recreate and no rehearsal). The text is in git history.
24. **Step V census (new P2).** V requires at least one `Accepted publickey` line with the admin key (an empty journal or a wrong unit name is a FAIL), no longer limits to this boot (the journal is persistent), counts every other `Accepted` method as a failure, detects the unit name (`ssh` or `sshd`), and is labelled production-only (on the rehearsal box it is expected to fail). The door check (V and 3c) looks at files only (the `/etc/ssh/authorized_keys` directory no longer false-fails), asserts `passwordauthentication no` and `permitrootlogin prohibit-password` for root, no `trustedusercakeys`, `authorizedkeyscommand` or `authorizedprincipalsfile`, and a single uid-0 account.
25. **P3s taken:** 3d also requires the session's server-side address to be this machine's tailnet address and the peer to be inside 100.64.0.0/10 (K2 too); P asserts the ssh and UDP 41641 rules and that sshd listens; the gate's stage trap reads the exit code before cleanup and traps INT HUP TERM; step 4 runs `sshd -T` inside `if` so a failure removes the drop-in, and asserts the root settings; step 4 comments name the operator's device; remote-run's claim is now honest: its copy-first defence covers OTHER user accounts only, so matormini (same-user seats) is for the REHEARSAL only.
26. **Still manual (P3, stated):** the negative readback that a root login from matormini now fails after 3c is typed by the operator; the repository key's OpenPGP fingerprint is printed but cannot be checked offline.

### v1.0: the operator's ruling of 05:00Z, relayed by the Architect (msg-architect-20261017T033507Z-382e0f): NO RECREATE, deviation D-9

27. **One run on this server, key swapped first.** The operator will not pay for a second server. The packet (v0.5) keeps `zeo-internal-production-01` and runs once: (1) K1 on his Mac (passphrase, Keychain); (2) K1 added to root as an attended paste of his own on matormini (3b); (3) from HIS Mac, K1 proved (K2, which also pins the host key) and the matormini key deleted by its KEY BODY (the fingerprint of the key, never its comment) (3c, run from his Mac); (4) a readback from matormini that the old key is refused with `Permission denied` (new step N: a timeout or a refusal is a failure, because it would prove nothing). Every step after the swap runs from his Mac with K1. The rehearsal, the rehearsal ACL window, the second server and the production-only removal order are all dropped, and so the first real run of the Ubuntu-side steps is this server.
28. **Deviation D-9 (accepted by the operator).** The server was first keyed to the matormini key, whose private half is readable by every seat there. Nobody has logged in (the only contact was an `ssh-keyscan`), so the exposure is bounded to the window from creation to step 3c. Residual risk recorded: someone could have used that key from matormini's address in that window; the packet cannot prove otherwise, it can only (a) shrink the window and (b) record every login: step V reads the persistent ssh log and tolerates ONLY logins by the old key from matormini's bootstrap address, counts and prints them, and fails on any other key, address or method. The council's earlier rehearsal-then-recreate route is withdrawn by this ruling; its other findings (the door check, the split firewall step, the tailnet-session proof, the gate, the ACL) stand and are in packet v0.5.
29. **If the operator's Mac cannot reach port 22 from its own address** (the Cloud Firewall admits only matormini's public address; the council noted the iMac probably shares that address), K2 says so and the README tells him to add a second temporary TCP 22 rule from his own address, deleted with the first in step R.

### v1.1: the council's D-9 conditions (verdict zc-zmsg-hosting-sow26c-v04-d9-v1) applied in packet v0.6

30. **The old key logs in exactly once.** Step A on matormini is PIN-ONLY (`A_PIN_ONLY=1`: it compares the console fingerprint with the keyscan and pins; it attempts no login). Step 3b runs through a new one-session runner (`remote-run1.sh`): the pinned script travels on the ssh connection's own standard input, with no scp and no scratch folder, and the key to add is passed as charset-safe values (`EXPECT_ADMIN_FP`, `EXPECT_ADMIN_BODY`), not typed at a prompt. 3b prints the server's UTC `window_start=` and `window_end=`.
31. **Step V0/V (the D-9 census).** Run twice: V0 after the first K1 login and BEFORE the old key is deleted, V at the end. Rules: the journal reaches back to the first boot (the earliest boot no more than 10 minutes after the Hetzner creation time) and `journalctl --verify` is clean; EXACTLY ONE `Accepted publickey` by the old key, from matormini's recorded address, inside the 3b window; every other login the admin key; no login by another method; `last -F` (wtmp) shows only matormini's and the operator's addresses; `auth.log`, if present, agrees. Any other result means stop (and, as the council says, recreate). The real census code is tested on sample journal lines (8 cases).
32. **Integrity (council condition 3), in V0, 3c (before and after the deletion) and V.** Files changed after first boot that no package owns (against a short allowlist), `dpkg --verify` clean except allowed config files, no `/etc/ld.so.preload`, every enabled unit and timer with a package-owned unit file, `/etc/cron.*` and `/etc/sudoers.d` package-owned only, no `at` jobs, nothing under `/usr/local` that is not the deploy gate, no unexpected login-shell users. **The allowlists are my best guess of a stock Ubuntu 26.04 Hetzner image; the first V0 may fail on a benign item and print it. Then the Architect decides, and an extension is a re-pin.**
33. **Root policy (new step 3p, before 3c).** Writes `99-zeo-root.conf` (`PermitRootLogin prohibit-password`, `PasswordAuthentication no`), checks with `sshd -t` and `sshd -T`, undoes itself on any failure.
34. **K2 has a public-address mode** (the first K1 login comes before the tailnet exists): any valid IPv4, which must be pinned. **Step N is a pinned script** that verifies the host key, runs the old key with BatchMode and passes ONLY on `Permission denied (publickey`; a timeout or a refusal fails. **The port-22 rule** (council item 6) is the Architect's ruling; the default is to keep the rule until 3d and delete it in R. **The ACL** is the main fragment only (the rehearsal fragment and the `--rehearsal` mode are gone from the pinned files). The documents no longer speak of rehearsal or recreate (items 14, 22, 23 withdrawn).

### v1.2: the key swap HAS HAPPENED (msg-architect-20261017T034812Z-34a30e); packet v0.7 holds what remains

35. **The swap is done, by the operator's own script.** At 05:10 to 05:20Z the operator ran `keyswap-step2-v1.sh` (sha256 `3f313224...`; host key pinned `SHA256:UH66E6bob5duqgMoaLBtetcM+Z5bStH/cnlWTxkiJ4o`) attended on matormini: K1 (`SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0`, `zeo-internal-admin-20261017`) was added; then, from HIS iMac with K1, the matormini key was deleted by its key body; backups `authorized_keys.bak-step3` and `.bak-<timestamp>` remain in `/root/.ssh`; the old key now gets `Permission denied (publickey,password)`. Items 30 and 33 and 34 (pin-only A, the one-session 3b, 3c, N) therefore describe steps that were REPLACED by his script and are **no longer in the packet**; their tests and logic stay in packet v0.6 as history. The packet v0.7 holds the remaining steps: K2, V, 3p, 3a, 3d, V (end), P, R.
36. **What the report adds.** (a) The operator's iMac does NOT share matormini's public address, so until Tailscale is up every step runs from the iMac through matormini as a jump host (`RR_JUMP`); `ssh -v` shows `-J` starts the jump hop with the default known_hosts and agent and passes none of the `-o` options, so the target's pin file is the operator's own. (b) sshd still advertises password authentication: 3p sets `PasswordAuthentication no` and `PermitRootLogin prohibit-password` and reads them back with `sshd -T`. (c) Step P asserts root still has exactly one key (K1) and no `authorized_keys2` after a restart, so cloud-init cannot have put the old key back.
37. **V under the finished swap.** The window and the "exactly one" rule are gone (the swap was not run through my steps, so I cannot count its sessions): V accepts the old key only from matormini's recorded address and only **before the first K1 login**, counts and prints the old-key logins, and fails if the operator's expected count (`EXPECT_OLD_COUNT`) is given and differs. It still requires a journal back to the first boot (undamaged, wtmp agreeing) and the integrity checks. The swap's backup files are reported as a NOTE (they hold the old PUBLIC key and sshd does not read them); their removal is the operator's to decide.

## 1b. The binding decision (v0.5)

This design is written against `/Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-vps-messenger-runtime-v2-2026-10-17.md`, sha256 `79382d906c24d670749b88958311c99d6ab7aa075b4019a8cbec2d7eabeb4702` (read and hash-checked by me). It supersedes v1 and the Architect's separate messages of that night. Its nine points, and where each lands:

| Decision point | Section |
|---|---|
| 1 one new Hetzner VPS, not zeoconnect's; two services | 4, 4b, 12 |
| 2 own Unix user, home, store, ports, backups, release dir, deploy | 4b |
| 3 names `messenger.zeo.ac` / `runtime.zeo.ac`, DNS only, clients use names | 5, 8 |
| 4 Tailscale only: Cloud Firewall, host, ACLs | 5 |
| 5 runtime API: not mine (zeo-rt-seats, zeo-rt-ledger) | none |
| 6 runtime acts back by `zeo ... --local` verbs: not mine | none |
| 7 VPS-independent alerting | 9b |
| 8 no operations seat: zeomessenger develops and deploys the messenger | 13 |
| 9 the messenger exposes an API; `zmsg` calls it through the shared SDK | 3c |
| standard: CLI first, location-transparent; unreachable = fail closed or spool | 3c, 3d |
Order fixed by the record: the messenger goes first (design, council, VPS order, deploy, lossless migration, cutover); the runtime follows on the same VPS.

## 1c. The council's early points E1 to E10 (msg-zeocouncil-zc-vps-decision-v2-early-v1-cc), answered

| Point | Answer for the messenger |
|---|---|
| E1 council lane stays local | Agreed and not touched. The messenger design does not move or proxy `serve`, its journal, the mator-approver key or the merge register. The council write path never calls the VPS. The service sender `zeocouncil-serve` (built, not merged) keeps its own rules: it posts through the normal send path and is never required for a merge. |
| E2 `serve` reads the SOW ledger | Runtime's. Messenger holds no ledger projection and `serve` needs no messenger credential for it. |
| E3 runtime gets `serve`'s journal | Runtime's. The messenger adds no listener on matormini for it. |
| E4 act-back is remote execution | Runtime's. The messenger has **no act-back**: the VPS holds no key to any host, no forced-command user, no shell path into a client. It only answers requests. This is a stated non-goal, so the messenger VPS user cannot become a root of trust for the hosts. |
| E5 caller auth | **The messenger proves a HOST (a tailnet node), not a seat**: all seats on matormini share one device and UID 501, and a credential readable by 501 is shared too. Today's receipts already say the seat is "asserted, not proven". The design therefore says which operations need more: nothing in the messenger grants authority by sender name (a message's `from` is a claim); decisions that need proof (assign, transition, merge approval) carry their own signed envelope in the council or ledger lane and are verified there, never inferred from a mail sender. For matormini seats, option b (a local forwarder checking peer uid) raises the claim from "this device" to "this OS user" and is the recommendation; it is the Architect's and Runtime's decision. |
| E6 spooled writes | Section 3d, and exactly this: the client's idempotency key (`--id`) is carried through the spool and deduplicated by the server; per-sender order preserved; outbox on each host's INTERNAL disk; bounded; visible in `doctor`; **a reply (single-use) is keyed by the message it answers**, so a reply spooled twice or drained twice is stored once and the second answers `already answered`, never a second reply. |
| E7 unreachable reads fail closed | Section 3d. No messenger read serves a stale cache as current. The messenger does not feed a verdict-informing projection (that is the ledger's), so no staleness bound is needed here; `activity`, `queue` and `inbox` reads refuse when the VPS cannot answer. |
| E8 alerting, tested by taking the VPS off the tailnet | Section 9b. **Test added to the rehearsal gate:** in the staging phase the operator runs `tailscale down` on the VPS from the Hetzner console; every host's watch must alert within 5 minutes (iMac: notification; matormini and ENG-UK: the operator's chosen channel); then `tailscale up` and each host must report recovery. The evidence is the three alert lines with times. |
| E9 store migration, no lost mail | Section 6, in the council's terms: a **frozen source** (matormini read-only before the first VPS write), a **verified copy** (count and hash of every file and the receipts chain), a **read-back** (per-seat unread counts and `seats` and `export` equal on all three hosts from the VPS), and an **undo** (section 10, rehearsed on the copy). Reviewed as an operator step. |
| E10 secrets on the VPS | No provider tokens on the VPS (zeoconnect stays separate and shares nothing). No Cloudflare token on the VPS or any seat; the operator creates the DNS records once and flips them himself. The only credentials on the box are the one-time Tailscale auth key (typed once, never stored) and PUBLIC halves: the operator's admin key, the messenger deploy key, and the backup-pull key's public half. The age backup key's private half never reaches the VPS. Hetzner Backups (daily full-disk images) copy everything on the disk; nothing that must not leave the server is ever put on its disk, so no secret relies on them being private. |

## 1d. The operator packet

The Architect asked for the whole operator packet now: every step one copy-paste heredoc for a beginner, with where it runs, a one-sentence purpose, checks first, survives a second run, ends with one RESULT line, no double pipes, no single quotes inside awk, sha256 pinned. It is a separate document with the scripts as separate files and a `SHA256SUMS`: `hosting-packet-v0.7/` beside this SOW (v0.1 to v0.6 stay as history). Status of each part is stated there honestly: steps 2, 3 and 4 are written and tested as far as this Mac allows; steps 1 and 5 are click lists; step 6 (deploy, migration, cutover) and step 7 (rollback) cannot be pinned until the artifacts exist.

## 2. Measured current state (matormini, 2026-10-17 02:40Z, read-only)

- Store root `/Volumes/ZeoWork/zeo-mailbox/org`: 280 MB in total for the mailbox directory, with 26,216 message files (118 MB), 24,604 post files (103 MB), 28 instance files, plus about 26,000 message-lock and about 22,600 post-lock entries. About 77,000 small files.
- Receipts and logs beside it: `zmsg-cli-receipts.jsonl` 30.8 MB (the chain ZEO-LEDGER holds the head of; never rotated or rewritten), `zmsgd-receipts.jsonl` 11.6 MB, `zmsgd-requests.tsv` 1.8 MB, `zmail-calls.tsv` 5 MB. The nodes file `zmsgd-nodes.json` (724 bytes) is the operator's and zeoconnect's.
- The single writer is the `zeo` relay binary (pinned by sha256). **It is a Mach-O arm64 file: a macOS build.** `zmsgd` is Go and cross-compiles. `bin/zmsg` is bash 3.2 and uses `stat -f`, `date -j` (once each, about six uses), `shasum`, and `launchctl` in the install code.
- Today a seat on matormini talks to the store through the local CLI on the disk. Only other hosts use `zmsg-remote` over the tailnet API (`zmsgd`, port 7743). Both outages came from the disk, not the network.
- Size is tiny: the VPS needs little disk and little CPU. The load is many small files and many short requests.

## 3. What a matormini seat does after the move (now settled by the standard; identity still open)

After the move **the store is no longer on matormini's disk, so every seat on matormini becomes a remote client** (hooks, wakers, inbox, send). That is the largest change in this SOW, larger than the server move.
- Hooks already never block and exit 0 when a dependency is missing, so a VPS outage degrades to "no mail surfaced", not to a stuck seat. This must be proved in the gate for the remote mode (R-5 below).
- **Identity regresses unless handled.** Today's identity plan (seats on their own Mac users, identity from the peer uid on a local socket, ruling 2026-10-11) works because the store is local. The remote path identifies the **node**, not the user: every seat on matormini would be one node. Options for the Architect (identity and custody are his): (a) accept node-level identity for matormini seats, as the remote path already is for other hosts; (b) a small local forwarder on matormini that listens on a Unix socket, checks the peer uid, and forwards to the VPS with the node's identity and the asserted seat. I recommend (b), because it keeps the uid check the rulings want. It is new code (owner-only identity area), and I will not build it without his decision.

## 3c. The messenger API and the location-transparent CLI (decision point 9)

- **The API is `zmsgd`'s existing REST surface**, made the contract: `GET /v1/{whoami,seats,inbox,show,queue,activity,health}` and `POST /v1/{send,reply,read,ack,export,close}` with the same typed `--json` schemas the CLI prints (`zeomessenger.*/v1`) and the same exit codes carried in the envelope. It is versioned by schema name, not by a new protocol. I will publish it as one document with a conformance test (a client built from the document must pass the same suite as `zmsg-remote`).
- **Seats keep using `zmsg` exactly as today.** The command, flags, text output, `--json` and exit codes are identical whether the store is local or on the VPS. Where the service runs is configuration only (one per-host endpoint, one override variable), never an argument. The installed `zmsg` and `zmsg-remote` converge into one client with an endpoint setting.
- **The shared client contract is zeocore's** (a new SOW, id assigned by zeo-rt): endpoint resolution, caller auth, timeouts and retries, unreachable behaviour, and `doctor` showing the endpoint and whether it answers. **I build zmsg's client on that contract, not on my own.** Until zeocore's contract exists, zmsg's client is `zmsg-remote`'s code kept behind ONE function boundary (resolve, call, classify) so swapping it for the shared SDK is a replacement of that function, not a rewrite. I will not publish a competing contract. If zeocore's contract lands later than my P1, the interim is labelled interim in `zmsg doctor`.
- **`zmsg doctor` shows** the endpoint in use, whether it answers, the outbox depth, and the age of the oldest spooled item.

## 3d. Unreachable service: reads fail closed, writes SPOOL (the requirement for zmsg)

The standard says `zmsg` must spool, so a seat can always post. Design:
- **Reads** (`inbox`, `read`, `show`, `queue`, `activity`, `seats`, `export`): fail closed with a clear message and exit 3 (timed out) or 6 (not ready), never a blank or a zero count. A read never serves a stale cache as if it were current.
- **Writes** (`send`, `reply`, `ack`/read acknowledgements, `close`): written first to a **local outbox**, then sent. If the service answers, the item is sent at once and the outbox entry removed on success; if not, it stays queued.
  - Location: on the **boot disk**, `~/.local/state/zmsg/outbox/<seat>/`, mode 0700, **never on ZeoWork** (both outages were the drive). One file per operation, written atomically (temp file, fsync, rename), named by a monotonic sequence so order is kept.
  - **Nothing lost:** the file is durable before `zmsg` reports it queued. **Nothing sent twice:** every write already has a stable id (`send --id KEY`; replies and acknowledgements are keyed by the message they answer), and the server stores an identical retry once and answers `STORED` again; a different body under the same id is exit 8 and the entry is moved to `outbox/conflict/` for a human, never retried blindly.
  - **Visible, not silent:** a queued post prints `QUEUED <id> -> <to>  (service unreachable; it will be sent when it returns)` with exit 0, and `--json` carries `"status":"queued"`. It is NOT delivered and is never reported as stored. A p0 that is only queued says so loudly, because a p0 blocks its sender.
  - **Drain:** every `zmsg` call drains the outbox opportunistically (bounded to a few items and a short deadline, so a hook never stalls), and the waker tick drains it too. `zmsg outbox` lists it; `zmsg outbox --flush` forces a drain and reports each item's outcome.
  - **Bounds:** at most 1,000 items and 16 MiB per seat; beyond that `send` refuses visibly with exit 5 ("outbox full"). Per-item limits as the server's.
  - **Ordering:** items drain in order; a failed item at the head does not block the rest if it is a conflict (parked), but blocks on a transient error (retry with backoff).
- **Tests to write** (the gate): kill the server mid-send and prove one copy; two drains racing prove one copy; a full disk or unwritable outbox is exit 5, not a lost post; a reboot with a non-empty outbox still drains; reads never print a zero when unreachable.
- Mutations will be listed in the PR, as always.

## 4. Architecture

```
 matormini seats --(unix socket, uid check; option b)--> forwarder --\
 iMac (zeoapp, operator) --- zmsg-remote -----------------------------+--> tailnet -->  VPS: tailscaled
 ENG-UK seats ------------- zmsg-remote -----------------------------/                  zmsgd :7743 (tailnet interface only)
                                                                                         zeo relay (single writer) -> /srv/zmsg/store
                                                                                         nightly encrypted backup, health readback
```
- One server, one writer (the relay). Clients never touch the store.
- Store layout is the same v1 file store, copied byte for byte. Mail store v2 (SQLite, SOW-23) is NOT part of this move; it keeps its own steps (S2 importer, S3, S5 cutover tool). v1 files move exactly and are verifiable by hash, which is what requirement 2 asks.
- zmsgd runs as a dedicated OS user, with a systemd unit, a read-only release directory like zeoconnect's (`/srv/zmsg/releases/<version>-<commit12>/` holding exactly the binaries, `SHA256SUMS` and `release.json`, with a `current` symlink), environment/nodes files under `/etc/zmsgd/` at 0400 owned by the service user.
- Nodes file on the VPS (`/etc/zmsgd/nodes.json`) is written by the operator or zeoconnect from the PROPOSED file my registry renders. I never write it.

### Hard dependencies on other owners (stated, not assumed)
- **D1: a Linux build of the `zeo` relay** (owner: Runtime/zeo-rt). The pinned artifact is darwin arm64. Without it the server cannot run on Linux. If Runtime cannot supply one, the alternative is to run the relay on a macOS host, which defeats the purpose. This is the first thing to ask.
- **D2: `bin/zmsg` on Linux** (owner: me). The server host only needs `zmsgd` and the relay, not the CLI, but backup, doctor and health scripts must run on Linux. The seats' `zmsg` stays on macOS (matormini, iMac, ENG-UK are Macs). I will port only what the VPS runs, with a Linux-run gate.
- **D3: ZEO-LEDGER and the receipts chain** (owner: ZEO-LEDGER). The chain head must continue unbroken: copy byte-identical, append on the VPS from the same head, never rewrite. ZEO-LEDGER confirms the head before and after.
- **D4: tailnet policy and nodes** (owner: operator, zeoconnect): a tagged node for the VPS, an ACL allowing 7743 from the three hosts only, the nodes file.

## 4b. Two services on one host: isolation (addendum, v0.2)

The same VPS will later host zeo-rt's always-on core. Only the messenger is deployed under this SOW; zeo-rt deploys its own with the same pattern. The layout keeps them from touching each other:

| Item | Messenger (this SOW) | zeo-rt core (zeo-rt's, later) |
|---|---|---|
| OS user | `zmsg` (no login shell; its home is `/srv/zmsg`, 0700) | its own user, e.g. `zeort` (zeo-rt names it) |
| Release dir | `/srv/zmsg/releases/<version>-<commit12>/` + `current` | `/srv/zeort/releases/...` |
| Data | `/srv/zmsg/store`, mode 0700, owner `zmsg` | `/srv/zeort/state`, mode 0700, owner its user. **No shared store, no shared directory.** |
| Config | `/etc/zmsgd/` 0400 owner `zmsg` | `/etc/zeort/` 0400 owner its user |
| Port | 7743, tailnet interface only | zeo-rt picks one; each service gets its OWN firewall rule and its own ACL line |
| Backup | its own job, its own age recipient file, scope `/srv/zmsg` only | its own job and scope; **never one tarball of both** |
| Units | `zmsgd.service`, `zmsg-backup.timer` | its own units |

Isolation rules: each unit runs with `ProtectSystem=strict`, `ProtectHome=true`, `PrivateTmp=true`, `NoNewPrivileges=true`, `ReadWritePaths=` limited to its own data directory, and `User=` set to its own user; neither user is in the other's group; neither can read the other's `/etc` or `/srv` tree. A compromise or a crash of one service does not give the other's data. Resource limits per unit (`MemoryMax`, `CPUQuota`) so a runaway tenant cannot starve the other. No service talks to the other over localhost; if they ever need to, it goes through the tailnet API with authentication, not a shared file. Journal logs are per unit.

Consequence to state plainly: **two tenants make the VPS a bigger single point of failure** (a host outage now takes mail AND zeo-rt's core down together), and the backup and restore of each must be tested independently. That argues for the replication step (mail store v2 S6) sooner rather than later; it stays outside this SOW.

## 5. Network and exposure (requirement 1)

Three layers, each independently sufficient to keep the service off the internet (the Architect's layout, agreed by the operator, msg-architect-20261017T015534Z-e94519):

**Layer 1: Hetzner Cloud Firewall (outside the host).** Deny all inbound. The only optional allowance is UDP 41641, which lets Tailscale make direct peer paths (without it Tailscale still works through its relays, only slower). **No public SSH.** Bootstrap is either (a) the Hetzner web console (no inbound rule at all), or (b) a temporary inbound TCP 22 rule limited to the operator's source address, **removed and read back** once Tailscale is up. I propose (a); (b) only if the console is impractical. The Cloud Firewall cannot filter on 100.x addresses, because tailnet traffic is inside WireGuard; so it cannot and need not mention the tailnet at all. Outbound follows zeoconnect's `broker-egress.nft` pattern (host layer).

**Layer 2: the host.** Each service binds **only to its tailnet address**, never `0.0.0.0` and never the public address. The host firewall (nftables) is default-drop inbound, and allows each service's port **only on `tailscale0`**:
```
table inet filter { chain input { type filter hook input priority 0; policy drop;
  iif lo accept
  ct state established,related accept
  iifname "tailscale0" tcp dport 7743 accept     # messenger (this SOW)
  # zeo-rt adds its own line for its own port, in its own include file
  iifname "tailscale0" tcp dport 22 accept       # ssh, tailnet only, after bootstrap
  udp dport 41641 accept                         # only if layer 1 allows it
} }
```
(One host-owned chain and one include file per service that only ADDS rules to it; see section 0, item 3. Separate tables per service would not work: nftables needs every base chain to accept.) The `zmsgd` unit passes its tailnet address explicitly (`-listen 100.x.y.z:7743`); a start-time check refuses to start if the configured address is not on `tailscale0`.

**Layer 3: Tailscale ACLs.** The VPS is a tagged device, `tag:zmsg-host`. The three client hosts are named by host ALIAS in the policy (not by a tag, so the operator's personal iMac is not turned into a tagged device). Exactly:

| Source | Destination | Ports | Meaning |
|---|---|---|---|
| host aliases for the iMac `rodimac`, matormini `mac-mini`, ENG-UK `eng-uk-0006` | `tag:zmsg-host` | tcp 7743 (messenger) and, for zeo-rt, its own port | the three clients reach each service |
| the operator's admin device(s) | `tag:zmsg-host` | tcp 22 | SSH, tailnet only |
| everything else | `tag:zmsg-host` | none | denied (Tailscale is default-deny) |

The VPS reaches nothing inward: no rule from `tag:zmsg-host` to the clients, except the answer to established connections. Because Tailscale ACLs are the operator's and zeoconnect's file, I only PROPOSE the lines (and a `tests` block so the policy proves itself), as I do for the nodes file; I do not write the tailnet policy:
```
"tests": [
  {"src": "zmsg-client-imac", "accept": ["tag:zmsg-host:7743"], "deny": ["tag:zmsg-host:22", "tag:zmsg-host:5432"]},
  {"src": "tag:zmsg-host", "deny": ["zmsg-client-imac:22", "zmsg-client-matormini:7743"]},
  {"src": "<an unlisted tailnet device>", "deny": ["tag:zmsg-host:7743", "tag:zmsg-host:22"]}  (the real fragment is acl/zmsg-host-acl-fragment.json in the packet)
]
```
zeo-rt's design adds its own destination port to the same host tag or its own tag (zeo-rt's decision), never reusing mine.

**Readbacks, one per layer, plus the public-address proof (each must be shown, not claimed):**
1. Layer 1: the Cloud Firewall rule list in the Hetzner console shows no inbound rule (or only UDP 41641); after a temporary 22 rule, the list shows it removed.
2. Layer 2: `sudo nft list ruleset` on the host shows policy drop and the service ports only on `tailscale0`; `ss -ltnp` shows `zmsgd` listening on the tailnet address only.
3. Layer 3: the ACL `tests` pass when the policy is saved; from a device outside the tag, a connection to 7743 is refused.
4. **The public address answers on no service port:** from a machine not on the tailnet path (matormini, using the VPS's public address from the Hetzner console, not the 100.x one), `nc -vz -w 3 <public address> 7743` and `22` and `5432` and `8080` all time out or are refused. The command and its output go into the cutover evidence. This is the proof the Architect asked for.

- **Names (the operator's direction, 2026-10-17):** the service is `messenger.zeo.ac` (zeo-rt's will be `runtime.zeo.ac`). Hosts and clients use **only the name, never an IP**. The name points at the VPS's **tailnet address** (a 100.x address) with the **Cloudflare proxy OFF** (DNS-only record). On the internet the name resolves, but nothing answers there: the service is reachable only on the tailnet, because the host has no public listener (default-deny firewall, Hetzner Cloud Firewall deny-all inbound, `zmsgd` bound to the tailnet interface). Moving the service later means deploy on the new host, repoint the name, read back.
- **No Cloudflare Tunnel or Access.** Concrete need shown: none (the tailnet already encrypts with WireGuard and admits by node identity). I propose neither. If the council finds a need, it comes as its own proposal.
- **TLS or signed responses (amended in v0.7):** v0.6 said no certificate is needed. The council's finding on shared-VPS impersonation requires the server to authenticate itself at the application layer. A certificate from a public CA would need an ACME DNS-01 token on the host, which I avoid; a PINNED server key (TLS with a key the clients pin, or signed responses) needs no token. The choice belongs in the shared client contract (zeocore 709).
- **Resolver risk, to be measured in the rehearsal:** some resolvers and routers refuse to return private or CGNAT (100.64.0.0/10) answers for a public name (DNS-rebinding protection). I will test the name from each of the three hosts before cutover. If one host's resolver refuses, the fix is that host's resolver setting (not an IP in a config, which the direction forbids).
- Outbound: deny by default, allow only what the box needs (OS updates, tailnet coordination, the backup target). Follows zeoconnect's `broker-egress.nft` pattern.

## 6. Moving the store (requirement 2)

Goal: every message, post, instance and receipt arrives, counts and hashes match, then cut over, no double delivery.

1. **Manifest.** A script lists every file under the store (relative path, size, sha256) and every receipt and log file, into a manifest, then hashes the manifest. Run on matormini (read-only).
2. **Rehearsals first, on a COPY.** Rsync a copy of the live store to the VPS staging area while seats keep working. Verify the manifest on the VPS (count, then per-file hash). Start `zmsgd` on the VPS against the copy on a different port, and run the read-only checks from all three hosts (inbox count per seat equals matormini's, `seats` equals, `export` equals). Repeat until clean. Immutable files (messages, posts) never change; mutable ones (instance heartbeats, delivery state, receipts, lock directories) are exactly why the final step needs a freeze.
3. **Freeze and final sync (the cutover window).** Announce. On matormini: stop accepting writes (stop `zmsgd` for remote clients and install the spool-capable client pointed at the NAME on every host BEFORE this moment, so a post made during the freeze is spooled, not refused; hooks already degrade quietly). Final rsync of the delta. Re-verify the manifest on the VPS: **count and hash must equal, byte for byte, including the receipts chain**. A mismatch aborts the window and matormini reopens (rollback section).
4. **No double delivery.** The freeze means one writer at a time: matormini is read-only before the VPS accepts its first write. Delivery state moves with the store (the `delivered` and `answered` states are in the store), and each seat's *told* ledger (what its attention file already announced) is local per host and stays. A seat may therefore see a message announced once more only if its told ledger was lost, which the move does not touch. I will measure this in the rehearsal: read each seat's unread count before and after.
5. **Cutover.** The cutover is a **DNS flip**: lower the record's TTL to 60 s a day before; after the final verified sync, repoint `messenger.zeo.ac` to the VPS's tailnet address (the operator's act, see section 11); start `zmsgd` on the VPS on port 7743, run the health readback from every host, send one canary message to each host's seat and read it back. Only then lift the freeze (the VPS is now the writer).
6. **Lock directories.** `message-locks` and `post-locks` are per-file lock entries. They are not mail. The relay recreates what it needs; I will confirm with Runtime whether to copy or leave them. Default: do not copy locks (a stale lock must not follow the store).

Receipts: `zmsg-cli-receipts.jsonl` is copied byte for byte (hash recorded in the manifest and sent to ZEO-LEDGER), and not rotated, truncated or rewritten. The CLI receipts that remote clients cause are appended on the VPS by the server from the same head. How the chain continues across the host change is ZEO-LEDGER's decision; I propose the server appends to the copied file and ZEO-LEDGER reads the hash before and after.

## 7. Backups (requirement 3)

- Nightly: a consistent snapshot of the store and receipts on the VPS (taken under the writer's own brief hold or from a quiesced copy), tarred, **encrypted with age to a recipient public key** (the public key is in the repo; the private key stays with the operator in the Keychain or on an offline medium; the VPS never holds it), and **pulled** by matormini over the tailnet (so the VPS holds no credential to write elsewhere). A second copy goes weekly to a location the operator names (a Hetzner Storage Box or other); I need that choice.
- Retention: 14 daily, 8 weekly. 280 MB compresses well, so cost is negligible.
- **Tested restore, three times:** (a) before cutover, restore last night's backup into a scratch directory and prove count and hash equal the live store; (b) once after cutover on the VPS side; (c) a calendar monthly restore test reported by the health readback ("last tested restore: date, result").
- The backup job never rotates or rewrites the receipts file; it only reads and copies it.

## 8. Clients on the three hosts (requirement 4)

- **matormini:** installed `zmsg` becomes a remote client of the VPS (`zmsg-remote` installed as `zmsg`, as AGENTS.md describes), through the forwarder of section 3 if the Architect chooses option b. The waker, the doorbell and the hooks use it.
- **iMac (zeoapp, operator):** `zmsg-remote` (already reaches matormini over the tailnet); the Architect mailbox window in Zeo.app has the address hard-coded to a tailnet address `100.123.206.49:7743` with the `operator` instance, so zeoapp must change it (a zeoapp PR; they own it; I give them the new address and readback).
- **All three hosts use the name `messenger.zeo.ac` only.** The hard-coded address in Zeo.app's mailbox window must become the name (zeoapp's PR).
- **ENG-UK:** `zmsg-remote`. The 403 means the node is refused for the seats; the cause is the nodes file (a seat is allowed for exactly one node, and the four new seats are bound to mac-mini in my proposal). The VPS does not fix this by itself: the fix is the nodes file listing the right seats for the ENG-UK node. Separate from this SOW but it ends with it: the same proposed nodes file is rendered for the VPS.
- Every host gets the same release of `zmsg-remote`, sha-pinned.

## 9. Health readback every host can run (requirement 5)

`zmsg-remote health` (the health route designed with zeo-rt, `GET /v1/health`, if installed; otherwise `GET /v1/seats` plus a canary read). It reports: server version and sha, store count of instances and messages, the manifest hash of the receipts head, time of the last backup and of the last tested restore, free disk, and `zmsgd` uptime. Every host runs the same command and compares. Exit 0 healthy, 6 not ready, 3 timed out. This is also what the cutover canary uses.

## 9b. Alerting when the VPS is unreachable (direction point 5)

Every host runs a read-only watch (`zmsg-watch`, new, small): it calls the health readback of section 9 every minute and alerts after 3 consecutive failures within 5 minutes (so one dropped packet is not an alert), and again on recovery. **The alert route must not depend on the VPS, so it cannot be zmsg.** Design:
- The alert command is pluggable: `ZMSG_ALERT_CMD`, set by the operator. Default on any Mac: a local macOS notification (`osascript`, no network). That alone reaches the operator only on the iMac.
- matormini and ENG-UK have no screen the operator watches, so each needs a route to the operator that is independent of the VPS and of the tailnet host it runs on. **I need the operator to choose the channel** (a push service of his choice or a mail route that does not go through this VPS). I will not invent one and I will not put its credential anywhere but his Keychain or a named file.
- Each host alerts for itself; no host depends on another host to alert. The watch writes a local line to a log, always, so the alert has a trail.
- Not a substitute for the Architect's own monitoring; it is the independent last-resort line.
Open: the operator names the channel (via the Architect). Until he does, the default is the iMac notification only, and I will say so in the readback.

## 10. Rollback to matormini (requirement 6)

- Until the end of the observation week, matormini keeps its store as of the freeze, **read-only**, with its manifest. Nothing is deleted.
- Rollback decision window: at any time in the week. Procedure: freeze the VPS (stop `zmsgd`), export the delta since the cutover (every file whose hash is not in the freeze manifest), import it onto matormini, verify count and hash against the VPS, repoint `messenger.zeo.ac` back to matormini's tailnet address (the same DNS flip), start the local server. The delta is small (new messages and posts since cutover).
- After the observation week, matormini's old store is archived (not deleted) and a rollback becomes a restore from backup.
- Rollback is rehearsed once, in the rehearsal phase, on the copy.

## 11. Secrets and keys (requirement 7)

No secret, token, key, IP-with-credential or password in any repo, message or log. The SSH public key to add is named by path (the operator's public key file; a public key is not a secret). The age private key lives only with the operator. The Tailscale auth key for the node join is created by the operator at order time, used once, and not recorded. The Hetzner project and API token stay the operator's. Keys come only from a named file or the Keychain.

### Who holds the Cloudflare credential (direction point 4)
Recommendation: **the operator creates the two DNS records once by hand** (A records for `messenger.zeo.ac` and later `runtime.zeo.ac`, DNS only, TTL 60 to 300 s, pointing at the VPS's tailnet address), and repoints `messenger.zeo.ac` himself at cutover and at any rollback. Then **no Cloudflare token exists anywhere in this design**: not on the VPS, not on a seat, not in a repo. If the operator prefers a scripted flip, the token must be limited to DNS edits on `zeo.ac` (Zone.DNS:Edit for that one zone, nothing else), held by the operator in his Keychain or a named file readable only by him, used by an operator-run script on his own Mac, never installed on the VPS or given to a seat. I recommend the manual route: there are two records and a handful of flips in the life of this SOW.

## 12. The VPS to order (for the operator's page, after council approval)

State the requirements and let the operator pick the exact current plan on the order day; I do not have today's plan names or prices, and a wrong plan name in a one-paste line is worse than a requirement.
- Location: **Falkenstein (fsn1)**: Hetzner had no CAX capacity in Nuremberg; the same eu-central zone as zeoconnect. Not the same site as the backup copy.
- Size (v0.7): **CAX11** (ARM64, 2 vCPU, 4 GB, 40 GB), the operator's decision and an exact copy of the zeoconnect server, which has never used more than 50% of one vCPU. The CAX21 recommendation of v0.2 is dropped. A later in-place resize (CPU and RAM only, so a downgrade stays possible; needs a reboot) is a click list with readbacks in the packet, used only when the CPU, memory and disk numbers in the health readback show a need. The health readback records the messenger's and the runtime's CPU, memory and disk for that decision.
- Architecture: arm64, fixed by the decision to copy the zeoconnect server (CAX11). Runtime's Linux relay build (D1) must therefore target linux/arm64. The server EXISTS (section 0, item 1); v0.8 recreates it for the clean-root reason (item 14).
- Image: Ubuntu 26.04 (an exact copy of zeoconnect-production-01, as the operator decided).
- Options: Hetzner automatic backups ON (a second layer, not a replacement for section 7), IPv4 included (needed only for the tailnet bootstrap), Cloud Firewall attached with default deny inbound.
- SSH key: ONLY the operator's K1 admin public key, added at creation (the recreated server). Root key-only is a recorded deviation (section 0, item 20); a named admin user and a `from=` restriction come before the later packet.
- Name: `zeo-internal-production-01` (a shared server, named for what it is, not for the messenger). Labels `role=zeo-internal`, `env=production`. Cloud Firewall `zeo-internal-tailnet-only` applied at creation.

## 13. Phases, with the gate for each

| Phase | What | Gate before the next |
|---|---|---|
| P0 | D1 answered (Linux relay build, architecture); council approves this SOW; I get the Architect's decision on section 3 | written answers |
| P1 | Linux `zmsgd` build and the VPS-side scripts (manifest, backup, restore, health) written and gated in `make verify` on this Mac, plus a Linux run | gate green; shellcheck-class lint; a Linux run of the scripts |
| P2 | Order the VPS (operator, after approval); bootstrap with zeoconnect-ops' hardening patterns; tailnet join; staging `zmsgd` on an empty store | `health` readable from all three hosts; no public port (scan from outside) |
| P3 | Rehearsal on a COPY: sync, verify count and hash, read-only parity from all three hosts, restore test, rollback rehearsal | all parity checks equal; restore equals live |
| P4 | Cutover window (operator present, attended): freeze, final sync, verify, repoint, canary, lift freeze | canary received on every host; ZEO-LEDGER confirms the chain head |
| P5 | Observation week: daily health, backups, one monthly restore test scheduled | 7 clean days |
| P6 | Archive matormini's old store; update README and AGENTS.md | operator and Architect sign off |

I will not start P1 code before the council approves, except the read-only manifest tool, which touches nothing.

## 14. Operator steps (templates, to be pinned at stage time)

(Superseded in part: the bootstrap steps now exist as pinned blocks in packet v0.3; this table remains the template for the LATER packet, deploy to rollback.) The operator's one-paste lines cannot carry real sha256 values until the artifacts exist (P1) and are staged (`make stage`, the operator's keychain unlock). Each step below is a template: the command shape, what it reads back, and the value that will be filled. **Nothing here is to be pasted yet.**

| Step | Who | Command shape (placeholders in angle brackets) | Readback it must show |
|---|---|---|---|
| S1 | operator | (superseded by packet v0.3: the order and the first firewall were done by hand; the recreate is in the packet) | the console shows `zeo-internal-production-01`, Falkenstein, firewall attached |
| S2 | operator | add the SSH public key file `<path>` (a public key) at creation; run the zeoconnect bootstrap pattern with `<bootstrap sha256>` | `ssh` over the tailnet shows host key equals the pinned `known_hosts` line |
| S3 | operator | join the tailnet with a one-time auth key created for tag `<tag>`; do not store the key | `tailscale status` lists the node under the tag |
| S3b | operator | create the DNS record `messenger.zeo.ac` (DNS only, proxy off, TTL 60) pointing at the VPS tailnet address `<tailnet address read from step S3>`; do NOT repoint until cutover (use a staging name or keep the old record until S8) | `dig +short messenger.zeo.ac` from each host shows the intended address at cutover; before cutover it still shows matormini's |
| S4 | operator + zeoconnect | tailnet ACL: allow 7743 and 22 from the three nodes only | from outside the tailnet, a port scan shows nothing open |
| S5 | operator | place the nodes file at `/etc/zmsgd/nodes.json` from the reviewed PROPOSED file, `<nodes sha256>` | `sha256sum` equals `<nodes sha256>` |
| S6 | operator | install the release `<version>-<commit12>` with `<release SHA256SUMS sha256>` into `/srv/zmsg/releases/`, flip `current` | `release.json` shows the version; `zmsgd --version` equals |
| S7 | operator | set the age public key in `/etc/zmsg/backup.recipient` (public) | the file hash equals `<recipient sha256>` |
| S8 | operator | run the cutover from the attended session: `zmsg-move freeze`, `final-sync`, `verify`, `cutover` (names provisional) | `verify` prints `count <n> = <n>` and `hash <h> = <h>` for store and receipts |
| S9 | operator | on each host: install `zmsg-remote` as `zmsg` with `<zmsg-remote sha256>` | `zmsg whoami` and `zmsg-remote health` succeed on all three |
| S10 | operator | rollback only if needed: `zmsg-move rollback` | the delta count and hash match, clients repointed |

## 15. Risks and what I will not do

- **SPOF:** the VPS is now the one place the store lives. The three hosts reach each other when one *Mac* fails, but if the VPS fails, mail is down until restore. Mitigations: Hetzner backups plus section 7, a documented restore, and a rehearsed rollback to matormini. A hot standby or host-to-host replication is mail store v2 S6; it is not in this SOW. The operator should know this before approving.
- **Remote everything:** a network or tailnet fault now blocks reads for every seat, not only remote ones. Writes are no longer lost (section 3d spool); reads fail closed. Hooks degrade quietly by design; the waker and doorbell behaviour in remote mode, and the outbox drain, must be tested (they are new).
- **D1 may fail** (no Linux relay). Then this design stops at P0.
- **Identity** (section 3) may add scope.
- **Receipts chain** continuity is ZEO-LEDGER's call.
- I will NOT: write the nodes file, tailnet policy or DNS; edit `messagelog/`; rotate or rewrite the receipts file; put any secret in a repo or message; run any step of this on the live store before the council approves; act as another seat; install unmerged code (the release goes `make stage`, then the operator's attended install).

## 16. What I ask

1. The council reviews this design (sections 3, 6, 7, 10, 15 especially).
2. The Architect decides section 3 (option a or b) and asks Runtime for D1.
3. The operator names the weekly second backup location (section 7).
4. zeoconnect-ops reviews the host steps (section 5 and S2 to S4) against its patterns.

## 17. Honest state

Design only. Measured: the store size and the macOS-specific constructs. Not measured: Linux behaviour of anything (no Linux host yet), the relay's lock semantics on copy, remote-mode waker behaviour. Estimated effort once approved: P1 about 3 to 4 working days of my time, P3 and P4 are attended windows. The existing branch stack (#44, #45, queue, activity, service sender) is unaffected and continues; this SOW is the larger piece and is sequenced by the Architect.

## Revision g (2026-10-17): packet v0.8 after the council's verdict on rev f and v0.7

Council verdict zc-zmsg-hosting-sow26f-v07-v1 (CHANGES REQUIRED, K2 runnable). Applied in `hosting-packet-v0.8/`: V rewritten (journal, census with required `EXPECT_OLD_COUNT`, integrity as one reviewed list with its sha256 instead of my allowlist, door last, `V_now` reports the root policy, baseline for P); remote-run and K2 refuse a bad `RR_JUMP` and set `ForwardAgent=no`, `ClearAllForwardings=yes`; 3p writes `00-zeo-root.conf` plus `KbdInteractiveAuthentication no`; P checks the baseline. K3 and step 4 are withdrawn by the continuous-deploy ruling (msg-architect-20261017T035504Z-20d72b); the deploy user, signed releases (council R1 to R8), the store move and the cutover return as the CD design packet. Limits: nothing in the packet has run on Ubuntu 26.04.

sow: ZEO-RT-SOW-707

## Revision h (2026-10-17): packet v0.9 after council verdict zc-zmsg-hosting-sow26g-v08-v1

V re-pinned (the review list is stable across runs and printed in full with per-file hashes; every accepted login must be a public-key login of root; the withdrawn step 4's exemptions removed) and 3p adds AllowUsers root. Folder `hosting-packet-v0.9/`; v0.8 stays as pinned history. Process rule: the operator re-runs V with EXPECT_REVIEWED_SHA only with the sha the Architect sends after reading the list; V_end has its own review round.

sow: ZEO-RT-SOW-707

## Revision i (2026-10-17): continuous deploy (packet `hosting-packet-cd-v0.1`)

Per the Architect's continuous-deploy ruling and the council's R1 to R8 (zc-zcops-cd-packet-684a-v1): K3 and step 4 are replaced by a server-verified signed-release chain. Built and tested here: the root helper (ssh-keygen -Y verify against a root-owned allowed_signers; service, repo, artifact hashes, sequence floor; release.json and SHA256SUMS written from the statement; atomic switch; byte-proof readback of the running binary; automatic rollback; hash-chained log), the forced-command gate, the CI signer, the matormini service users and keys (CD0), the server install (CD1), host-key pinning (CD1b), the manual signed push (CD3) and the service units (CD2). Not built: the unattended runner, Runtime's signed Linux writer, the cutover, backup, spool and alert watch (listed in the packet). Runner is matormini's dedicated service users (Architect's answer 2026-10-17, zeoconnect-ops v2); the old-key login count for V is 1 (Architect, same answer).

sow: ZEO-RT-SOW-707

## Revision j (2026-10-17): cutover packet (`hosting-packet-cutover-v0.1`)

The store move as an ordered, pinned packet: freeze (M1), one-pipe stream and receive with count-and-hash proof (M2), activate (M3), the check and the operator's DNS flip, and the rollback (Step R gate, M9 unfreeze), on the council's R8. The staging folder is now `/srv/zmsg/store-staging`, because `/srv/zmsg/incoming` is the CD gate's upload folder (a collision found while adapting the earlier draft). Open and stated in the packet: matormini as a client of the new server is not rehearsed; the reverse copy does not exist; `zmsg-manifest` must first be installed on matormini (its PR is in my stack); nothing has run on Ubuntu 26.04 or the real store.

sow: ZEO-RT-SOW-707

## Revision k (2026-10-17): backup packet (`hosting-packet-backup-v0.1`) and a cutover re-pin

Backup (SOW section 7, council D-7): a nightly crash-consistent snapshot of the store, encrypted with age to the operator's PUBLIC key (the private key never on the server), staged on the server, PULLED by matormini with its own key forced to a read-only gate; a restore test on the operator's Mac proves count and hash. Built and tested with a stand-in for `age` (the real age is not installed here, so the cryptography itself is untested). Not built: the scheduled pull, the weekly second copy, the monthly restore report. Cutover packet re-pinned: `move1b-produce.sh` printed two RESULT lines on a clean failure; now one.

sow: ZEO-RT-SOW-707

## Revision l (2026-10-17): Architect's decisions on the backup packet

age approved and pinned (server: Ubuntu 26.04 archive `age` 1.2.1-1build1 arm64, .deb sha256 51b8f2008cb57eddd57ce8038dbdd9409ea9b6ee08459d35c3752e8c87dca7cd; iMac: Homebrew age 1.3.2, arm64 bottle sha256 48bbd797cd00ab11ec496717f51205ba07f4f7fdc7c8a939c5f4b7b6a11d5287; BK1 and BK0b stop on any other version). Archive folder on matormini: /Users/Shared/zeo-backups/zmsg/ owned by the puller, mode 0700 (made by BK0, tested). One open question for the operator: the location of the weekly second copy.

sow: ZEO-RT-SOW-707

## Revision m (2026-10-17): the unattended runner (`hosting-packet-runner-v0.1`) and a CD re-pin

Per the Architect's order (the operator's priority: every merge deploys itself): a root LaunchDaemon on matormini that fetches gold main with a read-only deploy key (build user), compiles the commit (no keys), signs with the release key (signer user, which also refuses a tar whose commit/version the runner did not verify), and pushes to the server's forced-command gate (deployer user). One attempt per head, a HOLD on rewritten history or a server refusal, the sequence is the server's floor plus one. Tested end to end in a sandbox (local gold, real builds and signatures, the real gate and root helper): 19 cases, 11 mutations killed. Not run on matormini. The CD packet is re-pinned: the gate now prints the sequence floor, the signer takes the trusted commit and version.

sow: ZEO-RT-SOW-707

## Revision n (2026-10-17): the alert watch (`hosting-packet-watch-v0.1`)

SOW section 9b built: `zmsg-watch`, a read-only per-host alarm (health, runner HOLD/FAILED, backup pull freshness) that alerts once on the third consecutive failure and once on recovery, through a pluggable absolute-path ALERT_CMD (default: a local macOS notification). Tested (21 cases, 11 mutations). Open and stated in the packet: the operator names the channel for matormini and ENG-UK; ENG-UK has no installer; `zmsg-watch` is not in the release machinery yet.

sow: ZEO-RT-SOW-707

## Revision o (2026-10-17): the council's verdicts on CD, runner, cutover and backup answered (packets v0.2)

Council verdicts zc-zmsg-cd-v01-be4d-v1, zc-zmsg-runner-v01-be4d-v1, zc-zmsg-cutover-v01-6574-v1 and zc-zmsg-backup-v01-4925-v1 (all CHANGES REQUIRED; v0.9 ADEQUATE) are answered point by point in `hosting-packet-cd-v0.2`, `-runner-v0.2` (new step RN0: a root-owned pinned Go toolchain), `-cutover-v0.2` (new step CL1: client re-pin), `-backup-v0.2` and `-watch-v0.2`; each README opens with "what changed since v0.1". New in the design: the CD ACL fragment v2 (matormini may reach port 22; each non-root user is bound to matormini's address in sshd); a dedicated group and a Time Machine exclusion for the service users; the backup archive always equals its own manifest. Still open and stated: matormini as a client of the new server (a product change and a proposal first), Runtime's Linux writer, the alert channel for matormini and ENG-UK, nothing run on Ubuntu 26.04.

sow: ZEO-RT-SOW-707

## Revision p (2026-10-17): packets v0.3 answering the council's v0.2 verdicts

Council v0.2 verdicts: cutover and runner ADEQUATE; CD, backup and watch CHANGES. Answered in `hosting-packet-{cd,runner,cutover,backup,watch}-v0.3`: all locks are now flock (lockf on macOS) instead of mkdir plus a pid; the backup job's lock lives under `RuntimeDirectory=zmsg-backup` (it could never be taken under ProtectSystem=strict); the signer's counter must exist and is reserved before signing; the ACL fragment's stale note and contradictory tests are fixed; the age pin check is back in BK1; `/Users/Shared/zeo-backups` is root-owned with a foreign-owner refusal; BK4 names where the archive sha comes from; the watch retries undelivered alerts and requires a PIN; every matormini host check is case-insensitive (`hostname -s` prints `Mac-mini`).

sow: ZEO-RT-SOW-707

## Revision q (2026-10-17): packets v0.4 and CL2 v0.2

Council v0.3 verdicts: all five ADEQUATE (P3s only); CL2 v0.1: CHANGES (two P1s, four P2s). Answered in `hosting-packet-cl2-v0.2` (the rehearsal moves to after M3 and before `on`; `off` applies M9's machine checks; `on` requires the store aside; the pin proof on matormini; remote `--json`) and in `hosting-packet-{cd,runner,backup,watch}-v0.4`: the signer takes a lock per key and syncs its counter; root never follows a link inside a service user's home; the runner's lockf keeps its file; the watch's alert program `zmsg-alert` (a local file that never fails, plus the notification; the p0 and the zeoapp line are named dependencies); the operator's ruling that the weekly second backup copy goes to `/Volumes/ZeoWork02` on ENG-UK, built as BK5 (receiver), BK5b (weekly send) and BK6 (restore test from that copy), with a scheduled daily pull (BK3b) and a `vault` check in the watch. The cutover packet is unchanged from v0.3.

sow: ZEO-RT-SOW-707

## Revision r (2026-10-17): the council's v0.4 verdicts answered

Council `zc-zmsg-v04-cde7-v1`: cd, runner ADEQUATE; the mode-switch code ADEQUATE; remote-json ADEQUATE as code; CL2 v0.2, backup v0.4 (the ENG-UK vault) and watch v0.4 CHANGES; the merge path P2. Answered in `hosting-packet-cl2-v0.3`, `-backup-v0.5`, `-watch-v0.5`, `-cd-v0.5`, `-runner-v0.5` and `-cutover-v0.4`. CL2: the rehearsal is now a dedicated registered identity `zmsg-rehearsal` (the Architect's amendment of condition a), the paste has no comment on a command line (the Terminal's zsh), M9 itself switches the seats back (no window for `off`), `off` binds the freeze manifest to the hash M1 printed and accepts only curl exit 7 or 28 as proof the server is quiet, `check` proves the installed `zmsg-remote` has the TLS pin and prints the URL it will use, and the release it needs is the integrated branch `zeomessenger/hosting-release-20261017` (mode switch, remote `--json`, pinned client and CD in one gated branch; the commits with an invalid sow line were reworded). Backup: the 85% floor uses used/(used+available), the receiver links no-clobber and removes stale partials, the pull runs daily at 05:30 and the vault send on Sundays at 07:00, BK5 ends its drop-in with `Match all`. Watch: two zsh-safe blocks; the alert program never falls back to `/tmp` as root. Runner: the folder is filled before it is handed to the signer, and a busy signer is a retry.

sow: ZEO-RT-SOW-707

## Revision s (2026-10-17): the council's v0.5 verdicts (all ADEQUATE) and their P3s

Council `zc-zmsg-v05-1996-v1`: every packet ADEQUATE, the release branch 19965e3 ADEQUATE as code, every v0.4 P2 closed. The P3s that sit on the main path are closed in `hosting-packet-cl2-v0.4`, `-cutover-v0.5`, `-backup-v0.6`, `-cd-v0.6` and `-runner-v0.6` (watch stays v0.5): M9's quiet check accepts only curl exit 7, or 28 with no connection made; M9 checks its `rm` of the mode file; remote mode refuses without a TLS pin; a suspect archive (fewer files than the last good run) never advances LATEST; the signer writes the upload to stdout so root neither reads nor `rm -rf`s inside the signer's folder; BK5 removes ACLs from the vault folder and says when the volume root is writable; BK6 adds the server's own `.sha256` as the independent record.

sow: ZEO-RT-SOW-707

## Revision t (2026-10-17): no "||" in anything the operator pastes (the council's erratum)

The operator's copy deletes "||" (the Architect's rule of 2026-10-16); the council found 493 of them in the fenced blocks of the v0.5 packets and revised all verdicts to CHANGES. Every packet is re-cut (`cd-v0.7`, `runner-v0.7`, `backup-v0.7`, `cutover-v0.6`, `cl2-v0.5`, `watch-v0.6`; the scripts are unchanged): each script is pasted with its "||" written as the marker `@OR@`, the block rebuilds the real file with `sed` (the bar written as octal 174, so the block has no "||") before the sha256 check, and the pin is on the real bytes. `tests/paste-test.sh` in every packet asserts zero "||", pure ASCII, an A/A test of the copy filter, that every block rebuilds and passes its own hash under bash and zsh, and that stripping "||" from the real scripts changes their sha256 (an injected "||" and a damaged marker both fail it). The generators also refuse to emit a block containing "||" or a non-ASCII character.

sow: ZEO-RT-SOW-707

## Revision u (2026-10-17): the pinned check is pipe-free (the council's v0.7 verdict)

Council `zc-zmsg-v07-2c4f-v1`: the "||" erratum is closed; one mechanical P2 in every packet remained: the hash check was `echo "<sha>  file" | shasum -a 256 -c -`, which, if the operator's copy ever damaged that one pipe, turns into an echo that always succeeds and runs the rebuilt script unverified (several run as root). Every block now checks `[ "$(shasum -a 256 < "$d/NAME")" = "<sha>  -" ]` (no pipe, exact bytes); packets re-cut as `cd-v0.8`, `runner-v0.8`, `backup-v0.8`, `cutover-v0.7`, `cl2-v0.6`, `watch-v0.7`. `tests/paste-test.sh` is pure shell and awk and now also asserts the check line has no pipe, runs under an interactive zsh, and carries its own mutations (a deleted `=`, a changed digit, a damaged marker, a deleted `&&`, an injected `||`: all must be refused). Code P3s in the release branch (75186aa): the pin file is type-checked before it is read; the runner clears its scratch variable after the signer removed the folder; BK5 also says when the volume root has a non-root owner.

sow: ZEO-RT-SOW-707

## Revision v (2026-10-18): BUILD0, build and attest the Linux binaries on the target VPS (`hosting-packet-build0-v0.1`)

The operator's decision (Architect `DECISION-build-on-target-vps-v1-2026-10-18`): build and attest the Linux binaries ON `zeo-internal-production-01` (Ubuntu 26.04 arm64, not live), then wipe it. `hosting-packet-build0-v0.1` is the attended packet: a Mac-mini bundle (pinned Go toolchain, zeo-rt's six Runtime inputs, the Messenger git bundle at the cleared release commit af30df2 and its module cache), a root build script that runs zeo-rt's worker v2 and the Messenger part as the no-key user `build0` in transient no-network systemd units (probe first), re-hashes both native `zeo` builds against `ed5f284f`, and packs one result; a check on the Mac mini into a NEW receiving folder with a receipt; and a wipe with a readback against a baseline. Pins: Go 1.27.0 linux-arm64 51798d2c, `go` member b51e8499; zeoruntime 8addbd09; zeomessenger af30df2. Tests: `tests/build0-test.sh` (39 stub checks, mutants killed) and `tests/paste-test.sh` (43). Nothing ran on the VPS. Status: DRAFT for the council; the K1/jump route stays the Architect's; nothing is adopted.

sow: ZEO-RT-SOW-707

## Revision w (2026-10-18): BUILD0 v0.2 answers the council's outer bindings and uses zeo-rt's worker v3

Council `zc-build0-outer-bindings` (items a to k) and zeo-rt's worker v3 (`d0f76308`, inventory v3 `107a33ae`) superseded `hosting-packet-build0-v0.1` before any run. `hosting-packet-build0-v0.2` adds: no root Python and no root tool on build output; a package trust closure with `dpkg --verify`; only missing packages installed; `sha256sum -c` of the pinned lists on the target; GOROOT root-extracted with 17,350 entries read back and the input trees and their ancestors checked; units with `PrivateNetwork`, `IPAddressDeny=any`, inaccessible privileged sockets and a probe that reads the effective limits from inside; the account checks and passwd/group/shadow/subuid/subgid snapshots; Go telemetry staged off; root re-hash of both builds and the transcript; the Mac receiver's independent re-hash; the extra wipe sweeps and HOLD rules. Tests: `tests/build0-test.sh` 52 stub checks (each new check has a mutant that fails a test), `tests/paste-test.sh` 43. Nothing ran on the VPS. v0.1 is superseded.

sow: ZEO-RT-SOW-707

## Revision x (2026-10-18): BUILD0 v0.3 closes the council's four P2s (`hosting-packet-build0-v0.3`)

Council `zc-zm-build0-v01-v1` (P1: superseded worker) was closed by v0.2; `zc-zm-build0-v02-v1` plus its addendum left four P2s, all closed in v0.3: the systemd-resolved and snapd sockets are inaccessible and probed, and the network probe must see ENETUNREACH; the build uid is recorded in the baseline and the wipe requires it (and sweeps every local mount); the runner and CD tests (`cd-actuator-v1`, `cd-runner-v1`) are a GATE (a failure or timeout is FAILED/INCOMPLETE, never PASS, with the result and logs kept and nothing wiped), the other three stay informational in their own unit after root re-hashes the release tar; the receipt is written only after every predicate passes, includes the result json hash, is flushed twice with `sync`, the kept tar is re-hashed after the flush, any flush error is a HOLD. Also the cheap P3s (8 closure tools required, link targets returned, symlink refusal under the build home, `go mod verify`, unit hardening). Tests: 58 stub checks and `tests/mutants.sh` (15 single-check removals that must each fail the suite; its first full run is in progress and its result will be recorded here), paste-test 43. Nothing ran on the VPS. v0.2 is superseded.

sow: ZEO-RT-SOW-707

## Revision y (2026-10-18): BUILD0 v0.4 (`hosting-packet-build0-v0.4`)

Council `zc-zm-build0-v03-v1` and its addendum, zeo-rt's v0.3 findings, and the Architect's ruling of 2026-10-18 01:43. (1) The symlink regression is fixed: root refuses links only under the paths it copies (the worker's logs and outputs, `work-ms/out`), never in the tests' own scratch, so a failing required test still packs the result. (2) The required native tests are `cd-actuator-v1`, `cd-runner-v1` AND `linux-release-v1` (Architect); `backup-server-v1` and `vault-v1` stay informational. (3) The VPS writes `outer-status.txt` (`OUTER_STATUS=ATTESTABLE` or `NO_ATTESTATION_NO_WIPE`, each required test's exit code, the Runtime state, the worker exit); the Mac check-result requires ATTESTABLE with all required exit codes 0, the complete Runtime state and a valid Runtime json (`jq -e`: complete, byte_equal, 18 sections) before any receipt or success wording; a diagnostics-only result is refused with "NO ATTESTATION, NO WIPE". (4) Every receipt write is guarded and the whole expected receipt text (ending END OF RECEIPT) is compared byte for byte after the flush; the README now says honestly that macOS `sync` is not F_FULLFSYNC (wait before the wipe). (5) `tool-links.txt` is now written; the mutation harness prints the failing assertion for each KILLED mutant and counts a mutant with no failing assertion as SURVIVED; README gets "What the operator is told". Tests: 63 stub checks pass, paste-test 43; the mutation harness (15 mutants) has not completed a run (this Mac is loaded; one full stub run takes about 17 minutes). Nothing ran on the VPS.

sow: ZEO-RT-SOW-707

## Revision z (2026-10-18): BUILD0 v0.5 adds the one-verb driver (`hosting-packet-build0-v0.5`)

The Architect held the five-hand-step BUILD0 page against the operator's no-hand-scripts rule and asked for the Mac-side steps (and, where possible, the VPS ones) to become one verb. v0.5 = v0.4 (unchanged scripts, council ADEQUATE zc-zm-build0-v04-v1) plus `scripts/build0-drive.sh`, run once from the Mac mini: prepare, ship (sha256 read back from the VPS against pins), build (detached with nohup and polled, re-attachable), fetch, check (the existing independent verification), then a 60 s pause and wipe, reached only after check-result printed PASS. It uses the existing K1 key over ssh with a pinned known_hosts and `StrictHostKeyChecking=yes`, copies no key to the VPS and asks the operator for nothing. The route facts (jump or direct, K1 path, pinned host key) are asked of zeo-rt and are not guessed; the driver fails closed on a missing value. Tests: `tests/drive-test.sh` 13 checks, `tests/build0-test.sh` 63, `tests/paste-test.sh` 52. Not run on the VPS. v0.4 stays valid as the manual fallback.

sow: ZEO-RT-SOW-707

## Revision aa (2026-10-18): BUILD0 v0.6, the driver re-cut for the iMac and the council's v0.5 findings (`hosting-packet-build0-v0.6`)

Council `zc-zm-build0-v05-v1` (CHANGES: the jump hop unpinned, ship adopting an earlier run, CONF and known_hosts as unbound trust roots, seven P3s) and zeo-rt's route return (K1 lives on the operator's iMac, the Mac mini is the jump, the production host fingerprint ops holds is not a verified mapping of `zeo-internal-production-01`). v0.6 re-cuts `scripts/build0-drive.sh` to run on the iMac: the Mac mini makes the bundle and checks the result, the VPS is reached through it, the K1 key is read from the path named by an environment variable and never copied; every ssh is `-F none` with its own pinned options, the jump hop through an explicit ProxyCommand; hash-and-run in one remote command; `ship` refuses an earlier run of another bundle; a dead build or a 11,700 s overrun is a HOLD; `check.pass` is bound to the result sha256; `diag` fetches a failed run's diagnostics without a path to the wipe; CONF values are pattern-checked and never begin with a dash; the test hooks exist only beside a `.b0-test-hooks` file. The run line hash-checks the driver, CONF and both known_hosts files and is generated at paging time with the council reviewing CONF and the pins (the template is in the README). The scripts that build, check and wipe are unchanged from v0.4 (council ADEQUATE). Tests: drive-test 17, build0-test 63, paste-test 43. Not run on the VPS; route facts and the VPS host-key provenance are open and are not guessed. v0.5 is superseded.

sow: ZEO-RT-SOW-707

---

**Correction 2026-10-18 20:55Z (dated line, nothing above rewritten):** the Architect corrected the record (msg-architect-arch-attribution-correction-20261018): the owner of the BUILD0 route-facts dependency, until ROUTE0 runs, is the **Architect** (who took it on at 03:31Z, ans_72c716258acb944e), not zeo-rt. Every earlier line in this file or in the BUILD0 packets that names zeo-rt as the owner of those facts is superseded by this line. sow: ZEOMESSENGER-SOW-26

**Correction 2026-10-18 (dated line, nothing above rewritten; council zc-zm-repin02-3337-v1 condition 5):** the server named in this file at lines 55, 91, 326, 332, 354, 478 and 508 (`zeo-internal-production-01`, CAX11 or CX23, Falkenstein fsn1, 2.31.38.53) was replaced by the operator with `zeo-internal-production-02` (Hetzner server id 171086885, CAX11 ARM, Helsinki hel1, IPv4 77.42.13.230). The old server was an x86_64 CX23 ordered by mistake; ROUTE0 on it (fingerprint SHA256:UH66E6bob5duqgMoaLBtetcM+Z5bStH/cnlWTxkiJ4o, auth yes, arch x86_64) pins nothing for the new host. All pins in the packets move to -02 only through the re-pin versions cd v0.9, cutover v0.8, backup v0.9, build0 v0.7, and through ROUTE0 v0.4 run against 77.42.13.230. The Storage Box site is Helsinki unless a reason against it is found (Architect ans_ef987118c0dac5b3). sow: ZEOMESSENGER-SOW-26


## Revision ab — bounded headless Codex waker daemon installer source

sow: ZEOMESSENGER-SOW-26

Maintainer msg-zeomessenger-daemon-coverage-20261021-zeo-rt-ledger at12:10Z requests this exact hosting/ops contribution, reporting Architect ans_b7b2f81260401227 at11:58Z and Council ans_3a6929d72fad0ced at11:59Z approve in principle. Authority is maintained explicit owner transport of those decisions, not issuer direct access to their original mail. SAME26 original hosting/ops mandate covers this bounded source work, with Council independent source review and Architect signature remaining. This record does NOT authorize running sudo/root, install/uninstall/bootstrap/bootout/service changes, privacy-dialog changes or a new host operation. Actual receiving packet and host operator retain such authority after exact code review.

Single work_repo rodriveracom/zeomessenger, sole source writer/receiving maintainer zeomessenger. Implement install --codex-waker --daemon USER: reviewed root-run installer creates system LaunchDaemon /Library/LaunchDaemons/ac.zeo.messenger.codex-wake.plist root:wheel0644 with explicit nonroot existing seat UserName/GroupName, exact supported Codex executable path, same signed-waker check and owner lock/no double waker. Waker runs as seat user, never root; no dependence on gui login and survives logout, but the user's actual seat-session reboot/reseat remains a person's separate action. Define fail-closed limitations where macOS privacy prevents access; no auto-dismiss/permission broadening, no credential/authority or served-waker/zmsgd changes.

Exact actual source partition ONLY bin/zmsg-remote; NEW tests/remote-install-waker-daemon-v1.sh; Makefile ONE suite-line integration. The request named existing tests/remote-install-waker-v1.sh while also requiring a new daemon suite and existing suite unchanged. Actual prepared delta7543401ee9a19c561b5cdbd41d0fb2b9479e0b72 uses the NEW daemon suite, leaving old suite unchanged; this amendment explicitly resolves physical placement to that actual three-file delta. Existing waker suite must remain byte-identical and run normally, not silently modified or skipped. No additional path, installation authority, zmsgd edit or served-waker edit follows. CLI help/documentation of behavior belongs in existing allowed client comments/help; extra documentation paths need explicit reconciliation if necessary.

Chronology: owner says branch local/no PR pending named coverage; issuer observes clean wt-daemon HEAD7543401ee9a19c561b5cdbd41d0fb2b9479e0b72 with these3paths already committed, parentdf9766d3cb4e4229a43125a7cdbc4aaf3e54c63b. Do not claim issuer retroactively authorized earlier source/test/effects. Record this as prepared source at issuance, NOT reviewed source approval or executed gates. Parent client42051B SHA2561ea524ce8b00e89ad1e6adbd2b68e0d7f7ad2771c4dda581560e33c1c76bd22c, Makefile13957B SHAb292c42765250033a9dd66a65569aa42b636b8a5209dfdcb5b63ca38ea538ea4, oldtest10932B SHA8dcb36e134447f019e72bee451ab892d75039e09aefa58d9c60618be6c6509a2; new daemon suite absent at parent. Rebind current main/stack/no-overlap and exact integrated preimages at source/PR receiving; parentdf is an inspected fact, not permanent permission or proof upstream merge. Preserve existing PR76/one-ready-PR queue, no duplicate head or rewrite of reviewed source.

Source behavior retains transactional stage/snapshot/swap/log verification and rollback, explicit daemon uninstall, refusal for nonroot installer/wrong or unknown/root target user, required exact Codex path, unsigned/mismatched waker and existing gui agent holding same label. Keep owner lock and no concurrent gui/system owner; stop/rollback boundedly, preserve incomplete rollback as failure, no success from loaded-label alone without supported waker readback. A system job does not prove macOS privacy access, GUI session resurrection or remote wake delivery. Existing explicit signing transition exceptions are not broadened or self-approved. Root-owned plist does not itself make same-UID seat credentials isolated.

Validation is full unchanged make verify with NEW daemon suite using stubbed launchctl/id/dscl/codesign/chown and scratch-only directories, existing waker suite unchanged. Meaningful wrong-user/unsigned/gui-held/rollback/uninstall refusal cases and actual real-path no-touch assertions remain. Stub tests do not grant system access or prove installed headless behavior. Run candidate checks ONLY in supported admitted isolated venue with actual bounded resources; no issuer candidate execution. Retain exact head/fulllogs/failures and independent Council source review then Architect signature before normal merge/publication. Any actual one-line sudo install packet and installed/logout/headless/privacy readbacks are separately reviewed receiving actions; no host was changed by this amendment. Affected consumer ENG-UK-0006/pomar awaits such real adoption, not source-only receipt. All prior26 hosting/cutover/BUILD0 and updated host/route ownership corrections preserved as history, no rollback to old hosts/authority. All decisions/ruling requests recorded here are filed in this chain: yes.
