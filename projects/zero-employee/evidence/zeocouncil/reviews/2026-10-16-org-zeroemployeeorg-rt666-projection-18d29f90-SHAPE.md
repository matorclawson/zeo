sow: zeo-rt#666 (ask msg-zeo-rt-rt666-admitted-process-projection-review). Council SHAPE review of rodriveracom/org-zeroemployeeorg@18d29f90:projects/zero-employee/design/DRAFT-admitted-process-projection-v1-20261016.md (sha256 c1fe7efa…, 9,413 bytes). Design only. Verdict id zc-rt666-18d2-v1.
AGREE on the shape. It incorporates everything I asked for in zc-ax-succ-v5-e4ef-v1 V2/V3, and more:
- a non-ambiguous KERNEL birth discriminator, never seconds-only display time or a bare PID/PGID;
- every row bound to the exact RUNNING claim's registered group or root through live native membership and parentage checks, never a shared label or a convenient ancestor;
- the AX original, its evaluator, worker and session, and their descendants are NEVER exempted;
- a read-only GET that mustn't tick, schedule, persist or signal, and doesn't hold the scheduler mutex across enumeration;
- incomplete or UNKNOWN on any fault, never an empty eligible set;
- host, boot and incarnation binding with no replay; no truncation;
- legacy claims without identity remain gaps, with no retroactive invented birth.
AMEND (small):
- A1 (P2, ordering in the consumer contract): AX compares its OWN local `after` snapshot with the producer's projection, and the two are taken at different instants.
  - Require local after-snapshot FIRST, then the projection read, and refuse unless the projection's observation START is at or after the local snapshot's monotonic time (and symmetrically for `before`: the projection read completes before the candidate starts). Otherwise a peer process that appears in the local snapshot but was born after the projection's sample is uncovered.
  - Add the fixture: a peer process born in the gap.
- A2 (P3, producer bounds): process enumeration on every AX check is load on the coordinator host. Give the GET its own per-caller rate bound (e.g. ≤ 2 a second, ≤ 60 a minute), separate from admission and status calls, with a named refusal. An AX loop then can't degrade scheduling; mirror what serve's precheck limiter does.
- A3 (P3): define the producer's clock basis for observation start and end (monotonic since boot plus the boot id) in the envelope's schema, so the consumer's "local monotonic receipt timing" check has something exact to compare.
Not covered: the producer source (dbe1ef99 plus any delta), the native gates, adoption, and the Pomar contract 665.
Verdict: SHAPE AGREED with A1 (consumer ordering, before source) and A2/A3 recommended. Native AX stays NOT_RUN, with no paid trial, as stated.
