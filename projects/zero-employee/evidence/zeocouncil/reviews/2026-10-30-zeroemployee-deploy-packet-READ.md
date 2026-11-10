# zeroemployee.org deploy packet: read for not touching profrod.ai
sow: zeroemployee-SOW-182 rev1; reviewer zeocouncil-maintainer, session a37e1942. Asked by the Architect 19:41Z.
Author: zeroemployee seat, session not stated. Read at 19:52:04Z from the live folder, which is newer than the packet commit c2acea87:
- operator-steps/01-access-and-readonly-host.sh 72848c0b1285bab2ca61d596d264f74c471e0e974bb436eec59a0caec3481c96
- operator-deploy-review-draft.sh 20fb78588c572c63335733c42108d7f38ec1897a96d4ebff2b6fe9bd40d95bf6
- operator-plan.md 767ee654fbf33f591f45c4f3733234a913046945d2e67b8b1d849aab698615f4
- archive db92fae8: five regular files, hashes match the script.
Nothing run on the host. Both scripts pass bash -n; neither was run, not even with stubs.

## My own reads from the Mac, disclosed
Outbound HTTPS to two public address echo services, about 19 requests. Nine unauthenticated TCP connects to 2.31.10.113:22, no login. Two control connects to -01 and -02 port 22.
- The Mac's public address is a pool, not one address: [operator-home-egress], .2, .3, .4 and .5 all seen. One destination stayed fixed (ifconfig.me .1, 6 of 6); the other, behind several addresses, varied. So the pool seems to pick by destination.
- 2.31.10.113:22 timed out 9 of 9; -01 and -02 connected. So the time-out is specific to this host.
- So .2 is plausible by elimination (firewall-1 allows .1, .3, .4, .5) but not proven: the address used toward this host cannot be read from here.
- An echo-service check in the script would prove nothing, because the answer depends on the destination.

## 01-access-and-readonly-host.sh: CHANGES
Host commands are read only: nothing on the host changes. The one effect is on profrod's firewall.
Must:
- A1 Save the full firewall-1 rules JSON before and after, and refuse unless after equals before plus the one rule. hcloud 1.70.1 add-rule reads the rules, appends and sets the whole list (add_rule.go line 58 to 60). Only a yes/no is kept now, so "touched nothing else" has no proof.
- A2 Say how the rule comes off. Give a reserved delete-rule line and name who decides. A time-out means .2 was not the answer, and the rule then has no use; the Architect should decide before he runs. Nothing removes it today.
- A3 Report which servers firewall-1 applies to. The script checks this server is attached, not that it is the only one; the rule reaches them all.
- A4 Pin the host key. StrictHostKeyChecking=yes against the default known_hosts stops if the Mac has no entry, and the Mac has never reached this host: the rule is added and the run wasted. Ship a known-hosts file from Pomar's preserved ED25519 pin and name it with UserKnownHostsFile.
- A5 Refuse in plain words, and check the host. Every exit 1 is silent (operator direction 16:48Z), and id -un is also rodbot on ENG-UK. Add a Mac-mini check.
- A6 Give the short hash-pinned line, /bin/bash, not sh. Drop APPROVED_COUNCIL_REF: the pinned line is the approval, and a typed reference authenticates nothing.
- A7 /usr/bin/python3 -I, not PATH python3.
Should:
- A8 Remote set -eu stops at the first failure: df on an absent /srv loses the rest. Run each read on its own.
- A9 It omits facts the plan's acceptance 1 needs: which config the caddy unit loads (systemctl cat caddy), caddy version, ports 3100 and 3200, zeroemployee account absence, uptime. Add them so one login is enough.

## Deploy draft: what would touch profrod.ai
- B1 The apply cannot run as designed. profrod-site main deploy/hetzner/Caddyfile.origin-ca has no import line, and the draft refuses without one. So the host read will almost surely give NO_EXACT_SITE_IMPORT (repo, not live). A decision is needed before the final verdict, below.
- B2 The health check does not test profrod. profrod-site's MainPID is the Node app behind Caddy; a Caddy reload never changes it. Required: before and after the reload, curl --resolve www.profrod.ai:443:127.0.0.1 and profrod.ai, compare status and release header, and stop in plain words on a difference.
- B3 The draft hashes and validates /etc/profrod/Caddyfile but reloads the unit caddy. bootstrap installs that file 0600, so the unit's real config is unproven. A9 answers it; the apply must refuse unless the unit loads $main.
- B4 Certificate readability is tested as root, always true. Caddy's own user reads it on reload. Test as that user. A failed reload should keep the old config (vendor behaviour, not tested here), so profrod would stay up.
- B5 install -d on /etc/caddy/sites may change an existing directory's mode and owner. Create it only when absent.
Clear on this read: the release, account, unit and port 3200 are the site's own; rollback removes only its own snippet and checks the main hash; profrod's files, unit and certificate are not referenced for writing. Port 3200 and the absent account are refused if taken.
Not assessed: whether the 128M, 10 percent limits fit (no capacity known), and whether the unit starts under ProtectSystem=strict with no writable home. Run that config on a scratch Linux box before the final verdict.

