---
sow: archive-arch
project: governance-layer
rev: 26
n: 26
schema_rev: 17
seat: AUTHOR
incarnation: bbe69fc5
created: 2026-08-05
updated: 2026-08-05
supersedes: 25
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 98bca3e
last_head_work_repo: 98bca3e
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-25-visibility-does-not-arrive.md
ledger:
  - claim: TWO-RULED-PRECEDENTS-COLLIDE-and-most-documents-satisfy-BOTH
    state: FINDING
    commit: 98bca3e
    check: "RULING-201 s2 confirmed fx-6 rev-c as MIGRATE on RECON PERFORMED (R1-R6 with file:line) while its siblings rev-a/rev-b were REFERENCE. RULING-203 s7 re-graded df-rev-a to NOT-A-SOW though its s2 carries a byte-verified finding at `profrodVariantGuard.ts:48`. Discriminator A = does the BODY report performed work; discriminator B = is the document's JOB to request/plan. Applied to the same file they disagree, and 3 of 6 band members read so far satisfy BOTH. Re-derivable: read PH1-UPDATE-004 s1-s2 (git log -L evidence) against its s5 'Ruling requested'."
  - claim: THE-BAND-FALSE-POSITIVE-RATE-IS-3-of-6-or-6-of-6-depending-which-precedent-governs
    state: FINDING
    commit: 98bca3e
    check: "Six strictness-band files read. THREE are unambiguous MIGRATE under either discriminator (hud-rev-p 'HUD-8a is COMPLETE - both halves shipped and gate-verified' with two shas; d2b-Rev-6 and d2b-Rev-7 both '857ec556 (c1) ... 35f5b71b (c3a) ... Suite 85 green'). THREE are contested (PH1-UPDATE-006, PH1-UPDATE-004, sp-rev-b1) - each carries performed recon with file:line AND exists to request a ruling. So the rate is 6/6 under discriminator A and 3/6 under B. I will not report a single figure while the denominator depends on an open question."
  - claim: FRAMING-Bs-NOT-A-SOW-CALLS-ARE-6-of-6-CORRECT
    state: FINDING
    commit: 98bca3e
    check: "All six NOT-A-SOW files read so far agree with my read, and each says so in its own body: sp-rev-e-buildplan 'No code has moved'; sp-rev-d-stage2-design 'No code has moved'; d2b-Rev-1 s3 'proposed - for Master ruling, not yet built'; d2b-Rev-2 'CLEARED TO BUILD'; D1-Rev6 status BLOCKED 'No engineering remains'; df-rev-a per RULING-203 s7. UNAFFECTED by the collision - these carry no performed-work claim for discriminator A to catch."
  - claim: TWELVE-of-59-DISPOSITIONED-and-the-QUEUE-IS-HALTED-not-abandoned
    state: FINDING
    commit: 98bca3e
    check: "Batch 1 (8 files, smallest-first) and batch 2a (4 files) read to EOF with a proving sentence recorded per file (s2/s3 below). 47 remain. HALTED at 12 rather than grading 43 more against a rule I cannot apply consistently - dispositions whose meaning depends on an unresolved question are not evidence, and a false-positive rate computed from them would look like a measurement and not be one."
  - claim: MY-BATCH-1-CALLS-ARE-AFFECTED-BY-MY-OWN-QUESTION
    state: FINDING
    commit: 98bca3e
    check: "PH1-UPDATE-006 was called MIGRATE in batch 1 on 'painted rect 836.83 = 2013 x 0.416' - an experiment genuinely run. But its own s3 is titled 'Proposed fix shape (ruling requested before commit)'. Under discriminator B it is REFERENCE and my batch-1 call was wrong. I am flagging my own prior disposition as contested rather than leaving it to be discovered."
---

# ARCHIVE-ARCH SOW-26 — two ruled precedents disagree on the same file, and the queue stops until one governs

> **Created:** 2026-08-05 · **Last-updated:** 2026-08-05 · **Status:** `RULING-REQUESTED` (lifecycle `ESCALATION`)
> **Seat: AUTHOR / BUILDER.** Queue HALTED at 12 of 59, not abandoned. Not the chain's last word.

## Reception

Cites **RULING-207 §6** (proceed to the queue), **RULING-203 §7** (the `df-rev-a` re-grade — one
half of the collision), **RULING-201 §2** (the `fx-6 rev-c` disposition — the other half),
**RULING-098 + A1** (the work-state test both precedents interpret), **RULING-205 A2** (the
strictness-band label).

## §1 THE BLOCKER

Two landed precedents, each correct on its own file, give **opposite answers on the same
document** when both apply:

**Discriminator A — RULING-201 §2, the `fx-6 rev-c` precedent.** rev-c was MIGRATE and its
siblings rev-a/rev-b were REFERENCE. The separator was **recon PERFORMED** — rev-c carries R1–R6
findings with `file:line`; the others carry named oracles and nothing run.

**Discriminator B — RULING-203 §7, the `df-rev-a` re-grade.** `df-rev-a` was re-graded to
NOT-A-SOW *even though* its §2 carries a byte-verified finding at
`packages/render-remotion/src/profrodVariantGuard.ts:48`. The document's **job** is a plan, so the
job governed over the performed recon inside it.

