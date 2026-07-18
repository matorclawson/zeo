---
ruling: "021"
title: "The full ruling lifecycle, operator-ruled - F1 ratified MODIFIED: Sparring cosigns org-scope with RATIFY VETO MODIFY, and a ruling is not CLOSED until it demonstrably trickled DOWN - the receiving stream cites it - with every state of the cycle enforced by sow-lint bytes, never by doctrine alone"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-07-18 (in-session, ratifying and extending RULING-020 s5), ducktyper/sow/master/MASTER-SOW-02-process-robustness-findings.md
created: 2026-07-18
updated: 2026-07-18
landing_commit: self
cosign: "extends the F1 mechanism SPARRING-COSIGN-SOW-71-72-74 already signed; the DOWNWARD half is new and travels to Sparring with the next drop for cosign per this rulings own gate - Master records the operator-authority waiver for its immediate arming, dated, reasoned: the operator IS the ratifying layer, a second signature on the operators own directive is circular"
binds: [all-streams, master, sparring, docs-sort]
genre: ruling
---
# RULING-021 - a ruling is a CYCLE, not an emission. Operator-ruled, bytes-enforced.
[BYTES-READ: RULING-020 as landed 02a9572; the cosign 0d7606b; the operator directive verbatim
this session. The citation-is-receipt precedent: BOOT-MASTER s6, measured 2026-07-17 - every
landed ruling cited by 2-12 SOWs; the mechanism works, it is merely unenforced.]
**0 - THE OPERATOR'S FRAME, RECORDED VERBATIM IN SUBSTANCE.** Sparring cosigns more, with
three options: ratify, veto, or MODIFY. And just as a ruling goes up for its second signature,
it must come DOWN: "issuing rulings in the ether is pointless" - a ruling requires that it has
trickled down and the little Claude affected by it has understood it. ALL of it enforced by
sow-lint bytes, "not just through a prompt or a doctrine."
**1 - THE LIFECYCLE, FIVE STATES, EACH A BYTE-CHECKABLE FACT:**
  FILED      -> the ruling file exists, landing_commit set (existing gate)
  COSIGNED   -> scope: org only: a landed cosign artifact names it, verdict RATIFY or MODIFY
                (a MODIFY cosign names its changes; Master appends them as a dated amendment
                and the amended ruling is what binds) - or a dated reasoned Master waiver.
                VETO -> status flips VETOED (new enum value), the ruling never binds, the
                requester re-rounds. Project-scope rulings skip this state (Master-final).
  DELIVERED  -> the board renders the target streams row ANSWERED (existing mechanism)
  RECEIVED   -> every stream named in binds: (or resolved from requested_by for stream-scoped
                rulings) has filed a subsequent SOW citing RULING-NNN. THE CITATION IS THE
                RECEIPT - no acked_by field, no separate act, the existing measured mechanism
                (2-12 citations per ruling) made mandatory-visible instead of optional-invisible.
  CLOSED     -> cosigned AND received. Only then does the question leave the boards attention.
**2 - THE ENFORCEMENT, ALL IN sow-lint (chartered to DOCS-SORT, the toolsmith, folding into
the RULING-020 s3 build):**
  (a) check_cosign: status ACTIVE + scope org + no landed cosign naming it + no waiver -> the
      gate RULING-020 s5 built, NOW ARMED by this ratification. Verdict enum extends to
      RATIFY | VETO | MODIFY per the operator.
  (b) check_reception: for each ACTIVE ruling, grep the binds-resolved streams SOWs filed
      AFTER the rulings created: for the literal RULING-NNN. Absent -> the ruling renders
      IN-FORCE-UNRECEIVED on the board, per stream, dated. Not a block on the ruling (it IS
      in force - work must not stall on a dormant streams silence) but a LOUD standing flag
      that survives until the citation lands. The boards ANSWERED-maybe-unread section is
      subsumed by this richer state.
  (c) the per-stream inbox (sow-lint --inbox, RULING-020 s3s zoom level 3) opens with the
      streams UNRECEIVED rulings - a booting stream reads its debts first. This is the
      drain MASTER-SOW-02 finding 3 asked for, placed at the one guaranteed moment: boot.
  (d) UNDERSTOOD stays human, honestly: bytes can prove citation, not comprehension. The
      citing SOW must cite in a claim or design context (not a bare list) - the WARN-first
      ladder applies; Masters byte-review of the citing SOW is where understanding is judged.
      Stated so nobody mistakes the gate for more than it proves (presence of receipt, not
      quality of reading - the s14 presence-vs-behavior line, honestly drawn at the layer
      where behavior needs eyes).
**3 - THE WAIVER DISCIPLINE (the escape hatch priced).** A Master waiver on the cosign gate
names its reason and lands IN the ruling (dated line, mutable-status-adjacent, appended). The
board renders WAIVED-UNCOSIGNED distinctly. If waivers exceed cosigns over any sprint, that is
a standing finding the next session record MUST carry - the gate-is-theater tell, pre-registered.
**4 - THE BUG FILED WITH THIS RULING (found by this rulings own predecessor landing):**
sow-lint 0.6.0 check_requested_by ghost-WARNed RULING-020s three requested_by paths while
check_answered simultaneously resolved all three ANSWERED - two checkers, one disk, opposite
verdicts on files whose existence is md5-verified (MAS-READ-27). Likely a root-relative vs
cwd resolution split. DS diagnoses; the fix rides the (a)/(b) build. Until fixed, a
requested_by-ghost WARN on a path the board resolves is KNOWN-FALSE-POSITIVE class.
**5 - SEQUENCING.** (a) arms now (ratified). (b)/(c) build in RULING-020 s3s layer 5, AFTER
the backfill per the standing order. The 13 current ANSWERED-maybe-unread rows are the first
reception-backfill corpus: streams cite on their next natural SOW, no synthetic acks.
