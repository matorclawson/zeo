---
ruling: 427
title: "A correction annotates a claim; it never overwrites testimony — ledger_correction: is schematized, narrowly, reusing SELF-CORRECTION rather than growing a second mechanism beside it"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: ledger-correction-schema#1
created: '2026-09-03'
updated: '2026-09-03'
landing_commit: self
binds: [all-streams, all-masters]
binds-class: role
genre: ruling
conformance: "a SOW correcting another author's filed ledger claim carries a ledger_correction: block per §2 below, and the corrected entry's own state: field is byte-identical to what the original author filed"
---

# RULING-427 — a correction annotates a claim; it never overwrites testimony

## 0. The question, as filed

`ledger-correction-schema` SOW-1 (zero-employee, zem6): ruling on `uv-run-onboarding-gates`
(RULING-419), Master needed to correct a stream's filed ledger claim — the stream reported
RULING-418 as nonexistent; RULING-418 was real, and the stream's checkout was 51 commits
behind `origin/main` when it searched. Master appended `master_correction:`, an invented key
nothing in `sow-authoring-SKILL.md` defines or the linter validates beyond well-formedness.

Reproduced independently in zeocore by Master `zcm6`: an arbitrary unknown key passes the
linter clean in a real, landed corpus SOW. This is a shared-tool defect (`zeo lint` validates
declared keys are well-formed, never that they exist) — but the schema question underneath it
is this corpus's own to answer, because the shared tool cannot and should not decide what
key names a project's own documents are allowed to mean.

Two forks were named, neither adopted as posed:

- **A. Teach it** — name `master_correction:` in `sow-authoring-SKILL.md`, require a ruling
  citation, define the corrected claim's `state:`, lint that `check:` is unmodified.
- **B. Rule it out** — a Master never edits a stream's ledger; the correction lives only in
  the ruling, cited via `resolved_by:`.

## 1. What the bytes already showed, read before ruling

Two facts, verified against the actual applied instance
(`projects/sovereign-agent/sow/uv-run-onboarding-gates/uv-run-onboarding-gates-SOW-01-qualify-readme-unit-1-gates.md`,
line 33), change the shape of the fork:

**First: the corpus already has a first-class mechanism for exactly this shape of problem,
one layer up.** `lifecycle: SELF-CORRECTION` (`sow-authoring-SKILL.md` §"lifecycle: enum")
exists precisely so "a later rev catches an earlier overclaim" is a named, respected act, not
a buried footnote. It is scoped to a stream correcting *itself* in a *later rev* of its *own*
chain. Nothing in its definition forbids a different author filing that later rev — RULING-004
already establishes Master files SOWs too (`authoring/ruling-authoring-SKILL.md` §"four
genres": SOW is "bottom-up (Master files SOWs too)"). **Option A's frame of "should Master edit
a stream's ledger" is not quite the right question — append-don't-revert (RULING-004 §5) means
Master should generally NOT edit another author's filed document in place at all, correction
or not.** That argues most of the way toward B.

**Second: B's own named failure is real and was reproduced in the very instance under review.**
`uv-run-onboarding-gates` SOW-01's `state:` field, for the corrected claim, now reads
`state: FALSIFIED-BY-MASTER` — an enum value nothing defines, exactly the same class of
invention as `master_correction:` itself, AND it is not append-only: it replaced whatever the
stream originally filed there. **SOW-1's own claim that this was "append-not-replace... both
`check:` and `gate:` left verbatim" is correct about `check:`/`gate:` and silently false about
`state:`.** This is not a hypothetical failure mode B warns about in the abstract — it already
happened, inside the filing that raised the question. A pure-B world (correction lives only in
the ruling) does not fix this defect; it does not touch the ledger entry at all, so nothing
stops the next Master from doing exactly what this one did: overwriting `state:` in place
because there is nowhere else on the claim itself to put a corrected verdict.

## 2. The ruling

**Neither A nor B as posed. A synthesis, narrower than either:**

1. **A correction to another author's filed ledger claim is filed as that Master's own SOW,
   `lifecycle: SELF-CORRECTION`, in the Master's own project/stream namespace — never as an
   in-place edit to the original author's file.** This is not new: it is RULING-004 §5
   applied, and it is what should have happened for `uv-run-onboarding-gates` instead of the
   in-place edit. `lifecycle: SELF-CORRECTION`'s existing definition is amended (this ruling,
   not a supersede — the value and its core meaning are unchanged, only widened to name the
   cross-author case explicitly) to read: *"a later filing, by the original author or by a
   Master correcting one, that catches an earlier claim's overclaim or false negative."*

