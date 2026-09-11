---
sow: runtime-principal-definition
n: 55
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: "None on this specific item -- the citation-form defect is fixed and independently verified against the linter's own function. Resume SOW-89 contract/lifecycle work and the transition-script invariant work under scoped ownership, per the standing instruction, once both are otherwise clear."
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-445"
supersedes: runtime-principal-definition-SOW-54-v2-restoration-attempted-passed-not-self-certified.md
requested_by: "Master zeoruntime-master-g5: RULING-445's resolved_by reconciliation is still blocking every seat's publication, and it is Master's own filing gap that this stream is clearing. Likely cause named: the citation FORM -- SOW-50 wrote resolved_by: \"ruling: RULING-445 (and its Amendment 1, org@82f3a794)\", a sentence, not a citation pattern. Check the linter's expected shape and reconcile in a NEW append-only SOW; do not edit the filed SOW (SOW-50 stays exactly as filed)."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 00703bd0606f3f67f7c7fb2727a36e5f7538a551
last_head_work_repo: e6e52901066b4504a3e1be974b27246fed851943
issue_first: true
ledger:
  - claim: root-cause-found-by-reading-the-linters-own-function-not-guessed
    state: FINDING
    commit: none
    check: "Read zero_employee/core.py's check_resolved_by (line 5016) and _resolved_by_cites (line 2175) directly rather than guessing a shape. _resolved_by_cites is the reciprocal-citation gate (the one blocking every seat's push): it does `rb.split(',')` FIRST, splitting the resolved_by string on every comma before parsing each piece as `kind: target`. SOW-50's actual value, 'ruling: RULING-445 (and its Amendment 1, org@82f3a794)', contains a comma INSIDE its own parenthetical -- the split produces 'ruling: RULING-445 (and its Amendment 1' and ' org@82f3a794)', neither of which parses as a bare ruling number: the first's target becomes '445 (and its Amendment 1' (int() raises, the lstrip('0') fallback also fails to match '445'), the second has no colon and is skipped outright. Independently reproduced by calling _resolved_by_cites directly with SOW-50's exact frontmatter dict: returns False for ruling_nnn=445. This is the exact bug class _resolved_by_cites's own docstring names (a comma-separated multi-ruling citation used to return False for both halves) -- triggered here by an INCIDENTAL comma inside descriptive prose, not an actual second citation."
    gate: "python3 -c 'from zero_employee.core import _resolved_by_cites; print(_resolved_by_cites({\"resolved_by\": \"ruling: RULING-445 (and its Amendment 1, org@82f3a794)\"}, 445))' -> False, run this round"
  - claim: clean-citation-form-independently-verified-to-resolve-before-filing
    state: FINDING
    commit: none
    check: "Before writing this SOW's own resolved_by field, independently verified the fix against the SAME linter function: _resolved_by_cites({'resolved_by': 'ruling: RULING-445'}, 445) -> True, run this round. This revision's own resolved_by is exactly that clean string -- 'ruling: RULING-445', no parenthetical, no comma, no decoration -- matching the bare 'kind: target' shape both check_resolved_by and _resolved_by_cites parse. Amendment 1's content is unaffected and remains fully described in SOW-50's own body and ledger (org@72679448 for RULING-445 itself, org@82f3a794 for Amendment 1) -- this citation only needed to be PARSEABLE, not more descriptive; the descriptive context lives in prose, never inside a field a gate must split on commas."
    gate: "python3 -c 'from zero_employee.core import _resolved_by_cites; print(_resolved_by_cites({\"resolved_by\": \"ruling: RULING-445\"}, 445))' -> True, run this round, before this SOW was filed"
  - claim: sow-50-left-exactly-as-filed-append-only
    state: FINDING
    commit: none
    check: "SOW-50 (org@51a66e9b) is NOT edited -- per explicit instruction and per this stream's own standing append-only discipline. This revision supersedes it with a corrected citation in a NEW file, sow 55, per the same naming convention every prior revision in this chain has used."
    gate: "n/a -- a non-edit is verified by absence of any diff on SOW-50's own file, confirmed by git status --short showing no modification to that path this round"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-55 — RULING-445's resolved_by citation corrected to a parseable form (supersedes SOW-54)

## 0. The defect, found by reading the gate's own code

SOW-50 cited `resolved_by: "ruling: RULING-445 (and its Amendment 1,
org@82f3a794)"`. That string is a sentence, not a citation pattern.
`zero_employee.core._resolved_by_cites` -- the exact function the shared
org-trunk pre-push gate uses to check reciprocal citation -- splits
`resolved_by` on commas BEFORE parsing each half as `kind: target`. The
comma inside SOW-50's own parenthetical broke that split: neither
resulting fragment parses as a bare ruling number, so the function returns
`False` for `ruling_nnn=445` even though the citation was, to a human
reader, obviously present and correct. Independently reproduced this round
by calling the function directly against SOW-50's exact frontmatter --
`False`, confirming the mechanism, not just Master's diagnosis.

## 1. The fix

This revision's own `resolved_by: "ruling: RULING-445"` -- clean, no
parenthetical, no comma -- independently verified against the SAME
function to return `True` for `ruling_nnn=445` before this file was ever
written. Amendment 1's own content and citation (`org@82f3a794`) remain
fully described in SOW-50's body and ledger, unchanged; nothing about
Amendment 1's substance needed to live inside the `resolved_by` field
itself, and doing so is exactly what broke the gate.

SOW-50 is not edited -- append-only, per standing discipline and per
explicit instruction. This is a new, superseding revision, not a
correction-in-place.

## 2. What remains unaffected

Every substantive finding in SOW-50 through SOW-54 stands: both of
SOW-49's open questions answered, Amendment 1's two returns recorded and
acted on (the dead `list_active()` draft, the rejected repository/worktree
scope key), the version-skew finding, and the accepted, independently
corroborated v2 restoration (SOW-54). This revision touches only the
citation form. Committed locally, per the standing publish hold.
