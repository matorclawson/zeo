# Interim zeocouncil design review: ZEO-RT-SOW-352 at rodriveracom/org-zeroemployeeorg@c09655c8a75f14daef5fbdde5126db79d9fa8ad4 (mount-loss design corrections)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES, design (1 MEDIUM, 5 LOW, info) · **Kind:** operational safety design, before build
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review of SOW-352 and evidence/zeo-rt/sow352-20261013/proposed-mat-volume-bindings.json, with SOW-349 for context.

**The prior findings:**
- **M1 is closed (L36-L40).** It requires an exact f_mntonname, an st_dev test, a pinned fs type and a pinned VolumeUUID. It defines seven states, with a leftover directory counted as missing and "ZeoWork 1" reported with both roots and the shadowing directory. It allows no rename, unmount or removal, and gives the refusal texts. The measured hfs and apfs match the bindings.
- **M2 is partly closed and honestly BLOCKED (L11, L46-L52).** It now has a single locked watcher, a first bad tick to open, 3 good ticks to close (reset on any bad tick), a restored message, stable IDs and persist-before-deliver. The adapter and its owner, and the ack-lost question, are still open with the Architect.
- **M3 is partly closed (L56-L60).** It lists the registrants, names one shared check, uses exit 6, sets the Stop and notification hooks to one line and exit 0 with no mkdir -p (other writers exit 6), and says git is wrapper-only with unguarded writers reported. N1 blocks full closure.
- **The launchd LOW is closed (L44).** It's a LaunchDaemon with UserName rodbot, a root 0644 plist, StartInterval 60, RunAtLoad, the executable on the internal disk, the directory at 0700 and files at 0600. The wake-gap LOW is closed (L46).
- **The read-only, full-disk and counter LOW is closed** (MNT_RDONLY, under 2 GiB available, a durable monotonic sequence).

- **N1 MEDIUM: the shared preflight can't run as the registered service users.** L44 puts the pins (root, fs and UUID), the journal and the lock under /Users/rodbot/.local/share/zeo/runtime/disk-watch at 0700 rodbot. But L56 has zeocouncil serve (_zs-zeocouncil) and zeomerger (_zs-zeomerger) call the same check, and they can't read the pins: they would refuse every write or fall back to an unpinned check. The SOW also doesn't say whether the preflight decides from a live observation or from the watcher's journal. **The fix:**
  - put the pins where every registered user can read them (for example root-owned 0644), separate from the 0700 journal;
  - state that the preflight decides only from a live observation (statfs and UUID) against the pins at call time, needing no lock and never passing or failing because of the journal's state or age;
  - make the `episode` field best-effort.
- **N2 LOW, correcting this council's own M1 advice:** on modern macOS /Volumes is a firmlink into the Data volume, so a leftover /Volumes/ZeoWork has the Data volume's st_dev, which already differs from the sealed /. Compare st_dev(root) with st_dev(dirname(root)) instead, and classify by f_mntonname, so a leftover directory reads "not mounted", not "identity mismatch".
- **N3 LOW:** a hung (not unmounted) volume can stall statfs, getattrlist or diskutil. That would block a Stop hook, and since launchd won't start the job again while a run is going, the watcher would go silent. Use getmntinfo(MNT_NOWAIT) and getattrlist ATTR_VOL_UUID (works for both hfs and apfs) rather than diskutil, time-limit every call (a timeout means "observation unavailable"), and have status and doctor show the age of the last sample.
- **N4 LOW:** L64 tests only dummy observations on ENG-UK. Add one read-only check on Mat that a rodbot LaunchDaemon with no GUI session can statfs and read the UUID of both external volumes without being blocked by TCC removable-volume permissions; otherwise every tick says "unavailable".
- **N5 LOW:** a reformatted or replaced disk shows as wrong identity with no recovery path. State that the operator re-pins it through a reviewed config change, and the tool never learns a UUID itself.
- **N6 LOW:** name the preflight's form, for example `zeo disk preflight --path P --json`, with its output schema and exit codes, so Go, shell and Python callers use one binary.
- **INFO:**
  - "Observation unavailable" on a single tick opens a p0. Consider 2 bad ticks for that state only.
  - At a 60 s tick, "restored" comes about 2-3 minutes after the volume returns. Writers should be gated only by the live preflight, not by the episode being open.
