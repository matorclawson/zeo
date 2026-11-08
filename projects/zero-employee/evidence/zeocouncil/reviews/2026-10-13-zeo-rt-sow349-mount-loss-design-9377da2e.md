# Interim zeocouncil design review: ZEO-RT-SOW-349 at rodriveracom/org-zeroemployeeorg@9377da2e3a53baf59d64d1523191609fd68f8d5e (mount-loss check)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES, design (3 MEDIUM, 2 LOW, 1 info) · **Kind:** operational safety design, before build
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review of the SOW (one file, 48 lines). Nothing was run or written under /Volumes.

**What's right:**
- L40 rules out "the directory exists" and "free space" as tests, keeps mounted, missing and identity-mismatch distinct, and treats observation failure as unavailable.
- L42 refuses without retry and creates no directories, and it states the TOCTOU limit.
- L44 keeps the watcher, config, journal and fallback on the internal disk, and asks for one durable coalesced notification per episode.
- L46 is honest: no implementation or qualification is claimed, and build is gated.

- **M1: "volume identity" is never defined (L40).** The device node changes when the disk is re-attached, and the name "ZeoWork" can be on any disk. Require all of these:
  - statfs or getmntinfo `f_mntonname` equals the configured root exactly;
  - **st_dev(root) ≠ st_dev(/)**, which rejects a leftover directory on the startup disk (the case that produces "ZeoWork 1");
  - the fs type is pinned;
  - the **VolumeUUID** is pinned per host in config.

  Also make "the pinned UUID is mounted at another root" its own state. Its alert should name the shadowing leftover directory, with the fix left to the operator only. Give the refusal text for identity mismatch too; L42 has only "not mounted".
- **M2: the episode and alert rules are underspecified (L38-L44).**
  - **Episode bounds:** with no hysteresis, a flapping volume gives one p0 per flap. Define open and close debounce, for example N consecutive good ticks before close.
  - **Restore message:** promise an explicit "restored" message to both the Architect and the operator.
  - **Delivery:** define episode-id-keyed dedupe and the delivery semantics (at-least-once with dedupe, and what an ack-lost send means).
  - **Single instance:** require one watcher per host, holding a journal lock.
  - **Messenger:** state plainly that Messenger's store is on ZeoWork, so on a ZeoWork loss the operator window is the only live path. The adapter and its owner must therefore be named before build, not left as an open gate.
- **M3: the guarded writers and the hook contract are not specified (L42).**
  - **The registered writers:** zmsg/zmail; Stop and other hooks; review-clone, CI and evidence writers; and launchd services with state there (zeocouncil serve's register and journal, zeomerger). All should call **one shared check** (a function or binary).
  - **The Stop-hook contract:** on refusal, log one line and **exit 0**, never a blocking exit and never `mkdir -p`. Tonight's hook looped hundreds of times with "zmail: no mailbox at …".
  - **AIPEMedia1:** git has no universal pre-write hook, so say how repository writes are refused (a wrapper, a session cwd check, a ban on clone or init into /Volumes).
  - **The exit code:** name it, for example 6 "unavailable" as in the AX standard.
- **LOW:**
  - The launchd job is unspecified: agent or daemon, StartInterval 60, which user (unprivileged, since getfsstat and diskutil info need no root), the journal and config owner and mode, and catch-up after sleep.
  - "Usable" is undefined. Add a read-only (MNT_RDONLY) state and a full-disk state to the minute tick. Give journal entries an episode id and a monotonic counter, so they don't depend on clock sync.
- **INFO:** L32-34 add an unrelated App-probe plan to the same SOW, which is outside this review. A separate SOW would keep each verdict clean.
