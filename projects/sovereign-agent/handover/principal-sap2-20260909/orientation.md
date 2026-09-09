**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — Sovereign Agent

This is the cognitive half of `zeo.seat-handover/v1` for the canonical outgoing binding
`principal-sovereign-agent-sap2-20260906-codex`. Reachable bytes prevail over every sentence
below. The successor must verify the bundle digest, re-fetch each mutable observation, list every
discrepancy and file a ResumeReceipt before making a Sovereign Agent decision or mutation.

## 1. Authority, identity and registry discrepancy

The Operator directed this Principal on 2026-09-09 to audit the QuackTutorial/ZeoTutorial delivery
in issue 639, make sure it contains what the book needs, prepare the successor handover and execute
the SeatHandover.

The issue 182 registry journal is the identity ground. Its latest Sovereign Agent Principal event
claims `sap2` ACTIVE as binding `principal-sovereign-agent-sap2-20260906-codex`. The previous sap2
handover merged through org PR 596, but its promised release and successor claim were never filed.
No sap3, sap4 or sap5 registry claim exists. Recent branches and SOWs use `sap5` as a working label;
those names carry work attribution but do not manufacture occupancy. This bundle therefore hands
over the actual registered sap2 binding. After its release, the successor derives `sap3` as the next
free handle, subject to a complete registry re-fetch and explicit Operator seating.

The canonical remote handover thread is org issue 656:
`https://github.com/rodriveracom/org-zeroemployeeorg/issues/656`.

## 2. What this Principal completed

### Always-on book and self-contained teaching runtime

Sovereign Agent PR 88 merged the sixteen-chapter *Build Your Always-On AI Agent From Scratch*
edition and its cumulative self-contained Python runtime. The book remains canonical in
`profrodai/sovereign-agent/book`; profrod-site publishes it at `profrod.ai/book`. PRs 89 and 90
implemented elder runtime corrections, complete initial educator material and safety/assessment
repairs. Profrod-site PRs 63, 66 and 67 published the edition, repaired rendered bodies and exposed
educator downloads at the existing book location. Do not create a separate book renderer.

The manuscript and educator material remain drafts. Mechanical scoring, tests and public routes do
not establish Manning acquisition, editorial acceptance, learning gains, live Telegram behavior or
production readiness.

### Exercise successor pilot

Elder review found that the first generic educator wave was mechanically sound but pedagogically
thin after Chapter 1. The binding correction selects Chapters 1, 3 and 9 as a pilot for a stronger
companion contract: two canonical Jupytext Markdown units per chapter, generated notebooks,
predict/construct/connect/challenge/transfer, real cumulative source mutation, progressive hints,
saved handoff evidence, separate solutions, hidden holdouts and plausible-wrong-solution rejection.

Current immutable state:

| Packet | State | Exact object |
|---|---|---|
| Chapter 1 successor, PR 91 | MERGED | `de4151b12abc0bd6430ef8dee6c2ee06d3f8bca7` |
| Chapter 3 successor, PR 92 | MERGED | `dacf89ca74d38db2b9ffc1f761bb4f9ed5ef7879` |
| Chapter 9 successor, PR 93 | OPEN, REVIEW_REQUIRED, hosted checks green | `69693cdd9d8db9e9fec9f626fc3370da93716915` |

At PR 93, `uv run --python 3.14 python scripts/verify_exercise_release_v3.py` passes six units and
prints `EXERCISE RELEASE: exact bytes, semantic cells, execution and holdouts verified.` The release
manifest is `book/always_on/exercises/release-v3.json`. It owns the student file inventory and
execution observations. Its DRAFT status and limitations are intentional. Generated notebook
execution is trusted local course code; the current verifier does not promise a whole-run deadline,
pre-execution output containment, process/network isolation or descendant containment.

PR 93's immutable review packet is:
`https://gist.githubusercontent.com/profrod-principal/f83579fc92c1ce344b7f9430f15f8f57/raw/9c0e31c933dc1ae36f6edc4da520dcaa021b02d7/ch09-exercise-successor-review-2026-09-09-v1.md`.

## 3. Issue 639 audit and ZeoTutorial boundary

The response in issue 639 is complete for the corrected book-first phase. It correctly preserves
this ownership:

- Sovereign Agent: lessons, fixtures, student interfaces, solutions, assessment, hidden holdouts
  and the student/site release manifest;
- ZeoCore: generic conversion and bounded fresh-kernel execution with factual receipts;
- future ZeoTutorial: orchestration, objective-task-oracle policy, required gates, immutable release
  assembly and one atomic current-release promotion;
- profrod-site: the existing renderer and book download surface.

ZeoCore PR 61 is merged and version 0.10.0 is available from GitHub and PyPI. The release implements
strict staged conversion, bounded execution, environment/kernel identity, exact hashes distinct
from semantic and run observations, attempted/completed/failed/skipped accounting, explicit output
and cleanup bounds, and atomic worker-result publication. Its receipts do not accept or publish a
chapter and do not claim OS/network isolation.

QuackTutorial was transferred to `rodriveracom/quacktutorial`; the former owner alias redirects.
The annotated archive tag `archive/quacktutorial-pre-zeotutorial-20260909` peels to `9c6e07e`. Its
unchanged baseline passes 14 tests. It is not the new implementation. Current broad exception
handling, truncated hashes and mutable `LATEST` behavior are reasons to preserve it as history and
build forward only after adoption; never restore the deleted implementation wholesale.

