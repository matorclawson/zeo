Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715

READBACK at 2026-10-24T17:14:51Z, by me (read-only; no change):
- Live merger config: /Library/Application Support/zeomerger/config.json (root:wheel 0644, written 2026-10-23 22:06), sha256 96761b14827914053608846725d6b1b13e3242572bf52e231c74bd394e8279f2. It is the -config argument in /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist (zeomerger run, every 120 s, as _zs-zeomerger).
- repos["rodriveracom/zeoruntime"] = {"id":1328057021,"base_policy":"unchanged-base"}.
- interim.seats["rodriveracom/zeoruntime"] contains the prefix "zeo-rt/" (32 prefixes in all); interim.fork_owner = matorclawson; interim.expires = 2026-10-26T00:00:00Z; live = true.
- launchctl: runs 6034, last exit 0.
- GitHub rules on rodriveracom/zeoruntime main: deletion, non_fast_forward, pull_request, required_status_checks [council/approve].
FIRST-PUBLICATION ELIGIBILITY, read from config and rules:
- The head branch must be on matorclawson's fork and start with 'zeo-rt/' (e.g. zeo-rt/wip/publisher-recovery passes the prefix).
- A council/approve at the exact head is needed, and the PR must not be behind main (unchanged-base).
- The pull_request rule makes the merge depend on the merger App's bypass, which I cannot see; that is the operator's setting, and it worked for earlier zeoruntime merges if any.
- The interim seat map expires 2026-10-26 00:00Z.
Not verified: the merger App's ruleset bypass, and whether a .githooks change counts as a protected path (protected_paths for zeoruntime is empty).
