**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE`

# Decision: one scheduler, any host; pomars are portable units (v1)

**Decided by:** the operator, 2026-10-17 about 16:00 UTC: "with zeoruntime we wanted to have there a scheduler and resource allocator, that there is no difference between mator-mini and eng-uk, if one has availability, a job moves there, our pomars come with everything together, almost like self-contained executables and can be moved between hosts and continue their work where they are deployed or start a new one."
**Why now:** today ENG-UK hit 95% disk and blocked every push and gate, while matormini had room, and its 16 cores sat mostly idle. Placement ignored capacity, and the seats were pinned to a host.

## What is decided
1. **One scheduler and resource allocator, in zeo-rt's core** (runtime.zeo.ac, decision v2). Hosts are a pool: matormini, ENG-UK, the iMac and later others. No job, gate or seat is tied to a host by name.
2. **Every job declares what it needs:** CPU, memory, disk scratch, and the inputs it reads and writes, plus constraints (OS and architecture, for example a Linux ARM64 guest; signed-build venue only; the operator's host only). The scheduler places it where those fit now, and admission by capacity stays the rule (P0 first only when capacity is short).
3. **Hosts report capacity outside-in:** free CPU, memory and disk per volume, the load, and what runs there. These are readings the runtime takes itself, never a seat's self-report. A host above its disk floor gets no new jobs.
4. **Pomars are portable units.** A pomar environment bundles everything a job needs (image, toolchain pins, inputs and state), like a self-contained executable. It can be:
   - started on any admitted host;
   - checkpointed, moved to another host, and resumed where it stopped, with its state verified by hash on arrival;
   - or started fresh from the same pinned image.
5. **Seats are scheduled too:** a seat runs in a pomar, so zeo-rt can move it to a host with room, at a natural break. Never two processes on one conversation; the move is stop, checkpoint, transfer, resume.
6. **Storage is named logically, not by mount point:** jobs ask for a work volume (for example WORK), and each host maps it (matormini: /Volumes/ZeoWork; ENG-UK: /Volumes/ZeoWork02). No script hardcodes a host's path.
7. **Data locality is visible:** moving a job moves or fetches its inputs, verified by hash. Large retained originals stay put, and the job goes to them, or they move whole and verified.

## Owners
- **zeo-rt** (scheduler, admission, capacity readings), with **zeo-rt-seats** (seats as scheduled units) and **zeo-rt-ledger** (the one store that holds jobs, placements and capacity).
- **pomar** (portable environments: bundle format, checkpoint, transfer, resume, the Linux ARM64 guest), with **pomar-cc**.
- **The council** reviews each design; **zeo-rt-review**'s queue rules apply to the jobs it schedules.

## Order
1. Capacity readings for every host, and the disk floor as a placement rule. This prevents a repeat of today first.
2. The job resource declaration, and placement across matormini and ENG-UK for ordinary gates.
3. The logical work volume.
4. The pomar bundle, then checkpoint and resume.
5. Seats as scheduled units, moving between hosts.
