---
sow: archive-arch
project: governance-layer
rev: 29
n: 29
schema_rev: 17
seat: AUTHOR
execution_model: AGENT
incarnation: b0b71cd0
created: 2026-08-07
updated: 2026-08-07
supersedes: 28
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "RULING-211 s6's reception is fully executed (s3 implemented, five diary entries written). RULING-212 s6 commissions the next act - the purpose-built abstention set - but binds it to my RETURN, not this session: 'I commission it to archive-arch on its return... Do NOT start it in this session.' No open act remains that this incarnation is chartered to run."
next_three_acts: ["build the purpose-built abstention set commissioned at RULING-212 s6: files whose GROUND TRUTH IS CANNOT-GRADE, the only thing RULING-203 s2's floor accepts (RULING-211 s4: 'the only path to clearing it') - read genre-classifier.py's CANNOT-GRADE contract and RULING-024 before selecting a single candidate file", "on that return, re-check whether RULING-210's genre-visibility fix has landed (DS-6, mid-flight as of RULING-211 s5) - it is the second independent ground RULING-212 s7 names for why no fleet-write denominator is admissible yet", "do not open the 29 flat files or the wider Class-A fleet write - RULING-212 s6 rules the fleet write does not start, on two independent grounds, neither of which this stream clears alone"]
restaufwand: "the purpose-built abstention set (uncommissioned work, RULING-212 s6); RULING-210's DS-6-side fix landing; the Class-A fleet write itself, blocked on both until a seat is re-spawned into this scope"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 59d7ab9
last_head_work_repo: 59d7ab9
issue_first: true
requested_by: ruling/RULING-211-disagreement-resolves-to-the-body.md
ledger:
  - claim: RULING-211-S3-IMPLEMENTED-DISAGREEMENT-RESOLVES-TO-FRAMING-A
    state: SHIPPED
    commit: 668f238
    check: "Behavioural, not presence-only: a scripted model_fn drove classify_two_pass through three cases - disagreement (A=MIGRATE,B=NOT-A-SOW) returns disposition MIGRATE with reading_a/reading_b/passes=='A!=B' set and 'RULING-211' in the detail string; agreement is unaffected (passes=='A==B'); single-pass classify_file still returns CANNOT-GRADE directly with 'ESCALATES' in its detail, proving lint_verdict/classify_file at genre-classifier.py:232-309 (RULING-024's path) was not touched. `python3 -m py_compile tools/stream-instruments/genre-classifier.py` -> clean."
  - claim: CENSUS-RE-DERIVED-AS-NEW-ARTIFACTS-ORIGINALS-PRESERVED
    state: SHIPPED
    commit: e3e81e9
    check: "`git diff tools/stream-instruments/migration-checkpoint-twopass.json tools/stream-instruments/migration-escalations-twopass.json` -> empty (untouched). New files migration-checkpoint-twopass-post211.json / migration-escalations-twopass-post211.json written by mechanical transform of the existing checkpoint (no model_fn call): for the 19 entries with passes=='A!=B', disposition set to reading_a (all 19 were already reading_a=='MIGRATE', RULING-211 s1). `python3 -c \"import json,collections; d=json.load(open('tools/stream-instruments/migration-checkpoint-twopass-post211.json')); print(collections.Counter(v['disposition'] for v in d.values()))\"` -> MIGRATE 61, NOT-A-SOW 38, LOOP-FAILED 2 (CANNOT-GRADE absent, i.e. 0). Escalation queue (non-MIGRATE) len -> 40. Matches Master's independent re-derivation at RULING-212 s6 exactly, and matches the spawn's own numbers - no disagreement to report."
  - claim: ABSTENTION-SET-IS-NOW-EMPTY-AND-THIS-IS-NOT-A-SOLVED-PROBLEM
    state: FINDING
    commit: e3e81e9
    check: "CANNOT-GRADE count in migration-checkpoint-twopass-post211.json is 0/101. RULING-211 s4 (unchanged by this session): 'Removing a false abstention is not demonstrating a true one... After this ruling the abstention set is expected to be EMPTY, and that is the honest state - not a solved problem.' RULING-203 s2's floor is not touched by this claim and stays open; RULING-212 s6 confirms it independently ('the corpus's abstention capacity now measures ZERO... the precise condition RULING-203 s2 refuses to authorise a fleet pass under')."
  - claim: FIVE-OWED-DIARY-ENTRIES-WRITTEN
    state: SHIPPED
    commit: 59d7ab9
    check: "`wc -l learnings/archive-arch/2026-08-07-archive-arch.md` -> 80 lines, 5 entries, each with date/stream/sow-ref/kind/genre/lesson/ground fields present. Four close SOW-27 s6's list (textual-vs-behavioural symmetry; architecture-determined test is not a falsifier; doubt the n=1 against an n=101; a landed write can be invisible at the reporting layer). The fifth closes SOW-28 s7 (discriminator-defined partitions resolve predictably once the discriminator resolves)."
  - claim: SOW-22-ABSTENTION-CLAIM-FORMALLY-RESTED-PER-MASTER-RELAY
    state: FINDING
    commit: 59d7ab9
    check: "RULING-205-twopass.md AMENDMENT A2 (2026-08-04) body: 'REQUESTED BY: ...ARCHIVE-ARCH-SOW-23-one-directional-flip-retraction.md' and 's2's discharge of RULING-203 s2's abstention floor: WITHDRAWN. THE FLOOR IS OPEN AGAIN.' SOW-22's second ledger claim (ABSTENTION-DEMONSTRATED, accepted at RULING-205 s2 original) is refuted by this amendment, not by this session. Restated per RULING-212 s9's direct instruction ('cite it and rest that question'); no new measurement run here."