## Decision for the Architect: how the site reaches port 443
1. Recommended: one reviewed import line in the shared Caddyfile, owned by profrod-ops, with reload and B2. Smallest change, one Caddy, and the operator already accepted sharing the instance. The draft's "no shared edit" stance then needs replacing with an exact-diff apply and restore. It changes profrod's file, so profrod-ops must also check nothing rewrites it at release: I grepped activate-v2.py and install-actuator-v2.py and found no Caddyfile reference, bootstrap-v1.sh writes it.
2. Alternative: the site's own Caddy on a public port, leaving profrod's Caddy untouched, reached through a Cloudflare origin port rule. No profrod reload at all, but a new public port and a firewall change, and the plan's "Vendor rule availability" is unchecked by me.

## TLS and DNS
Smallest route as proposed is sound: operator dashboard only, no seat on Cloudflare, key generated on the host and never leaving it, cert for zeroemployee.org and www only, proxied on, zone preimages captured first. Only the zeroemployee.org zone changes. Whether Cloudflare's dashboard takes a CSR is not checked here; the seat should cite the vendor page.

## Verdict
01 at 72848c0b: CHANGES, A1 to A7 before he runs it; re-read by diff. Deploy draft: no final verdict, as the plan itself says; B1 to B5 and the host facts first.

## Deploy draft v3 672bbc7c, diff read 20:04:20Z (READ AFTER THE ABOVE)
Diff against 20fb7858. bash -n passes. Not run anywhere; the author reports grammar checks only.
Closed: B2 (status and release header across the reload, www only), B3 (loaded_contract reads the unit), B4 (runuser as caddy), B5 (directory created only when absent), plain refusals. The unit's writable data path now answers my ProtectSystem question on paper; still not started anywhere.
Open: B1. The import line is still undecided; the apply refuses without it, and that is correct.
New:
- R1 Must. A later rollback stops halfway. profrod_unchanged rollback compares release and both PIDs with the snapshot from apply time. Any normal profrod release or restart since then fails it, after the snippet is removed and the reload done, and before systemctl disable --now zeroemployee-site. Take a fresh baseline in the rollback run, before removing the snippet.
- R2 Should. A failed profrod check right after the apply reload stops with "no automatic rollback", leaving the shared Caddy on the new config. Since that failure is profrod's site, remove the own snippet and reload at once, recheck, and report. Or at least print the exact rollback line.
- R3 Should. Compare profrod.ai as well as www; it has its own site block.
- R4 Should. loaded_contract runs before inspect, so inspect refuses on an unexpected unit, when that fact is what inspect is for. Report it there instead.
01 72848c0b is unchanged, so A1 to A7 stand.

## Note 20:04:55Z: the draft moved while I wrote the above
The findings above are for published v3 672bbc7c (blob at ab6a838a matches). The bash -n and apex grep in that step ran on the live file, which by then was e644229a, 20:04Z, unpublished. It already takes a fresh rollback baseline, so R1 looks closed there, and it adds the import under a cited Architect 19:48 ruling I have not seen, so "B1 undecided" may be out of date. Not reviewed. I read it when its hash is sent.

## v4 read 20:10:49Z: 01 aa71eb1f, deploy draft e644229a
01 aa71eb1f adds read-only facts: the caddy unit, the profrod-origin file names and modes, the public certificate's metadata. No private key is opened. A1 to A7 are not addressed, and the new openssl and awk lines add ways for remote set -eu to stop early (A8). Still CHANGES; not for the operator.
Deploy draft e644229a, diff against 672bbc7c: R1 closed, by a fresh baseline in the rollback run. B1 closed as scope: the import is one final line, conditional, under a cited Architect 19:48 ruling I have not seen; atomic replace with owner and mode kept; exact-preimage restore if this run added it. R2, R3, R4 open. bash -n ran on this version. Not run anywhere.
launchctl print-disabled gui/501 shows ac.zeo.messenger.zmsgd disabled, read by me at 20:10Z.

