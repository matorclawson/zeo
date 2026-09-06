---
sow: corpus-tooling-exact-review
n: 1
schema_rev: 17
project: org
incarnation: 4666e9db
created: '2026-09-06'
updated: '2026-09-06'
supersedes: none
predecessor: none
requested_by: "operator directive 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Runtime PR 75 exact head 6fec966 leaks credentials embedded in a Git remote into generated SOW evidence and omits mandatory RULING-278 checklist subfacts while labeling the survey full; org PR 544 publishes that overclaim in synchronized skills and SHIPPED records."
next_three_acts: ["repair remote evidence redaction and add a credential-leak regression test", "implement every RULING-278 checklist subfact or mark the specific subfact CANNOT-COMPLETE, then append the implementation SOW", "freeze the repaired PR heads and rerun this adversarial review plus both make verify gates"]
restaufwand: 3
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-corpus-tooling-exact-review-filing
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/zero-employee-corpus-tooling-exact-review
branch: stream/corpus-tooling-exact-review/sow-01
last_host: matormini-01
last_head_sow_repo: 2d451de61a8c0bc0d363595151ee87467020808a
last_head_work_repo: 6fec96672dae1059a27553067a6351b06b9a3085
done_when: "a successor exact runtime head redacts credential-bearing remotes, records every RULING-278 checklist subfact or its explicit CANNOT-COMPLETE reason, preserves append-only behavior, and passes focused tests plus make verify; the matching org head passes make verify and publishes only accurate skill/SOW claims"
ledger:
  - claim: credential-bearing-git-remote-leaks-into-generated-sow
    state: FINDING
    commit: zero-employee@6fec96672dae1059a27553067a6351b06b9a3085
    check: "disposable git repo with synthetic userinfo in origin URL; run_full_survey plus render_ist_aufnahme_body -> credential_marker_in_render True"
    gate: "P0 Must-NOT: a cold-start finding must not persist credentials"
  - claim: full-ten-item-label-omits-ruled-checklist-evidence
    state: FINDING
    commit: zero-employee@6fec96672dae1059a27553067a6351b06b9a3085
    check: "run_full_survey against exact head and inspect result/render keys -> no docs-directory fact, no TODO/issue age buckets, no bounded committed-credential-pattern result, contributor data absent from ITEM summary; source lines 65-103 also use current symbolic HEAD as default_branch"
    gate: "P0 RULING-278 section 3 full fixed checklist"
  - claim: several-rendered-exact-command-rows-were-not-executed
    state: FINDING
    commit: zero-employee@6fec96672dae1059a27553067a6351b06b9a3085
    check: "source lines 387-402 use pathlib.exists while rendering command test -e with an inferred exit code; RULING-278 lines 135-138 requires the exact command run and literal output/exit code"
    gate: "P1 evidence truthfulness"
  - claim: append-only-chain-and-untrusted-execution-controls-pass
    state: FINDING
    commit: zero-employee@6fec96672dae1059a27553067a6351b06b9a3085
    check: "make verify -> 1099 passed, 1 explicit pre-existing sibling-org digest-hook skip, Python distribution green, every Go package green; focused suite covers no-chain SOW-01, partial-tail SOW-02 digest/path/ordinal, full-tail no-op, explicit compat no-op, duplicate and concurrent collision refusal, output-inside-target refusal, and malicious target commands not executing"
    gate: "positive controls pass but do not discharge the P0 findings"
  - claim: org-root-gate-and-skill-mirror-implementation-pass
    state: FINDING
    commit: 18a0b873a230aa9959f20d2df984387d22f1e193
    check: "make verify at org PR 544 exact head -> 88 pytest passed, message-envelope 7 of 7, mirror 8 of 8, brief/SOW/ruling identities and doctrine green; format lint and typecheck each state NOT CONFIGURED; cmp and SHA-256 prove both org skill copies equal the runtime packaged skill"
    gate: "org Makefile contract and mirror identity pass independently"
  - claim: org-pr-publishes-runtime-overclaim
    state: FINDING
    commit: 18a0b873a230aa9959f20d2df984387d22f1e193
    check: "projects/org/sow/corpus-tooling-p0 SOW-01 and SOW-02 are lint/doctor READY but claim a full fixed ten-item survey; synchronized skill says the command runs that survey, contradicted by the exact runtime findings above"
    gate: "org PR 544 remains held as a whole despite its passing Makefile implementation"
