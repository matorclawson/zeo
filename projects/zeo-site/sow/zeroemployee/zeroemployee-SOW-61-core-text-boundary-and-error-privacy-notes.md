---
sow: zeroemployee
project: zeo-site
rev: bi
n: 61
schema_rev: 17
created: 2026-10-15
updated: 2026-10-15
supersedes: bh
requested_by: "operator directive 2026-10-15, msg-architect-20261015T005706Z-8279ca"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployee
work_repo: rodriveracom/zeo-site
work_worktree: /Volumes/ZeoWork/zeroemployee/publication-core-text-validity-20261015
branch: zeroemployee/shared-astro-foundation-20261014
work_branch: zeroemployee/publication-core-text-validity-20261015
last_host: Mac-mini.local
last_head_sow_repo: e7ea44e22d4e5e15f6fd0bdcfa2181c59a88ef84
last_head_work_repo: d7c089bc2872d1c36e30f44c1849195d27881cbe
issue_first: true
restaufwand: 8
done_when: "Maintainer notes are explicit in README and regression coverage: current C0/C1/non-ignorable behavior remains consumer-owned and error messages exclude metadata values; normal source gate passes and exact docs/tests successor pushed for review."
next_three_acts:
  - "Document bounded Unicode guarantee and pin existing accepted control/non-ignorable metadata behavior without changing runtime."
  - "Pin malformed title/summary errors to field names with no value leak, run whole source gate and committed push hook."
  - "Record exact successor and route addendum to existing core review; consume actual core/contract/source acceptance events next."
ledger:
  - claim: maintainer-core-text-scope-recommendation-and-next-notes-received
    state: FINDING
    commit: matorclawson/zeo-site@d7c089bc2872d1c36e30f44c1849195d27881cbe
    gate: "Direct static maintainer boundary review ans_1ef44a4bc71490fa"
    check: "YESfundamentals scope, original text preserved and noAPI change;2nonblocking notes pin consumer-owned controls/non-ignorables and field-only errors. Not executed tests, adoption or required-base waiver."
---

# Apply the next concrete maintainer notes without broadening runtime policy

Read/answered p1 ans_1ef44a4bc71490fa: maintainer static review says Unicode metadata validity belongs in publication fundamentals and respects unchanged source text, pre-callback registration and existing API. Two nonblocking notes are independently executable now: state that C0/C1 controls (e.g.U+0000) and other blank-looking non-ignorables(U+2800/U+FFFC) are not filtered by this predicate and remain caller/renderer/editorial responsibility, and preserve field-only error messages. Add explicit source behavior tests and README scope; do not expand the runtime validator or normalize/rewrite text.

Existing exact98 critical review andd7 followup remain separate. Maintainer scope recommendation is not test execution, source release/adoption approval or a required-base waiver. Original frozen five-commit history, neutralization and separately preserved followup commits stay in import order after required base is supplied by merger. No chase ofCreator32, stillopen per maintainer message.

Ledger p2 exacte7ea44e2 D2PASS410added/0outside, candidate60/0/0, corpus0/briefPASS/doctrineconsistent and core followup routing read without replies. RasaPR140 remains review-only untilaccepted, no new authoritative source event. All tests/output own mountedZeoWork, existingNode24.19 and no heavy/native/compiled consumer job. No dependencies/API/content/install/release/production actions or homepage work. Remaining foundation8units unchanged. All decisions filed in SOW chain: yes.
