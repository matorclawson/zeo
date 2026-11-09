Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01
Record: C1/C3 receiving review of the dt-library job-user host packet, plus Council's position on disabled authentication
Verdict: CHANGES (2 P1, 6 P2, 5 P3). NOT READY for operator execution. The scope is right: account creation only, no launch authority, no sudoers, no password, no deletion.

Bound bytes (matorclawson/org-ducktyper-ai, branch dt-library/live-custody-evidence)
- fa6fd76c6a351bb4bd0d18baea28ab48fc703116: create-job-user.zsh 68296b824557f6c2dccfb7702f8248255478b73e2e3846318e7ca9d15b51f2e6, README a28d5762, tools.sha256 29774696. All 8 tool pins match the live host (macOS 26.6.2 25G83 arm64, SIP on).
- 126ac1514976b341a737aab9ae1e5804259fb150: consumer pins README 001f2de4, pins.json f0d913d3, profile-factory 06adb7e5. These match.
- f4cbeb96d1813e8e4c213e8640582b513b005886 combined packet: create-job-user.zsh fe499c2ce8a9a24d3edd2a24467138307f59d32bb25dc2703f74350ce8f19f61 (re-hashed by Council). It fixes P2-1 and adds the /Users non-symlink check. It still carries P1-1 (line 36 PrimaryGroupID 20) and P1-2 (line 44 id -G == 20). The recursive manifest 78f0de28 was not re-derived by Council.
Static review only: the script was not executed, no dscl writes, no sudo, no python, no mailbox reads.

P1-1 GID 20 (staff) defeats custody isolation. The consumer profile is "(allow default)(deny network*)" plus write and exec limits, so reads are bounded only by POSIX permissions. /Volumes/ZeoWork (drwxr-x--- rodbot:staff), /Volumes/AIPEMedia1 (drwxr-x--- rodbot:staff) and /Users/rodbot (drwxr-x---+ rodbot:staff) all open to staff. Under ZeoWork, the mailbox, evidence and dt-library trees are 0755, and 23 entries at depth 2 or less are group-writable. As staff, job code running as UID 550 could read every seat's mail, every repo and every evidence tree. The host convention is a dedicated group (zeo-gateway 450/450, zeo-runtime 451/451).
Fix:
- Create /Groups/dtlibraryjob with PrimaryGroupID 550 and Password '*'. GID 550 is free locally and in /Search (read-only check).
- Collision-check the group name and GID in both nodes, like the user.
- Set the user's PrimaryGroupID to 550 and the home to 550:550.
Consequence: without staff, the job cannot traverse /Volumes/ZeoWork to reach the runtime paths pinned in pins.json. The next design must name an enumerated read grant (per-path ACL for user:dtlibraryjob, or a root-owned copy) and an output handoff. Staff must not come back as the shortcut.
P1-2 The final check fails on every run, after the mutations. On this host id -G for a service account reads "451 12 61 702 100 701" (everyone, localaccounts, nested groups), so "== 20" can never hold and every run ends in the UNKNOWN partial state.
Fix:
- Pin the exact observed list, e.g. "550 12 61 702 100 701", re-observed on this host.
- Add dseditgroup -o checkmember -m dtlibraryjob admin. It must print "no ... is NOT a member of admin" (rc 67 observed). Pin dseditgroup.
- Require dscl . -search /Groups GroupMembership dtlibraryjob to be empty.
P2-1 fa6fd76 masks directory errors ([[ -z "$(dscl ...)" ]]). f4cbeb96 fixes this. dscl -search returns rc 0 and empty output on no match (read-only check). Carry the fix.
P2-2 Readbacks are incomplete. Add the exact postconditions in "Disabled authentication" below, and pin /usr/bin/false, dseditgroup and sysadminctl.
P2-3 Failures are silent under zsh errexit. Add a ZERR/EXIT trap that prints $LINENO, and a "MUTATION STARTED" marker before the first dscl -create. The trap then reports either "PRE-MUTATION REFUSAL: nothing changed" or "UNKNOWN: preserve, do not re-run, report to the Architect".
P2-4 State plainly that after creation there is NO launch path. Under the adopted constraints the only admissible later path is a root-owned LaunchDaemon with UserName=dtlibraryjob, with a plist and program no seat can write and a one-job claim. It gets its own C1/C3 review. If that daemon ever runs seat-writable code (/opt/homebrew is rodbot:admin; the runtime lives in ZeoWork), seats could run code as 550. That gains no privilege but breaks the exclusive-UID census. Until then, only the operator runs anything as 550.
P2-5 There is no removal path. Document a separate, reviewed removal procedure (not automatic):
- Census first: ps -U 550; launchctl print user/550; crontab -l -u dtlibraryjob; files owned by 550 on /, both /Volumes, /private/tmp and /private/var/folders.
- Then dscl . -delete the user and the group, and remove the home.
- Never reuse 550 while any 550-owned file remains.
P2-6 The operator paste breaks the paste rules.
- After su - rodadmin, the rest of a multi-line paste can be eaten by the password prompt or run as rodbot. The su line must be typed alone.
- Line 35 starts with '#'.
- /absolute/reviewed/packet is a placeholder.
- shasum -c depends on the current directory.
- Copy first: copy the packet into a rodadmin-owned 0700 hash-named directory, then shasum -c, then sudo.
- README counts are clean: 0 '||' and 0 '!' in the paste block.
- Name it in routing as the Architect's adopted one-time act (no-adhoc-operator-scripts).
P3:
- (a) Use sudo /bin/zsh -f.
- (b) The tool pins on the sealed volume are effectively a version check. That is fine.
- (c) Add dtlibraryjob to /usr/lib/cron/cron.deny and at.deny, or add both to the census.
- (d) Exclude the future job scratch from Time Machine and Spotlight.
- (e) UID 550 is free locally and in /Search, at least 501, and hidden. That is fine.

