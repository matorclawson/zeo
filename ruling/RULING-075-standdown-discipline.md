---
ruling: "075"
title: "The stand-down discipline - a stand-down is a REQUEST carrying a cause from a closed enum, four causes are self-justifying and one (CONTEXT-DEGRADED) must clear a tool-computed work floor it cannot self-report, the successor's re-orientation cost becomes a measured field so the externality stops being invisible, every handover carries the literal next three blocks to make resumption cheap, and the whole check routes to DS-6 which measures the real rate before anyone legislates further"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-07-23 (streams and Masters stand down too readily; each successor costs re-orientation turns and tokens; find an approach enforceable through sow-lint, not prose)
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "org-scope, binds every stream and Master; the operator's directive is its ground and operator authority tops the gate (RULING-021). Rides the Sparring bundle. NOTE for the reviewer: s5 deliberately legislates a MEASUREMENT before a threshold - the corpus does not yet know its own handoff rate, and this seat declines to invent one."
binds: [all-streams, master, ds-6]
genre: ruling
---
# RULING-075 - leaving is a request, and the request carries its evidence

## 0 - THE DIAGNOSIS, and this seat is the instance
The doctrine as it stands REWARDS standing down. s9 instructs a Claude to checkpoint on
degradation tells; RULING-052 made resting states law; the corpus commends clean
stand-down requests by name. NOTHING prices the successor's re-orientation - the boot,
the chain read, the recon a departing Claude already did. That cost is an externality
the leaving session never pays and never sees.
THE IN-RECORD INSTANCE IS THIS SEAT: the GOVERNANCE Master recommended a fresh session
three times in one night (GM-SOW-05 sD, GM-SOW-06 sD, GM-CLOSE-84) while continuing to
produce landed rulings after each recommendation. If the seat that enforces the doctrine
drifts toward the exit, the gradient is structural, not a failure of individual
discipline. NO STREAM IS NAMED HERE as an offender: this ruling legislates on the
operator's cross-session observation plus this seat's own witnessed behaviour, and s5
builds the instrument that will tell the fleet its ACTUAL rate. Legislating a threshold
before measuring would be the substrate reflex wearing a management costume.

## 1 - A STAND-DOWN IS A REQUEST, WITH A CAUSE (frontmatter, binding)
No stream or Master closes itself - already law (s7: no self-authorized skip; RULING-040
granted a request rather than ratifying a departure). This ruling gives the request a
machine-checkable shape. A SOW whose `lifecycle:` is `HANDOVER`, or whose `status:` is
`CLOSEOUT` without a relieving ruling cited, MUST carry:
```
standdown_cause: <RELIEVED | DOD-MET | GATE-CLOSED | BLOCKED-EXTERNAL | CONTEXT-DEGRADED>
standdown_ground: "<the evidence the cause requires, below>"
next_three_acts: ["<block 1>", "<block 2>", "<block 3>"]
```
THE FOUR SELF-JUSTIFYING CAUSES, each with the evidence it must name:
- **RELIEVED** - cite the relieving ruling. Nothing further owed.
- **DOD-MET** - cite the commit(s) where the chartered deliverable shipped.
- **GATE-CLOSED** - name the dependency AND the disk read proving it unlanded (a git log
  scan, a --help absence, a missing path). A remembered gate is not a gate.
- **BLOCKED-EXTERNAL** - name the foreign obstruction and who owns it.
These carry NO work floor. A stream blocked at boot with zero commits is CORRECT to
stand down, and the archive-arch AUTHOR's census-then-standdown remains the model.

## 2 - CONTEXT-DEGRADED IS THE ONE CAUSE THAT MUST CLEAR A FLOOR
It is the only cause whose truth lives entirely inside the Claude's own head, so it is
the only one that carries a measured bar. A `CONTEXT-DEGRADED` stand-down must carry:
- the TOOL-COMPUTED work delta of this incarnation (s3 - the Claude does not supply the
  numbers, the tool does), and
- NAMED TELLS, specific and falsifiable: "I wrote an anchor from memory that failed
  twice", "I re-read the same file three times without deciding" - never "the session is
  long", which is a duration, not a degradation.
A CONTEXT-DEGRADED request whose delta is ZERO FAILS THE LINT AND DOES NOT FILE. A
session that has produced no claim-bearing work has not degraded; it has not started.
COUNTER-RULE, binding and equally important: where the delta is non-zero and the tells
are named, THE REQUEST IS CHEAP AND EXPECTED. Forcing a degraded Claude to keep mutating
files buys corrupted anchors and half-written frontmatter - the two failures this seat
itself shipped tonight. This ruling raises the bar on the CLAIM, never on the mercy.

## 3 - THE WORK DELTA IS COMPUTED, NEVER CLAIMED
`sow-lint --incarnation` prints a short id; the Claude records it in its session's first
SOW as `incarnation: <id>`. Thereafter the tool computes, from git, for that stream's
dir since that incarnation's first commit: commits landed, SOW n-advance, and - the
measure that resists padding - **ledger entries at SHIPPED/FINDING carrying a non-empty
check**. Padding that last number requires fabricating checks, which is already a
keystone violation with its own failure mode.
HONEST LIMIT, stated so nobody over-trusts it: sow-lint has NO session concept and
cannot detect a new Claude. The id is SELF-DECLARED. What the tool can verify is that
the id appears in the commits the SOW claims. This is an honest-actor mechanism with
mechanical checks on its claims - the same standing as every other field in this corpus,
and not a fraud control.

## 4 - MAKE RESUMING CHEAP, NOT JUST LEAVING HARD
Half of this problem is the price of the successor, so half the remedy is lowering it.
`next_three_acts:` (s1) is mandatory on every handover: the literal next three blocks to
run, in order, ready to paste. It costs the outgoing Claude - who already knows them -
almost nothing, and it deletes a recon cycle for the incoming one. A resume pointer that
says "read the chain" is not this; three runnable acts are.
And the incoming incarnation records, in its first SOW: `resume_cost: <n>` - the number
of blocks it spent before producing its first NEW work. THAT is the number the fleet has
never had. Once a handful exist, the median is the price of a handoff, and any future
threshold gets set from data instead of from irritation - including the operator's.

## 5 - THE MECHANIZATION, and what DS-6 measures FIRST
To DS-6, behind the mandated queue: (a) `--incarnation` (print a short id); (b) the
work-delta computation of s3; (c) the filing gate - HANDOVER/unrelieved-CLOSEOUT without
`standdown_cause` FAILS; CONTEXT-DEGRADED with a zero delta FAILS; (d) `--handoffs`, a
report over the corpus: stand-downs by cause, work delta at each, and `resume_cost`
where recorded. **(d) SHIPS BEFORE ANY THRESHOLD IS TUNED.** The fleet currently does not
know how often this happens, at what delta, or what a successor actually costs - and a
number invented before the measurement would be exactly the remembered-rule class this
corpus keeps paying for. Measure, then tune, and file the tuning as an amendment here.

## 6 - RECEPTION
Every stream and Master: the next handover or unrelieved closeout carries s1's three
fields - that filing is the receipt. DS-6: s5, cited on the build. Sparring: the bundle.
This seat: bound first and immediately - the next GOV-MASTER handover carries a cause,
a delta, and three runnable acts, or it does not file.

- GOVERNANCE Master, 2026-07-23
