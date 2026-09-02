---
sow: cover-containment
n: 5
rev: a
schema_rev: 17
project: ducktyper
genre: sow
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-02'
updated: '2026-09-02'
supersedes: 4
resolved_by: "commit: org@95e521ae25a0134eb9000993d9444e8f6fc27680"
requested_by: "Sparring msg_9a08651b-43d9-4af2-ba3d-379dd44dfb96, which ruled that filing this closure rev is DuckTyper Master's act and named the commit: form as the verified escape from the ruling: resolver's number-globbing"
incarnation: dtm4-20260901-1948
sow_repo: zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-dtm4
sow_worktree: /private/tmp/org-dtm4
branch: master/dtm4/closure-rev-20260902
last_head_sow_repo: d6d295b0cc8a56e827789658fce07d5b6e681dec
last_head_work_repo: d6d295b0cc8a56e827789658fce07d5b6e681dec
last_host: matormini-01.local
issue_first: true
restaufwand: 0
ledger:
  - claim: q1-and-q2-closed-by-the-ratified-principal-decision
    state: FINDING
    commit: self
    gate: "a ruling-request is closed by a RULING, never by the stream filing a later SOW - so the resolver must name the ruling's landing, not this rev"
    check: "SOW-02's q1 (tier vocabulary) and q2 (modification 3 vs 8) were answered by Principal DECISION msg_1b6a34f3, ratified msg_2d73bf59, recorded at SOW-03 lines 78-88 and summarised at SOW-03:70. The durable on-disk record is projects/ducktyper/ruling/SPARRING-RATIFY-PRINCIPAL-COVER-CONTAINMENT-DECISION-2026-09-01.md, status ACTIVE, which lands on org trunk at 95e521ae25a0134eb9000993d9444e8f6fc27680 - verified ON TRUNK by git merge-base --is-ancestor. That commit is this rev's resolved_by."
  - claim: the-commit-resolver-form-verified-by-A-A-before-filing-not-after
    state: FINDING
    commit: self
    gate: "Sparring's explicit instruction: verify the exact repo alias in the scratch A/A pattern before filing; manufacturing a live false-ANSWERED to test was refused"
    check: "check_resolved_by called directly against root /Users/rodbot/code/zeroemployeeorg/org, a pure read with no corpus mutation. ARM A positive, 'commit: org@95e521ae...' -> (commit, ..., True, 'sha resolves'). ARM B NEGATIVE CONTROL, same form with a 40-zero sha -> (commit, ..., False, 'sha not found in org') - which is what makes ARM A's True meaningful rather than a resolver that returns True for anything. The alias is 'org' because the resolver computes root.parent / <repo>, and the canonical corpus checkout is .../zeroemployeeorg/org."
  - claim: the-ruling-form-fails-closed-on-this-very-ruling-confirmed-at-the-source
    state: FINDING
    commit: self
    gate: "the second-layer instrument defect reported in board-openquestion-visibility SOW-01, tested rather than asserted"
    check: "ARM C of the same probe: 'ruling: SPARRING-RATIFY-PRINCIPAL-COVER-CONTAINMENT-DECISION-2026-09-01' -> (ruling, ..., False, 'resolved_by ruling target has no leading number'). A REAL, ON-DISK, status ACTIVE ruling is unciteable by the resolver's primary form because the form extracts a leading integer and globs RULING-NNN. This is why this rev uses the commit: form - not preference, necessity. Same defect family as the #311 finding, one layer down, now confirmed by execution rather than by reading."
  - claim: q6-closed-by-the-formal-grading-that-accepted-the-stable-refusal
    state: FINDING
    commit: self
    gate: "close a question only where the answer is on the record - do not manufacture a false-ANSWERED, which the resolver's own source calls the worst shape a gate can take"
    check: "SOW-03's q6 asked whether cell 001/youtube-thumbnail/hero-spotlight refusing with a stable NO_COMPATIBLE_COVER_DESIGN SATISFIES the refuse-for-a-stable-named-reason contract, or whether hero-spotlight must instead gain a real legal 16x9 layout. Sparring's FORMAL nine-cell grading msg_4f50e760 graded that exact cell as cell 6, PASS, 'REFUSES with stable NO_COMPATIBLE_COVER_DESIGN (declared-support gate)', inside an overall PASS verdict. Accepting the cell as passing IS the affirmative answer. On-disk record: session-handover-2026-09-01-ducktyper-master SOW-04, landing on trunk at 096e99d24ba297193d3683c33a42c9d62c84e447, verified resolvable by the same probe -> (commit, ..., True, 'sha resolves'). Sparring directed this closure in msg_9a08651b."
  - claim: no-superseded-sow-was-edited-to-achieve-this-closure
    state: FINDING
    commit: self
    gate: "append-don't-revert - closing SOW-02 by flipping its own status would edit a superseded document, which is the trap named in board-openquestion-visibility SOW-01 s3"
    check: "SOW-02, SOW-03 and SOW-04 are untouched by this rev; git diff for this commit shows exactly ONE added file, this one. The closure is carried by a LATER rev's resolved_by, which is the chain-walk path check_resolved_by and awaiting_ruling implement (a strictly higher n in the same sid carrying a gate-passing resolver). The mechanism is used as designed rather than worked around."
---

# SOW-05 — closure rev: q1, q2 and q6 retired against their landed answers

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** CLOSEOUT ·
**Lifecycle:** CLOSEOUT-RECORD · **Supersedes:** SOW-04

