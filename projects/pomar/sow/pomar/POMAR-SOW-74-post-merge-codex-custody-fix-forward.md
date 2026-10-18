---
sow: pomar
project: pomar
n: 74
rev: 1
schema_rev: 17
created: 2026-10-15
updated: 2026-10-15
supersedes: 73
requested_by: "Operator15Oct check/commit work and PRs, update Architect and continue; Architect post-merge fix-forward and Runtime566/599 owner asks"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261015/fix-forward-source
branch: pomar/codex-custodian-fix-forward-20261015
last_host: ENG-UK-0006
last_head_sow_repo: ab5d4984915d50e63118f9e232ff4b4e7ffb354a
last_head_work_repo: 7c715742211eea493f6a7dd8d22caf0531c784a1
restaufwand: 14
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Architect first reviews fix-forward PR134 at7c715742211eea493f6a7dd8d22caf0531c784a1; then Council exact-head source review; retain both-voice install freeze"
  - "Receive first review on private source873 at2e7767c2; file74 additions-only, scoped checks/verdict and full Git restoration before any receiving work"
  - "Complete RT healthB contract/vector intake and standard reseat profile/canary ports with CC; reconcile cataloguead6 then committed full gate/next source PR, no external45542 stop"
ledger:
  - claim: codex-terminal-custody-fix-forward
    state: HELD
    commit: 7c715742211eea493f6a7dd8d22caf0531c784a1
    check: "Full committed clean make verify PASS in360.25s, log SHA25663f4b68c9f6341f09a7288668a24aa1ae094ec2da7758cf7c7a16bc375c440a5; focused race and Linux ARM64 vet/crossbuild PASS. Draft PR134 Architect first review pending. Linux native/all14/pilot NOT_RUN; no install or admission"
  - claim: predecessor-and-peer-reseat-inventory
    state: HELD
    commit: 7c715742211eea493f6a7dd8d22caf0531c784a1
    check: "Read-only installed2195b7f9 artifact has no seat/session verbs; source85676f7c differs. Peer source trees clean, exact branch heads retained; external45542 left alive. No admitted external capture/fence or typed Claude launch/profile/canary exists; standard installed reseat UNSUPPORTED"
---

# Fix the post-merge custody findings and expose the actual continuation state

The operator asked for dirty-work/PR reconciliation, commits and an Architect
update, then continuation of the ACTIVE assignment. Eight owned source/records
trees were clean at initial inventory; there was no dirty work to checkpoint.
The new independent checkout is based on actual main85676f7c after manual merges
128 through133. Exact merged heads129dfbe3122,13084620f80,131b634ce2e,
1320c4fbaac were reported to Architect, with post-merge summaries. No public
Pomar PR was open at inventory. Private source873 remains a draft at
2e7767c2cdd8954581f4f7215e2202bda69c00d4, first review pending. Catalogue
ad6e613b215ae84c459115ca29c9e87ba6d82ccb is already on its fork preparation
branch, not integrated: it still needs reconciliation and a committed full gate
before a separate PR. No duplicate PR or claim that every published branch is
ready. Source work from this turn is now the one new draft https://github.com/zeroemployeeorg/pomar/pull/134 at7c715742211eea493f6a7dd8d22caf0531c784a1.

## Custody correction and proof limits

Architect re-review3 closed prior132 findings but identified root tmux parsing
actor-controlled bytes, and lower-severity actual-identity, home-read and TTY
injection gaps. The next message froze installation/native/pilot use of main
until ONE fix-forward on the merged main and both voices. No revert, forced
publication or production effect was performed. The new source runs the pinned
tmux parser and console as dedicated guest UID/GID1001. Root retains fixed
launch policy, process observation, lock and receipts. Its socket/config parent
is root:1001 0750; custodian may connect to0660 socket but cannot replace its
path/config. Linux peer credentials bind both endpoints. Broker request has no
caller-selected command, args, policy or UID. Tmux retains only a fixed console.
All five requested status/rename/title/clipboard/passthrough restrictions are set.
Existing Debian tmux3.3a-3 package pin is unchanged; exact extracted ARM64 ELF
SHA39d32aa901e277eea6eb447eeab472c0cc850ef783711ed26ce3ffee4e3f9011
is checked. Primary Debian tracker marks that version fixed for CVE-2020-27347;
no claim of a vulnerability-free parser. Package was downloaded/hash-checked and
only its ELF extracted, not installed/executed. Native image readback unrun.