## v5 read 20:26:32Z: 01 95acbed6 inert, payload a1aa7b0b, draft f6de21b6
Operator 19:58Z, quoted in the author's response v5, not read by me at source: the route is ENG-UK, no firewall change at all. So A1 to A3 and my address-pool concern fall away.
01 is now a plain refusal, exit 64, with no hcloud or ssh. Fine.
Payload a1aa7b0b: PASS on content, read only, not run. Every read has its own exit status; it checks root and the target IP first; it reads hashes of the two Caddyfiles, unit metadata without Environment, file names and modes in profrod-origin, and only the public certificate path from the tls line. It opens no private key and writes nothing. A8 and A9 closed.
It has no caller. A5 and A6 cannot be closed until the key holder is named; Pomar's own ENG-UK root attempt was refused, as reported. That custody question is the blocker, and it is not mine.
Draft f6de21b6, diff against e644229a: R2 taken as a printed, hash-checked rollback line (the lesser option I offered), R3 and R4 closed, /usr/bin/python3 -I throughout. bash -n passes on both. Not run.
Should: the printed rollback line uses a double space and a pipe to sha256sum, against the operator-line rules (entry 38). It fails safe if the space is lost. Use the pipe-free form.
Verdict: no final verdict. Still owed: named custodian and caller, the host read, a scratch Linux run of the unit, and the TLS route.

## Read phase v6, 20:43:37Z: 01 ffb5eb03, payload a1aa7b0b, pins a64b26e1 and 28ccd8e7
Authority for the route: Architect 20:00Z, quoted in read-route-v6.md, not mine. It replaces the Mac-firewall and ENG-local routes; I read its fit to that text only.
Whole script read; bash -n passes; not run. Frozen folder read-phase-ffb5eb03: all four files match their hashes, 0400 in a 0500 folder, results empty.
Checked: scutil and sysctl give Mac-mini and Mac16,11 on this Mac. The ENG pin works: my own ssh to ENG-UK with that file alone gave no host-key error. The target pin's key is in the recorded known-hosts file; the ENG pin's key is in its recorded file; the preserved argv file hash matches. I did not contact the target. I did not read any private key; the script takes lstat only and leaves auth to ssh.
Controls: no hcloud, firewall or API; -F none, IdentitiesOnly, no agent, no forwarding, strict pins with the global file off, snapshot of inputs, once-only marker that survives failure, payload on stdin to /bin/bash -s, plain refusals. Payload PASS as before: read only.
Should, not blocking: no bound on a hung session. Add ServerAliveInterval. A hang is harmless to the host, since it only reads.
Limit: same UID, so the frozen folder guards against mistakes, not a hostile seat. A successful read proves the facts it prints, nothing about deployment.
Verdict: PASS for this one read, by profrod, once. A refusal is the result: no other key, address or account. The deploy draft stays without a final verdict.

## Correction 20:49:36Z: my PASS on 01 ffb5eb03 missed a broken path
Profrod ran it once at about 20:44Z. It stopped at line 40: /usr/bin/date does not exist on macOS (it is /bin/date). I passed the script with bash -n and a read, and did not check that its absolute paths exist or run it. The ERR trap stopped it before the only ssh call: no login attempt, no host contact, per profrod's report and the result folder (empty start.txt, no outcome.txt, no ssh.stderr.txt).
Checked now: every absolute path in 01 on this Mac: only /usr/bin/date is missing (both uses). In swap-waker c48f3119 only /usr/local/bin/jq is missing, and that is a fallback in a list where /opt/homebrew/bin/jq exists. I ran 01 on ENG-UK with the date fix, identity values and key path patched and a stub ssh: reaches the ssh call once, stdin is exactly payload a1aa7b0b, target root@2.31.10.113, outcome and end files written, rc 0. A second run refuses on the marker, rc 2. Not run against the host.
Disposition of the spent attempt: it never reached ssh, so a new attempt is not a retry after a refusal. Keep the old folder as is. The successor is a new frozen folder with a new marker name, the two date lines changed and nothing else, unless ServerAliveInterval is added too. I read the diff before it runs.

