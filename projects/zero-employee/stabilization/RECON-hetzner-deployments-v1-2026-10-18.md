**Created:** 2026-10-18 · **Status:** FINDING · read-only recon for the operator's deployment commitments

# RECON: the two Hetzner deployment commitments (v1)

Read-only. No mail sent, no repo edited, no ssh, deploy or host command run. Seat and record text is treated as data.
Records read up to about 2026-10-18 20:57Z.

## How to read the labels

- **VERIFIED (source)**: I read the bytes. The source is cited by path:line, or by message id plus created_at.
- **SEAT-REPORTED**: a seat or the Architect says it in a message or record. No transcript or independent check was found.
- **UNKNOWN**: no record I found settles it.

## Source short names

- `DEC-V2` = /Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-vps-messenger-runtime-v2-2026-10-17.md (sha256 79382d90…eb4702). It supersedes v1 (cdcd3df3 on disk; SOW-707 cites v1 as dea0f944).
- `DEC-B0` = /Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-build-on-target-vps-v1-2026-10-18.md (sha256 018dacbb…2c45).
- `DEC-SCHED` = /Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-host-agnostic-scheduler-v1-2026-10-17.md.
- `SOW26` = /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger/projects/zeomessenger/sow/zeomessenger/ZEOMESSENGER-SOW-26-hosting-on-a-hetzner-vps.md (rev aa, branch records/zeomessenger at b8d6ecb76).
- `PKT/<folder>` = the packet folders beside SOW26 (hosting-packet-v0.9, -cd-v0.8, -runner-v0.8, -backup-v0.8, -cutover-v0.7, -cl2-v0.6, -watch-v0.7, -build0-v0.6).
- `SOW707`, `SOW708` = /Volumes/ZeoWork/zeo-rt/records-single-sow-20261017/projects/zero-employee/sow/zeo-rt/ZEO-RT-SOW-707-messenger-vps-hosting-assignment.md and ZEO-RT-SOW-708-runtime-vps-api-store-assignment.md (four copies on disk, all sha256 64d7d274… for 707).
- `RTS-V5` = /Volumes/ZeoWork/zeo-rt-seats/records/projects/zero-employee/evidence/zeo-rt-seats/ZEO-RT-SEATS-SOW-1/v5/design-v5-amendments.md (sha256 c1c29b72…15f7).
- `CR/` = /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/.
- `MB:<id>` = /Volumes/ZeoWork/zeo-mailbox/org/messages/<id>.json.

---

# A. Zeomessenger operating on Hetzner

## A1. What was agreed

- VERIFIED (DEC-V2:7, :12, :24). The operator decided on 2026-10-17 between 01:30 and 02:10 UTC, recorded by the Architect. One small new Hetzner VPS hosts two separate services, the zeomessenger server and the zeo runtime. It is not the zeoconnect server. Point 9 adds that the messenger exposes an API and seats keep using the local `zmsg` CLI.
- VERIFIED (DEC-V2:38). For `zmsg`, spooling writes while the service is unreachable is a requirement.
- VERIFIED (DEC-V2:49). Order: zeomessenger first (design, council review, VPS order, deploy, store migration with no lost mail, cutover). The runtime follows.
- VERIFIED (DEC-B0:5). The operator, 2026-10-18 about 00:30 BST: "if we need to sign in linux, we can use that same instance, do the signing, wipe things and then deploy, it's so easy".
- VERIFIED (DEC-B0:9-17). BUILD0 on the target VPS before it goes live, then the H1 to H5 attestation chain, then the cleared packets in order: CD0 to CD3, RN0 to RN2, BK0 to BK6, WT1, then the cutover M1 to M3, CL1 and CL2. "From then on, every merge to main deploys itself."
- VERIFIED (MB:msg-architect-20261017T035504Z-20d72b.zeomessenger, 2026-10-17T03:55:04Z). The operator's continuous-deploy correction: he never deploys by hand; every merge to main deploys itself. Root with K1 stays for one-time setup and emergencies.
- VERIFIED (MB:msg-architect-20261017T033507Z-382e0f.zeocouncil, 2026-10-17T03:35:07Z). The operator ruled: no recreate; keep zeo-internal-production-01 and swap the admin key (deviation D-9).
- VERIFIED (stabilization/DECISION-REGISTER-v1-2026-10-18.md entries 49 and 50). Both decisions are listed IN FORCE.

## A2. Accountable owner and supporting owners

- VERIFIED (DEC-V2:22; SOW707 lines 34-35). Accountable delivery owner: **zeomessenger**. zeo-rt is the coordinator. SOW707 is HELD.
- VERIFIED (DEC-B0:26-30). BUILD0 owners: zeo-rt for the Runtime writer part and its conformance; zeomessenger for the packet, runner and CD tests, and the sequencing after it; the council reviews; the Architect puts it on the operator's page.
- VERIFIED (MB:msg-architect-arch-route0-probe-20261018.zeo-rt, 2026-10-18T20:42:15Z; stabilization/DECISION-operator-directives-v5-2026-10-18.md:134-139). The route-facts dependency is owned by **the Architect**.
- VERIFIED (SOW26:196-199). Hard dependencies: D1 Linux arm64 build of the `zeo` relay (Runtime); D3 the receipts chain (ZEO-LEDGER); D4 tailnet policy and nodes file (operator, zeoconnect).
- VERIFIED (SOW26:291). The Zeo.app mailbox window hard-codes `100.123.206.49:7743`; zeoapp must change it.

## A3. Intended topology