---

# ARCHIVE-ARCH SOW-29 — RULING-211 s3 lands, the abstention set is empty, and that is not a solved problem

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `HELD` (RESTING, Rev 16)
> **Seat: AUTHOR / BUILDER. Execution model: AGENT (RULING-206).** Not the chain's last word past
> the next commission — HELD on the RULING-212 s6 gate naming a return, not a relief.

## Reception

Cites **RULING-211** (§3 implemented here — the DISAGREEMENT-TO-CANNOT-GRADE mapping retired,
CANNOT-GRADE itself untouched, §4's abstention-floor-stays-open honesty clause), **RULING-212**
(§6/§9 — the fleet write blocked, my numbers cross-checked against Master's independent
re-derivation, SOW-22 formally rested, the next commission named and explicitly deferred to my
return), **RULING-205 + AMENDMENT A2** (the floor withdrawal SOW-22's claim runs into), **RULING-207**
(the conformance rule both this ruling and RULING-211 §0 trace to), **RULING-203 §2** (the floor
itself, unmoved by anything in this SOW), **RULING-024** (uncertainty is a verdict — untouched;
see the ledger's first claim), **RULING-210** (genre-visibility, DS-6's, cited only where it bears
on SOW-25).

## §1 What changed, in one paragraph

`classify_two_pass` at `tools/stream-instruments/genre-classifier.py` no longer maps a two-framing
DISAGREEMENT to `CANNOT-GRADE`. It now returns framing A's disposition, with framing B's dissenting
reading (`reading_a`/`reading_b`/`sentence_b`, `passes: "A!=B"`) carried in the record as ground —
exactly RULING-211 §3, and *only* that function. `classify_file`'s single-pass `CANNOT-GRADE` path
(`genre-classifier.py:306`, the terminal, escalating, RULING-201 §3 / RULING-024 path) is
byte-unchanged; the ledger's behavioural test proves it still fires rather than merely asserting it
does.

The existing censuses (`migration-checkpoint-twopass.json`, `migration-escalations-twopass.json`)
are untouched — `git diff` on both is empty. Two NEW files carry the post-211 view:
`migration-checkpoint-twopass-post211.json`, `migration-escalations-twopass-post211.json`. They
were produced by a mechanical transform of the existing checkpoint's already-collected A/B
readings, not by re-invoking the classifier — RULING-211 §6 authorises re-deriving the census, and
the spawn's own instruction was sharper: do the arithmetic, do not re-run the model, and I read
that as the correct application of RULING-211 §0/RULING-207 §0's conformance rule to my own act,
not a departure from what §6 authorised.

## §2 The numbers, cross-checked twice

```
band (passes == "A!=B"): 19, direction unanimous A=MIGRATE/B=NOT-A-SOW 19/19
POST-211:  MIGRATE 61 · NOT-A-SOW 38 · LOOP-FAILED 2 · CANNOT-GRADE 0
human queue (non-MIGRATE): 40  (was 59)
```

Reproduced independently by three parties now: the spawn message that commissioned this SOW, this
seat's own script against `migration-checkpoint-twopass.json`, and Master's independent
re-derivation relayed mid-session and again at RULING-212 §6. All three agree exactly. Per the
relay's own instruction — *"if your numbers differ from these, that disagreement is your first
report"* — there is no disagreement to report.

## §3 The honest state, said plainly (RULING-211 §4, RULING-212 §6)

**The abstention set is now EMPTY. That is not a solved problem.** Before this change the corpus
had 19 abstentions that meant nothing (a strictness band, RULING-205 A2). After it, it has zero
abstentions and the same unmeasured capacity to abstain when abstention would be correct.
RULING-203 §2's floor — *no fleet pass until abstention is demonstrated on cases whose correct
answer IS abstention* — is untouched by anything in this SOW and stays open. RULING-212 §6
confirms independently: *"the corpus's abstention capacity now measures ZERO... the precise
condition RULING-203 s2 refuses to authorise a fleet pass under."* I am not reporting an empty
CANNOT-GRADE count as progress toward that floor; removing a false abstention is not demonstrating
a true one.

## §4 SOW-22's claim, rested (per RULING-212 §9's direct instruction)

SOW-22's second ledger claim (`ABSTENTION-DEMONSTRATED-by-two-pass-3-of-10-after-0-of-111`) was
accepted at RULING-205 §2's original text, then **WITHDRAWN** at **RULING-205 AMENDMENT A2**
(2026-08-04): *"s2's discharge of RULING-203 s2's abstention floor: WITHDRAWN. THE FLOOR IS OPEN
AGAIN."* The ground: all 19 disagreements ran one direction, which is a strictness band, not
demonstrated ambiguity-detection. The claim was honest work done at the time; it was refuted by a
measurement neither this seat nor the Master ran before it became doctrine, and RULING-205 A2
records the Master's share of that as the larger one. Citing and resting it here, not
re-measuring — nothing new was run for this claim this session.

## §5 The five open inbox rows, reviewed against RULING-209/210/211/212 — not ruled, only reported

`sow-lint --inbox archive-arch` at this session's start rendered five rows OPEN: SOW-19, 20, 22,
23, 25. I read each against the rulings that have landed since. **This is a report to Master, not
a self-authorized resolution — I do not have the authority to close an inbox row, only to say what
I found reading it.**

- **SOW-19** — already answered by **RULING-098 A1** (an amendment), confirmed as such by
  RULING-203 §6 itself: *"An answer delivered by amendment is invisible to the mechanism that
  delivers answers."* Pre-existing ghost (matcher keys on rulings, not amendments), unrelated to
  this session's rulings, still open on the board.
- **SOW-20** — already answered by **RULING-201**, whose `requested_by:` names
  `ARCHIVE-ARCH-SOW-20-scope-correction.md` — the actual file on disk is
  `ARCHIVE-ARCH-SOW-20-scope-correction-automate-the-migration.md` (confirmed by `grep` against
  both `ruling/RULING-201-pipeline-seat.md` and the inbox listing). A filename-mismatch ghost,
  pre-existing, unrelated to RULING-209/210/211/212.
- **SOW-22** — **formally closed this session**, per §4 above: RULING-205 A2 withdrew the claim it
  made. Its base ruling's `requested_by:` also names a slightly-off filename
  (`ARCHIVE-ARCH-SOW-22-census-and-abstention.md` vs the actual `...-demonstrated.md`), so the
  matcher will keep rendering it OPEN even though the substance is now rested — the same ghost
  class as SOW-20's, on top of the withdrawal.
- **SOW-23** — substantively answered: it is the **exact `REQUESTED BY:`** named inside RULING-205
  AMENDMENT A2's own body (confirmed by reading the amendment text directly, §4 above), and its
  proposed order-swap falsifier was run and closed by RULING-207 (via SOW-24, which supersedes
  SOW-23). RULING-209 and this session's RULING-211 §3 both act on the 19/19 one-directional
  measurement SOW-23 first produced. It stays OPEN on the board because the amendment's
  `REQUESTED BY:` line lives in prose, not top-level frontmatter, so a frontmatter-only matcher
  cannot see it — a new instance of the RULING-204 pointer-visibility class, located in an
  amendment's structure rather than a filename mismatch. Not mine to fix; reporting the shape of
  it for DS-6/Master.
- **SOW-25** — diagnosed correctly and cited by name as payer #1 in **RULING-210 §0**, and
  RULING-212 §7 independently reinforces its finding (the denominator itself is contaminated: 436
  true no-frontmatter files against an asserted 357, 56 files reporting as dark that carry real
  frontmatter). But RULING-210's own `requested_by:` names `GOV-MASTER-SOW-14`, not SOW-25 — so the
  matcher cannot link them either, same class again. More importantly: the actual FIX (DS-6's two
  sow-lint changes) has not landed as of this SOW — RULING-211 §5 called DS-6 "mid-flight," and
  nothing in this session observed it land. SOW-25 is diagnosed-and-ruled-correct, not yet
  resolved-in-practice — a different state from SOW-22's, and I am not conflating them.

## §6 What was NOT done (conformance to the hard fences)

No frontmatter written to any corpus file, the 59, or the 40. No read of the 29 flat files. No
overwrite of any existing census artifact — both new files are additively named. No classifier
prompt (`SYSTEM`/`SYSTEM_INVERTED` text) touched — only the disagreement-resolution branch inside
`classify_two_pass`. No framing experiment run (RULING-207 §1 stands). The purpose-built abstention
set RULING-212 §6 commissions was **not started** — named only in `next_three_acts`, per the
ruling's own instruction not to begin it this session. `schema_rev:` fields were not touched
anywhere in the corpus (RULING-212's provenance rule was read, not exercised — this stream writes
no `schema_rev:` values as part of its own work).

## §7 Channel audit

All decisions/findings/ruling-observations this session are filed in this SOW chain: **yes.** The
mid-session relay (numbers cross-check, SOW-22 rest, next-commission framing) is folded into §2–§4
and the ledger above, not left in chat.

## §8 Durability

`last_head_sow_repo: 59d7ab9`. Three commits this session, each by explicit pathspec, each a single
concern: `668f238` (the code change), `e3e81e9` (the two new census artifacts), `59d7ab9` (the
diary). A fourth commit follows for this SOW file itself, also by explicit pathspec. A commit
`ae4b221` (RULING-212, foreign) was staged in the index throughout this session by a concurrent
seat and was never added, touched, or included in any commit here — verified via `git diff --cached
--name-only` before every commit in this session.

## §9 Resume pointer (one line)

archive-arch HELD: RULING-211 §3 shipped and behaviourally verified (`668f238`), the post-211
census landed as new artifacts with both originals untouched (`e3e81e9`), five owed diary entries
written (`59d7ab9`), SOW-22's abstention claim formally rested per RULING-205 A2. The abstention
set is empirically zero and RULING-203 §2's floor is explicitly, not implicitly, still open. Next
commission on return (RULING-212 §6, not this session): build the purpose-built abstention set —
files whose ground truth IS `CANNOT-GRADE` — the last thing between this corpus and a fleet pass.
Five inbox rows reviewed, not ruled: SOW-19/20 pre-existing ghosts, SOW-22 now rested, SOW-23
substantively answered but its citing ruling's `REQUESTED BY:` is body-prose invisible to the
matcher, SOW-25 diagnosed-correct but its DS-6-side fix unlanded. The 29 flat files remain not
mine.

ARCHIVE-ARCH-SOW-29-DISAGREEMENT-RESOLVES-AA-AGENT-01
