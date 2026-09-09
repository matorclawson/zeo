---
sow: authoring-substrate
n: 2
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Truthful notebook executor passes every named failure and cleanup control
  and full gate
restaufwand: Executor, reference consumer, review, release dependency
sow_repo: example-org/org
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-08
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Principal decision under the operator's Judge/Jury/Executioner appointment: approve optional notebook execution dependencies after registry and popularity verification, before installation. This is the repository dependency checkpoint required by issue 639 and CLAUDE.md section 8, not an assertion that the handoff pre-approved nbclient.

Registry records retrieved 2026-09-09:
- nbclient 0.11.0, https://pypi.org/project/nbclient/; earliest available release 2020-02-11; Jupyter project, BSD-3-Clause. https://pypistats.org/packages/nbclient reports 54,696,484 downloads last month.
- ipykernel 7.3.0, https://pypi.org/project/ipykernel/; earliest available release 2015-07-14; Jupyter Python kernel. https://pypistats.org/packages/ipykernel reports 59,816,476 downloads last month.
- psutil 7.2.2, https://pypi.org/project/psutil/; earliest available registry release 2013-09-28. https://pypistats.org/packages/psutil reports 327,588,898 downloads last month.
The nbclient JSON statistics API returned 429; no count was inferred from that response. The package HTML page supplied the counts above. These observations establish mature real dependencies, not package security guarantees.

Install only into a dedicated ZeoCore notebook extra and isolated principal development environment, bounded to the verified minor/major release lines. nbclient supplies notebook execution; ipykernel supplies the declared Python kernel; psutil tracks descendant process identities for cleanup. Keep them optional for ordinary ZeoCore users and entirely outside the Sovereign Agent learner runtime.

Design: execute trusted course code in a fresh worker/kernel with a filtered environment, a temporary HOME/Jupyter configuration, explicit cwd and separately written executed output. Track kernel/process descendants and terminate them after success, failure and timeout. Whole-run deadline is enforced by the parent so a stuck executor cannot bypass it. Process and network isolation remain UNAVAILABLE. No arbitrary untrusted-code sandbox claim.

PR A gate: 3962 passed, 4 skipped, coverage 90.27%, complete make verify green. New authoring tests include real Git-rooted Jupytext and Pandoc conversions outside legacy filesystem stubs. Additional observation: Markdown parsing generates incidental cell IDs; receipt conversion now assigns deterministic IDs while notebook-to-notebook parity still checks declared IDs. The earlier HTML fixture failure was missing a body tag, not insufficient size; direct low-level evidence corrected that hypothesis. Valid HTML now creates only a new review draft.

Remaining work: PR B executor and adversarial tests, PR C fixture and complete consumer; released substrate precedes the ZeoTutorial dependency migration. All decisions and findings are filed in the chain: yes.
