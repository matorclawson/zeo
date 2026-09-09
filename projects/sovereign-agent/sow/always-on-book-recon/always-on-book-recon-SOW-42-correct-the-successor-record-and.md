---
sow: always-on-book-recon
n: 42
schema_rev: 17
project: sovereign-agent
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: All sixteen chapters have two real-source successor units and the complete
  release passes make verify; protected integration and human adoption evidence are
  resolved
restaufwand: Remote delivery and protected reviews; classroom observations for chapters
  1 3 9 and measured human author release minutes; evidence-based adoption decision
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/sovereign-agent
requested_by: operator directive 2026-09-09 and always-on-book-recon SOW-40
---

# SOW-42: Correct the successor record and preserve verified delivery

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

## Correction and predecessor disposition

This revision supersedes SOW-41 as the delivery record. SOW-41 was accidentally committed as an incomplete scaffold in 34c122f2. A zeo field update rejected the invalid lifecycle IMPLEMENTATION; the surrounding shell continued to lint and commit because it did not stop on the failed Python command. Schema lint accepted the remaining scaffold but did not establish factual completeness. Its example-org fields and placeholder body are invalid evidence. SOW-41 remains preserved as history. This correction uses a supported lifecycle, fail-fast command execution and an explicit completed body review.

SOW-40 records the verified predecessor handover and operator-authorized implementation scope. PR 93 had already merged at boot; this session did not repeat that integration. The local operator-appointed Principal has not posted an external seat-registry claim and does not claim registered sap3 identity.

## Implemented successor coverage

Product branch principal/wave2-20260909 contains 7b9f37b805ef8bb01418afccbbd89af9ef919888, 3ffe4350ff7330bac43d259874789c3b5bf94dea and final 556c1f03ac3a4f2fbf521a677e5d87769bb40201. Thirteen new chapter bundles complete two units for every chapter 1–16. The Chapter 1, 3 and 9 pilot artifacts remain unchanged.

Each new Unit A requires a learner-authored function installed into a fingerprinted copy of the real cumulative runtime, a runtime observation and a saved implementation handoff. Unit B consumes that handoff, introduces a specific runtime defect, requires repair and tests hidden changed inputs. Missing, wrong-chapter and tampered handoffs refuse. Instructor solutions and holdouts are separate from student artifacts. Student starters retain incomplete learner results; executing the notebook does not certify mastery.

The chapter boundaries are tools, preferences, context, owned inbox polling, scheduled ticks, spending approval, epoch fences, dispatch, evaluation baselines, concurrent skill activation, exact quotations, restore and operating reports. The hidden probes exercise positive and refusal paths including replay, rollback, exact time boundaries, cumulative ceilings, stale epochs, handler counters, poisoned authored expectations, concurrency, rounding, restore integrity and real ledger discrepancies. Runtime source tasks live in book/always_on/exercises/source_tasks_v1.py with source-tasks-v1.json contracts. Canonical units, notebooks and instructor material live in the thirteen chapter directories.

## Release and verification

Current make verify invokes scripts/verify_exercise_release_v5.py against release-v5.json. The source commit is 3ffe4350ff7330bac43d259874789c3b5bf94dea. The verifier binds exact Git bytes, complete student and instructor inventories, runtime dependencies, lockfile, semantic cells and factual execution accounting. It scans executable notebook cells for literal solution imports. The earlier v4 scanner falsely matched solution-related prose; v4 is retained as history and v5 replaces its broad text regex with AST inspection. This is not a security sandbox claim.

All 32 reference notebook units completed in fresh kernels and their holdouts passed. The 27 source-task tests include thirteen correct implementations, thirteen injected defects rejected through the real runtime, and handoff integrity checks. Seven scanner regressions and seven receipt-integrity cases cover executable imports, inventory omissions, duplicate units, unknown fields, boolean accounting and hash drift. Independent builds produced identical hashes for all 67 student files and 32 semantic cell streams.

The final product make verify exited zero with 904 tests passed and 18 deselected. Clean-archive onboarding passed 892 tests with 12 explicitly Git-dependent skips and 18 deselected; every documented onboarding command exited zero. Full runtime, book, publication, exercise and lab gates passed. Durable logs and their SHA256 manifest are in projects/sovereign-agent/evidence/exercise-wave2-20260909/. The first full automated release took 71.372 seconds. This is machine execution time, not measured human author time.

## Renderer and delivery state

The sole renderer is profrod-site. PR https://github.com/rodriveracom/profrod-site/pull/76 at f1f8f03f3bbfe16dbd1ef6b818115556d60d836b projects both editions from the exact source commit. Site make verify passed 636 tests and all configured gates. Site SOW-02 and projects/profrod-site/evidence/book-exercise-wave2-20260909/ retain the browser evidence and remaining visual question. The canonical browser instrument v2 passes at 375px and 1280px; v1 is preserved as a syntax-failed predecessor.

At this filing, product remote delivery is being retried. Its first push completed every mandatory test but the remote SSH connection closed before delivery; the retry enables SSH keepalives and retains the full pre-push gate. The site's first hosted book-contract check failed with upload-pack not our ref for the not-yet-pushed source commit. Rerun that job after the source reaches origin. Vercel separately reports Deployment was blocked, with no build log available through the installed tools; no deployed preview is claimed. Obtain protected reviews, merge product before site, and verify the live page after deployment. No protected branch has been self-merged.

## Human evidence and continuation

Classroom observations for Chapters 1, 3 and 9 and measured human author release minutes have not been supplied. Chapters 3 and 9 each still need recorded classroom use. A text request is pending with the operator. The empty classroom-observation-form-v1.md in the evidence directory reduces collection work and copies the canonical guides' required observations without inventing outcomes.

ZeoTutorial adoption remains HELD on those observations and a concrete measured benefit. No ZeoTutorial implementation was restored or adopted, no new learner/runtime dependency was introduced, and the archived QuackTutorial baseline remains outside this change. The manuscript remains DRAFT and pedagogy UNREVIEWED. Offline tests do not establish classroom learning, publisher acceptance, live suppliers or operating-system/network isolation.

The next executor should inspect the remote branches and PR checks, complete protected integration, collect actual classroom evidence, then decide adoption from the handover predicate. The implemented Wave 2 scope is complete locally; those external gates remain open. All decisions and findings to this point are filed in this SOW chain: yes.