Actor1000 has a separate controlling PTY/session. Root only pumps raw bytes;
console discards pending input before returning idle. Start holds unless the
Linux kernel positively reports legacy_tiocsti=0; no sysctl changed. Both exec
trampolines set/read back no_new_privs on a locked OS thread; actor also checks
actual real/effective UID/GID and exact groups1000/[1000]. Root metadata reads
anchor the home using OpenRoot throughout walking/opening. Only Codex-seat guest
setup registers the dedicated terminal identity, with numeric/name collision
refusal; no host account change, no Claude/headless setup change. Process scan
remains point-in-time, not cgroup custody. Native UID/peer-credential, TIOCSTI,
setuid-helper, TUI/login/thread-resume, effect, restart/reboot and aggregate
capacity acceptance are NOT_RUN. Source flags and passing fixtures cannot
establish those results. Review and install/admission remain distinct.

Architect also authorized cleanup of exactly the three abandoned login-fixture
groups after positive identity checks. Rechecked UID503, shell fixture path,
start time and process-group contents immediately before TERM. Groups30298,
97272,97471 ended; no KILL needed. An initial guard rejected a transient `(sleep)`
process spelling before sending any signal; corrected the matcher and retained
this failed-guard observation here and the final receipt. No other actor/service was signalled;
original external Claude45542 remains alive. The login fixture now retains its
own spawned processes and reaps them on test cleanup even with completion gate
closed. Regression exercises early return without actor Wait or completion.

Focused race tests passed. Initial Darwin compile exposed a missing FREAD
constant, then a comment-placement syntax error; corrected before acceptance.
Full gate ran on committed clean 7c715742211eea493f6a7dd8d22caf0531c784a1, with Go1.27,
readonly modules/private hygiene, bounded two-worker Go/Swift, all Go race tests,
static Linux ARM64 shim, locked Swift build/tests and ad-hoc Virtualization
entitlement. Actual exit0; source stable/clean. Duration360.25s,
full logSHA63f4b68c9f6341f09a7288668a24aa1ae094ec2da7758cf7c7a16bc375c440a5. Linux ARM64 vet/crossbuild passed;
Linux exec-specific tests are compiled, not executed on this Mac. No source
candidate was installed to manufacture qualification.

## Owner replies, absence of a receiving route and changed dates

Returned Runtime566 the installed/source split with actual hashes. Installed
/usr/local/libexec/pomar/pomar SHA0d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7
matches retained signed2195b7f9 bytes and has no standard seat/session verb.
Source85676f7c has seat/profile/owner fences plus133 session endpoints; it is
under freeze and is not installed support. There is no admitted adoption/capture
port for external45542, positive descendant stop, declared Claude settings with
host-to-guest cwd/identities, injected first message or real-tool resume canary.
Runtime's zeobuild504 route is not authority over rodbot's actor or home. No
zclaude fallback, copied auth, borrowed SSH or piecemeal stop command was offered.

Read-only POMAR-CC trees have zero dirty work. Stored source heads include
layer2 09ea25b4a0c2670901a7318cc58abf08fc0beed8, layer3
42c22625b769181fb27f3ae9295398dd64e8ffce and layer4
cee23268559dd338ee84f6a5f4e26cf15410b8b3. Records head is now
4732a07b3c53441d14aa376f2c4b0e8b15b47779, not historicalfd7c35ccb.
Stored ahead/behind refs are not fresh remote comparisons. No peer fetch,
publication or worktree edit. Original Pomar config remains SHA
15f3c2b1dbe5280c361274267477b2b3dc9c3e9e68bb68e0d85037e144171a29,
byte-identical to the before-hook baseline, with pushurl=no_push.

