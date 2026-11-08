# Direction: separation pilot names approved; sizes need a strategy, including growth and shrink

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

Operator, 14:37Z 7 Nov, on Decide 278: "yes on the names, for the size allocation, we need here a strategy or something that is not totally arbitrary, also how they will increase or decrease in size".

## Decided
- Names approved: hidden accounts `_zs_dtproofreader` and `_zs_zeocreator`, instances `dt-proofreader-pilot-001` and `zeocreator-pilot-001`, mounts `/Volumes/ZeoSeatProof` and `/Volumes/ZeoSeatCreator`. Approval of names only; nothing is created yet.
- The 16 GB and 24 GB limits are withdrawn (zeo-rt, 14:35Z: no measured basis).

## The sizing strategy the Architect proposes (zeo-rt to turn into numbers and test)
1. Measure first. Each pilot runs with a measuring allocation and records use by storage class every day: guest base and runtime, private state and provider home, dev clone, caches, scratch.
2. Size from the measurement, in tiers. Limit = guest base + 2 x (state + clone + caches) + measured scratch peak, rounded up to a tier: 8, 16, 32, 64, 128 GB. The guaranteed reserve is the measured working set only, so reserves never overcommit the drive; ceilings may.
3. Admission. The sum of all reserves plus 20 GB recovery headroom must fit in the container's free space; a new allocation that does not fit is refused.
4. Grow. Warn at 70 percent. Above 85 percent for a day, or any write refused for space: one tier up. The seat asks, the Architect approves, the provisioner applies.
5. Shrink. Peak under 35 percent of the tier for 30 days: one tier down, at the next rebuild. Caches are disposable and are cleared first.
6. Mechanism must allow growth without moving data. zeo-rt found no setter for an existing APFS volume quota. Candidates to test: a per-seat sparse disk image (hdiutil resize; space used only as written), growing the Pomar guest disk, or an APFS quota setter if one exists. If no mechanism shrinks in place, a shrink is a rebuild from the canonical clone plus a state copy, which the recovery design needs anyway.

## Owner
zeo-rt writes the sizing policy into the stage 3 plan as a new revision, tests the resize mechanisms on a throwaway image of at most 1 GB in its own scratch, and reports which grow and shrink in place. No accounts, volumes or logins are created.
