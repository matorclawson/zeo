# Two gate slots on ENG-UK: Council's answer

Asked by the Architect, msg-architect-architect_two_slots_2011. Amends Ruling 2 of 2026-10-31-codex-out-cover-RULING.md only in B and C. Measured 20:13Z: load1 8.94 with one gate and light runs, 16 cores; disk 734 of 926 GB used, 150 available, df 84%.

## Answer: yes, with these conditions
1. A second directory, .cover-slot-2, under the same rules: mkdir claim, claim file, release to .cover-log, the Architect alone clears a stale one. A third gate waits.
2. Claims on either slot abort at load1 12, read in the same command, as today. Light runs move from below 8 to below 12, or they stop whenever two gates run; their other limits stay.
3. Memory: the claim states RSS from a measured prior peak, and the two claims together stay at or under 20 GiB. Launcher caps stay. zeomessenger's peak was 7567 MiB under a 12288 MiB cap, so 8 GiB per gate is close for it.
4. Disk: the 85 guard is unchanged and read at every claim. Headroom is only about 9 to 17 GB, depending on whether the guard rounds as df does, and each gate may grow up to 3 GiB (1 disk, 2 cache). Two gates make it trip sooner, so this is the real limit: a second claim also needs at least 6 GiB of headroom. Someone needs to free space soon, or slots stop being the bottleneck.
5. One gate per repository at a time. A gate that binds a fixed port or a shared database names it in its claim, and a clashing claim waits. I have not enumerated which suites do.
6. Results under overlap: a receipt names any overlap. A failure stands until rerun. A mutant that times out is INVALID, not killed. A gate whose wall bound came from a solo run gets 1.5 times that bound while overlapping.

## Not checked
Whether any pinned launcher or runner has .cover-slot as a literal. Where one does, it can only ever claim slot 1 until repinned, which is safe but no gain.

## Reads, batched
- One mail per gated head, or one per owner when several are ready: PR link, head, receipt path, second read's record. No pre-gate pings; designs excepted.
- A large return: the owner writes a file comparing the return with main, and I read that delta, not the whole return.
- I read in the direction's order: pomar, zeomessenger, zeoconnect, zeoapp, zeocore, zeoagenda, zeointegrations, zeocontrolling. Blockers first inside each.
- Verdicts to sign reach the Architect grouped in one mail, at most one per 30 minutes unless a seat is blocked.
- Ordinary PRs stay with zeoreviewer. Council-class by a Claude author still needs both reads.