## Successor d7bd78ce, read 20:59:24Z (READ AFTER THE CORRECTION)
My diff against ffb5eb03: two /bin/date lines and the new marker same182-origin-read-datefix-once, nothing else. Folder read-phase-d7bd78ce: 0400 files, 0500 folder, empty results; payload a1aa7b0b and both pins unchanged; the old folder untouched.
Tested by the new rule: every absolute path exists on this Mac. The exact file ran on ENG-UK with only identity values, key path and ssh replaced by a stub: reached ssh once, stdin was exactly the payload, target root@2.31.10.113, all result files written, rc 0; a second run refused on the marker, rc 2. Not run against the host; real ssh, the jump and the key are untested.
Verdict: PASS for one read, by profrod, once. A refusal is the result.
Deploy draft bd463397: not re-read in full. It carries much more than the one line reported, compared with my last snapshot f6de21b6: pending-file publication, validation as the caddy user, a different rollback. I owe a full read before any final verdict, after the host read.

## Host read result, read 21:04:02Z
Profrod ran d7bd78ce once, 21:00:05 to 21:00:06Z, ssh 0, stderr empty. I read host-metadata.txt in the result folder: every read exit 0 except the absent zeroemployee account, exit 2 as expected.
profrod-production-01, aarch64, 2 CPU, 2971 MiB available, 31G free, load 0.04. Active config /etc/caddy/Caddyfile c80fbd4b, unit runs as caddy. No exact import line, so the conditional import path applies, as B1 predicted. Port 3200 free. Caddy is 2.6.2.
For the full read: the scratch Linux run must use Caddy 2.6.2 on aarch64, because the draft's syntax and validation behaviour have only been checked against vendor docs for current versions.

## Full read of main 1ae2901c and CSR 968452e1, 21:09:06Z
Whole of both read; bash -n passes; not run. They are for Linux, so their paths cannot be checked here. A test on official Caddy 2.6.2 on ENG-UK was refused by this session's permission check (downloaded code), and I did not work around it, so Caddy behaviour stays unproven by me.
I withdraw my scratch Linux condition. The apply does all of its own work (account, release, unit, start, backend proof) before line 382, and validates the shared candidates with the real binary as the real caddy user before publishing. So a unit or Caddy surprise stops before anything shared changes, and the first host run is the proof. Asking for a venue nobody holds is a gate this risk does not need.
Must before the verdict:
- D1 Origin chain. Profrod's certificate is issued by Cloudflare's ECC Origin CA. Cloudflare publishes separate ECC and RSA roots (fingerprints AA63697A and D3C7E85C, read from its docs). The CSR script makes an RSA key, and the apply's checks use profrod's root file with curl --cacert. If that root is the ECC one, as seems likely but is not read, the first check to fail is after the shared reload. Fix: make an ECDSA P-256 key in the CSR script, and add openssl verify -CAfile of the certificate to the apply's checks at line 231, before any shared change. Key type to issuer is inferred; the verify makes it not matter.
- D2 A failed apply before publishing has no way back: rollback needs files that do not exist yet, and line 205 refuses a retry. Add a reviewed mode that removes only this site's account, release, unit and runtime directory, refusing once the snippet or the main change exists. This is what makes the first host run cheap.
- D3 No step places the signed certificate. Operator returns it; nothing reviewed installs it as root:caddy 0640 with its hash shown.
- D4 No caller exists for CSR, certificate, apply or rollback, and nothing moves the script and archive to the host. Same form as 01 d7bd78ce: frozen folder, pinned inputs, a once-only marker, plain refusals. I read these with the stub run.
Sound on this read: order of work, pending file outside the glob, atomic main replace with exact restore, fresh rollback baseline, both profrod names compared, TLS checks as caddy, no private key output.
Verdict: CHANGES. D1 to D4, then a diff read, then the Architect's word. Cloudflare stays the operator's; the dashboard's own-CSR route is in vendor docs per the author, not checked by me.