Read full Runtime capture-only v2 at1267a1037d47dd8beceef01e6f5a1bf105ce8d32,
verified SHAfa74f59ccc6b5bc4caba9ab27e6cabdcf65cd01b8dee07d61ebcf29d30a40a8a.
Returned owned B2/B4 AGREE for capture-only interfaces: existing journal,
intent-before-effect, bounded union coverage, full Git/index/worktree custody,
empty-store restore, no secret/model-context or mail-consume shortcuts, exact
new publisher refs and unknown-outcome reconciliation, no stop/start surface.
This is not Council/live reseat approval. Independent fault-domain coverage
cannot be inferred from a same-host backup. Live external actor route remains
UNSUPPORTED. Runtime acknowledged that boundary in ans_1569e774ab226bad.

ProfRod319 correction: AGREE preserve v1 universal gates/two inputs unchanged;
standalone guest math replay is acceptable source separation. A new job class
is not inherently needed just for protocol versioning, but current caller65020's
exact two-input policy cannot simply be replaced with a three-input map. Explicit
separately enrolled v2 receiving policy/identity or reviewed compatible dispatch
must retain v1 and refuse silent fallback. No caller/service/attempt changed.

The 02:37/04:00 owner-answer deadlines and 15Oct12UTC joint interface target
were missed. Replies happened around12UTC, before any effects; they establish
facts, not restored schedule confidence. The source fix/gate forecast15Oct18UTC
is replaced here by its actual committed/qualified source evidence. Earliest
single live canary16Oct18UTC remains a conditional forecast, requiring both
reviews, a qualified release and owners' concrete profile/custody/admission;
today18UTC is unsupported. Bulk reseat remains UNSUPPORTED until single canary,
24-hour/all14 and pilot evidence. Runtime owns integration and forced workflow.

## Filing, next work and observation gap

Council73 filing-only APPROVEans_08648f71024ab050 applies exactly to e285995c,
not source873,132 or hook activation. Relayed exact verdict to Ledger. It reports
carry addendum b7ed6c087b92a2939694873bc5828a6158e6a218, but still needs Council
message-id confirmation before rebuild; canonical integration is not claimed.
This74 input needs its own filing verdict/instrument checks. Source review
starts with Architect, then Council, then the maintained merge sequence.

Architect asked why silent about01:20 to12UTC. Retained last-night local state
is recordsab5d4984 and source8732e7767c2; on resuming, owned trees were clean,
new urgent mail and manual merges were pending. No evidence establishes a
worker polling/implementing during that interval; no specific OS/session cause
is proven. Recorded an observation gap and sent it candidly. No background wake
coverage is claimed now. Inbox is checked between active steps, with no final-p2
reply loop. Remaining effort rises12 to14 blocks because the root parser split,
new receiving gaps and delayed owner coordination were discovered, rather than
silently retaining the old forecast. HealthB issuer-pass verifier/endpoint and
Runtime contract/vector intake remain unimplemented/unfinished; prior mTLS
recommendation is superseded by the operator's B choice. Original ProfRod
publication, catalogue, installed release and resource/lifecycle work remain
separate outstanding tasks, never asserted complete from this source repair.

Resume at /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/continuation-20261015/fix-forward-source, branch
pomar/codex-custodian-fix-forward-20261015, exact head7c715742211eea493f6a7dd8d22caf0531c784a1.
Evidence is the adjacent continuation-20261015-fix-forward bundle, FORMAT and
SHA256SUMS. Full independent source/records Git backup and restore verification
are the following late receipt; old backups/originals stay unchanged. Reproducible
images, caches and provider/auth/other-seat state are excluded. No VM launched,
service installed/restarted, account altered, CI activated, runtime admitted,
merge or deployment. All decisions/ruling-requests this session are filed in
the SOW chain: yes; exact review/carry/backup replies arriving after this commit
will be retained additions-only in the late handoff and next filing.
