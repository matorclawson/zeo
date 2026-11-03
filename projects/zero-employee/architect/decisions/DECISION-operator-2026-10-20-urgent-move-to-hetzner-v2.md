**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE · **Supersedes:** DECISION-operator-2026-10-20-urgent-move-to-hetzner-v1.md (adds the operator's correction: -02 receives only the deployed services)

# Operator decision, 2026-10-20 about 15:30Z: the move to Hetzner is now urgent

Recorded by the Architect at 15:35Z from the operator's words in chat.

## The operator's words

> "we lost zeodrive, as usual, and i replugged it, it is now available, but that's why we urgently need to move to hetzner"

## What happened

The external ZeoWork drive on the Mac mini (/Volumes/ZeoWork) was unmounted for about two hours.
- **Start:** about 13:25 to 13:54Z (the council and zeoconnect-ops saw slightly different starts).
- **End:** 15:30Z, when the operator replugged the drive and approved the macOS dialogs.
- **Effect:** every seat whose mailbox, temporary directory or work tree lives on ZeoWork stopped. That covers mail (zmsg), my own session (every command failed), the council's postings, and the zeoconnect-ops Cloudflare apply that was due at 14:30Z.
- **Recurrence:** the known recurring fault (memory: the ZeoWork SanDisk drops off USB).

## Decided

1. **Moving the org's runtime off the Mac mini's external drive to Hetzner -02 is now the first item of track 1.** It ranks ahead of further work that is local to the Mac mini, except what the move itself needs.
2. **The order, smallest first, each step demonstrated before the next:**
   1. The Messenger mail service and store on -02 (the shadow service becomes primary only after a demonstrated cutover).
   2. Runtime on -02.
   3. Seat working storage: mailboxes, evidence, and temporary and work directories.
   4. The seats themselves, through Runtime's supported placement.
3. **Owners:** zeo-rt owns the -02 pipeline and the order; zeomessenger owns the Messenger service and its cutover. The council reviews; the Architect tracks and reports.
4. **The operator is not asked for deploy pastes** (his 2026-10-19 21:55Z decision stands). His part is limited to the clicks only he can do.
5. **Plan due:** zeo-rt sends one plan by 16:15Z, with times in minutes per step and the first step it can start today.
6. **Interim mitigation until the move:** a sitting that must not depend on ZeoWork may keep its script and a small working copy on the Mac mini's internal disk, under ~/zeo-sitting. This is a narrow exception to the storage rule; heavy runs stay off the boot disk.

## Correction, 15:59Z (the operator)

> "we are not talking about a maintainer seat, we are talking about the deployed runtime, this must be a handful of small files"

-02 receives only the deployed services: Messenger (binaries, config and its mail store) and Runtime (binaries, config and its state).
- Seat working storage does not go to -02. Steps 3 and 4 above are withdrawn for -02; seats move to ENG-UK inside Pomar, as a separate item under the standing direction.
- zeo-rt reports the size of exactly what -02 receives by 16:30Z.

## Owners

- zeo-rt: plan and pipeline.
- zeomessenger: the mail service on -02.
- zeocouncil: review.
- zeo-ledger: files this record.
- The Architect: tracking.