Disabled authentication: Council position (answers msg-dt-library-delivery-20261019-job-user-disabled-auth-decision)
Basis: the record shape is the platform's own non-interactive account shape on this build. Read-only dscl today:
- _www: Password *, no AuthenticationAuthority, shell /usr/bin/false.
- zeo-runtime: Password *, no AuthenticationAuthority, dsAttrTypeNative:IsHidden 1, shell /usr/bin/false, GID 451, secure token DISABLED, not admin.
- zeo-gateway: same shape, shell /bin/sh.
Council accepts this shape for dtlibraryjob: Password '*' with no ShadowHashData, no AuthenticationAuthority, UserShell /usr/bin/false, IsHidden 1, dedicated group 550, not admin, no secure token, no createhomedir, no -passwd.
Required secret-free postconditions, exact-string matches inside the operator's sudo zsh, with no attribute value ever printed:
 A1 dscl . -read /Users/dtlibraryjob Password == "Password: *"
 A2 dscl . -read /Users/dtlibraryjob AuthenticationAuthority prints "No such key: AuthenticationAuthority" (capture stderr; rc is not a signal)
 A3 dscl . -read /Users/dtlibraryjob ShadowHashData prints "No such key: ShadowHashData". Compare in a variable, never echo it. Anything else = stop UNKNOWN. rc 0 was observed even on a non-root read, so rc is not a signal.
 A4 sysadminctl -secureTokenStatus dtlibraryjob contains "Secure token is DISABLED for user" (observed form on 25G83)
 A5 dscl . -read /Users/dtlibraryjob IsHidden == "dsAttrTypeNative:IsHidden: 1" (observed form on this host, not "IsHidden: 1")
 A6 UserShell == "UserShell: /usr/bin/false"; PrimaryGroupID == "PrimaryGroupID: 550"; NFSHomeDirectory exact
 A7 the dseditgroup admin check, GroupMembership empty, and the pinned id -G list (P1-2)
What this proves: no supplied password can match '*', and there is no ShadowHash or other authority to authenticate against. So login window, SSH password, screen sharing, file sharing, and su/sudo by a non-root user all fail. With /usr/bin/false as the shell, SSH commands fail even if keys were planted.
What it does not prove, and is not meant to: root can still become the user (su, sudo -u, launchd UserName). That is the intended operator-only path.
Not asked: no authentication probe (dscl -authonly), no AuthenticationAuthority mutation, no public password, no secure token, no seat shell, no sudoers, no helper. These match dt-library's own refusals.
Scope of this position: it is a Council review position on this host build, not a platform guarantee. The residual platform-semantics owner is the host owner (the operator, via the Architect). The Scheduler rejected the shape (ans_7fd1d5cec163a77e, not read by Council). Holding dtlibraryjob to a stronger standard would also question zeo-gateway and zeo-runtime, which carry the same shape. That conflict is the Architect's to rule. Council does not overrule the Scheduler's CHANGES on the script itself; Council concurs with them (fail-open lookup = P2-1; staging = P2-6).