- VERIFIED (SOW26:55; PKT/hosting-packet-v0.9 README:42-47). Host: `zeo-internal-production-01`, Hetzner CAX11, Falkenstein (fsn1), Ubuntu 26.04 ARM64, public IPv4 2.31.38.53, Cloud Firewall `zeo-internal-tailnet-only`, Backups on.
- VERIFIED (SOW26:184-192, :201-213). Services: `zmsgd` on tcp 7743, tailnet interface only, user `zmsg`, release dir `/srv/zmsg/releases/<version>-<commit12>/` with `current`, store `/srv/zmsg/store` (0700), config `/etc/zmsgd/`. The `zeo` relay is the single writer of the store.
- VERIFIED (SOW26:262; DEC-V2:14). Name `messenger.zeo.ac`, Cloudflare DNS-only, pointing at the VPS tailnet address. Clients use only the name.
- VERIFIED (SOW26:223-246). Network: Cloud Firewall deny all inbound (UDP 41641 optional); host nftables with one host-owned chain, service ports only on `tailscale0`; Tailscale ACL with the VPS as `tag:zmsg-host`, clients by host alias (iMac `rodimac`, matormini `mac-mini`, ENG-UK `eng-uk-0006`).
- VERIFIED (SOW26:184-188, :288-294). Clients: matormini seats, the iMac (zeoapp, operator) and ENG-UK seats, all through `zmsg-remote` to the name.
- VERIFIED (SOW26:204-210). The authoritative store after cutover is `/srv/zmsg/store` on the VPS. The VPS has no act-back into hosts (SOW26:134).
- VERIFIED (PKT/hosting-packet-cutover-v0.7 README:38). Until the DNS flip and the client switch, matormini's frozen store is the rollback source.
- VERIFIED (MB:msg-architect-20261017T034812Z-34a30e.zeocouncil, 2026-10-17T03:48:12Z). Admin route until Tailscale is up: from the operator's iMac with K1, `-J rodbot@mac-mini.tail29b7b0.ts.net`. "K1 stays on the iMac; matormini only forwards."
- VERIFIED (PKT/hosting-packet-runner-v0.8 README:46-56). CD runner: a root LaunchDaemon on matormini, every 5 minutes, separate build, signer and deployer users.

## A4. What is running today, and where

- VERIFIED (MB:msg-zeomessenger-hz-deploy-20261018.architect, 2026-10-18T20:36:16Z, SEAT-REPORTED content). zeomessenger: "Nothing of Messenger is installed or running on Hetzner (2.31.38.53); BUILD0 has never been run there; no Linux Messenger binary exists. Mail runs from the file store on the Mac mini plus REST polling."
- VERIFIED (file listing, 2026-10-18 about 20:57Z). The live store is `/Volumes/ZeoWork/zeo-mailbox/org` on the ZeoWork USB drive: 38,912 message files, 35,731 post files, 38 instance files. `zmsg-cli-receipts.jsonl` is 45,475,190 bytes and was written at 21:57 local time. (SOW26:148 measured 26,216 messages and 30.8 MB of receipts on 2026-10-17 02:40Z.)
- SEAT-REPORTED (MB:msg-architect-20261017T034812Z-34a30e.zeocouncil, 2026-10-17T03:48:12Z). On the VPS: root's only key is K1 `SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0`; the old matormini key is refused; sshd still advertises password auth. No transcript file of step 3 was found; only keyswap-step2-v1.sh is in /Volumes/ZeoWork/zeo-evidence/architect/threads/zeo-internal-keyswap/ (sha256 3f313224…6821).
- VERIFIED (PKT/hosting-packet-v0.9 README:45, as of its writing on 2026-10-17). Cloud Firewall then had UDP 41641 and a temporary TCP 22 rule from [operator home address redacted]/32.
- UNKNOWN. Whether any of K2, V_now, 3p, 3a, 3d, V_end, P or R has run. I found no RESULT line or receipt for them. The ROUTE0 design of 2026-10-18T20:42Z still reaches the public address through the jump, which is consistent with no tailnet join, but it does not prove it.
- VERIFIED (MB:ans_0693beb633f8c4f9.zeomessenger, 2026-10-18T20:43:15Z; MB:msg-zeomessenger-route0b-arch-20261018.architect, 20:50:07Z; CR/2026-10-18-route0-v0.2-bbd273fb-CHANGES-two-lines.md). ROUTE0 (a read-only route probe) is cut. v0.1 and v0.2 got CHANGES; v0.3 "is ADEQUATE on Council's diff check" once two lines change. Not run.

## A5. (Runtime boundary: see B4.)

## A6. Remaining steps, in order, with state