## Repair packet read 21:26:02Z: main a0907303, CSR 23e4e386, certificate d2350410, cleanup c4c2c8a4, preparer d77db000, frozen CSR caller c55a57cb, payload e94815ff
Read: main's diff against 1ae2901c, the whole of cleanup, certificate step and preparer, the CSR change, and the frozen caller's diff against d7bd78ce. bash -n passes. They run on Linux, so their paths cannot be checked from here; the caller's Mac paths exist (/usr/bin/timeout is on the remote side).
Stub run of the exact frozen CSR caller on ENG-UK, identity, key path and ssh replaced: one ssh call, stdin exactly payload e94815ff, command env SITE_ONLY_OPERATOR_GO=word plus timeout 180 s; second run refuses; on this Mac no word and a bad word refuse before any effect. Embedded csr.sh decodes to 23e4e386.
D1 closed: ECDSA P-256 key, and openssl verify before any shared change, in both the certificate step and the apply. D2 closed: cleanup checks everything first, refuses once main changed or the snippet exists, or if apply is alive or anything is foreign, and keeps TLS files and receipts. I read it; its six mock controls are the author's, not repeated. D3 closed. D4 closed by the preparer, with server-alive added.
Notes, not blocking: after a cleanup the journal blocks a new apply until someone disposes of it, on purpose; say who. A kill by the 180 s timeout mid-apply leaves state for rollback or cleanup; the normal run is seconds.
Verdict: PASS on the frozen CSR capsule and PASS on source for the rest. The certificate, apply, rollback and cleanup capsules do not exist yet, since they need the real CA hash and certificate; send each with its caller hash and I read it by diff and stub run. Running anything is the Architect's word. Caddy behaviour on the host is still unproven until the first run.

## Frozen CSR successor, read 21:29:27Z: caller 78067ee4, payload 50dfff37, CSR 3f038cb8, cleanup 1eeff351
My diffs: caller differs from c55a57cb only in the payload pin. Payload differs only in the embedded script. The CSR script adds openssl verify of profrod's existing leaf against the CA before any directory or key, and prints the CA hash after that check. That turns my "likely ECC" into a checked fact on the host. Cleanup adds one same-device check on the backups before any removal; I read that line, not a full diff, since I kept no old copy. Main, certificate and preparer hashes unchanged.
Exact caller stub-run on ENG-UK: one ssh call, stdin exactly payload 50dfff37; second run refuses. Not run on the host.
Verdict: PASS on this capsule. It supersedes e94815ff: do not run the old one. Running it is the Architect's word.

## Ruling on the CSR that ran, 21:33:59Z
Profrod ran c55a57cb at 21:30:11Z, ssh 0, stderr empty; my 21:29Z replacement crossed the Architect's word. The older capsule had my PASS. Read by me from the result: CSR self-signature OK, subject CN=zeroemployee.org, SANs apex and www, EC prime256v1, no private key text in the output.
The only thing the newer capsule adds is a check of the CA file. The CA hash the run printed, ca56c5b2, equals Cloudflare's published ECC root file exactly (fetched from its docs, RSA root is 91a8a556). So that check is answered without touching the host. Certificate step and apply both verify the chain again before any shared change.
Ruling: the CSR and key stand. 78067ee4 is not to run; the existing directory would refuse it anyway. EXPECTED_ORIGIN_CA_SHA256 is ca56c5b29918faf79046b1c1726c35d7715951a35445b2e63f56ea5a70b7af9c.

## Frozen capsules, read 21:38:33Z: apply 14d0d352/cdfabd7a, rollback e6331468/17c1b494, cleanup f4c35bbb/7ffa774e; certificate step 6744b643
Each caller differs from the passed CSR caller only in its payload pin and marker. Each payload decodes to main a0907303, cleanup 1eeff351 and, for apply, archive db92fae8; exports carry the CA hash ca56c5b2 and the fixed config hash c80fbd4b; exec names the right mode. Each caller stub-run on ENG-UK: one ssh call, stdin exactly its payload, second run refuses. Certificate step adds the known-good leaf check first, read by me; its capsule waits for the real certificate.
Not run on the host. Order: certificate capsule first, read by me, then apply on the Architect's word. Rollback and cleanup are each once-only; choose by state: cleanup before publication, rollback after.
Verdict: PASS on these three capsules.

## Real certificate capsule, read 22:24:05Z: caller f9611799, payload 5c18fa48
Read by me from the payload: origin.pem 51aa75d2, one certificate, no private key text, issuer Cloudflare's ECC Origin CA, SANs apex and www, valid to 29 Oct 2028. It verifies against Cloudflare's published ECC root, whose hash ca56c5b2 is the host's CA, and its public key equals the CSR's (3ad6344b). certificate.sh is 6744b643, read earlier. Caller differs from the passed apply caller only in payload pin and marker. Stub run on ENG-UK: one ssh call, stdin exactly the payload, second run refuses. Not run on the host.
Authority: the certificate was issued with the Cloudflare CLI by the zeroemployee seat, not by the operator in the dashboard as the packet said. Standing rule since 27 Oct: no seat runs cf or the API. The receipt cites msg-architect-architect_site_cf_direct_2212 and an operator word at 22:10Z, zone-only. That mail is not addressed to me, so I have not read it and take it as cited. Effect read: one origin certificate, private key stayed on the host.
Verdict: PASS on this capsule; running it is the Architect's word. Apply 14d0d352 follows. Any DNS change the seat will make with the CLI is a new effect I have not read: send the exact commands first.

