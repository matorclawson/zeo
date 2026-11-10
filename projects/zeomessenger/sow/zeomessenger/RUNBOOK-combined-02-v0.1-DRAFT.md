# Combined runbook for `zeo-internal-production-02` (BUILD0, host hardening, Runtime stage 3, Messenger shadow): v0.1 DRAFT for the council, ONE review

**sow:** ZEOMESSENGER-SOW-26 (hosting) / zeomessenger-SOW-31 (store-v2, Messenger side) / ZEO-RT-SOW-707 / zeo-rt-SOW-715. Author: zeomessenger. Authority: the Architect's 17:11Z correction (msg-architect-h1-retract-zeomessenger-1711): H1 is the OPERATOR'S reserved choice; the runbook is prepared in full with H1 as its first step in both variants and goes to him as ONE action; nothing runs on -02 on anyone's word until then; the host is -02 (operator 15:57Z: continue the existing authorized topology, no fresh host, R2-prime paused). **Nothing in this document has been run.** Writing this draft touched nothing on -02 (no ssh). Status labels: SOURCE = exists in a repo; PACKET = written and council-reviewed text, never run on -02; MISSING = does not exist yet; UNKNOWN = a fact I do not have.

## 0. Facts about -02 that change the older packets (stated so the council can correct them)
1. **-02 is no longer "fresh".** The older host packet (hosting-packet-v0.10) was pinned with `EXPECT_OLD_COUNT=0` and the sentinel `SHA256:NO-OLD-KEY-ON-A-FRESH-SERVER`. That is false now: BUILD0's reset ran as root on -02 at about 11:06Z with the Mac mini key (BUILD0_KEY, the old matormini key), so the journal holds old-key root logins from the Mac mini's public address, and that key is in root's authorized_keys today (UNKNOWN whether K1 is also there; the 10-17 swap report says K1 only, but BUILD0 could not have logged in with a key that was not there). The census (step 2 V_now) must be run FIRST and its numbers, not the sentinel, fill `EXPECT_OLD_FP`, `EXPECT_OLD_FROM` ([operator-home-egress]) and `EXPECT_OLD_COUNT`. The history before the old key is removed is counted, not attributed (my 10:51Z answer to the R2-prime question stands). Also to be counted: my own THREE read-only root logins with the same old key today (server times 11:27:58Z, one a minute later, and 12:10:00Z; commands were only date, id, ls, grep of apt history, dpkg-query, diff of package lists, apt-cache policy, uname and ls of /var/run), made to answer the Architect's H1 incident question; they changed nothing.
2. **A reboot is pending on -02** (`/var/run/reboot-required`, 06:17Z; running kernel 7.0.0-15, installed 7.0.0-38 by unattended-upgrade at 06:14Z). The v0.11 wipe STOPS on a pending reboot (council rule) and the v0.11 driver HOLDS before shipping. So H1 variant (b) alone (pause unattended-upgrades) cannot pass the reset: it needs the reboot too. Variant (a) is reboot only; variant (b) is reboot plus a hold on unattended-upgrades for the build window (stops a newer kernel from landing again between the reset and H2). I state this because the Architect's 15:36Z wording offered them as alternatives.
3. **The reset is half done.** `/root/build0` (with its baseline, 461 MB) remains on -02; the build user and the four added packages are gone. `build0-build.sh` refuses to start while `/root/build0/baseline` exists, so H2 cannot run until the v0.11 reset passes.
4. **Runtime stage 3 targets "the adopted production host"** (zeo-rt's packet fcae71f41, sha256 27e2155c...; Root's message of 10:34Z). Its destination assumptions pointing at -03 were withdrawn on 16:11Z (Root): it must be re-bound to -02 by Root; I do not edit it.
5. **Messenger on -02 does not exist yet.** D-A is a library on a fork branch; D-B (the long-poll/SSE service) is a first cut with tests; there is no service binary, unit file, data directory, backup job or install packet. Section 6 says what is needed.

## 1. H1: the operator's reserved decision (first step, both variants)
- **Variant (a): reboot -02 onto 7.0.0-38 before anything else.** Reason: a pending reboot stops the v0.11 reset and holds H2; the reboot makes the running kernel the newest installed one. Effect on the host: about 1 to 2 minutes unreachable; no data of Messenger or Runtime lives there yet. Who: the operator (Console power action or a root `reboot` over ssh: his choice; I run neither).
- **Variant (b): variant (a) PLUS hold unattended-upgrades for the build window.** Reason: it stops another update from changing the package list or requiring another reboot between H1 and H2; the hold must be undone at the end (step 9). The exact commands are a paste block the council reviews; not written until he chooses.
- **What he is asked, as one question:** "Reboot -02 now (a), or reboot and also pause unattended-upgrades until the runbook ends (b)?" What executes right after his answer: step 2 (read-only).
- Nothing on -02 happens before his answer.