ZeoTutorial adoption is still HELD. The supported ZeoCore-release predicate is now true. The
remaining predicates are human evidence: Chapter 3 and 9 each need a classroom use; all three
chapters need recorded learner observations and measured author release minutes. Chapter 1 was
used in class, including 30 minutes of independent work and a follow-on prompt/harness lesson, but
outcomes and author minutes were not recorded. A successor must not infer them.

If the evidence supports adoption, implement in the preserved QuackTutorial repository without
making ZeoTutorial a learner/runtime dependency. Require collision refusal, concurrent-publisher
and interrupted-promotion controls, no silent fallback, no `|| true`, solution separation,
plausible-wrong-answer rejection, visible-case lookup defeated by hidden transfer, and real
cumulative-system wiring. If measured benefit is absent, file that result and continue the book
with Sovereign Agent's independent release verifier.

## 4. Current repository and public ground

At cutoff:

- org `main`: `1a1d676c11bcf472852ad930b12d512390616f08`;
- Sovereign Agent `main`: `dacf89ca74d38db2b9ffc1f761bb4f9ed5ef7879`;
- Sovereign Agent only open PR: 93 at `69693cdd...`, review required, all applicable checks green;
- profrod-site `main`: `a8a528ad1bbde915589a49ec782b7602a27bcdf9`;
- ZeoCore `main`: `75c0270396aaf1489396406d81f9e1159e88e048`;
- ZeoCore tag `v0.10.0` peels to `c5b0de9753512bb422334ffc685c4e67a56b0f0a`;
- QuackTutorial `main`: `9c6e07ee510058d90f5ef26a5a0b39b10b621eb9`.

The following returned HTTP 200 during cutoff recon:

- `https://www.profrod.ai/book`;
- `https://www.profrod.ai/book/ch01-first-model-call`;
- `https://www.profrod.ai/book/ch03-agent-loop`;
- `https://www.profrod.ai/book/ch09-ambiguous-order`.

The initial probe used the invented slug `ch03-model-tool-loop` and correctly received 404. The
canonical `BOOK.json` lesson ID is `agent-loop`; the corrected route returned 200. Preserve this as
an example of why route names are read from source rather than guessed.

## 5. Open obligations

1. Review and integrate PR 93 at its exact head. Re-run the full product gate if the head moves.
2. Teach the Chapter 3 and Chapter 9 successor bundles once. For Chapters 1, 3 and 9, record the
   anonymous observations named by the instructor guides and measure author release minutes.
3. Decide ZeoTutorial adoption from those measurements. A benefit must be concrete: less author
   time or a correctness failure the small Sovereign Agent verifier missed.
4. Continue Wave 2 across Chapters 2, 4-8 and 10-16 using the successor pedagogy. Do not stamp the
   old one-function template across the remaining chapters.
5. Keep the book canonical in Sovereign Agent and rendered only through profrod-site.

## 6. Must not restart or overclaim

- merged Sovereign Agent PRs 86 through 92 or their elder repairs;
- a separate rendering location for the book;
- the legacy educator templates as adequate successors;
- ZeoCore 0.10.0 conversion/execution substrate implementation;
- wholesale restoration of the old QuackTutorial code;
- ZeoTutorial adoption before the evidence gate;
- publisher acceptance, classroom learning, live model, phone, supplier or container claims from
  offline tests;
- cleanup of worktrees owned by other active sessions.

## 7. Worktrees and branch boundary

The org bundle is authored in
`/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-sap3-always-on-20260907` on
`principal/sap2/seathandover-20260909`, rooted at org `origin/main` `1a1d676c...`. The directory's
historical name is another working label and does not establish registry identity.

The Sovereign Agent PR 93 worktree is
`/Users/rodbot/code/zeroemployeeorg/sovereign-agent-worktrees/principal-sap3-always-on-20260907`
on `principal/sap5/ch09-exercise-successor-20260909`, clean at `69693cdd...`. Do not amend that
head after independent review begins. The QuackTutorial principal worktree remains clean at the
archive baseline. Other listed worktrees belong to other sessions and are outside cleanup scope.

## 8. First three successor acts

1. Read `handover.yaml`, `manifest.sha256`, `cutoff-receipt.yaml` and this file to EOF. Recompute
   the orientation digest and verify issue 656 plus the final handover PR. Refuse mismatches.
2. Re-fetch registry issue 182, issues 603/639/656, every repository head and release above, PR 93,
   its exact checks/reviews, the six-unit release verifier, and the four public routes. Record every
   discrepancy in the ResumeReceipt.
3. After explicit Operator seating, derive the next free Principal handle from the entire registry,
   claim it and file the ResumeReceipt on issue 656 before any product decision. Then address PR 93,
   classroom evidence and Wave 2 in that order.

## 9. Limitations and resting state

The installed ZEO CLI has no native Principal handover verb. GitHub issue 656, registry issue 182
and this content-addressed bundle are the documented bootstrap substrate. This handover does not
provision the successor, accept PR 93, invent classroom results or authorize a ZeoTutorial adoption.

**RESTING STATE: `HANDOVER_ISSUED / CANONICAL_SAP2_RELEASE_AFTER_DURABLE_MERGE / SAP3_AWAITING_OPERATOR_SEATING / PR93_REVIEW_REQUIRED / ZEOTUTORIAL_EVIDENCE_HELD`.**
