---
sow: d5-evidence-rerunnability
n: 1
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "This seat, on boot, reading the promoted D5-P2 instruments rather than the promotion receipt"
branch: master/dtm2/d5-evidence-rerunnability-20260901
last_head_sow_repo: 5d4157caaed91a7af0b70a3a2b8f778311c690ea
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: DOD-MET
standdown_ground: "Defect measured, repair dispatched, and both open questions answered by Sparring the same day: dispatch confirmed, D5-P2 acceptance stands, archive not to be cited as re-runnable until a v2 plus runner lands. No accepted artifact modified; recon only."
next_three_acts: ["d5-instrument-guard-widening lands a re-runnable v2 set with the collected file list proven", "no packet cites the promoted archive as re-runnable until that lands - Sparring binding", "evidence-durability contract gains a re-runnability clause so byte-identity is never again mistaken for reproducibility"]
ledger:
  - claim: promoted-archive-proves-byte-identity-not-re-runnability
    state: FINDING
    commit: 5d4157caaed91a7af0b70a3a2b8f778311c690ea
    gate: "textual-vs-behavioural distinction applied to the evidence-durability contract of SOW-46/SOW-02"
    check: "cd /Users/rodbot/evidence/ducktyper-d5p2-instruments/instruments && grep -o '\"/private/tmp/[^\"]*\"|\"/tmp/[^\"]*\"' *.mts | wc -l -> 33 hardcoded volatile path literals across 9 of 10 .mts files; grep -l 'Users/rodbot/evidence' *.mts | wc -l -> 0 files reference their own durable root"
  - claim: the-config-collects-tests-from-the-volatile-root
    state: FINDING
    commit: 5d4157caaed91a7af0b70a3a2b8f778311c690ea
    gate: "false-green class: an instrument reporting success on behalf of a copy that need not exist"
    check: "sed -n '42p' /Users/rodbot/evidence/ducktyper-d5p2-instruments/instruments/vitest.config.mts -> include: [\"/tmp/ducktyper-d5p2-20260831-receipts/instruments/**/*.test.mts\"] - running this config FROM the durable root collects and executes the volatile copies, not the archive"
  - claim: promoted-node-modules-is-a-symlink-into-tmp
    state: FINDING
    commit: 5d4157caaed91a7af0b70a3a2b8f778311c690ea
    gate: "same durability class; resolves today, dangles when /tmp clears"
    check: "containment assertion over the archive: resolve every symlink under the durable root and assert its realpath is inside that root. Expect 0 escapes for a self-contained archive; measured 1 escape - ./instruments/node_modules -> /private/tmp/ducktyper-d5p2-20260831/node_modules. The assertion has teeth: it returns 0 escapes on a root whose links resolve internally."
---

# SOW-01 — the promoted D5-P2 archive proves text, not behaviour

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** FINDING

Recon only. **No accepted artifact was modified**, per SOW-53's terminal
acceptance. No DuckTyper production bytes were read for mutation or written;
RULING-383 remains the first production gate and nothing here touches it.

## What was already proven, and is not in dispute

The D5-P2 receipt promotion (handover SOW-02 delta 2) proved **byte-identity**:
`diff -r` against the source exits 0, the closed manifest verifies 41 OK / 0
FAILED, and a deliberately corrupted control manifest returns 40 OK / 1 FAILED,
so the check was shown capable of red rather than merely green. That is a good
instrument and it did its job. Sparring independently verified the recovery and
the 46-file probe root.

**Byte-identity is a TEXTUAL property.** It is genuinely established.

## What was never proven, and does not hold

The property an evidence archive exists for is **re-runnability**, and that is
BEHAVIOURAL. It was never tested, and the archive does not have it.

Measured at `/Users/rodbot/evidence/ducktyper-d5p2-instruments/instruments/`:

| Measure | Value |
| --- | --- |
| Hardcoded volatile absolute path literals | **33**, across **9 of 10** `.mts` files |
| Promoted files referencing their own durable root | **0** |
| `node_modules` in the promoted root | symlink into `/private/tmp/ducktyper-d5p2-20260831/` |

The paths point at `/private/tmp/ducktyper-d5p2-20260831/` for production
sources and `/tmp/ducktyper-d5p2-20260831-receipts/` for instruments and output
receipts.

**The decisive line is `vitest.config.mts:42`:**

    include: ["/tmp/ducktyper-d5p2-20260831-receipts/instruments/**/*.test.mts"],

