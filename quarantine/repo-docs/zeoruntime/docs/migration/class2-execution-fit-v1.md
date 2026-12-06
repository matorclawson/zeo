# Deterministic execution fit

`internal/executionfit.Evaluate` is the package-first seam agreed with Runtime
under `zeo-rt-sched-SOW-04`. It returns `ALLOCATE` or `REFUSE` with a typed
reason and a copied input trace. It is not installed admission, a resource
reservation, a work claim, or a new scheduler. There is no new CLI or daemon.

Class 2 eligibility requires remaining time at least execution estimate plus
cleanup plus margin. Equality passes and a late start can pass. The result
records execution stop, cleanup end and the complete window separately.
Negative or overflowing durations refuse. Zero cleanup or margin needs an
explicit adopted policy; a zero execution estimate refuses.

The caller explicitly marks every metric known with `Sample.Complete`, and
supplies a fresh, evidence-bound sample and a versioned
freshness/load policy. Missing, stale, future, invalid or non-finite data
refuses. `Policy.Version` must equal `CurrentPolicy`, whose supported identity
is `exec-class-1-operator-pressure-only-20261019`; old and unknown identities
refuse with `invalid_policy`, so a trace cannot label new semantics as an old
policy. CPU is measured idle cores, never load or hardware count alone. Disk
is available bytes on the target volume. The operator's 19 October pressure-only
policy requires exact `kern.memorystatus_level > 10`: 10 refuses and 11 passes
this check. The different `kern.memorystatus_vm_pressure_level` enum cannot
substitute for it. Requested memory remains a declaration for the receiving
authority's configured budget and watchdog; this library grants no reservation.

Raw page counts and page size stay in the trace when supplied. The historical
`(free + inactive + speculative + purgeable) * page_size` calculation and its
75% ceiling remain diagnostic fields only. Neither a request above those values
nor missing/overflowing optional page diagnostics causes refusal.
`MemoryEvidenceValid` distinguishes valid diagnostics from unavailable ones;
required pressure must still be known and valid. `Sample.Complete` attests to
required CPU, pressure, disk and load observations, not optional page counts.

Class 1 returns `class1_no_slot_required`: the consumer routes it to ordinary
own gates, without interpreting this as a capacity blocker. Campaigns,
estimates of at least 30 minutes, requests above 4 CPU or 8 GiB cannot evade
Class 2 by declaring Class 1. Classes 3 and 4 return their explicit owner or
operator routes and never receive a Class 2 allocation.

The existing authority must remeasure at actual start and serialize outstanding
reservation accounting with claim acquisition. A pure decision cannot mint a
fit token, authenticate its inputs, reserve capacity, mutate the work store or
enforce a process deadline. All such effects remain with their admitted owners.
Configured resource budgets and held claims still apply even though the
available-page memory gate was removed. Recheck CPU, pressure and disk at start,
explicitly re-read `kern.memorystatus_level`, retain the watchdog/hard stop,
and account for pending work once. On macOS, `RLIMIT_AS` and `RLIMIT_DATA` do
not enforce the stated memory ceiling; an rlimit does not satisfy this control.
The job watchdog must sample aggregate RSS of the whole process group and all
tracked descendants, including those in separate sessions, and kill owned
processes at the job's stated memory ceiling. Recheck process birth identity
before signals. Failed RSS/custody observations cannot count as zero usage or
successful cleanup: stop safely and retain an uncertain claim until reconciled.
The memory policy change does not waive these controls or transfer older gate
receipts. RSS is a resident-set limit: macOS compression removes pages from RSS,
so it does not guarantee a total physical-footprint ceiling. A consumer needing
that ceiling must measure `ri_phys_footprint` instead.

Sampled descendant tracking is a lower bound, not hostile-code isolation. A
setsid/fork/exit sequence between observations can escape the tracked set. With
an actual per-job UID, any other process under that UID is a custody gap: stop
the owned processes and retain UNKNOWN. A shared UID alone cannot establish
that another process belongs to this job.

macOS has no pidfd: a birth recheck immediately before a signal still leaves a
recheck-to-kill race between the observation and the kill syscall. Do not use
killpg unless a birth-verified current member of that group is alive. Resource
sums must be overflow-checked; unknown or overflowing usage counts as over the
limit. A failed, stale or level-at-most-10 startup re-read refuses, with no
fallback to the admission sample. Each receiving executor must state its actual
observation cadence and signal timing; this pure library installs no watchdog.
An uncertain original retains its existing claim; this helper never releases,
reassigns or replays it. Future readiness integration remains separately scoped.

Source qualification, review, trusted fork publication, merge and installation
remain separate. Existing source hooks are unchanged.