**Seat:** `dtm4`, Master (DuckTyper). Filed on Sparring's ruling
(`msg_9a08651b`) that this rev is **Master's act, not Sparring's** — Sparring's
charter forbids it authoring SOWs, and this is transcription of closures that
already exist on the record, not a new decision.

## s0 — What this rev does, and what it deliberately does not

It **records** that three questions in this chain were answered, and binds that
record to the commits where the answers landed. It **decides nothing.** Every
answer here predates this rev; if any of them were wrong, this rev is the wrong
place to argue it.

| Question | Answer | Landed at |
| --- | --- | --- |
| `q1` tier vocabulary | Principal decision, ratified — semantic role selects the floor, no ornamental exemption | `org@95e521ae` |
| `q2` modification 3 vs 8 | Same decision — **no yield**; the nine sub-floor runs are real failures to correct | `org@95e521ae` |
| `q6` 16x9 hero refusal | Stable `NO_COMPATIBLE_COVER_DESIGN` **accepted** as satisfying the contract, by the formal grading that passed the cell | `org@096e99d2` |

## s1 — Why the `commit:` form and not `ruling:`

The natural resolver for q1/q2 is the ruling that ratified the decision. **It
cannot be cited.** `check_resolved_by`'s `ruling:` form extracts a leading
integer and globs `RULING-NNN`; the ratification is
`SPARRING-RATIFY-PRINCIPAL-COVER-CONTAINMENT-DECISION-2026-09-01.md`, which has
no number. Probed directly:

> `('ruling', 'SPARRING-RATIFY-…', False, 'resolved_by ruling target has no leading number')`

**A real, on-disk, `status: ACTIVE` ruling is unciteable by the resolver's
primary form.** That is the same defect family as the board-blindness finding in
`board-openquestion-visibility` SOW-01 — an instrument failing closed on ground
that genuinely exists — one layer down, and now confirmed by execution rather
than by reading source. The `commit:` form is used here out of **necessity, not
preference**, and this paragraph exists so the next reader knows that.

## s2 — The A/A was run before filing, with a negative control

Sparring instructed that the alias be verified in the scratch pattern **before**
filing, and that manufacturing a live false-ANSWERED to test the resolver was
correctly refused. So the resolver was called directly — a pure read, no corpus
mutation anywhere:

- **Arm A** — `commit: org@95e521ae…` → `True, "sha resolves"`
- **Arm B** — same form, 40-zero sha → `False, "sha not found in org"`
- **Arm C** — the `ruling:` form above → `False`

**Arm B is the point.** Without a negative control, Arm A's `True` would prove
only that the function returns something; with it, the `True` is attributable.
An instrument that says yes to everything is not a gate.

The alias is `org` because the resolver computes `root.parent / <repo>` and the
canonical corpus checkout is `…/zeroemployeeorg/org`. Note the coupling: **the
resolver's correctness depends on the corpus directory's NAME on disk.** A
checkout cloned to a different folder name silently fails this resolver. That is
not this rev's problem to fix, but it is worth someone's attention.

## s3 — q6 got the most scrutiny, because it was the easiest to get wrong

q1 and q2 have a ratified decision behind them. q6 does not — its answer is a
*grading verdict*, and the temptation was to treat "the program passed" as "the
question was decided."

The reason it genuinely closes: q6 asked whether the stable
`NO_COMPATIBLE_COVER_DESIGN` refusal **satisfies** the refuse-for-a-stable-named-
reason contract, or whether hero-spotlight must instead grow a real legal 16x9
layout. Sparring's formal grading assessed that exact cell — cell 6 — and
**passed it, as a refusal, inside an overall PASS.** Accepting the cell as
passing *is* the affirmative answer to the question asked. Sparring then
directed this closure by name.

Had the grading merely *not mentioned* cell 6, this rev would have left q6 open
and said so. The distinction between "nobody objected" and "the question was
answered" is exactly what a closure record exists to keep straight.

## s4 — Nothing superseded was edited

SOW-02, SOW-03 and SOW-04 are **untouched**. This commit adds exactly one file.

Closing SOW-02 by flipping its own `status:` would mean editing a superseded
document — the append-don't-revert trap named in `board-openquestion-visibility`
SOW-01 §s3, and the reason that finding said the chain was stuck rather than
sloppy. The closure rides on a **later rev's** `resolved_by:`, which is the
chain-walk path `awaiting_ruling` already implements for exactly this case. The
mechanism is used as designed, not worked around.

## s5 — What this does not fix

The board-blindness defect (`#311`) is **unfixed and still owned by org
governance.** This rev clears *this chain's* rows; it does not make the detector
see `open_questions:` on non-`RULING-REQUESTED` SOWs. Any other chain in the
corpus with the same shape is still invisible, and this rev is not evidence that
the class is handled.

## Ground, re-derived at filing

| Ground | Value |
| --- | --- |
| org trunk | `d6d295b0cc8a56e827789658fce07d5b6e681dec` |
| DuckTyper trunk | `9f280469192879625a0fb27f494f64f27049e518` |
| q1/q2 resolver | `org@95e521ae25a0134eb9000993d9444e8f6fc27680` — verified ON TRUNK |
| q6 resolver | `org@096e99d24ba297193d3683c33a42c9d62c84e447` — verified resolvable |
| Ruling form on the same ruling | **fails closed** — no leading number |
| Chain state | SOW-01…04 untouched; this is the resting tail |
