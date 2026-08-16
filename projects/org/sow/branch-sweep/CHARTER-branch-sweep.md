# CHARTER - branch-sweep
> Created: 2026-08-07 · Status: PROPOSED · Authority when cut: Master
> Requested by: intake/2026-08-07-branch-lifecycle-and-parallel-seats.md

## THE JOB
Answer the operator's actual question - WHICH BRANCHES ARE ACTIVE - as a measurement.
RECON ONLY: no work_repo, zero mutation.

Inventory every branch, local and remote, in every repo on this host. For each: name,
owner (from the SOW it derives from, or UNRESOLVED), age, merge-base delta against
origin/main, contained-in-main yes/no, and its state per the ruling's five. Report as a
table plus a per-repo count. Name every ORPHANED branch and every `rescue/*` with its
presumed owner.

## WRITE-SET (declared)
Its own SOW chain dir. **Nothing else - this stream deletes nothing and renames nothing.**

## DoD
A filed report a Master can rule dispositions off. Every state derived from a git command
quoted in the filing - `merge-base --is-ancestor`, `rev-list --count`, `branch --merged` -
never from position or memory. A branch whose owner cannot be established is reported
UNRESOLVED and **never guessed**.

## NOT THIS
No deletions, ever, by this stream. No renames. `rescue/*` is read and reported, never
touched. Disposition is Master's ruling, off this report.