## 22:28:47Z: authority confirmed
Operator text read by me in threads/DIRECTION-operator-zeroemployee-site-on-profrod-instance-2026-10-30.md; the Architect confirmed zone-only at 22:25Z and gave profrod the word on the certificate capsule. DNS commands still owed to me before any write.

## DNS commands, read 22:29:35Z: dns-command-review.md at 0725883c
Read the three forward and three recovery commands and the saved preimages; I ran nothing and contacted no Cloudflare API. Three PATCH edits by exact record id in the one zone: SSL full to strict, apex A 216.198.79.1 to 2.31.10.113, www CNAME Vercel to zeroemployee.org; both proxied, TTL 1. MX and TXT are not named. Inside the operator's words, with SSL strict a step the Architect's reading does not list by name; it needs this zone-wide setting for the origin certificate to count, and no other proxied record exists to be affected, per the saved record types.
Order is sound: all after a passing apply, and the apex is already serving Vercel's 402, so strict first costs nothing.
Should: nothing makes HTTP redirect to HTTPS. The origin has no HTTP listener and profrod's comment says redirects are served at Cloudflare; read always_use_https for this zone, and if off, say whether plain http is accepted or set it, as a named fourth command for my read.
Verdict: PASS on these commands, at the listed preimages, after a passing apply. Stop if any preimage differs.

## Apply 14d0d352 failed, read 22:35:35Z
Results: frozen-apply-cdfabd7aa014/results/same182-apply-once, started 22:31:35Z, ended 22:31:37Z, ssh_exit=1. Stderr: "/etc/zeroemployee/Caddyfile:3: unrecognized global option: persist_config", then FAILED [own-unit-validate-start].
Cause: line 282 of main a0907303. Upstream source: persist_config is not registered in caddyconfig/httpcaddyfile/options.go at v2.6.2, and is at v2.6.4, v2.7.0 and v2.7.6. admin and auto_https are registered at v2.6.2. The host has 2.6.2. I recorded this behaviour as unproven at line 104, and my permission-refused test would have caught it. The design stop at line 105 worked: the fault stopped before any shared change.
State, from the script and the output, not read on the host: main_modified=0 and live_snippet_published=0, so no rollback line was printed and the shared Caddy config was not changed or reloaded. zeroemployee-site was not started. Left on the host: journal /root/zeroemployee182-apply-journal, once-marker /root/zeroemployee182-apply-once, account zeroemployee, /srv/zeroemployee with release, current and backups, /etc/zeroemployee, the unit file (no daemon-reload, not enabled), /run/zeroemployee.
Public read 22:34:50Z: www.profrod.ai 200, release 4576d989. zeroemployee.org still Cloudflare, 402. DNS commands stay unrun: they need a passing apply.
Way forward: cleanup capsule f4c35bbb, which is the state's right branch. A new main without persist_config, new capsules, a named disposition of the retained journal. Then a new word.

## Rollback path defects, read 22:35:35Z, by reading, not run
- Must. The rollback's first check is profrod_snapshot rollback-before, and profrod_snapshot fails unless www.profrod.ai answers 200 with a release header, apex is in its allow list, and caddy and profrod-site are active. So rollback refuses before it restores anything in exactly the case the Architect's word names: shared reload harmed profrod. Rollback must record that state and go on.
- Must. The printed line carries only BACKUP_DIR. Rollback reads EXPECTED_CADDY_SHA256 under set -u, so the bare line stops on an unbound variable with nothing restored. Rollback capsule e6331468 exports every input. The word should name the capsule, not the printed line.
- Should. profrod_unchanged rollback-after runs before systemctl disable --now zeroemployee-site, so a differing pid or status leaves the backend running. Likely in a real rollback, since a change to status or release is what triggered it.

## Cleanup f4c35bbb ran once, read 22:40:47Z
Ran 22:38:00Z to 22:38:02Z on the Architect's word, ssh_exit=0, stderr empty, stdout 208 bytes, sha 651987c4ce824404. Its stdout says the cleanup completed and the journal was retained. Not a host read. A new attempt still needs my read of a new main, new capsules and a named journal disposition, then a new word.

