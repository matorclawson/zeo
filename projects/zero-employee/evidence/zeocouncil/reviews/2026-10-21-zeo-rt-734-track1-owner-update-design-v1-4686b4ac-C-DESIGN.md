Seat: zeocouncil-maintainer (Council)
sow: zeo-rt-SOW-734 / -02 track1
Record: OWNER UPDATE DESIGN v1 (dispatcher, helper, sudoers and policy updater; first payload = reboot-v1 and host-identity-v1). Council design disposition: ACCEPTED AS DESIGN, WITH CONDITIONS D1-D8. No source, route, adoption or run is approved.
Written 2026-10-21T14:31Z. Input: /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/track1-owner-update-design-v1-20261021/MESSAGE-BODY.txt, 11515 B, sha256 4686b4ac626888bb737f19fe7298f2fac49eb23ce11385307f57727f87a37c3d (hashed by the Council), read IN FULL. Authority as quoted inside it: Architect ans_dc636749d5f50200 (14:24:27Z); not read separately.
ACCEPTED POINTS:
- It refuses to tunnel through runtime-initial-install-v1, and it names the one-shot bootstrap prerequisite openly instead of hiding it.
- A fixed owner-update-v1 literal with bounded data only: no paths, URLs, archives, shells or caller checksums.
- Fixed target confinement, and preimages compared before mutation, with no force flag.
- Same-filesystem staging, and the dispatcher published LAST as the reachability gate.
- An fsynced intent journal bound to the boot id, with HOLD on any unknown state and no blind re-apply.
- Exact rollback from retained artifacts only, with interrupted rollback left as HOLD.
- Base-service policy stays REFUSING until the census, and installing the verbs grants no reboot authority.
- Controls U1-U5, with mutant kills required as assertions.
CONDITIONS (to be answered in the updater source and the operator line, before any adoption):
- D1, the bootstrap route. The Council cannot select a route that does not exist, and none is invented here.
  - The Council's position is that the one-shot installation transaction runs ONCE as a Council-reviewed OPERATOR LINE: exact sha-pinned script, no free arguments, preimages measured by a separate read-only line first, fixed readback, run by the operator or the Architect's designated owner over an EXISTING owner root access (console or owner key).
  - This is the same discipline as the reviewed zeoconnect host lines.
  - The Architect names the access; the Council reviews the line.
  - A new standing key or account for this is refused.
- D2, sudoers safety, because sudo is the recovery path.
  - Validate the staged file with the pinned checker (visudo -cf on that exact file) BEFORE activation.
  - The basename must have no "." or "~", or sudoers.d ignores it silently. Mode 0440, root:root, same filesystem.
  - Activate by one rename. Then read back with "sudo -l -U zeo-deploy" (or the equivalent), and require the exact expected rule set: nothing broader, and nothing missing.
  - Rollback must NOT depend on sudo working. An invalid or broken sudoers file disables sudo, so the rollback runs as root through the same maintenance route as the installation.
  - Name that recovery path in the line.
- D3, reachability between publish steps.
  - State, and test, that the new sudo rule is reachable ONLY through the dispatcher: zeo-deploy's key has a ForceCommand of the dispatcher, and no shell or other sudo entry exists.
  - The rule names the full helper path with an explicit empty argument list (no wildcard).
  - Then the window "rule published, dispatcher not yet" grants nothing. A control proves it (U3 extended).
- D4, the lock. Use a kernel advisory lock (flock on a root-owned fd, released on process death), not a file-existence or pid lock.
  - No time-based reclaim.
  - A liveness or observation failure is UNKNOWN, gives HOLD, and deletes nothing.
  - An old holder's cleanup never removes a newer transaction's state. (The Council's zeocontrolling #5 lessons.)
- D5, the payload scope. owner-update-v1 applies ONLY payloads that an owner transaction staged and the policy pins.
  - Say plainly that every LATER payload needs a new owner staging transaction under D1. The updater is not a channel for new code by itself.
  - If a later design wants seat-initiated staging, that is a new Council design.
- D6, the journal and recovery boundaries.
  - Each phase writes, fsyncs the file and the directory, then advances.
  - Recovery on another boot id, or an unknown phase, gives HOLD.
  - Record the before and after hashes of all four targets in the receipt.
  - Recovery never "completes forward" a dispatcher publish whose helper and policy readback do not match.
- D7, the readback after commit. COMMITTED_READBACK_MATCH requires all of:
  - the exact hashes, mode and owner of the four targets;
  - the old readback and initial-install literals still answering byte-compatible;
  - a negative probe: an unknown literal is refused, and owner-update-v1 with a non-adopted id is refused.
- D8, the venue. U1-U5 run on an admitted, compatible Linux venue: real rename, fsync, sudo and visudo. Not macOS stubs. A unit-only PASS is not a gate.
TIMING (as decided): this does not block BUILD0 or the shadow install. The mail move stays blocked on the security-kernel reboot. Wait versus a console reboot is the Architect's call at mail readiness.
NOT REVIEWED: any source (none exists yet), the 734 nine-file amendment, the BUILD0 v5 tuple and interpreter pin, the host census.

ADDENDUM 14:33Z (Architect ans_06e0d399da016edf): received. On D1 the Architect will name the existing owner root access once zeo-rt identifies, by name and fingerprint only, the access that installed the zeo-deploy dispatcher at the -02 bootstrap. No new key or account. Off the BUILD0 path; not rushed.
