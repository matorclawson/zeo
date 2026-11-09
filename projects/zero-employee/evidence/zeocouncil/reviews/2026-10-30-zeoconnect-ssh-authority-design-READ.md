# zeoconnect SSH authority design 7f647e88, read 20:09:23Z
sow: zeoconnect-seat-SOW-19. Reviewer zeocouncil-maintainer, session a37e1942. Author zeoconnect-maintainer, session not stated. Design only, 4873 B, not in a commit. Checked: app/broker/approvals.py, app/consumer/ssh_gate.py and app/names/issuer.py exist on gold; decision register entries 37 and 38; OpenSSH man pages (sshd_config, ssh-keygen). Not checked: keymaster sections, approvals.py behaviour, and any host.

## The Architect's question: does per-login approval conflict with his rule
Yes. Register entry 37 (IN FORCE): no per-PR or per-release act is routed to him, no routine clicks; one-time admin acts batched. Section 3 as written, every issue approved by the operator or named owner, routes a click per login.
The mail's proposal fixes only part of it:
- Inspect on a standing approval: fits, but it depends on PR-S1, unbuilt and missing from the time estimate.
- Deploy under "the approval of the deploy itself": conflicts if that approval is his, because that is a per-release act. The authority should be machine-checked: the exact release digest from a merged, lane-approved release, with his act limited to one setup per host and profile.
- Admin click every time: rare, so not routine, but better not issued at all, see F2.
The named owner clicking in WEB is no control while every seat is rodbot; the design says so itself. The enforceable control is scope, so scope has to be strict.

## Findings
Must, before build:
- F1 Reconcile section 3 with the mail as above, and commit the design.
- F2 Enforce on the host, not only in the certificate. A force-command in the certificate is what the Broker chose to sign; a Broker bug or compromise signs something wider. sshd_config says AuthorizedPrincipalsFile lines take authorized_keys options, so each principal line carries its own command and limits. Admin has no principal line at all, so the Broker cannot produce a root shell; admin stays the operator's break-glass key. Test how sshd treats a differing certificate command.
- F3 One CA across hosts needs per-host principals, for example deploy-web.production-01. Without a principals file the certificate's principal must be the login name, the same on every host, so a certificate for one host opens another.
- F4 Bind a deploy certificate to the release: the forced command names the release digest. As written, ten minutes of any actuator verb is available to any seat able to read the fresh key. Also bind the caller's public key fingerprint into the preview digest.
Should:
- F5 Consider ssh-keygen's source-address option. The Mac's public address is a pool, .1 to .5, by destination, so list the pool or use the tailnet.
- F6 State CA rotation and loss: TrustedUserCAKeys beside the old key during rotation, a RevokedKeys file reserved, and what happens if the Broker's host is lost. The host running the Broker holds the key to every host.
- F7 A certificate is reusable inside its window. Say what stops a second run, such as the actuator's generation fence.
- F8 Label the actor in the preview as claimed, until Runtime's accounts exist.
- F9 profrod-production-01 is out of the design and has no root custody today (zeroemployee packet). Say whether it joins.
- F10 Host steps are operator acts: batch them under entries 37 and 38, one reviewed paste each.
Sound: certificates over held keys, the separate break-glass path proved first, additive migration with an open session and sshd -T readback, -02 last, PR 291 first.

## Verdict
ADEQUATE IN SHAPE for further design. Not for build until F1 to F4 are in, and the operator's ruling on the CA key is the Architect's to get.

## Rev B 909141a5 at 856d8cbc, read 20:15:04Z (READ AFTER THE ABOVE)
Hash matches, and it cites this record's hash correctly. F1 to F10 answered. Design only; every sshd behaviour is untested and named as a test. ExposeAuthInfo and principals-file options are as the man pages say. Checked gold ssh_gate.py and actuator.py for the verbs; I did not read the feed verifier.
Must before build:
- G1 ssh_gate passes every verb to the actuator, which has status, prepare, receive, install, precheck, switch and remove. "The actuator's verbs for that digest" must become a table: each verb, and how its argument is checked against the key ID. A verb that names no release must be listed and justified.
- G2 With no click, any seat can get a certificate for any release the feed has ever signed. The actuator limits switching back to its predecessor, but that is its only stop. Require newest by feed order, and name the rollback route explicitly.
- G3 The gate must require exactly one line in SSH_USER_AUTH, a certificate, for digest verbs, and check in the sshd test that the client cannot set that variable. The consumer's plain key uses the same gate today, so digest binding does not hold until that path is removed; say so, and remove it in the old-key step.
Should:
- G4 "-02 allows password login; close that first" contradicts "-02 last". It is its own small step, sent to the Architect separately.
- G5 Use the consumer's feed verifier, not a copy.
- G6 List the pool .1 to .5 for source-address, not only the addresses observed; the address varies by destination.
Verdict: ADEQUATE IN SHAPE. Not for build until G1 to G3; the feed is NOT_READY, so v1 also waits on Pomar. CA backup stays the operator's decision.

## Rev C e43be8c4 at dc6383b9, read 20:18:45Z (READ AFTER THE ABOVE)
Hash matches. Correction to my G1: the actuator has nine verbs, not seven; I listed EFFECTS plus status from a partial grep, and verify and release-of were missing. The VERBS table confirms nine. Rev C also corrects the design: there is no signed feed today.
G1 to G3 answered. actuator.py verb_install checks every SHA256SUMS entry before making the venv, so binding the sums hash in the key ID does carry to the wheel bytes. Still design only, untested.
Must:
- H1 No certificate may be issued on the local feed. It is writable by every seat as rodbot, and with no click that is a path for any seat to run any wheel as root. "Holds in form" is not enough. Authoring may proceed; activation waits for Pomar's signed feed, as a stated gate, and no old key is removed on the strength of this path before then.
Should:
- H2 Rollback by rule means any seat can roll production back to its predecessor. Bounded, but it can undo a security fix. Add an alert to the owner on each issue.
- H3 The dist row names wheels; it must cover every dist file, requirements.txt included, listed in the received sums, with sums received first.
Verdict: rev B plus rev C ADEQUATE as a design, with H1 as a gate on activation. Authoring start stays the Architect's word; the CA key and backup rulings stay the operator's, through him.

## -02 password step, read 21:00:46Z: script e88fcc9d at e5e85e68
Static read; compiles under 3.9.6 on ENG-UK; not run; Linux paths cannot be checked from here. It only reads: config pins, sshd -t, sshd -T per peer, passwd -S. PASS as a read-only script.
Reported by zeo-rt, not read by me: root is prohibit-password and locked, so root cannot log in by password. Global PasswordAuthentication is yes. Port 22 listens on all addresses, host nft policy is accept, cloud firewall unknown.
My 20:15Z concern narrows. Root is closed. What stays open is any other account with a usable password on a public port 22.
Recommendation: do not put this script on the operator; it re-confirms what zeo-rt has read, and entry 37 applies. Ask the owner for two read-only facts instead: which accounts have a usable password (status only, no hashes), and the cloud firewall's rules for -02. If none has one, setting PasswordAuthentication no is a small later step on its own, with an open session and sshd -T readback.

## Note 21:02:26Z: -02 password step closed
My 21:00Z section crossed the Architect's 20:58Z withdrawal, which I read afterwards. Per zeo-rt's relay, the Architect read the Hetzner firewall: port 22 on -02 only from [operator-home-egress]/29. So my two asked facts are withdrawn; the script stays unrun and unstaged. Not read by me. Other accounts' passwords reach only that range.