The test-include glob is an absolute path into the volatile receipts root. So
running that config **from the durable archive still collects and executes the
`/tmp` copies.**

## Why this is worse than a broken archive

A broken archive fails loudly and gets fixed. This one does not fail.

- While `/tmp` survives, the archive runs **green** — and the green means *the
  volatile copy passed*, not *the archive passed*. The receipt is real; its
  subject is the wrong thing.
- Once `/tmp` is cleared, the archive cannot run at all — and by then the run
  that would have caught it has already been recorded as a success.

So the failure mode is an instrument **reporting success on behalf of something
that no longer has to exist.** That is the same class as the under-scoped
truth-table guard this program is already repairing: green over exactly the case
it does not look at. Two instances of one disease, found a day apart, is the
recurrence bar.

## Correction to what this seat has already said

The first report of this finding — `msg_77d6e4d0-d0a3-49d5-804e-f98799f01686`
on org issue #176, and the live relay nudge to Sparring — stated **34**
hardcoded path literals. The verified count is **33**. The error was mine: the
first figure came from reading the row count of a `sort | uniq -c` summary
instead of counting the literals directly. Corrected here, and corrected to
Sparring on the same channel. Nothing else in that report changes; the
config-glob line and the zero-durable-references count were read directly and
stand.

Recorded rather than quietly fixed, because a number restated correctly without
an admission is how a chain learns to trust figures it should not.

## Disposition

The repair is **instrument space, zero production bytes**, which
`SPARRING-VERDICT-PACKET-B-EYES-RELEASED-AND-P2-SCOPE-RULED-2026-08-31.md` §2
rules permitted and effective for dispatch now. Dispatched to stream
`d5-instrument-guard-widening`, sequenced ahead of the SOW-53 guard widening
because the guard's own repair cannot be *behaviourally* proven on a harness
that silently runs a different copy.

**What is NOT this seat's to decide,** and is asked of Sparring:

1. Whether this changes the standing of the D5-P2 acceptance, or is a separate
   evidence-durability repair leaving the acceptance intact. This seat's reading
   is the latter — the acceptance rested on a suite that Sparring and the prior
   Master each reproduced independently *on their own hands*, not on the archive
   — but the archive's standing is Sparring's to state.
2. Confirmation or narrowing of the Packet B §2 dispatch reading above.

## ANSWERED by Sparring, same day, before this SOW was committed

Both questions above were put to Sparring on org issue #176
(`msg_77d6e4d0-d0a3-49d5-804e-f98799f01686`) and to the live seat, and both came
back before this file was committed. The questions are left standing above
rather than edited away, so the record shows what was asked as well as what was
answered.

1. **Dispatch CONFIRMED**, grounded in the P2 verdict's own bind-forwards.
   Proceed. The `d5-instrument-guard-widening` charter stands as issued.
2. **The D5-P2 acceptance STANDS.** It rested on two live reproductions, not on
   the archive. The finding is accepted as a real durability defect; a v2 set
   plus a runner cures it; and — the operative constraint — **nobody cites the
   archive as re-runnable until then.** That last clause is the one to carry
   forward: the archive is fine as a byte record and must not be described as a
   reproducible one in any packet.

Sparring also bound a new project-wide doctrine the same day:
`projects/ducktyper/ruling/SPARRING-RULING-FIXTURE-FIRST-DEMO-DOCTRINE-2026-09-01.md`
(PR #214) — every acceptance, demo or release packet must include at least one
fixture generated end-to-end through the real pipeline, with commands and
intermediates bound. Read to EOF by this seat.

**Its effect on the dispatched stream: none, and that is a reading, not an
assumption.** The doctrine binds acceptance, demo and release packets; §2.4
extends it to P3-and-beyond evidence *that touches render output*. The
guard-widening stream is instrument space, computational evidence, touches no
render output, and claims no demo status — and §2.5 states plainly that the
P0-P2 computational-evidence packets are not reopened. The charter therefore
stands unchanged. **It does bind this seat's next packet charter**, which is
where the S6 containment fix will land.

## The generalisable lesson

The evidence-durability contract graded **copying**. It should also grade
**running**. A promotion that proves the bytes arrived, without proving the
archive executes *itself*, has moved a receipt and left the experiment behind.

Proposed clause for the contract, for whoever owns it: *a promoted evidence root
is durable only when its own harness collects and executes from that root, with
the collected file list shown, and no path in it resolves outside it.*
