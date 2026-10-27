---
sow: zbs
n: 142
rev: 2
created: 2026-10-27
updated: 2026-10-27
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
restaufwand: 1
lifecycle: HANDOVER
title: "Ecamm port follow: the studio finds Ecamm's new Remote Control port itself, so a new port no longer needs a studio restart"
requested_by: "the operator via the Architect: msg-architect-20261027T131917Z-acf19d (during the 27 Oct class: 'Ecamm is on port 63490, not 55677'), msg-architect-20261027T143950Z-05b80c point 6 (make the Ecamm connection survive Ecamm's changing port without a restart)"
authority: "the Architect's approval with three conditions: ans_e1a3e61a32250358 (2026-10-27T14:44Z); the fork rule; one PR per project; the live-session rule (no studio restart during a class)"
charter: "ZBS charter rev 3, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-135-itam-1015-class-always-on-agent-checkpoint.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio (engine: server/ecamm.ts), via the fork matorclawson"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-142/
last_host: Mac-mini
issue_first: false
done_when: "see DoD below"
roles:
  producer: "the engine change (server/ecamm.ts, server/ecamm.test.ts)"
  consumer: "the studio on ENG-UK (its start line gains ECAMM_SCAN_HOST), the operator's Ecamm Live"
---

# ZBS-SOW-142: Ecamm port follow

## Why
Ecamm Live picks a new Remote Control port at every launch (26 Oct and 27 Oct: 55677, then 63490). Bonjour does not cross the tailnet, so the studio on ENG-UK takes the host and port from its process environment (ECAMM_HOST), and every new port needed a studio restart. On 27 Oct the studio sat on 55677 while Ecamm listened on 63490, Ecamm showed 'unreachable' through the class, and a restart during a class is forbidden by the live-session rule.

## The change (engine, server/ecamm.ts)
ECAMM_SCAN_HOST=<host>: the bridge finds the port itself. It tries the port saved in data/ecamm-host.json (one GET), else it connects to the dynamic range 49152-65535 of that ONE host (ECAMM_SCAN_PORTS narrows it) and keeps the open port that answers Ecamm's own getConnectionStatus with Allowed, Denied, Pending or Not Found. Conditions of the Architect: scan only while the studio is NOT connected, at most once per 30 s (ECAMM_SCAN_EVERY_MS), never a range of hosts, one log line per scan (milliseconds, open ports, port found). ECAMM_HOST keeps its meaning (pinned) and wins when set. The probe is one GET per open port with the studio's own client headers; nothing is changed in Ecamm.

## Definition of done
1. Engine PR from the fork matorclawson to gold, first body line 'sow: zbs-SOW-142', the full engine gate (make verify) passed at the exact head with HEAD, DIRTY, EXIT and the log sha256 in the body; the council reviews, the Architect signs, zeomerger merges (merge commit only). Not deployed before the merge.
2. The test of the change is part of the class dress rehearsal on 28 Oct after the merge: the studio restarts once with ECAMM_SCAN_HOST=100.97.168.76 (one prepared line for the operator, since the seat harness refuses restarts), then he quits and relaunches Ecamm and zbs reports the reconnect time. Not during a class.
3. The Architect's side question: whether Ecamm's own Remote Control has a fixed-port setting; if it has, it is the simpler path and the PR is dropped.

## Progress 2026-10-27 (rev 2)
- The code is in the work repo, not in this record: engine PR https://github.com/rodriveracom/dt-broadcastingstudio/pull/145 (fork matorclawson, branch zbs/ecamm-follow-port, first body line 'sow: zbs-SOW-142'), current head c345e04ac4777a28d8d1a2b3771989bc25926c5d (first head d9cf09fa639c41923dffb343326a0db2018f15d2). No code is carried in this evidence folder (the Architect's rule).
- Council read of d9cf09fa: CHANGES, one P2 (the probe sent the studio's persistent EcammLive-UUID to every open port) and two P3 (clamp ECAMM_SCAN_PORTS; exact reply shape). Fixed in c345e04a: the probe sends no Ecamm headers and identifies Ecamm only by an exact JSON array of one permission word (measured on the operator's Ecamm 2026-10-27: ["Not Found"], no client listed); the real headers go only to the identified port; the port range is clamped by parseScanPorts. 17 of 17 tests in server/ecamm.test.ts pass on ENG-UK, including decoys that never receive the studio's UUID.
- Full engine gate (make verify, ENG-UK, content input a worktree at the CONTENT.lock pin efe18da1 from the local object store, no download):
  - d9cf09fa: HEAD d9cf09fa639c41923dffb343326a0db2018f15d2, DIRTY 0, EXIT 0, 14:48:39Z to 14:50:07Z, log sha256 f68c8e7c103e83dd88657ba981696723408fcbb5f45e4f9bbc75657244c8179e (a first attempt failed in 1 s, no content input set).
  - c345e04a: attempts 1 and 2 EXIT 2 on one unrelated timing flake (server/publish/zeoconnect.test.ts waits 80 ms for a spawned node process; it also failed once in two runs of npm test at d9cf09fa); attempt 3 HEAD c345e04ac4777a28d8d1a2b3771989bc25926c5d, DIRTY 0, EXIT 0, 15:08:40Z to 15:10:07Z, log sha256 684b233e4d80ecb58a8ed4a1dd34193a96d6311f8cfeaf2321b941bbdda6f132. All logs are in the evidence folder with SHA256SUMS.
- Ecamm documentation: the Remote Control support page (support.ecamm.com/en/articles/6931454) does not mention a port number, a fixed or configurable port, or Bonjour; a web search found no documented fixed-port setting.
- The studio on ENG-UK is untouched: it still runs with ECAMM_HOST=...:55677.

## Open points for the Architect
- PR 145 awaits the council's delta read and the Architect's signature; the studio restart with ECAMM_SCAN_HOST=100.97.168.76 is one prepared line for the operator at the 28 Oct dress rehearsal, after the merge.