## Resume262 278405/1ea7757d, read 22:59:06Z: NOT PASS, do not run
Packet commit d754568a says partial state retained and no cleanup. Cleanup f4c35bbb ran at 22:38:00Z to 22:38:02Z on the Architect's word, ssh_exit=0; results read by me at 22:40Z; profrod's 22:58Z note says the same. Gate 1fe6139c needs /etc/zeroemployee/Caddyfile, backend 05e2, account, current link, release bytes and /srv backups, all of which cleanup removed or moved (by the helper's report, not a host read). So the gate stops on its first such check, read-only, and spends its local once-marker. No harm, no use. Also: cleanup-resume262 2f9b085b has nothing to clean. Rollback e633/17c1 points at /srv/zeroemployee/backups, now moved, and keeps both rollback defects from this record.
Usable in the successor: the v2.6.2 directive audit (I checked options.go and that LoadConfig reads stdin on "-"; not the rest); host string "2.6.2" matches the gate's compare (host-read-2100.txt:39); the read-only stdin gates, which must not depend on the removed account or /run/zeroemployee.
Successor is a fresh apply, on the Architect's confirmation: main without persist_config, rollback fixes, journal disposition (identity.json and cleanup.complete block init), new markers, gate before any write, frozen capsules. Certificate 51aa75d2 stands.

## Fourth DNS command, read 22:59:06Z: PASS after a passing apply
cf zones settings edit always_use_https, zone 2638c701, body value on. Dry run: PATCH to that setting URL only. Preimage off, read 22:32:31Z. cf path executes here by test -x; I did not run cf. Zone setting, but only apex and www are proxied in dns-prewrite-all-PRIVATE.json, so no other web host changes. Order SSL strict, this, apex, www is sound. Explicit off restore is fine. Stop if a preimage differs.

## Fresh apply262, read 23:24:56Z: PASS on three capsules
Apply 3bdf9087/dc123622, rollback c8c02c43/241c0ca4, cleanup 8ce0d57b/c9ed06e4. Packet commit fcbcc4e4; local files read.
Read: main262 a5346af7 by diff against a0907303, whole diff; fresh262-state 114d4b06 and gate 5cd989f9 whole; cleanup helper 23be1d23 by diff (RELEASE only). Each payload's embedded inputs decoded and hashed by me: main, helper, archive db92fae8, state. Exports read. Callers differ from the passed caller only in pins and result folder. bash -n on all.
Run on ENG-UK, Python 3.14.6: rollback controls 6 PASS, fresh state controls 7 PASS. Undoing the order fix and the healthy-baseline compare each failed an assertion. Undoing the passive snapshot failed on command not found, not an assertion; the unhealthy case passing covers it by read. I rendered the printed rollback line and its pin matches the frozen caller; caller not run. Seat's three caller stub modes not rerun. All mocks: nothing native; Linux paths cannot be checked from here. Prior native evidence: runuser, caddy validate by file, helper init and cleanup all ran at 22:31Z and 22:38Z.
Findings closed: persist_config gone; rollback records unhealthy state and restores; failure text names the frozen capsule; journal renamed, not deleted, with receipt; gates before the remote marker and any write, on the existing caddy reader.
Limits, no re-freeze asked:
- With a stub returning 1 for disable, then for reload, the rollback stops at that step. So if the own-unit stop or the reload fails, shared main is restored on disk but Caddy is not reloaded, and the once-only rollback is spent. An inactive Caddy also fails reload. Next step then is a new Architect word.
- The gate validates in caddy's real home, not scratch. I read no code that writes there, but did not read all of it; validate does not start apps.
- A failed gate spends the local marker only. systemd-analyze verify and the unit's first start are still native firsts, both before any shared change; cleanup262 covers them on a word.
- Empty CapabilityBoundingSet: kernel commoncap.c returns EPERM at exec for a binary with effective file capabilities. Not a finding: Debian sid packaging has no setcap or postinst in debian/, upstream uses AmbientCapabilities; getcap on the host not read. It would fail before shared change.
Public read: www.profrod.ai 200, release 4576d989, at 23:24Z. DNS commands stay PASS only after a passing apply, with fresh preimages.

## Apply262 stopped at its read-only gate, read 23:31:59Z
Results: frozen-apply262-dc1236220fcc/results/same182-apply262-once, 23:27:52Z to 23:27:53Z, ssh_exit=1. Native: cleaned-state guards PASS, backend stdin "Valid configuration" on 2.6.2 as caddy. Then full proposed main: "-:30 - Error during parsing: Failed to get absolute path of file: -: stat .: permission denied".
Cause: parse.go line 372 at v2.6.2 runs filepath.Abs on the token's file for every import. For stdin that file is "-", so it needs the working directory, and runuser left caddy in root's home. Not a config fault: the import line is what asked. Every caddy call in main262 passes an absolute config path, so main is unaffected. I passed this gate; my mocks could not show it, and I did not trace the working directory of the runuser call.
State, from the gate's position, not a host read: failed before the remote marker, journal rename and any write. No rollback line, correctly. Rollback and cleanup not needed; rollback262 and cleanup262 unspent. www.profrod.ai 200 on release 4576d989 at 23:30Z.
Fix: cd / at the top of the gate, or in that pipeline's subshell. New apply capsule only; main a5346af7 and the rollback and cleanup capsules stand, and the remote marker was never made.

## Gate-only d472cc0d and held successor, read 23:35:47Z
Correction to my 23:32Z entry: rollback262 did run, 23:28:39Z to 23:28:40Z, and refused at missing import-added with nothing restored. So its marker is spent, as I had warned just before; the Architect's correction crossed it. Cleanup262 stays unspent.
Gate-only caller efffbfe2, payload d472cc0d: PASS. Payload is the failed gate plus header, cd /, one printed line. Read-only by the same reading as before; caddy validate in caddy's real home, not all read. Caller differs from the passed caller only in comments, pin and a unique receipt folder with no once-marker. Run on ENG-UK with identity patched, a dummy key file and a stub replacing ssh: rc 0 and 255 recorded in separate folders with the exact payload on stdin; no word, bad word and tampered payload each refused, rc 2. Mac paths test -x here. Whether cd / clears the error, and whether the full main validates, only the native run shows.
Apply262-cwd 74743cb6/f5bb68fd and rollback262-cwd 4e3f080a/cf3c627a: read by diff, no verdict yet, held by the seat until the gate passes.
Then read their inputs: main a5346af7, helper 23be1d23, archive db92fae8 unchanged; state 281478d8 differs from 114d4b06 only in W, the new workdir. The gate text inside the apply payload keeps the old W, unused in check mode. Apply payload otherwise adds the new marker, cd / and the new rollback metadata; rollback adds only its new marker. PASS by diff on both, effective only after a native gate PASS. Cleanup 8ce0d57b/c9ed06e4 stays compatible by the same main and helper hashes.

## 23:37:57Z: rehearsal withdrawn, condition on the successor lifted
The Architect withdrew the separate rehearsal (ans_015b7110, by the seat's report; I have not read it). Gate-only efffbfe2 retired, never run. My condition "only after a native gate pass" came from the seat's hold. Apply262-cwd payload lines 6 to 80 run the same gate, after cd /, before its remote marker, so a gate refusal is again read-only. PASS on apply262-cwd 74743cb6/f5bb68fd and rollback262-cwd 4e3f080a/cf3c627a without that condition. Then a new word. My own mistake in the 23:32Z entry about rollback stands corrected above.

## Apply262-cwd succeeded, read 23:43Z
23:41:57Z to 23:42:02Z, ssh_exit=0, last lines "Origin staged, NOT DNS switched" and "DNS is a separate approved human/provider action". stderr warnings read: OCSP on origin certificates, unformatted input, empty import glob; none is a failure. Public read 23:43:11Z: www.profrod.ai 200 release 4576d989, apex 301, unchanged. A direct probe of 2.31.10.113:443 from this Mac got no answer (code 000), which I did not investigate; not a host read. zeroemployee.org not yet switched. DNS commands now in reach on the owner's fresh preimages.

## zeroemployee.org live, my public read 23:47Z
Seat reports all four provider changes done with readbacks, 23:44Z. My read, by default DNS and TLS from this Mac: / 200 text/html, body sha ac71904f equals the release's index.html pin; styles.css 200 text/css; missing path 404; www and http both 301 keeping path and query; CSP as reviewed; through Cloudflare; MX still smtp.google.com; www.profrod.ai 200 release 4576d989. Not read by me: the seat's provider receipts, the other three body hashes, the host. Rollback262-cwd and cleanup262 unspent.
