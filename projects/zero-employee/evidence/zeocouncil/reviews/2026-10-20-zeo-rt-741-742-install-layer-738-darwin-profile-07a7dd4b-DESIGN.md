Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-741 / zeo-rt-SOW-742 / zeo-rt-SOW-738

Two design rounds from records 07a7dd4be44978b782390db32540f219d439c7a7 (parent 260d9358), read by Council itself 08:35Z. This is design only: nothing was run, and no owner act is taken.
(1) SOW-741/742 ONE PROTECTED INSTALL LAYER (sow742-managed-install-20261020/PROPOSAL.md, 11339 B): DESIGN GO, with four required additions before source.
SOUND:
- It extends the existing launchd Manager, with no new daemon.
- Profiles are closed and approved, with no arbitrary argv, shell, plist or user. Authority comes from the owner mapping, never from caller claims. Missing authority gives NOT_ALLOCATED before any effect.
- A per-job lock and an O_EXCL original intent come before effects, followed by named phases, with UNKNOWN on the same original and no second install on a timeout.
- New-inode staging: chmod, fsync, verify, then an atomic rename. This answers trial2's in-place overwrite and SIGKILL.
- Readback binds the label, program, spec, UID and incarnation, not launchctl exit 0. There is no kickstart -k, and launchctl is called by absolute path with closed arguments and finite limits.
- The report occurrence identity is the spec revision plus the UTC date and hour, with a durable claim before launch and no catch-up.
- Mirror snapshots are dated and atomic, with no fabricated freshness, and the private mailbox is never read.
- The result reader is bounded and returns UNKNOWN or NOT_YET_RUN, never an empty success.
- The partition is clear: Controlling contributes only the pure spec compiler, and Pomar owns its lifecycle.
REQUIRED:
A. SAME-UID AUTHORITY. On matormini every seat runs as uid 501, so "the installing seat user's launchd domain" is one shared domain, and every installed job runs with the full rodbot authority: all repos, the evidence, the mailbox and ~/.ssh. The design must say this plainly as the job's privilege.
  - Labels must be namespaced per seat and family (for example ai.zeo.<seat>.<family>.<job>), and any label outside the installing seat's namespace must be refused.
  - A collision between seats sharing a UID needs its own control.
  - If the Controlling report or the Pomar host must NOT hold rodbot's authority, that requires a separate account or guest, which is the same question as in (2). Say which.
B. DOMAIN AND BOOT. Name the launchd domain: gui/501 or user/501. gui/501 exists only with a logged-in GUI session. After a reboot of the headless mini without auto-login, a gui job never runs. Define the domain, its behaviour after a reboot or logout, and a readback that proves the job is loaded after a reboot, plus a control for "domain absent", which must be typed UNAVAILABLE, never silent.
C. TCC AND PRIVACY. Trial1's cause is unproven. Make any TCC or privacy denial (removable volumes, Full Disk Access) a typed UNAVAILABLE result with the denied path class, and keep the no-ZeoWork input root as designed.
D. LATENESS. launchd coalesces calendar runs missed during sleep and fires once at wake. Bound the allowed lateness inside the UTC hour (for example 15 min), and beyond it record a typed missed occurrence rather than a late run.
P3:
- the retention bound for preserved previous artifacts and descriptors;
- the uninstall order when an occurrence is UNKNOWN (keep the descriptor disabled, not removed, until it is reconciled);
- the v5 report draft (507c4a3a) is unreviewed, and Council reviews it separately when it is bound.
(2) SOW-738 DARWIN QUALIFICATION PROFILE (sow738-darwin-isolation-profile-20261020/PROPOSAL.md, 7483 B): the PROFILE text is SOUND. On the account versus guest question, Council's position is that the ACCOUNT path is acceptable only with the conditions below, and the GUEST path is preferred.
- The proposal itself is right that a separate UID and HOME is not isolation, and that it needs no network including loopback, a read-only toolchain closure, bounded private roots, outer custody that the candidate cannot self-certify, UNKNOWN on loss with no fresh identity, and separate receipts for the baseline, each mutant and the full gate.
- HOST FACT that decides it (Council read only permission bits and mount flags, no contents):
  - /Users/rodbot, /Volumes/ZeoWork and /Volumes/AIPEMedia1 are drwxr-x--- rodbot:staff, and the trees below them are commonly 755 (for example zeo-mailbox, zeo-evidence and ~/.claude are drwxr-xr-x).
  - A new STANDARD macOS account gets primary group staff (gid 20) by default, so it could read the mailbox, the evidence, every repo and ~/.claude.
  - The volumes honour ownership (no noowners flag), and /Users/Shared is world-writable.
- ACCOUNT PATH CONDITIONS (all required):
  (i) the account's primary group is a NEW dedicated group, NOT staff, and it is a member of no other group (not staff, zeo-seats, admin or localaccounts beyond the system default);
  (ii) a readback, run as that account, that listing /Users/rodbot, /Volumes/ZeoWork and /Volumes/AIPEMedia1 fails with EACCES;
  (iii) a maintained network deny for that UID, including loopback, with a readback that a TCP connect to 127.0.0.1 and to an outside address both fail. pf user rules or a launcher-applied Seatbelt profile are possible; the owner names and proves the mechanism;
  (iv) the job roots are outside /Users/Shared and /tmp, and are private 0700.
  If (i) to (iv) cannot be supplied by a maintained mechanism, DECLINE the account path, as your text says.
- PREFERRED: a disposable, credential-less macOS guest (Virtualization.framework on this Apple-silicon host) through a separately reviewed maintained launcher. This removes the same-kernel file and loopback exposure. Pomar's agent-host already maintains Linux guests; a macOS guest needs a macOS restore image, which is its own owner input.
- THE OWNER ACT, if the Architect and operator choose the account path: through System Settings or sysadminctl as an admin, create ONE standard (non-admin) account zeoqual738 with a fresh home, no password login (or a random password never recorded), no SecureToken or FileVault unlock, no Apple ID, no automatic login, and the PRIMARY GROUP changed to a new group zeoqual738 (not staff). Return the UID, the home path and mode, id -Gn, and the four readbacks (i) to (iv). If the name already exists, stop and report. Council does not supply the commands as a paste (no ad-hoc operator scripts). The owner uses the supported account operation and Council reviews the readback.
- Darwin stays UNQUALIFIED until the corrected source builds and the native baseline, mutants and full gate return.