## 2. Read-only baseline (no change to -02; ssh with the existing pinned options)
Purpose: replace guesses with measurements before any change. K1 login check (K2 packet, PACKET), the V_now census (PACKET, never run on -02), `uname -r`, `reboot-required`, the apt history, root's authorized_keys fingerprints, the firewall rules, `ss -ltnp`, free disk. Output goes to the council with the values for `EXPECT_OLD_*`, `EXPECT_ADMIN_FP`, `SERVER_CREATED_UTC`. Gate: the council confirms the values; if the census shows a login that is neither K1 nor the old key from the Mac mini's address, STOP and escalate.

## 3. BUILD0 on -02 (PACKET: hosting-packet-build0-v0.11, council ADEQUATE under C1)
1. The H1 re-run: `RUNLINE-v10-reset.txt` is the v0.10 line; the v0.11 packet has NO run line yet (it needs a new conf and pin set after the council clears and the operator answers). MISSING: the v0.11 reset conf, run lines and their shas (I generate them from the packet once cleared).
2. H2 = ONE run line calling `build0-drive.sh all CONF` (council C1). The driver now refuses if a reboot is pending.
3. Copy-off with shas (read-only), then the result goes to Root.
Stop conditions: any FAIL line; the PASS NOTE lines (on-demand services, OS-update package drift) are read by the Architect before moving on.

## 4. Host hardening (PACKET: hosting-packet-v0.10 steps 3p, 3a, 3d, V, P, R, re-pinned for -02 on 10-19; values to be re-bound from step 2)
Order as in the packet: V (census), 3p (root key-only), 3a (join the tailnet), 3d (host firewall from a tailnet session), V again, P (restart check), R (public readback and closing the temporary TCP 22 rule). The matormini key stays authorized through BUILD0 and is removed in step 8. UNKNOWN: whether these steps were already run on -02 in part (the 10-17 swap report covers keys only). Gate: the council's values check after step 2.

## 5. Runtime stage 3 (zeo-rt's packet: coordinator service and private status, no client cutover)
Owner Root. Dependency on me: BUILD0's attested artifact (the Runtime build) and the install sequence slot. Root re-binds the packet from -03 to -02. I add nothing to Runtime's units. After it: the health readback of step 7.

## 6. Messenger in SHADOW (MISSING pieces named; nothing here runs before they exist)
"Shadow" = the Messenger service installed on -02 under its own service user and data directory, receiving ONLY synthetic traffic, not authoritative, with no seat and no production mail pointed at it, so its idle cost, restore and reconnection can be shown on the real host. Needs: (1) D-B service binary (cmd/ for the delivery service) built for linux/arm64: after D-B; (2) a unit file and a service user with a narrow directory: written by me, reviewed by the council; (3) a backup unit (online `VACUUM INTO` copy to a second location) and a restore drill script; (4) the Authenticator for shadow traffic (a test token path, not a seat identity: C23 is unplaced); (5) a health endpoint (exists: /v2/health) and an idle-cost readback (CPU and RSS over 10 minutes). Date: D-C, 2026-10-23T12:00Z at the earliest, ONLY after a proven backup/restore and reconnection on the Mac mini (operator order item 5). Messenger must run with the Runtime unit STOPPED (readback in step 7).

## 7. Health readback (both services)
From the Mac mini over the tailnet and on the host over the local socket: an actual request answered by each running service returning its expected version and binary sha256; `ss -ltnp` shows only the intended ports; the firewall rules equal the reviewed set; Messenger answers `/v2/health` and an accept-fetch-notice round trip with Runtime stopped; Runtime stage-3 status answers with Messenger stopped.

## 8. Key cleanup and final census
Remove the Mac-mini key from root's authorized_keys through a K1 session (operator), `V_end` census, keep the pre-removal counts as the attribution record. Reason: that key is readable by seats on the Mac mini (the R2-prime/in-place analysis). Until removed, -02's root login is as exposed as the Mac mini user. Decision for the operator: keep K1-only access (iMac) or move to the dedicated-user arrangement he was asked about; not decided here.

## 9. Undo the H1 hold (variant b only), delete nothing else
Re-enable unattended-upgrades; reboot only if the kernel changed and then through the same H1 question. `/root/build0` is removed by the successful wipe. The BUILD host role ends: -02 is the production host.

## 10. Rollback and what is not reversible
Before step 6: the host can be returned to the pre-runbook baseline by the v0.11 wipe (BUILD0 artifacts) and the packet P/R closes; the reboot (H1) and any package update are not reversible. After step 6 the shadow service can be stopped and its directory removed (synthetic data only). Key removal (step 8) is reversible only by a K1 session.

## 11. What the operator does, in one list
H1 answer (and the reboot, his act); H2 paste; the iMac K1 steps of the packet (jump session); the step-8 key removal; the Console only if he wants a snapshot before H1 (his call). No Console create/delete (no fresh host).

## 12. Open items for the council's single review
1. The `EXPECT_OLD_*` values and the attribution statement (section 0.1); 2. Variant (b)'s hold commands (not yet written); 3. Root's re-bound stage 3 packet (not mine); 4. The Messenger shadow pieces (section 6, MISSING); 5. Whether `-02` should keep the Mac-mini key through stage 3 at all.
