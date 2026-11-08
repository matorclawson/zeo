# Stage 3 install on zeo-internal-production-02: the sequence (v0.1, DRAFT index for the council)

**sow:** ZEOMESSENGER-SOW-26 / ZEO-RT-SOW-707. **What this is:** the ORDER and the pins of the already written packets that make stage 3 true ("services INSTALLED and RUNNING on zeo-internal-production-02 with a health readback, the restrictive firewall kept", Architect msg-architect-arch-op5-5-hetzner-deployed-20261019). It adds NO script. Every step below is an existing packet script, re-pinned to -02 by hosting-repin-02-v0.1 (argument `EXPECT_HOST=zeo-internal-production-02`, no script or hash changed). **Not claimed:** any step has run on -02; the host steps "never ran on Ubuntu 26.04" (hosting-packet-v0.9 README, "What is ready"); the council's verdicts are per packet and are not restated here.

## Precondition
BUILD0 run 3 has finished with an ATTESTABLE result and the wipe has PASSed (baseline restored). Nothing in this sequence starts before that: the hardening steps change the server (root policy, tailnet, firewall) that BUILD0 needs untouched. The BUILD result (artifacts and hashes) is reported on its own and is the INPUT of CD3 (the Linux `zmsgd`, `zmsg`, relay binaries to sign and push).

## The sequence (shortest path; operator pastes marked **OP**, council-reviewed packets only)
| # | Step | Packet / script | Who | Changes |
|---|---|---|---|---|
| 1 | ACL fragment + Tailscale key | hosting-packet-v0.9 `acl/acl-check.sh`, `acl/zmsg-host-acl-fragment.json`; cd-v0.9 ACL step | OP + zeoconnect (the policy is theirs) | tailnet policy only |
| 2 | K2 pin host key, prove K1 login | hosting-packet-v0.9 `stepK2-admin-login-check.sh` | OP (iMac) | pins host key; changes nothing on the server |
| 3 | V census: door clean, no surprise logins | `stepV-verify-clean.sh` | OP (iMac, through the jump host) | read only |
| 4 | 3p root key-only | `step3p-root-policy.sh` | OP | sshd policy |
| 5 | 3a join the tailnet | `step3a-tailscale-join.sh` | OP | tailscale up |
| 6 | 3d host firewall | `step3d-host-firewall.sh` | OP (from a tailnet session) | firewall |
| 7 | V again, then P restart check, then R public readback | `stepV-verify-clean.sh`, `stepP-post-boot-check.sh`, `stepR-public-readback.sh` | OP | closes temporary port 22; proves silence from two places |
| 8 | CD0 service users on the Mac mini | cd-v0.9 `cd0-runner-users.sh` | OP (sudo) | two users and keys on the mini |
| 9 | CD1 trust chain on the server | `cd1-server-install.sh` | OP (iMac) | users, gate, one root helper, signer, deploy key |
| 10 | CD1b pin server host key for the deployer | `cd1b-hostkey.sh` | OP (mini) | known_hosts |
| 11 | CD3 sign and push the FIRST release by hand (emergency path, replaces the runner packet RN0-RN2) | `sign-release.sh`, `cd3-push-release.sh` | OP + Architect (signing) | releases dir; input = the BUILD0 artifacts |
| 12 | CD2 the messenger service | `cd2-service.sh` | OP (iMac) | service units; service running |
| 13 | HEALTH READBACK | `zmsg doctor` against -02 from the Mac mini over the tailnet and the local socket; prints RESULT | OP or me | read only |

What stage 3 does NOT include (stays stage 5, behind the Architect's proofs): the store move (`move*`), DNS, client cutover, backups (backup-v0.9), the runner packet.

## Pins (sha256, from the cleared SHA256SUMS; recomputed by the council before use)
hosting-packet-cd-v0.9: cd0 `32ff7958...`, cd1 `1600b9cd...`, cd1b `f741fe4d...`, cd2 `fa975492...`, cd3 `fcc4bc2f...`, sign-release `fb55647d...`, remote-run `690506aa...`. hosting-packet-v0.9: stepK2 `62b1e931...`, stepV `d13b194c...`, step3p `725d8283...`, step3a `a37c5cfc...`, step3d `26ecca55...`, stepP `ccbe9635...`, stepR `a4257c71...`. (Full hashes: the SHA256SUMS in each folder.)

## Honest forecast (the Architect's target is "running by 06:30Z")
Thirteen steps, eleven of them operator pastes with a Terminal session each, one of them waiting on zeoconnect's ACL, several never run on Ubuntu 26.04 (each fails closed). Run 3 has not started (the reset launch was refused by the permission layer and waits on the operator). 06:30Z is not credible unless the operator is continuously available from run 3 onward; a realistic claim is "running" the same day if each step passes first time, and the first failure moves it. I will not claim a time I cannot defend. The bottleneck is the operator's attendance, not the scripts.

## Needs the operator (so the Architect can put it on his page in advance)
The reset and run 3 launch (permission), the ACL/Tailscale key, steps 2 to 12 as pastes, and the signing of the first release. Stage 5 (cutover) additionally needs the proofs the Architect named (backup and restore, reconnect with no lost or duplicated operations).