Static reviews only. Nothing below has run on Ubuntu 26.04 (each packet's own "not done" section says so).

| # | Step | Reviewed state | Run? | Source |
|---|---|---|---|---|
| 0 | ROUTE0 route probe + one Hetzner-console fingerprint look | v0.2 CHANGES (two lines); v0.3 expected ADEQUATE | not run | CR/2026-10-18-route0-v0.2-bbd273fb-CHANGES-two-lines.md |
| 1 | BUILD0 (driver v0.6; build, prepare, wipe scripts = v0.4) | driver ADEQUATE; v0.4 scripts ADEQUATE; paging conditions (a)-(f) OPEN | not run | CR/2026-10-18-zeomessenger-build0-v0.6-e087c148-ADEQUATE.md:2, :7; CR/…build0-v0.4-4c3964e7-ADEQUATE.md:2 |
| 1b | Runtime worker V3 inside BUILD0 | ADEQUATE fragment | not run | CR/2026-10-18-rt734-build0-runtime-v3-d0f76308-ADEQUATE.md:2 |
| 2 | H1 to H5 (source review at the exact tree, second identical build, transcript review, RN1 pin under the release signature, one adoption record) | chain defined by the council; nothing to review yet | not started | CR/2026-10-17-rn1-writer-adoption-chain-COUNCIL.md:4-8; DEC-B0:16 |
| 3 | Bootstrap remainder: K2, V_now, 3p, 3a, 3d, V_end, P, R | packet v0.9 ADEQUATE | UNKNOWN (no evidence of a run) | CR/2026-10-17-zeomessenger-hosting-packet-v09-5f8e61ed-SCRIPTS.md:2 |
| 4 | CD0, ACL merge, CD1, CD1b, (CD3 emergency only), CD2 | cd v0.8 ADEQUATE | not run | CR/2026-10-17-zeomessenger-v08-e538db6d-SCRIPTS.md:2; PKT/hosting-packet-cd-v0.8 README:90-99 |
| 5 | RN0, RN1, the Architect registers the read-only deploy key, RN2 | runner v0.8 ADEQUATE | not run | same verdict; PKT/hosting-packet-runner-v0.8 README:66-73 |
| 6 | BK0, BK0b, BK1, BK1b; BK2 to BK4 after cutover; BK3b, BK5, BK5b, BK6 | backup v0.8 ADEQUATE | not run | same verdict; PKT/hosting-packet-backup-v0.8 README:67-81 |
| 7 | WT1 (alert watch, one paste per Mac) | watch v0.7 ADEQUATE | not run | same verdict |
| 8 | CL2 `check`, then M1 freeze, M2 stream and prove, M3 activate, CL2 `pin` and `rehearse`, CL1 on the iMac and ENG-UK, DNS flip, CL2 `on` | cutover v0.7 and cl2 v0.6 ADEQUATE | not run | same verdict; PKT/hosting-packet-cl2-v0.6 README:57-59; PKT/hosting-packet-cutover-v0.7 README:513-523 |

Notes on step order and scope:
- VERIFIED (CR/2026-10-17-zeomessenger-hosting-packet-v09-5f8e61ed-SCRIPTS.md:4). After CD1 and BK1, V's shell check and drop-in whitelist will fail; V must be re-pinned then.
- VERIFIED (PKT/hosting-packet-cutover-v0.7 README:44-50). Cutover preconditions include a live signed release (CD3/CD2), `zmsg-manifest` installed on matormini from a release "not merged yet", and a proved restore.
- VERIFIED (CR/2026-10-17-zeomessenger-v08-e538db6d-SCRIPTS.md:2). "PR conditions unchanged (#44 and #45 still open and ready on gold…)". The release branch `hosting-release-20261017` at af30df2 is ADEQUATE as code, not merged.

What BUILD0 is, and is not:
- VERIFIED (DEC-B0:6, :9; PKT/hosting-packet-build0-v0.6 README:7). BUILD0 runs on **the permanent service host itself** (zeo-internal-production-01), before it goes live. It is not a temporary build host. It runs once, attended.
- VERIFIED (PKT/hosting-packet-runner-v0.8 README:48-52, :76). Later releases are built by the CD runner on matormini with a root-owned Go toolchain (RN0), not on the VPS.
- VERIFIED (PKT/hosting-packet-build0-v0.6 README:7; CR/…build0-v0.4-4c3964e7-ADEQUATE.md:10). "What is built here is evidence for that chain, not a release, and not adopted." A binary build is not a deployment. After BUILD0 the VPS must equal its pre-BUILD0 baseline.
- VERIFIED (PKT/hosting-packet-build0-v0.6 README:7; SOW26:150, :196). "Runtime's writer" in BUILD0 is the `zeo` relay that writes the messenger's store (zeoruntime 8addbd09, expected sha256 ed5f284f…). It is a Messenger dependency (D1). It is not the runtime.zeo.ac service.

## A7. Dependencies and the route facts

What the records already establish:

| Fact | State | Source |
|---|---|---|
| Host address | 2.31.38.53, the new server, not ZEOconnect's | VERIFIED: DEC-B0:6; MB:ans_72c716258acb944e.zeo-rt (2026-10-18T03:31:07Z) |
| Direct or jump | jump through the Mac mini | VERIFIED: DEC-B0:24 |
| Jump endpoint | `rodbot@mac-mini.tail29b7b0.ts.net` | VERIFIED as the Architect's statement: MB:msg-architect-20261017T034812Z-34a30e (2026-10-17T03:48:12Z); MB:ans_94d5251323c3050a.zeomessenger (2026-10-18T20:50:49Z) |
| Initiating host and account | the operator's iMac, as rodrivera | VERIFIED as the Architect's statement: DEC-B0:24; MB:ans_0693beb633f8c4f9.zeomessenger (2026-10-18T20:43:15Z) |
| Target user | root, with K1 | VERIFIED: DEC-B0:24 |
| K1 public fingerprint | `SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0` (comment zeo-internal-admin-20261017) | SEAT-REPORTED: MB:msg-architect-20261017T034812Z-34a30e |
| Identity file | named by the environment variable `K1_KEY` on the iMac; path never recorded | SEAT-REPORTED: MB:ans_94d5251323c3050a.zeomessenger ("His lines already export K1_KEY first"); MB:ans_34db0f32c572e529.zeo-rt (zeoconnect-ops) |
| Root key-login state | root accepts only K1 since 2026-10-17 about 03:20Z | SEAT-REPORTED: MB:msg-architect-20261017T034812Z-34a30e; SOW26:105; no transcript |
| Host key (scanned) | ED25519 `SHA256:UH66E6bob5duqgMoaLBtetcM+Z5bStH/cnlWTxkiJ4o` | VERIFIED as a keyscan pin: MB:msg-architect-20261017T025048Z-05b0f5 (2026-10-17T02:50:48Z) says "NOT yet trusted: step 3 compares it with the Hetzner console"; keyswap-step2-v1.sh:8, :19-21 compares a fresh keyscan with that pin |
| Host key, console-verified | none found | UNKNOWN |

What genuinely only the operator can supply:
1. The host-key fingerprint read on the Hetzner console (`ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub`), to compare with the scanned pin. No record shows this was ever done.
2. Proof that K1 still logs in as root (ROUTE0's one BatchMode login does this).
3. For the BUILD0 v0.6 driver only: the key that logs the iMac in to the Mac mini (`MM_KEY`) and the Mac mini host-key line (`MM_KNOWN_HOSTS`). VERIFIED as open: CR/…build0-v0.6-e087c148-ADEQUATE.md:7 (paging conditions b, c).

Contradictions in the records (report, not resolve):
- VERIFIED. PKT/hosting-packet-build0-v0.6 README:17 says "K1 is not yet observed (a key swap … is built and reviewed but not run)". That sentence describes ZEOconnect's production host (MB:ans_34db0f32c572e529.zeo-rt, 2026-10-18T03:23:56Z). For zeo-internal-production-01, SOW26:105 and the Architect's 2026-10-17T03:48:12Z message say the swap is done. The council's paging condition (d) "the K1 swap done and K1 observed" (CR/…build0-v0.6-e087c148-ADEQUATE.md:7) appears to follow the same confusion.
- VERIFIED. The Architect's 10-17 message times the swap "05:10 to 05:20Z" but the message itself is created 2026-10-17T03:48:12Z. The council records it as "about 03:10-03:20Z" (CR/2026-10-17-zeomessenger-hosting-sow26e-packet-v06-POSTSWAP.md:1). The "Z" times in that message read as BST.
- SEAT-REPORTED. zeoconnect-ops says K1 is on the iMac "no passphrase per the operator" (MB:ans_34db0f32c572e529.zeo-rt). The 10-17 ruling said K1 has a passphrase in the Keychain (MB:msg-architect-20261017T033507Z-382e0f). The same K1 fingerprint is named as the target root key for both servers.

Other dependencies:
- VERIFIED (PKT/hosting-packet-cd-v0.8 README:85; PKT/hosting-packet-runner-v0.8 README:665). Runtime's Linux `zeo` writer is unsigned and not executed on Linux; BUILD0 plus H1-H5 is the path to adopting it (owner zeo-rt).
- VERIFIED (PKT/hosting-packet-watch-v0.7 README:46-48). The alert channel for matormini and ENG-UK: the operator's choice through the Architect. OPEN.
- VERIFIED (SOW26:158; :63). matormini seat identity option (a) or (b): the Architect's decision. OPEN in SOW26.
- VERIFIED (SOW26:64; CR/2026-10-17-zeo-rt-seats-sow1-design-v5-46ccce56-DESIGN-RECORDS.md V2). Server identity on a shared VPS: TLS with a pinned key was adopted in the CD and CL packets (PKT/hosting-packet-cl2-v0.6 README:16, :24; PKT/hosting-packet-cd-v0.8 README:66).

## A8. Acceptance evidence

| Acceptance item | Planned in a packet? | Gap |
|---|---|---|
| Running on the intended host | YES: CD2 units, the CD readback (running binary sha = signed sha; `/v1/health` twice over pinned TLS) (PKT/…cd-v0.8 README:66); M3 activate | None in plan; never run |
| Existing messages preserved | YES: M1 two equal manifests; M2 `count N = M`, `hash H = K`, `sha256sum -c` of the receipts chain, logs and nodes file (PKT/…cutover-v0.7 README:38, :515) | ZEO-LEDGER's chain-head confirmation is in SOW26:279 and :342, not a packet step |
| Outstanding obligations preserved (acked, answered, overdue state) | PARTLY: the state lives in the message files, which move byte for byte (SOW26:275) | No packet compares per-seat open obligations or unread counts before and after. SOW26:273 plans per-seat parity only for a rehearsal phase P3, which the cutover packet does not include. The cutover check is "an old message reads the same on both sides" (PKT/…cutover-v0.7 README:516) |
| Authorized clients on both Macs using it | YES for the iMac (CL1) and ENG-UK (CL1); matormini by CL2 `on SEAT` | CL2 `on` is per seat; no packet step proves every matormini seat, hook and waker is switched. Zeo.app's hard-coded address needs a zeoapp PR (SOW26:291), not in any packet |
| Send, receive, ack, wake demonstrated | PARTLY: CL2 `rehearse` as `zmsg-rehearsal`: whoami, send to itself, inbox, read, `doorbell --should-ring`, tmux identity (PKT/…cl2-v0.6 README:50) | No real seat-to-seat send and reply after the flip. No real wake of an idle seat through the new server. v5 item 5 requires a real actionable message noticed and answered (stabilization/DECISION-operator-directives-v5-2026-10-18.md:19) |
| Persistence after restart | PARTLY: step P reboots the host before any service exists (PKT/hosting-packet-v0.9 README:910); the socket unit holds the port across restarts (PKT/…cd-v0.8 README:1057) | No step reboots the VPS after cutover and proves the store and mail survive |
| One authoritative store, no split | YES: M1 moves the local store aside; CL2 `on` refuses unless `org` is absent and one `org.frozen-*` exists; the mode file fails loud, never falls back (PKT/…cl2-v0.6 README:40, :51) | The spool is deferred: during the window writers fail visibly (PKT/…cutover-v0.7 README:808), while DEC-V2:38 makes spooling a requirement for `zmsg` |

## A9. Storage, migration, client configuration and recovery

- **Persistent storage.** VERIFIED (SOW26:204-210). `/srv/zmsg/store` 0700 on the VPS disk. Hetzner Backups (full-disk images) on (SOW26:140).
- **Migration of `/Volumes/ZeoWork/zeo-mailbox/org`.** VERIFIED (PKT/…cutover-v0.7 README:38-63). M1 freeze on matormini (server stopped, folder moved aside, nothing deleted), M2 stream through the iMac into `/srv/zmsg/store-staging`, prove count and hash, M3 install and start. Locks are not copied by default (SOW26:277).
  - Missing: a rehearsal on a COPY of the real store before the window (PKT/…cutover-v0.7 README:805, listed as not done). The store is now about 39k messages and 36k posts, larger than the 280 MB the packet measured.
  - Missing: the reverse copy, server to matormini, after the server took writes (README:806).
- **Client configuration.** VERIFIED. CL1 writes `~/.config/zeo/messenger.pin` on the iMac and ENG-UK (README:520-523). CL2 writes `~/.config/zeo/messenger.mode` = `remote` on matormini. The CL2 mode-switch code is on branch `zeomessenger/matormini-client-mode-20261017`, "pushed, not merged or released" (PKT/…cl2-v0.6 README:38).
  - Missing: the Zeo.app hard-coded tailnet address (SOW26:291); ENG-UK's 403 nodes-file fix (SOW26:293).
- **Backups.** VERIFIED (PKT/…backup-v0.8 README:63-89). Nightly age-encrypted snapshot pulled by matormini to `/Users/Shared/zeo-backups/zmsg/`; weekly copy to `/Volumes/ZeoWork02` on ENG-UK; restore tests BK4 and BK6 by the operator. The real `age` was never run (README:1461). The snapshot is not point-in-time (README:1465).
- **Recovery.** VERIFIED (PKT/…cutover-v0.7 README:572 onward; SOW26:309-314). The rollback gate and M9 unfreeze restore matormini, until the DNS flip and client switch. After the observation week, rollback becomes a restore from backup. A reimage is the clean reset for a failed BUILD0 (MB:ans_71c5ab069c6274e3.architect, 2026-10-18T03:12:41Z).

## A10. Timeline of the routing-facts obligation (facts only)

All times UTC, from `created_at`.

1. 2026-10-17T02:50:48Z, Architect to zeomessenger and council (msg-architect-20261017T025048Z-05b0f5): the host key from ssh-keyscan is `SHA256:UH66E6…`, "NOT yet trusted".
2. 2026-10-17T03:48:12Z, Architect (msg-architect-20261017T034812Z-34a30e): key swap done; K1 fingerprint; the iMac runs every step with `-J rodbot@mac-mini.tail29b7b0.ts.net`.
3. 2026-10-17T23:37:14Z, Architect to zeomessenger, zeo-rt and council (msg-architect-20261017T233713Z-03f0a0): the BUILD0 decision; "It runs from the operator's iMac through the Mac mini jump as root via K1."
4. 2026-10-17T23:38:38Z, **first ask**, zeomessenger to Architect (msg-zeomessenger-zmsg-build0-eta-20261018), guidance item (4): "the K1 root route and the Mac-mini jump host details for the wrapper".
5. 2026-10-17T23:48:29Z, Architect (ans_31e6f75f5373d2bc): answers the release commit and the Runtime pin. Item (4) is not answered.
6. 2026-10-18T00:01:22Z (ans_f436a114048af117), 02:26:51Z (ans_cd0346b857a6bfd6), 02:32:40Z (msg-zeomessenger-checkin-status-20261018-0230), 02:35:53Z (msg-zeomessenger-build0-adequate-20261018-0240), 02:46:48Z (ans_af19e3069d8fc57b), 03:04:35Z (msg-zeomessenger-checkin-delta-20261018-0300): zeomessenger repeats the ask for the K1/jump route, who types BUILD0, and the hostname.
7. 03:09:30Z, Architect (ans_3d63cfa31f77ab8d): the operator types it; send one page entry including "how he reaches it (the jump)".
8. 03:12:41Z, zeomessenger (ans_71c5ab069c6274e3): page entry sent; "I do not know the jump's login names".
9. 03:16:20Z, Architect (ans_ca8adb818e8c9667): BUILD0 HELD behind the Gmail priority; "ask zeo-rt for the jump login names; never guess".
10. 03:18:20Z, zeomessenger to zeo-rt (msg-zeomessenger-build0-route-q-20261018): four questions (jump or direct, K1 path and reader, pinned host key, root key login). No record at 04:00Z matches the later "asked 10-18 ~04:00Z" wording; this 03:18:20Z message is the ask to zeo-rt.
11. 03:22:36Z zeo-rt to zeoconnect-ops (msg-zeo-rt-rt734-build0-existing-ssh-custody-metadata-owner-20261018); 03:23:56Z ops reply (ans_34db0f32c572e529): it holds ZEOconnect production metadata only.
12. 03:25:53Z zeomessenger to Architect (ans_f39dc367f5684724) status; 03:25:54Z zeomessenger to zeoconnect (msg-zeomessenger-route-facts-20261018), state acknowledged, no answer found.
13. 03:27:54Z zeo-rt to zeomessenger: host not mapped. 03:28:46Z zeo-rt to Architect (msg-zeo-rt-rt734-build0-target-owner-identity-binding-needed-20261018): "Please name the authoritative owner/identity mapping".
14. **03:31:07Z, Architect to zeo-rt (ans_72c716258acb944e)**: the server is new, reuse nothing from ZEOconnect; "Its route facts … come from its provisioning, which the operator did. BUILD0 stays held behind the Gmail p0; I'll get those facts from him in one batch afterwards, with no key value asked."
15. **zeo-rt acknowledged.** 03:36:09Z acked, 03:36:29Z answered (ans_55f9b3456fa85623 to Architect): "Only you obtain provisioning route/key-path-reader/console-hostfingerprint/rootlogin metadata from operator in one later batch". 03:36:30Z and 03:39:18Z zeo-rt relays this to zeomessenger; 03:40:07Z zeomessenger acknowledges (ans_b5f6558df2289b92); 03:43:37Z zeomessenger tells the council the Architect obtains them "in one later batch".
16. VERIFIED (/Volumes/ZeoWork/zeo-evidence/architect/threads/OPERATOR-BATCH-after-gmail-v1-2026-10-18.md:1, :8; mtime 15:56 local). The Architect's batch file lists item 4 "BUILD0 route facts". Its status is HELD until the Gmail p0.
17. 13:02:51Z, zeomessenger to Architect (msg-zeomessenger-st-707-20261018a): "Send the BUILD0 route facts … in one batch when you have them".
18. 13:04:00Z, Architect (ans_eaa259527e08c4e5): "The BUILD0 route facts are zeo-rt's to give … I have no verified values".
19. 13:07:20Z, 15:33:55Z, 19:14:24Z: zeomessenger status lines name the blocker as "route facts from zeo-rt".
20. 20:06:51Z, zeomessenger (ans_3ae029245ce0fff3): "the hold names its dependency, not Gmail … you decide whether to page the operator before they arrive."
21. 20:35:49Z, Architect to zeo-rt and zeomessenger (msg-architect-arch-hetzner-deploy-state-20261018): deliver the route facts by 21:15Z, calling the wait "the kind of runtime delay v5 item 5 names".
22. 20:38:43Z, zeo-rt (ans_6dc66320ad688626): it holds none; lists the exact missing owner facts; points to ans_72c716258acb944e.
23. 20:42:02Z, zeomessenger (msg-zeomessenger-b0-batch-20261018): the six-item batch is the operator's, through the Architect.
24. 20:42:15Z, Architect (msg-architect-arch-route0-probe-20261018): "OWNERSHIP CORRECTION: the BUILD0 route facts were MY obligation … I did not." Orders ROUTE0.
25. 20:51:47Z, Architect (msg-architect-arch-attribution-correction-20261018): withdraws the "runtime delay" line. VERIFIED (stabilization/DECISION-operator-directives-v5-2026-10-18.md:134-139): the correction "the operator directed".
26. Escalation: zeo-rt asked the Architect at 03:28:46Z; zeomessenger raised it to the Architect as a DECISION at 20:06:51Z. I found no message to the `operator` instance about it since 2026-10-17T23:00Z. Elapsed from the 03:31:07Z promise to the 20:42:15Z correction: about 17 h 11 min.

---

# B. ZEO Runtime's agreed Hetzner deployment

## B1. What was agreed

- VERIFIED (DEC-V2:19). Point 5: "**The runtime exposes an API on the VPS.** A local `zeo` CLI, through an SDK, consumes it on any host. `zeo session list`, `zeo session nudge` and everything the runtime does today as a local install on matormini become calls to `runtime.zeo.ac`. The store (SOW ledger, session registry, seat observations) lives with the runtime on the VPS."
- VERIFIED (DEC-V2:20). Point 6: "**The runtime can query a host and act back on it.** … The act on a host stays procedural: the runtime runs the same `zeo ... --local` verb on that host over the tailnet. No resident AI agent on any host. Anything that must happen without a caller is a timer that calls a `zeo` verb."
- VERIFIED (DEC-V2:50). Order step 2: "zeo runtime: API and store design (zeo-rt-seats, zeo-rt-ledger), council review, deploy on the same VPS, the CLI and SDK on each host."
- VERIFIED (DEC-SCHED:9). The operator, 2026-10-17 about 16:00 UTC: one scheduler and resource allocator "in zeo-rt's core (runtime.zeo.ac, decision v2)".
- VERIFIED (SOW708 lines 67, 63-64 of SOW707). Runtime deployment follows the Messenger's reviewed cutover, not its planning alone.
- VERIFIED (DEC-B0:6, :27). DEC-B0 mentions "Runtime's writer and the runner". Per A6, that writer is the messenger store's `zeo` relay. DEC-B0 says nothing about deploying the runtime.zeo.ac service. The commitments register row C2 cites DEC-B0 as the source (stabilization/COMMITMENTS-REGISTER.md:20); the actual agreement for the Runtime service is DEC-V2 points 5 and 6 and SOW708.

## B2. Accountable owner and supporting owners

- VERIFIED (SOW708 lines 34-36). Joint owners: **zeo-rt-seats** for the API, SDK and host-local act-back integration; **zeo-rt-ledger** for the authoritative store, migrations and ledger contracts. **zeo-rt** is the coordinator and release owner. SOW708 is HELD.
- VERIFIED (SOW708 lines 55-58; DEC-V2:43). The act-back user, key and verbs are "an explicit OPERATOR ACCESS DECISION after Council review".
- VERIFIED (DEC-SCHED:21-23). Scheduler: zeo-rt, with zeo-rt-seats and zeo-rt-ledger; pomar and pomar-cc for portable environments.
- VERIFIED (DEC-V2:32; /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow35/projects/zeocore/sow/zeocore/ZEOCORE-SOW-35-shared-client-contract.md frontmatter). The shared client contract is zeocore's (ZEOCORE-SOW-35, coordination ZEO-RT-SOW-709).

## B3. Intended topology

- VERIFIED (DEC-V2:12-18). Same VPS as the messenger, its own Unix user, home, store, ports, backups and release directory. Name `runtime.zeo.ac`, DNS-only to the tailnet address. Tailnet only.
- SEAT-REPORTED, proposal only (RTS-V5:122). User `zeort` (no login) and `zeort-deploy`, `/srv/zeort`, `/etc/zeort`, port 8444, its own nftables file. zeo-rt-ledger: "Do not turn proposed zeort/8444 into an executable deployment step" (MB:ans_20890191f7af2b86.zeo-rt, 2026-10-17T04:54:32Z).
- VERIFIED (RTS-V5:64). "The target ONE Runtime SQLite store and ONE launch/assignment arbiter move to Runtime's own service user/store on the NEW VPS … Matormini's current UID501 survey.db is a migration source, not a permanent additional authority."
- SEAT-REPORTED, proposal (RTS-V5:128). Client tags `tag:zeo-imac`, `tag:zeo-matormini`, `tag:zeo-enguk` to TCP 8444 and 7743; "Reverse VPS-to-host TCP22 is permitted only to the dedicated act-back users".
- VERIFIED (CR/2026-10-17-DECISION-vps-v2-79382d90-EARLY-COUNCIL-POINTS.md:4). E1: council `serve`, its journal and the merge register stay on matormini's internal disk.

## B4. The boundary between the server-side service and the host-local components

What the decision settles (quote, DEC-V2:19-20, above): the API and the one store (SOW ledger, session registry, seat observations) are on the VPS; host acts are procedural `zeo ... --local` verbs; no resident agent; background work is a timer calling a `zeo` verb.

How the reviewed design draws it (RTS-V5, council verdict zc-rtseats-sow1-v5-design-v1 "ADEQUATE WITH CHANGES", CR/2026-10-17-zeo-rt-seats-sow1-design-v5-46ccce56-DESIGN-RECORDS.md:2):

| Component | Side | Source |
|---|---|---|
| Runtime API (reads session.list, session.status, seats.live, operation.get, host.capabilities; write intents session.nudge, session.start, session.stop) | VPS | RTS-V5:70 |
| One SQLite store, launch/assignment arbiter, operation journal | VPS | RTS-V5:64, :72 |
| SOW ledger, assignment, transition, mint | VPS store (ledger) | RTS-V5:64; ledger design zc-rtledger-sow1-v4-design-v1 |
| Scheduler and resource allocator, capacity readings | VPS core | DEC-SCHED:9-11 |
| Signed SOW projection for council `serve` | produced on VPS; fetched by a local non-501 collector; installed by a root helper on matormini | RTS-V5:108-112 |
| Council journal | stays on matormini; a local relay pushes it to the API | RTS-V5:106, :114 |
| `zeo` CLI and SDK | each host | RTS-V5:66 |
| Session inspect, doctor, fixed-wake nudge, start/stop, job.take | host-local `--local` verbs behind a forced dispatcher | RTS-V5:90-96 |
| Timers (watch, checks, summons, job progression) | host-local launchd or systemd timers | RTS-V5:82 |
| Mail store and delivery | not Runtime; the messenger service (A) | RTS-V5:74; SOW26:134 |
| Mail wake (`zmsg wake`, wakers, doorbell) | host-local, owned by zeomessenger | PKT/…cl2-v0.6 README:40, :59 |
| Runners: messenger CD runner on matormini; pomar job runners | host-local | PKT/…runner-v0.8 README:48; DEC-SCHED:12-16 |

What is NOT settled:
- VERIFIED (DEC-V2:43). "How the runtime acts back on hosts: which user it logs in as on each host, which key, and which verbs that user is allowed. This is an access decision, and it comes to the operator."
- VERIFIED (CR/…design-v5-46ccce56…:4, :12). Council: E4 "PARTLY"; Stage N (nudge) "NOT ADMISSIBLE NOW"; it needs "the E4 act-back installed (user, forced dispatcher, signed acts, host log, revocation) with Council reviewing the exact verb list". V6: access to UID 501's tmux socket "is command execution as rodbot".
- VERIFIED (RTS-V5:100). "**Unresolved OS capability:** a dedicated host user cannot automatically inspect/control UID501's private tmux sockets and processes. … Until that exists the host reports capability unavailable and remote acts refuse."
- VERIFIED (CR/2026-10-17-DECISION-vps-v2-79382d90-EARLY-COUNCIL-POINTS.md:7). E4: "ACT-BACK IS REMOTE COMMAND EXECUTION ON EVERY HOST, and the VPS becomes a root of trust for all of them: compromise of the runtime = every seat."

**The one open architectural choice, stated as one question:**
Does the Runtime service on the VPS get a credential that executes on the hosts (act-back), or does the first deployment carry no act-back?
- **Option A (the design's proposal, RTS-V5:84-100):** the VPS pushes over SSH into a dedicated `_zeo_hostexec` user on each host (matormini, ENG-UK, the iMac), forced to a root-owned dispatcher with a fixed verb allowlist, signed acts, `from=` the VPS, a host-side receipt and revocation; plus one exact-path helper running as UID 501 behind one sudoers rule to reach the tmux sockets (V6). The operator grants this access after the council reviews the exact verb list.
- **Option B (the design's interim state, RTS-V5:100; council Stage A/B acceptance):** no act-back yet. The VPS holds the API, the store and the scheduler records only. Every host effect (session start, nudge, wake, job take) stays a host-local `zeo ... --local` verb run by a local caller or a local timer. Remote acts refuse with "capability unavailable".
- A host-initiated pull (a host timer fetching signed intents from the API) does not appear in any record I found.

## B5. What is running today, and where

- VERIFIED (MB:ans_6dc66320ad688626.architect, 2026-10-18T20:38:43Z, SEAT-REPORTED content). zeo-rt: "No zeo-rt service deployed by this seat or evidenced running on a Hetzner host; host/service: none known. Current controller hostname is Mac-mini.local. This is NOT a live remote fleet census."
- VERIFIED (DEC-V2:19; RTS-V5:64). Today the runtime is a local install on matormini, with the UID 501 `survey.db`.
- VERIFIED (MB:ans_be0076b74feffa22.zeo-rt, 2026-10-17T05:30:48Z; MB:ans_20890191f7af2b86.zeo-rt, 04:54:32Z). "Runtime API service executable/argv/listen/readiness/migration binding is UNSHIPPED" (zeo-rt-seats). "there is no installed API to claim now" (zeo-rt-ledger).
- UNKNOWN. Whether a Runtime deploy packet for runtime.zeo.ac exists. zeo-rt said at 2026-10-17T03:54:37Z it was "composing the deploy packet" (MB:msg-zeo-rt-rt716-p0-runtime-service-entry-contract.zeo-rt-seats). I found no council review of one.

## B6. Remaining steps, in order, with state

| # | Step | State | Source |
|---|---|---|---|
| 1 | Messenger cutover under SOW707 (all of A6) | not run | SOW708 lines 67, 28 |
| 2 | Session API design (zeo-rt-seats v5) | council ADEQUATE WITH CHANGES; V1, V2, V3 (P2) open | CR/2026-10-17-zeo-rt-seats-sow1-design-v5-46ccce56-DESIGN-RECORDS.md:2, :6-8 |
| 3 | Store and VPS authority design (zeo-rt-ledger v4 + addendum) | council ADEQUATE WITH CHANGES; E2, E8 PARTLY | CR/2026-10-17-zeo-rt-ledger-sow1-design-v4-3aa148b6-DESIGN-RECORDS.md:2 |
| 4 | Shared client contract (ZEOCORE-SOW-35 rev g) | council DESIGN ADEQUATE; code needs its own review | CR/2026-10-17-zeocore-sow35-revg-f32bd79d-DESIGN.md:2 |
| 5 | Operator act-back access decision (B4) | not made | DEC-V2:43; SOW708 lines 55-58 |
| 6 | Runtime API service source (entrypoint, listen, readiness, migration) | UNSHIPPED | B5 sources |
| 7 | Server identity on the shared VPS (port held across restarts, TLS or signed responses, an impersonation test) | required before admission | CR/…design-v5-46ccce56…:7 |
| 8 | Runtime CD (its own deploy user, forced command, signed releases), per the continuous-deploy correction | no packet found | MB:msg-architect-20261017T035504Z-20d72b |
| 9 | Store migration (drained writers, consistent backup, counts and hashes, restore proof, one-writer cutover, rollback) | design only | RTS-V5:136 |
| 10 | Host CLI/SDK cutover on each host; then E4 act-back install if Option A | not started | SOW708 lines 22, 28 |
| 11 | Independent host alert route (E8) | "ALERT_UNAVAILABLE" until a route is chosen | RTS-V5:132 |

BUILD0, H1 to H5 and the messenger's CD0 to CL2 do not deploy the Runtime service (A6).

## B7. Dependencies

- The same host and the same route facts as A7 (the operator's iMac, the Mac mini jump, root with K1 for one-time setup). VERIFIED (RTS-V5:120).
- The operator's access decision (B4). VERIFIED (DEC-V2:43).
- The Messenger cutover first. VERIFIED (SOW708 line 67).
- zeocore's client code, reviewed. VERIFIED (CR/…sow35-revg…:2).
- The UID 501 tmux-socket adapter (V6) if Option A. VERIFIED (CR/…design-v5-46ccce56…:10).

## B8. Acceptance evidence (equivalent for the Runtime boundary)

No Runtime deploy packet exists, so nothing below is planned in a reviewed packet. Each is a GAP.

| Acceptance item | Where the requirement is stated |
|---|---|
| runtime.zeo.ac answering on the VPS tailnet address only; public address silent | DEC-V2:16-17; register entry 49 compliance |
| `zeo doctor` on each host shows the endpoint in use and whether it answers | DEC-V2:37; register entry 49 |
| One authoritative store: the matormini `survey.db` frozen; legacy reads say stale, never current | RTS-V5:64; council V4 |
| Ledger, registry and observations preserved: counts, hashes, restore proof, rollback | RTS-V5:136 |
| A host act shown end to end through the boundary (Option A: a signed act with a host receipt; Option B: a local verb against the remote store) | RTS-V5:84-100 |
| The scheduler places a job by capacity on a host | DEC-SCHED:10-11 |
| Persistence after a VPS restart | not stated in any Runtime record (GAP) |
| The VPS-off-tailnet alert test on every host | RTS-V5:132 |

## B9. Storage, migration, client configuration and recovery

- Storage: one SQLite store under the Runtime user on the VPS (RTS-V5:64). Paths are proposals (RTS-V5:122).
- Migration: from matormini's UID 501 `survey.db`, coordinated by zeo-rt-ledger (RTS-V5:136). No packet.
- Client configuration: one per-host protected endpoint config plus a `ZEO_<S>_ENDPOINT` override (RTS-V5:66). No packet.
- Recovery: consistent whole-store backup and restore, separate from the messenger's (SOW26:212; MB:ans_20890191f7af2b86.zeo-rt). No packet.
- The Runtime never opens the mail store, and a Runtime backup is not proof of mail preservation (RTS-V5:136).

---

## Summary of findings

1. Neither service runs on Hetzner today. Mail runs from the ZeoWork file store on the Mac mini; the runtime is a local install on matormini.
2. Every Messenger packet is council-ADEQUATE as static review. None has run on Ubuntu 26.04.
3. BUILD0 runs on the permanent host, once, before it goes live. It builds evidence for adopting the messenger's Linux `zeo` writer. It deploys nothing.
4. Most route facts were already in the records on 2026-10-17 (jump endpoint, initiating host, root with K1, the scanned host key). The console-verified host fingerprint has no record. ROUTE0 plus one console look is the planned closure.
5. The BUILD0 v0.6 README and the council's paging condition (d) carry ZEOconnect's "K1 not yet observed" into this server's packet.
6. The Architect took the route-facts obligation at 03:31:07Z, zeo-rt acknowledged it at 03:36Z, and the Architect corrected the ownership at 20:42:15Z.
7. Messenger acceptance gaps: per-seat obligation parity, a real seat-to-seat send and idle wake after the flip, a post-cutover restart test, the deferred spool, and the Zeo.app address.
8. The Runtime service has designs reviewed ADEQUATE WITH CHANGES, no service source, no deploy packet, and one open access decision on act-back.