2. **Where the original claim's own file MUST carry a pointer** (so a reader who finds the
   stale claim first is not required to already know a correction exists elsewhere — this is
   B's named failure, closed): a new **optional, narrowly-scoped key**, `ledger_correction:`,
   legal only as a sibling of an existing `ledger[]` entry, with exactly three required
   sub-fields:

   ```yaml
   ledger_correction:
     ruling: RULING-419                 # REQUIRED — the ruling authorizing this correction.
                                         # No ruling citation, no key. This is the one new
                                         # required-key rule (SOW-1's own fork-A cost line).
     corrected_state: "HALF FALSIFIED"  # REQUIRED — free text naming the reconciled verdict.
                                         # This is NOT a new value in the ledger state: enum
                                         # (see §3) — it lives only here, display-only.
     filed_by: "master:zem6"            # REQUIRED — who is asserting this, seat-qualified.
   ```

3. **The original `state:`, `check:`, `gate:`, and `commit:` on the corrected entry are
   byte-identical to what the original author filed. Always. No exception.** A linter rule is
   authorized (not written by this ruling — that is implementation, owed to whoever owns
   `zeo lint`, same boundary SOW-1 itself drew) to FAIL any diff that touches those four fields
   on an entry carrying a `ledger_correction:` sibling. This is the load-bearing guarantee that
   makes the whole move legitimate, named in SOW-1's own §"problem" item 3 as "currently a
   convention I happened to follow, not a guarantee anything enforces" — it is now a guarantee,
   at least in ruling and pending the linter catching up.

4. **No new `state:` enum value.** `FALSIFIED-BY-MASTER` is retired as a pattern. A claim's
   `state:` says what the ORIGINAL AUTHOR verified, forever — that is the testimony. Whether it
   still holds is a *second*, separate fact, and `ledger_correction.corrected_state` is where
   that second fact lives, legible beside the first without overwriting it.

## 3. Why this is not Option A after all, despite adding a key

Option A's cost, as SOW-1 itself named it: *"a Master will have standardized its own unreviewed
invention by writing it down twice."* This ruling does not do that, on two counts. First, it is
a RULING, not a silent edit to `sow-authoring-SKILL.md` by the seat that invented the key — the
skill file's next rev cites this ruling and inherits the definition, it does not originate it.
Second, the key this ruling authorizes (`ledger_correction:`, sibling-scoped, three required
sub-fields, immutability guarantee on the four original fields) is deliberately **not** the key
zem6 invented (`master_correction:`, no required sub-fields, no stated immutability guarantee,
and — in its one applied instance — did not actually keep that guarantee). Rubber-stamping the
original invention was never on the table; this ruling replaces it.

## 4. What this explicitly does NOT rule

- Does not touch the shared-tool defect itself (linter validates well-formedness, not
  existence, of arbitrary keys) — that is the tool owner's or Operator's call, per SOW-1 §"why
  this is escalated," unchanged.
- Does not require `sow-authoring-SKILL.md` to be edited by this ruling's landing commit; its
  own next rev, whenever authored, cites `RULING-427` and carries §2's shape into the skill
  text. Until then, this ruling itself is the binding definition (§0 of the ruling-authoring
  skill: "an ACTIVE ruling... is in force" independent of whether a downstream doc has caught
  up).
- Does not retroactively edit `uv-run-onboarding-gates` SOW-01 to fix its `state:` overwrite —
  RULING-004 §5, append-don't-revert, applies to this ruling's own subject matter with no
  irony exemption. A future rev of that SOW chain, if one is filed, restates the original
  `state:` correctly and adds a proper `ledger_correction:` block; this ruling names the defect
  so that rev is possible, it does not perform it.
- Does not decide whether `zc0-kernel-seam SOW-5` (an unrelated, zeocore-scoped ruling request
  also inherited by this seat) needs anything from this ruling — it does not cite or depend on
  it.

## 5. Execution this clears

- Any Master, on any project, correcting another author's ledger claim, now has a named,
  bounded shape to use instead of inventing a new spelling per incident — the exact "second
  user invents a different key" failure SOW-1 warned was cheap to prevent now.
- `ledger-correction-schema` SOW-1 moves to `status: SHIPPED` on the next rev citing this
  ruling (per its own `done_when`: "either outcome ends the ambiguity; only silence fails").