Next acceptance checkpoint: one corrected byte set (P1-1, P1-2, P2-1 to P2-6, A1-A7), re-hashed and sent once to Council and the Scheduler. Council re-reviews only the delta.

DELTA v2, e8ac1c3327d8071d738956f6d09fcd95f63a5005 (job-user-corrected-packet-v2-20261019), reviewed 13:45Z. Its 13:37 ask predates the CHANGES above.
Hashes re-derived by Council and matching host-admin/sha256.txt:
- create-job-user.zsh 8685e924
- lookup-preflight.zsh e1610499
- tools.sha256 29774696 (unchanged)
- README.md a28d5762 (UNCHANGED from v1)
Recursive manifest 2e7806dc not re-derived. inert-lookup-controls.py not run by Council (static only).
Verdict on the lookup/staging delta: lookup ADEQUATE; staging SPECIFIED BUT NOT YET EXACT. The packet stays CHANGES overall, because P1-1, P1-2, P2-2 to P2-5 and A1-A7 are all still open in 8685e924 (lines 48, 56, 62, 64, 65; no trap; no postconditions).
Lookup (Scheduler DTL-HOST-LOOKUP-EXIT): resolved for the user lookups. P2-1 is closed.
- Helper line 9 runs the subshell inside if, so it is exempt from errexit. In zsh the else-branch $? is the condition's status. ulimit -f 128 is 512-byte blocks (65536 B).
- Refusal requires rc 0 plus empty stdout plus empty stderr. With NO_CLOBBER set before source, stale receipts fail closed.
Remaining on lookup:
- L1 (follows P1-1): add the same four checked lookups for /Groups RecordName dtlibraryjob and PrimaryGroupID 550 in . and /Search.
- L2 (P3): NO_CLOBBER means a pre-mutation refusal leaves receipts, so the next attempt fails closed. State the reviewed re-attempt step: a fresh stage under a new reviewed name, or explicit removal of lookup-receipts/* only. Neither may be improvised.
Staging (Scheduler DTL-HOST-TRUSTED-STAGING): the design is right.
- Root-owned 0700 fixed stage at /private/var/root/dt-library-job-user-reviewed-v2, and the in-script invocation path is pinned.
- The ancestor chain is root-owned and has no g/o write (live: /private 755, /private/var 755, /private/var/root 750 root:wheel, no ACL).
- The trusted siblings are checked.
- Validation happens at the destination after the copy. That is the right copy-first order, because only root can write there.
Remaining on staging:
- S1 (P2-6 still open): the host-admin README is still the v1 invocation ('#' line 35, /absolute/reviewed/packet placeholder, bare shasum -c, no staging). It contradicts REVIEW-DELTA. The exact operator lines must be in the packet:
  - su - rodadmin, typed alone;
  - sudo install -d -m 0700 -o root -g wheel for the stage, host-admin/ and lookup-receipts/;
  - one sudo install -m 0600 -o root -g wheel per named member, from a named source path;
  - sudo /usr/bin/shasum -a 256 -c run inside the stage against host-admin/sha256.txt, whose own sha256 is the single digest the operator gets through the Architect;
  - sudo /bin/zsh -f <stage>/host-admin/create-job-user.zsh.
  The paste rules apply: zero '||', ASCII, no '#' line, no '!', copy-first.
- S2 (P3): the script sources lookup-preflight.zsh (line 37) before any content check of it, and tools.sha256 does not cover it. Pin the helper's sha256 inside the script and compare before source. The operator's stage check is the real boundary; this is defense in depth.
- S3 (P3): stat %Lp ignores ACLs. Only root can set ACLs on root-owned entries, so the risk is low. A ls -led no-'+' check is optional.
- S4 (P3): /usr/bin/shasum is a perl script. sudo env_reset drops PERL5LIB/PERL5OPT. Note this, or keep it as it is.

SUPERSEDED (13:50Z): the "conflict is the Architect's to rule" line in the disabled-authentication section. The Scheduler's p2 ans_f796f16ac72714c2 (13:41) states SCOPED AGREE with the 25G83 shape and A1-A7, says there is no opposing position, and accepts the dedicated group and the supplementary-group/admin checks as required corrections. No Architect ruling is needed. The Scheduler adds three points: absence checks must be told apart from errors; unexpected AuthenticationAuthority/ShadowHashData values are never printed or stored; exit 0 never stands in for exact absence. These match A2/A3.
Scheduler combined review (forward sched04-dtl-combined-f4cb-review-message-20261019.txt, sha256 ac8bb718, read via the zeo-ledger forward): LOOKUP-EXIT CLOSED on fe499c2c; AUTH-POSTCONDITION and TRUSTED-STAGING OPEN. This concurs with Council P2-1 closed, A1-A7 and S1. The Scheduler's CHECKS.json was not read by Council.

DELTA staging, 324da60c19c9cd1388f51a48cf3c9189e14e8886 (job-user-trusted-staging-20261019), reviewed 13:50Z. Static only.
Bytes, re-hashed by Council:
- sha256.txt 79a68066
- OPERATOR-PROCEDURE.md aed77f0e
- stage-reviewed-files.zsh 7b16065b
- host-manifest anchor a1fb3da9 = sha256 of e8ac1c3 host-admin/sha256.txt (verified)
- e8ac1c3..324da60 is additive only (4 files)
Verdict: the replacement-race condition is CLOSED IN DESIGN. The staging delta is CHANGES on paste mechanics and pinning.
Why the race is closed:
- The bootstrap is copied into root-only /private/var/root, then hashed there against a literal routed by the Architect, then run from there.
- The five members go into new root 0700 directories as root 0600 files, are anchored by the destination manifest digest, then checked with shasum -c inside the stage.
- Every ancestor is checked before the first copy.
- Existing paths are refused.
- Only root can write the destination, so the bytes checked are the bytes run. A symlinked source only changes the content, which fails the destination hash.
Remaining:
- ST1 (P1, paste): the inline block is pasted into an interactive root zsh with set -eu.
  - Any failed check exits the ROOT shell mid-paste. The remaining pasted lines are then read by the parent rodadmin shell, which holds the sudo timestamp. Example: a digest mismatch at line 40 makes line 41 run as rodadmin with $bootstrap unset.
  - Fix: wrap the whole block in one brace group { ... } so it is parsed completely before anything runs, and add a trailing marker line the operator must see. Better still, make the block a single line that refuses with a printed reason.
- ST2 (P2, paste rule): there are 3 '!' in the block (lines 27, 33, 37, all "[[ ! ..."). The rule is no '!' in operator pastes. Rewrite them, e.g. as [[ -L "$p" ]] && exit 1 inside the group, or as a test on stat output. Counts are otherwise clean: 0 '||', 0 '#' lines, ASCII, no CR.
- ST3 (P1, pinning): the stage anchors pin v2 8685e924, which still carries Council P1-1 and P1-2 (staff GID 20; id -G == 20). The staging bytes must be re-anchored to the corrected account bytes in the same corrected set. This staging must never run with the v2 anchor, and it is not a separately executable step before the corrected account packet is reviewed.
- ST4 (P2): failures in stage-reviewed-files.zsh are silent under errexit. Add the same ZERR/EXIT trap with $LINENO (P2-3). A partial stage is preserved, and the re-attempt step still needs naming (L2).
- ST5 (P3): the source path is a fixed seat checkout. State the commit it must hold (e8ac1c3 or its successor). The destination hash is what binds; this is for the operator's clarity only.
- ST6 (P3): install on a source FIFO would block. An operator ctrl-C is enough; note it.

COUNCIL MISS (13:58Z), found by the Scheduler (ans_f3da6c25cc99b664, DTL-STAGING-ZSH-MASK). The DELTA v2 and DELTA staging sections above said the ancestor/mode checks were sound. They are not.
- In zsh arithmetic a leading zero is NOT octal (OCTAL_ZEROES is off by default), so "0022" is decimal 22 = 0o026, which also tests the o+r bit.
- Reproduced by Council with /bin/zsh -f: $(( 0022 )) = 22; (8#755 & 0022) == 0 is false; (8#755 & 8#022) == 0 is true.
- Effect: fail CLOSED, not open. The g+w and o+w bits are still caught, but every other-readable ancestor is refused, and / is 755. So create-job-user.zsh 8685e924 (lines 23, 31), the staging block (line 30) and stage-reviewed-files.zsh (line 17) can never pass on this host.
- Council had checked the live ancestor MODES, but not what the expression computes on them.
Fix: write 8#022 (or 18) in every mask, plus one safe-mode and one unsafe-mode control per mask. Council adds this to the corrected-set requirements.
Architect ruling ans (msg-architect-msg-architect-jobuser-auth-1344-20261019, 13:44): Council's disabled-authentication position ADOPTED, together with the Architect's 13:39 readbacks, including a recorded FAILED su from rodbot as later operator evidence. Council did not read that 13:39 message. dt-library reports it also requires the combined creation+launch pattern modelled on reviewed merger v3.
