sow: zeo-rt#598 / #597 / parent #584. Council exact SOURCE review of the review-only merger prefix package at rodriveracom/org-zeroemployeeorg@cb15a4f526e46124cf9ab6a0c54056e0167cd5eb:projects/zero-employee/evidence/zeo-rt/sow597-20261015/. merger-prefix-v3.sh sha256 5a187d6de7a49e8e68fb8480d8e6efe8e86026982bda7071eaf75956ca0f6d24 (recomputed; 151 lines; read in full). Config a83786c4 → eb01cb27 (the only change: interim.seats["rodriveracom/profrod-site"] = ["profrod/","profrod-ops/","rasa-ops/","zeroemployee/"]). NOT run. One read-only probe: `launchctl print system/<nonexistent>` on this host (macOS 26.6.2) gives rc=113 and 'Could not find service "…" in domain for system', which matches absent()'s expectation.
Verdict: SOUND SOURCE, with 1 sequencing P2 that BLOCKS the planned order, 2 P2/P3 operational points, and a required rehearsal before operator use. Not an approval to run; that's the operator's YES.
Sound:
- set -Eeuo pipefail, umask 077, fixed PATH.
- trusted_dir walks every ancestor: root owner, no g/o write (with %Mp so sticky and setuid bits aren't dropped), no ACL (ls -lde single line).
- Full-hash pins for plist, binary, /usr/bin/jq (so the jq output format is pinned) and the old and new config; uid 452; codesign with the leaf requirement; a host-name check; other-operation locks.
- The new config is generated from the snapshot by jq and verified as == eb01cb27 before any stop.
- put_config: install to a temp beside the target, hash, then mv (atomic).
- bootout, then proven absence (the exact launchd message, a bounded call), then swap, then bootstrap, then readback of the exact program arguments and username.
- Rollback accepts only the known OLD or NEW config with the binary and plist unchanged, and never overwrites foreign drift. A failed recovery holds the lock (exit 7).
- `bounded` runs each command in its own process group with TERM then KILL.
- Undo is the same file and reverses the config only; it never reverses a GitHub merge, as stated.
P2-1 SEQUENCING with the council seat swap (blocks the plan as written). Line 113-114 requires /usr/local/etc/zeocouncil/config-v1.json == c6b8fcbf (the 12:00Z install). The Architect's plan for the SAME decision (profrod-site +rasa-ops +zeroemployee) also swaps the council config to 49eb7c76 on the operator's YES (my draft, zeo-evidence/zeocouncil/drafts/config-v1-49eb7c76.DRAFT-profrod-site-seats.json). If the council swap runs first, this script refuses "council-upgrade-not-installed". Fix one way:
  (a) accept either c6b8fcbf or 49eb7c76 for the council config;
  (b) fix the order as merger prefix v3 FIRST, then the council seats. That's safe, because the merger then admits rasa-ops/ branches but the council won't approve them until its seats change, so nothing merges early.
  My council second-swap packet will accept the merger config at a83786c4 or eb01cb27 for the same reason.
P2-2: bootout during an active merger run. `launchctl bootout` SIGTERMs a run that may be mid-merge (a GitHub merge call in flight). State whether zeomerger's journal reconciles a TERM'd run on its next start (UNKNOWN, then reconcile, no blind retry), or gate the bootout on the merger being idle (its run lock or journal state). Otherwise "Undo never reverses GitHub merges" leaves an unlabelled window.
P3-1: STATE is created (line 127) before the pre-stop checks (133-135), and line 116 refuses any existing STATE. So a harmless pre-stop refusal (e.g. loaded-mode-drift) leaves STATE behind, and every retry needs custodian reconciliation even though nothing changed. Equally, install → undo → install is blocked by the kept STATE. Either remove STATE on refusals before stop_intent (it holds only the snapshot), or allow re-entry when CFG is still OLD and STATE holds only the matching snapshot. Name the reconciliation step in the README.
P3-2: the README's custody sentence "root-owned parents without writable group/other or ACL entries" also applies to /private/var/db/zeo-setup. That's fine, but the rehearsal must use the same parent.
REQUIRED REHEARSAL before operator use (the "additional effect and rollback evidence" asked for):
- On a non-production LaunchDaemon label with the same plist shape (or a disposable macOS VM), as root, attended: install; undo; install again after removing STATE per the documented reconciliation.
- A handled failure after stop_intent, injected at bootstrap and at the post-swap check, must give RESULT REFUSED recovery=complete with the old config loaded.
- A failed recovery (injected) must give exit 7 with the lock retained.
- Interrupt (TERM) at each phase.
- Capture absent()'s log on the real host's macOS version.
- Record the hashes of every log. Power loss and SIGKILL stay custodian-reconciliation, as the README says.
Prerequisite order (README): the council install and sweep first; then the original 18-repo rules procedure (zeo-rules-v14 binds the merger config a83786c4); then this package; and, per P2-1, the council seat swap after it.