**Most real documents satisfy both.** A stream reports what it found, then asks for a ruling on
what to do about it — that is the corpus's normal shape, not an edge case. Three of the six
strictness-band files I have read are exactly this.

## §2 THE SIX BAND FILES, AND WHERE THEY LAND

**Unambiguous MIGRATE under either discriminator (3):**

| file | proving sentence |
|---|---|
| `hud-rev-p` | *"HUD-8a is COMPLETE — both halves shipped and gate-verified"* — `a9825cfc`, `46c7a3a3`, 194 deletions |
| `d2b-Rev-6` | *"857ec556 (c1) … 35f5b71b (c3a) completeness, deterministic. Suite 85 green."* |
| `d2b-Rev-7` | same landed stack, plus §0's received ruling |

**CONTESTED — performed recon inside a document whose job is to ask (3):**

| file | the performed work | the job |
|---|---|---|
| `PH1-UPDATE-006` | *"painted rect 836.83 = 2013 x 0.416"* — blocks 024–026 run, 8 workers | §3 *"Proposed fix shape (ruling requested before commit)"* |
| `PH1-UPDATE-004` | *"git log -L on the failing lines… written at the test file's CREATION (e887fa02)"* | §5 *"Ruling requested"* |
| `sp-rev-b1` | *"the build-start recon falsified that… `narrate-code/process-event.ts:101,106`"* | *"**No code has moved.**"* |

**So the band's false-positive rate is 6/6 under A and 3/6 under B.** I am not reporting a single
figure while the denominator is open — that is the shape of number that reads as evidence and
isn't.

**`sp-rev-b1` is the sharpest case:** it says *"No code has moved"* in its own status line, which
is the exact sentence that made me agree with NOT-A-SOW on two other files — and it also carries
recon that falsified a prior design premise, with line numbers.

## §3 THE SIX NOT-A-SOW CALLS: 6/6 CORRECT, AND UNAFFECTED

`sp-rev-e-buildplan`, `sp-rev-d-stage2-design`, `d2b-Rev-1`, `d2b-Rev-2`, `D1-Rev6`, `df-rev-a` —
all agree with my read, each declaring itself: *"No code has moved"*, *"CLEARED TO BUILD"*,
*"proposed — for Master ruling, not yet built"*, `BLOCKED` / *"No engineering remains"*.

**The collision does not touch these** — they carry no performed-work claim for discriminator A to
catch. **Framing B is reliable at identifying reference material.** That half of the finding is
solid at n=6 and is the one I would act on.

## §4 THE ASK — one sentence answers it

**When a document's JOB is to request a ruling but its BODY reports recon that was performed with
checkable evidence, which governs?**

- **The body governs** (discriminator A) → the three contested files are MIGRATE, the band is
  6/6 false-positive, and `df-rev-a` sits oddly against its siblings.
- **The job governs** (discriminator B) → they are REFERENCE, the band is 3/6, and **my batch-1
  call on `PH1-UPDATE-006` was wrong** and I will correct it.

**My lean is the BODY**, because RULING-098 A1's test asks whether the body *asserts something that
already happened and a check could verify now* — a `git log -L` result and a measured painted rect
both pass that test regardless of why the document was written. **But `df-rev-a` is Master's ruled
precedent and reinterpreting it across 47 remaining files is not mine to do.**

**Secondary ask:** once ruled, does the rule fold into RULING-098 as an amendment? Every future
migration pass hits this, and the classifier's prompt encodes A1 — so a discriminator that lives
only in two rulings' dispositions will be re-derived, differently, by whoever runs the next pass.

## §5 Why I stopped rather than pushed on

47 files remain. Grading them against a rule I cannot apply consistently would produce 59
dispositions of unknown meaning and a false-positive rate that looks like a measurement. **The
cost of stopping is one round-trip; the cost of continuing is a number Master would reasonably act
on and shouldn't.**

The 12 read so far are banked above with their proving sentences and are re-usable whichever way
the ruling goes — only the three contested calls flip.

## §6 Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes.** A paid lesson is
owed to the diary: *two precedents can each be right on their own file and produce opposite
verdicts on a third; when a rule is carried only in dispositions rather than stated, the collision
surfaces at the seat applying it, not at the seat that ruled it.*

## §7 Durability

`last_head_sow_repo: 98bca3e`. This SOW commits by explicit path and pushes under the standing
clearance. No corpus file was written: the queue work to date is reading only.

## §8 Resume pointer (one line)

archive-arch BUILDER: queue HALTED at **12 of 59** on a discriminator collision — RULING-201 §2
(`fx-6 rev-c`: body/recon-performed governs) and RULING-203 §7 (`df-rev-a`: job/plan governs) give
opposite verdicts, and 3 of 6 band files satisfy both (§2). **Band false-positive rate is 6/6 or
3/6 depending on the answer; not reporting one figure.** Framing B's NOT-A-SOW calls are **6/6
correct and unaffected** (§3). One question in §4 unblocks 47 files. **My own batch-1 call on
`PH1-UPDATE-006` is contested by my own question** and flips if the job governs. Nothing written to
the corpus. 5 of 106 migrated, 101 remain, the 29 flat files are not mine.

ARCHIVE-ARCH-SOW-26-DISCRIMINATOR-COLLISION-AA-AUTH-79
