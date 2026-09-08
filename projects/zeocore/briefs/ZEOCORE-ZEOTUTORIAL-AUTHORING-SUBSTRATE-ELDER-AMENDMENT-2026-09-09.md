# ZeoCore and ZeoTutorial authoring-substrate elder amendment

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

This amendment records the binding corrections from the two elder findings in [`org-zeroemployeeorg#603`](https://github.com/rodriveracom/org-zeroemployeeorg/issues/603). It amends, but does not overwrite, `ZEOCORE-ZEOTUTORIAL-AUTHORING-SUBSTRATE-2026-09-08-Rev-2.md`. The active ZeoTutorial principal owns incorporation into its SOW and product PRs.

## Ownership

| Owner | Responsibility |
| --- | --- |
| Sovereign Agent | Canonical lessons, student interfaces, fixtures, solutions, assessment, generated learner artifacts and the student/site manifest |
| ZeoCore | Generic conversion and execution capabilities plus factual receipts |
| ZeoTutorial | Orchestration, required-gate policy, immutable release assembly and final atomic promotion |
| profrod-site | Existing book rendering, navigation and downloads |

## Sequence

Sovereign Agent's Chapter 1, 3 and 9 successor bundles proceed now with locked Jupytext/nbclient CLI tooling and a small independent verifier. They do not wait for ZeoCore or ZeoTutorial. The already-open ZeoCore PR 59 may continue under its independent product charter, but it is not a book prerequisite. ZeoTutorial adoption waits for the three bundles to be taught once and for per-chapter release cost to be measured.

No ZeoCore adapter or authoring seam enters the learner's runtime.

## Required substrate corrections

1. Conversion produces immutable staged artifacts and factual receipts. Only ZeoTutorial may publish an accepted release after all required gates. Publication uses versioned release directories and one atomic current reference, with defined collision, concurrent-publisher and interruption behavior.
2. Execution bounds captured output, startup plus execution time, and cleanup time separately. It names the process-ownership mechanism and reports unsupported descendant cleanup honestly. Tests cover output flood, stalled startup, timeout and surviving descendants.
3. Execution resolves and records kernelspec identity, executable identity and environment-lock reference; validates the effective startup environment including kernelspec variables; separates portable provenance from machine-local paths; and tests same-name kernels plus a synthetic-secret kernelspec.
4. Receipts separate exact artifact hashes, a versioned semantic digest over explicitly selected stable content, and per-run execution observations. Every permitted normalization is named. Code whitespace, arbitrary outputs and unknown metadata are not broadly normalized.
5. Diagnostic continuation is separate from acceptance. Accounting records attempted, completed, failed and intentionally skipped cells. Course release rejects unexpected errors and undeclared skips. Expected failures assert a specific exception and evidence.
6. `network_isolation` records what the execution environment actually enforces. `UNAVAILABLE` remains the honest value when enforcement cannot be proved.

The complete book-first contract and Chapter 1/3/9 requirements live in `projects/sovereign-agent/reviews/exercises-companion-elders-direction-2026-09-09-v3.md`.
