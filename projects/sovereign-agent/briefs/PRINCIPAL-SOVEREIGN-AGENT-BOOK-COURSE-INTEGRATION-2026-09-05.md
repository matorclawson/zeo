**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** HANDOVER

# Principal handover: course-grounded Sovereign Agent book deepening

## Authority and operating state

The Operator paused the org workflow while it is being refactored and directed
Principal `sap1` to execute Sovereign Agent work directly. Master `sam3` and
Sparring `sas5` remain registered but were not contacted, rotated, assigned, or
asked to review. This brief preserves the work so those seats can reconstruct
it when the workflow resumes. It grants no merge authority.

## Outcome

Two exact-head pull requests are open:

- Sovereign Agent PR #80, head
  `1750c44bf0c483b607baa58df3e64fb1174a063f`, deepens nine source chapters
  with implementation-grounded mechanisms and exercises.
- profrod-site PR #27, head
  `9606d848b5aded57f6a49550db093aade611a250`, imports all thirteen chapters
  from that exact source SHA, refreshes the readiness report, and repairs the
  synthetic publication fixture after the required chapter description field
  made the old fixture invalid.

Both PRs are mergeable and held for the repository review/merge policy. Their
hosted verification jobs were still running when this brief was written.

## Inputs read at the bytes

- Course source:
  `ducktyper-ai/quackslides@db9797d42995abdd882fcc9463a715d2ecbd0e2d`.
- Surveyed material: `weeks/week01` through `weeks/week05`, 129,692 words.
- Sovereign Agent base:
  `d3bacba8b64314c7650ff63a0617ddc8fea86fdf`.
- profrod-site base:
  `0feb6f7ec6026fdc14bc5c5158dd8564a7945b1d`.

The course material was used as a technical source, not copied wholesale. Each
addition was checked against current Sovereign Agent modules and tests before
being written into the reader-facing source. The book remains the clean
Markdown source in `sovereign-agent/book`; profrod-site's `content/book` tree is
the generated web projection and was produced only through the exact-SHA sync
command.

## Source changes

PR #80 changes nine chapters, 646 insertions and one deletion. The resulting
book is 57,170 words. The additions concentrate on mechanisms that the earlier
manuscript treated too lightly:

| Chapters | Added technical substance |
| --- | --- |
| ch00–ch01 | model/host/acceptance separation; one-writer event memory; projection truth; expected-result matrices |
| ch03–ch04 | provider-envelope validation; hostile-boundary adapters; path, symlink, shell, environment, prompt-injection, snapshot, and digest threat limits |
| ch05–ch06 | fencing tokens and ABA prevention; retry/dead-letter dimensions; liveness evidence versus timeouts; shipped supervisor recovery order and explicit heartbeat limits |
| ch09 | transactional numeric ownership, SQLite writer serialization, signal identity, edge conditions, and the honest boundary before reservation semantics |
| ch11 | exactly-once as a result contract; stable idempotency keys; external-side-effect crash windows; authorization versus sufficiency |
| ch12 | release provenance ladder, trajectory evaluation, staged rollout, and a new falsification lab |

The second Sovereign Agent commit fixed a Mermaid sequence-diagram parse error
found only after profrod-site imported the candidate. That is positive evidence
that the bridge checks a representation the source repository's normal gate did
not fully falsify.

## Deterministic score result

The profrod-site bridge imports from source SHA
`1750c44bf0c483b607baa58df3e64fb1174a063f` and reports:

- 13 of 13 chapters at the target of 90 or above;
- average 93, minimum 90, maximum 97;
- chapter scores, in ch00–ch12 order:
  `90, 93, 92, 91, 94, 90, 92, 96, 94, 96, 91, 93, 97`.

The immediate predecessor measured average 88, minimum 84, and only 4 of 13
chapters at target. The score is a repeatable editorial progress instrument. It
is not evidence that Manning, O'Reilly, or another publisher has accepted the
manuscript, and it must not replace human technical and developmental editing.
The report deliberately retains next actions, especially missing figure
captions, prose-wall warnings, and craft findings.

## Verification receipts

Sovereign Agent, with the macOS soft file-descriptor limit raised from 256 to
4096 for the full suite:

- `make verify`: 442 passed, 10 deselected;
- Ruff format/check and mypy: green;
- source budget: 29/40 modules, 6,529/6,600 nonblank lines, 7/30 root exports;
- curriculum: 13/13 chapters, 100 executable Python snippets, 90 paired
  expected outputs, all byte-matched;
- all thirteen companion labs deterministic across two runs;
- onboarding clean-clone-equivalent proof: 437 passed, 5 skipped, 10
  deselected.

profrod-site:

- exact-SHA sync and `make check-book-ready`: green;
- `make check-book-structure`: green; all 32 Mermaid diagrams parse;
- content lint, strict ESLint, typecheck, build: green;
- Vitest: 430 passed;
- publication-surface acceptance: green after repairing its fixture contract;
- public truth, discovery, client dependency, JavaScript budget, and published
  content readiness: green.

The complete local `make verify` still has an environment-sensitive social-card
reproducibility false red: all 38 tracked WebP files exist, while the local
renderer reports all 38 as nonmatching. Those unrelated assets were neither
regenerated nor committed. The PR's hosted `verify` job is the clean-environment
adjudicator for that remaining instrument discrepancy.

## Findings that must survive the pause

1. Score 90 is a floor, not a declaration of publisher readiness. Resume with
   adversarial editorial review of claims, diagrams, exercises, pacing, and
   narrative continuity.
2. profrod-site generated Markdown must never become a second prose source.
   Change Sovereign Agent first, commit it, then import by the full 40-character
   SHA and review both the source and projection diffs.
3. The publication fixture defect was real on profrod-site main: the schema
   required `description`, while `check-publication-surfaces.mjs` created a
   chapter without one. PR #27 adds the missing field and proves both controlled
   clock builds again.
4. The first `make verify` in Sovereign Agent exhausted macOS's default soft
   descriptor limit after 410 passing tests. Raising the process limit produced
   a complete green run; no product code was changed to hide the host limit.
5. The cold-start skill generated a partial artifact under the duplicated path
   `projects/sovereign-agent/sow/projects/sovereign-agent/sow/...` with
   `sow_repo: example-org/org` and wrong date metadata. It was not certified or
   committed. This brief preserves only the independently checked facts needed
   for this scope.
6. The course repository's root instruction imports a missing
   `claude-md/CLAUDE.md`, and no license file was found in the shallow repository
   survey. This is another reason the manuscript synthesized concepts instead
   of copying course prose.

## Resume protocol for Master and Sparring

When the org workflow resumes, read this brief, then review the two PRs at the
exact heads above. Re-read hosted checks because their status is time-varying.
Sample implementation claims against the cited production paths, rerun at least
one mutated exercise, and render the diagrams rather than accepting parse green
as a visual verdict. If either head moves, all exact-head conclusions in this
brief become historical evidence, not a current verdict.