---

# Corpus tooling exact-head review — SOW-01

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Verdict

Runtime PR `rodriveracom/zero-employee#75` at exact remote head
`6fec96672dae1059a27553067a6351b06b9a3085` and org PR
`rodriveracom/org-zeroemployeeorg#544` at exact remote head
`18a0b873a230aa9959f20d2df984387d22f1e193` are **HELD**. This is an
independent stream finding, not a ruling, approval, merge, or implementation.

The append-only chain mechanics and the org root gate are materially improved
and pass their behavioral checks. They do not make the two PRs acceptable as a
unit because the generated cold-start record can disclose Git-remote
credentials and the public `full-10-v1` label is false against the ruled
checklist.

## 2. P0 — generated evidence can persist remote credentials

`survey_identity()` records literal `git remote -v` stdout
(`src/zero_employee/cold_start.py:65-71`) and the renderer emits every stdout
line (`:808-817`). A disposable repository whose origin contained synthetic
credential-shaped userinfo produced `credential_marker_in_render True`.

This is a release blocker. Cold-start is specifically a corpus-writing
instrument, so redaction after filing is too late and would conflict with the
append-only record model. The fix belongs before evidence enters the survey
dict, with regression coverage for HTTPS userinfo and other credential-bearing
remote forms.

## 3. P0 — `full-10-v1` does not implement the fixed checklist

RULING-278 lines 99-138 requires every named subfact, not merely ten numbered
rows. The exact head omits:

- the actual default branch: item 1 reports the currently checked-out symbolic
  branch as `default_branch`, and the rendered ITEM summary drops the already
  collected contributor field (`cold_start.py:73-103,836-844`);
- `docs/` directory presence from item 8 (`:162-220` checks README only);
- rough-age buckets from blame and issue creation dates in item 9
  (`:235-305` requests only issue numbers and emits counts/samples); and
- the bounded, known-pattern committed-credential grep in item 10
  (`:312-364` checks only `.env`, `.env.example`, and `.gitignore`).

The direct key probe confirmed those omissions while the result still declared
`evaluated [1..10]`. The explicit `CANNOT-COMPLETE` posture for uncontained
target-owned gates is honest and safe; it does not license silently absent
subfacts in the read-only items.

## 4. P1 — some “exact command run” evidence is inferred

The helper at `cold_start.py:387-402` executes no subprocess. It calls
`Path.exists()` and then renders a `$ test -e ...` command with a constructed
exit code. RULING-278 lines 135-138 requires the exact command run, literal
output, and real exit code. Either run a safe argv probe or describe the
Python-path inspection truthfully; do not label an unrun shell command as run.

## 5. Controls that passed

Remote equality was checked before review: both PR refs and hosted `headRefOid`
values matched the assigned full SHAs. Runtime `make verify` passed 1,099 Python
tests with one explicit pre-existing skip, wheel/sdist isolation, and every Go
package. Runtime hosted Python, Go, macOS, and ZEO checks were green.

The focused tests cover the requested append-only behavior: empty chain to
SOW-01, partial tail to one digest/path/ordinal-bound successor, full tail
write-free no-op, explicit legacy compatibility no-op, malformed/duplicate and
concurrent collision refusal, target-output overlap refusal, and no execution
of planted malicious target commands without containment.

Org `make verify` passed 88 collected tests, both self-test families, identity
and doctrine checks. It states format, lint, and typecheck as `NOT CONFIGURED`
rather than fabricating results. All three skill files have SHA-256
`91619ece3be672454d2b117bc31e935ded6f7afdc0fb42463d2baf03a20a99db`.

The org Makefile work therefore passes independently. Org PR 544 remains held
as a whole because it also publishes synchronized instructions and SHIPPED SOW
claims for the falsified runtime completeness claim. Any integration cut-line
or sequencing choice belongs to Principal/Master, not this stream.

## 6. Resume pointer and channel audit

Repair forward without editing either implementation SOW. Freeze the successor
runtime and org PR heads, rerun the synthetic remote-credential probe, assert
all fixed checklist subfacts in generated output, then rerun both full gates and
append this chain's SOW-02 verdict.

All decisions, ruling requests, and findings from this review session are filed
in this SOW chain: yes. There is no ruling request. No implementation branch was
modified and no merge was performed.
