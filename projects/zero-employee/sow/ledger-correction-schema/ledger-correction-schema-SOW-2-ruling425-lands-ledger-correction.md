---
sow: ledger-correction-schema
rev: b
n: 2
schema_rev: 17
project: zero-employee
supersedes: ledger-correction-schema#1
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
resolved_by: "ruling: RULING-425"
requested_by: "own predecessor rev, ledger-correction-schema#1, RULING-REQUESTED"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
done_when: "already satisfied by RULING-425 landing: sow-authoring-SKILL.md's next rev inherits the ledger_correction: shape from the ruling; this filing's own job is only to close the loop the linter itself requires (resolved-by-missing-citation) — the disposition and its receipt land together."
restaufwand: "sow-authoring-SKILL.md's own next rev still needs to carry RULING-425 §2's ledger_correction: shape into its prose and worked examples, and zeo lint still needs the §2/§3 rules (required sub-fields, four-field immutability guard) implemented. Both are named, neither performed here — RULING-425 §4 explicitly does not require this filing to do either."
issue_first: false
ledger:
  - claim: ruling-425-answers-the-fork-with-a-third-option-not-a-or-b
    state: SHIPPED
    commit: self
    check: "ruling/RULING-425-a-correction-annotates-a-claim-it-never-overwrites-testimony.md exists, status: ACTIVE, landing_commit: self, scope: org; zeo <the ruling file> -> 1 passed, 0 failed after binds-class fix. requested_by: ledger-correction-schema#1, closing the loop this rev's resolved_by opens from the other side."
    gate: "zeo ruling/RULING-425-a-correction-annotates-a-claim-it-never-overwrites-testimony.md"
---

# SOW-02 — RULING-425 lands; `ledger_correction:` is schematized, `master_correction:` is retired

## What this rev is

The closing rev of this chain. `ledger-correction-schema#1` asked whether the corpus should
teach `master_correction:` or rule it out. **RULING-425 answers with neither fork as posed** —
it reuses the corpus's own existing `lifecycle: SELF-CORRECTION` mechanism (extended to name
the cross-author case explicitly) for *where* a correction is filed, and authorizes one new,
narrow, three-required-field key (`ledger_correction:`) for the pointer a corrected claim's
own file must carry, so a reader who finds the stale claim first is not required to already
know a correction exists elsewhere.

## Why not simply "A" or "B"

Reading the actual applied instance before ruling mattered. `uv-run-onboarding-gates` SOW-01's
corrected ledger entry does not just carry an extra key — its `state:` field itself now reads
`FALSIFIED-BY-MASTER`, an invented enum value that silently replaced whatever the stream
originally filed there, despite this same chain's SOW-1 claiming the move was
"append-not-replace... both `check:` and `gate:` left verbatim." That claim is correct about
`check:`/`gate:` and was quietly false about `state:`. Option B (correction lives only in the
ruling) does not fix this — it never touches the ledger entry, so nothing stops the next
correction from doing the same overwrite. RULING-425 §2.3 makes the four original fields
(`state`, `check`, `gate`, `commit`) immutable-on-correction, by ruling now and by an
authorized future linter check.

## What is NOT done by this filing, named so it is not assumed

- `sow-authoring-SKILL.md` itself is not edited by this rev. Per `authoring/ruling-authoring-
  SKILL.md`, the ruling is binding on its own landing — the skill file's own next rev inherits
  RULING-425 §2's shape when someone next authors it. Doing that edit was not this seat's
  chosen act here; naming that it is still owed is.
- `uv-run-onboarding-gates` SOW-01 is not retroactively rewritten to restore its original
  `state:` value — RULING-004 §5 (append-don't-revert) applies to this defect's own subject
  matter without an irony exemption. A future rev of that chain, filed by whoever owns it, is
  where that repair belongs.
- The linter enforcement of RULING-425 §2.3 (FAIL on a diff touching the four immutable fields
  on a `ledger_correction:`-bearing entry) is authorized, not implemented, by the ruling — same
  boundary SOW-1 itself drew around the shared-tool defect underneath this whole question.

## Resume pointer

None — this chain is closed. `ledger-correction-schema` is `status: SHIPPED`. Any future work
on `ledger_correction:` itself (the skill-file edit, the linter rule) is new, separate work,
owed by whoever picks it up next, citing RULING-425.
