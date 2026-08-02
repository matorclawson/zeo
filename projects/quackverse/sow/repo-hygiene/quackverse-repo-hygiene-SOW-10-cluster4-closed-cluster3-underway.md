---
sow: quackverse-repo-hygiene
project: quackverse
rev: 31
n: 10
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes: 30
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: cc0f410
last_head_work_repo: 5c102f1b
ledger:
  - claim: cluster-4-clean-return-subset-four-annotations
    state: SHIPPED
    commit: f1a44a42
    check: "mypy-A 331->327, set-diff gone=4 added=0 VERDICT CLEAN via org/tools/stream-instruments/mypy_setdiff.py. run_flow -> None, health_live/health_ready -> dict[str, bool], PromptPlugin.__init__ -> None. Annotation-only, wc -l identical, AST-neutral."
  - claim: cluster-4-prompt-subpackage-kwargs-annotations
    state: SHIPPED
    commit: 11725365
    check: "mypy-A 327->324, set-diff gone=3 added=0 VERDICT CLEAN. plugin.render / service.render / enhance_with_llm_safe **kwargs: Any + three typing imports. kwargs are open-ended template vars (service.py:126 comment, inputs.update(kwargs)) so dict[str, Any]-class per RULING-050 house convention; no precise type exists."
  - claim: cluster-4-llms-registry-kwargs-annotation
    state: SHIPPED
    commit: 2ccf5407
    check: "mypy-A 324->323, set-diff gone=1 added=0 VERDICT CLEAN. get_llm_client **kwargs: Any + typing import. Annotation-only."
  - claim: cluster-3-types-requests-clears-ten-import-untyped
    state: SHIPPED
    commit: 5c102f1b
    check: "mypy-A 323->314, set-diff gone=10 (every requests import-untyped key) added=1. RULING-050 bytes-approved dev-only typeshed stub, added to quack-core dev extra beside types-PyYAML (the repo's own precedent). Scope identical both sides (225 source files). NOT-CLEAN by the instrument's strict criterion BY DESIGN for a stub-install batch - see section C for the criterion this batch was judged on and the one revealed defect."
  - claim: mypy-measurement-restored-via-MYPYPATH-after-editable-rebuild
    state: FINDING
    commit: 5c102f1b
    check: "The uv pip install -e '.[dev]' (the Makefile's OWN install-dev command, line 116) rebuilt quack-core into the import-hook editable shape (_editable_impl_quack_core.pth). mypy -p quack_core then aborted rc=2 'Package quack_core cannot be type checked due to missing py.typed marker' - 0 errors parsed, which the instrument's VACUITY GUARD correctly rejected rather than reading as a 323-error improvement. RESTORED WITHOUT ANY SOURCE CHANGE by making the path explicit: MYPYPATH=<wt>/quack-core/src python -m mypy -p quack_core -> 314 errors, 225 source files, same scope as the baseline. NO py.typed added (that declares typing support on a published package's public surface - outside this stream's scope boundary)."
  - claim: cluster-4-ten-sites-deferred-two-structural-causes
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "Cluster 4 was 18 sites: 8 landed (above), 10 deferred with named cause, NOT skipped. (a) 3 sites at adapters/http/__init__.py:16,21,27 - an optional-dependency fallback whose except-ImportError stubs diverge in signature from the real FastAPI-backed originals; mypy emits no-untyped-def PLUS misc 'All conditional function variants must have identical signatures' PLUS no-redef at the same sites. Annotating the stub satisfies no-untyped-def while leaving misc red; reconciling the signatures needs a TYPE_CHECKING import of types that by construction are not installed = structural. (b) 6 sites in integrations/llms/service/{operations,initialization}.py - all a bare `self` on module-level functions attached onto LLMIntegration per their own docstrings. BLOCKED because `class LLMIntegration` is defined TWICE: service/__init__.py:75 AND service/integration.py:21. Annotating self means choosing which, and a wrong choice type-checks while being false. Both (a) and (b) are repo-restructure-class findings."
  - claim: types-requests-revealed-a-real-latent-defect-not-fixed-here
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "The single added key from batch 5: integrations/github/utils/api.py:18 'Missing return statement' [return] on make_request(...) -> requests.Response. The body is a for-attempt retry loop; mypy cannot prove every path returns or raises, so a loop completing without returning yields None where callers expect a Response (an AttributeError waiting at a caller). The stubs did not create this - they made it visible, which is exactly what RULING-050 approved the dependency to do. NOT fixed in the dependency commit (one concern per commit) and NOT fixed by annotation: any repair touches runtime control flow, so it needs tests-green proof per RULING-050 cluster-2, or a ruling if the correct return/raise is a design call."
  - claim: two-of-my-own-instruments-lied-this-session
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "(1) I grouped import-untyped by `grep -oE 'Skipping analyzing \"[^\"]+\"'` and it silently dropped all 10 requests errors, which mypy emits as 'Library stubs not installed for X'. I concluded RULING-050's cluster-3 split was wrong; the ruling was exact and my grep was narrower than my question. LESSON: group mypy output by ERROR CODE, never by one message shape. (2) `python -m pip list | grep types-requests` returned empty in this uv-managed venv even when uv reported the package installed - a FALSE NEGATIVE I read as 'not installed'. Use `uv pip list --python <venv-python>`. Both are section 6 instrument-vs-ground at my own tooling layer."
---

# SOW - Repo Hygiene - Rev 31 (n:10) - HANDOVER: cluster 4 closed (8 landed / 10 deferred), cluster 3 underway (types-requests landed), measurement restored

**Created:** 2026-07-23 - **Last-updated:** 2026-07-23 - **Status:** HELD - **Lifecycle:** HANDOVER - **Supersedes:** Rev 30 (SOW-09)

> SOW-09 escalated that Master's cluster dispositions were chat-only. They are now FILED: RULING-050 (`quackverse/ruling/RULING-050-mypy-cluster-dispositions.md`, blob 96c5754 on origin/main, verified by `git ls-tree` this session, read to EOF before citing), plus the contracts-typing charter (blob 4f9379e) and the instrument seeded at `tools/stream-instruments/mypy_setdiff.py` (blob 36e5bc2). The operator LIFTED the hold on that condition. This rev records the grind that followed: five proven batches, mypy-A 331 -> 314.

## A. What landed (five batches, each proven before it committed)

| batch | commit | what | delta | verdict |
|---|---|---|---|---|
| 2 | `f1a44a42` | cluster 4 clean-return x4 | 331->327 | CLEAN, gone 4 added 0 |
| 3 | `11725365` | cluster 4 prompt kwargs x3 | 327->324 | CLEAN, gone 3 added 0 |
| 4 | `2ccf5407` | cluster 4 llms registry kwargs | 324->323 | CLEAN, gone 1 added 0 |
| 5 | `5c102f1b` | cluster 3 types-requests | 323->314 | gone 10, added 1 (see C) |

Every batch used the proven instrument REFERENCE-AT-USE from its org home - run from `org/tools/stream-instruments/mypy_setdiff.py` against the work repo, never copied into quackverse (a public tree; the home ruling's load-bearing clause). Its header `proven-at: quackverse@a717fac9` was fresh at first use and is now four commits stale; immaterial here because the instrument parses mypy OUTPUT TEXT, whose shape none of these batches changed - recorded as a WARN-to-self, not waved away.

## B. THE ONE THING THE NEXT SESSION MUST KNOW FIRST (or it loses a session)

**`mypy -p quack_core` alone now aborts rc=2 with `Package 'quack_core' cannot be type checked due to missing py.typed marker`.** It is NOT broken. Prefix the path:

    MYPYPATH="$WT/quack-core/src" "$WT/.venv/bin/python" -m mypy -p quack_core

That yields 314 errors over 225 source files - the baseline this chain has always measured (the same 225-file scope as 331/327/324/323). Cause: the editable rebuild (`_editable_impl_quack_core.pth`) makes mypy see `quack_core` as an INSTALLED package, and PEP 561 refuses installed packages without a `py.typed` marker. Adding that marker would probably fix it permanently AND likely clear cluster 3's `quack_core.lib.registry` item - but it declares typing support on a published package's PUBLIC SURFACE, so it is a Master call, not this stream's (hard scope boundary: no public-API change). Raised, not taken.

**Related and ALREADY WITH MASTER - do not re-escalate:** `make typecheck` fails rc=2 with `quack-core is not a valid Python package name` (it runs `mypy quack-core/src ...` and `explicit_package_bases` cannot derive a module name from a hyphenated dir). Commit `f1c0f9ea` - this stream's own earlier work - records that exact abort and states "Makefile invocation and scope forked to master pending ruling." It is a live fork, not a new finding. Orient in the decided state; cite `f1c0f9ea`.

## C. The stub-install batch needed a criterion the instrument cannot encode

The instrument's CLEAN criterion is `added == 0 AND gone == expected`. That is correct for annotation-only batches and WRONG for a stub install, where the entire point is that new types make previously-invisible errors visible. Criterion stated BEFORE the run (not rationalised after): *gone must be exactly the 10 requests keys, and every added key must sit in a file that imports `requests`; anything else is collateral and reverts.* Result: gone 10 exact, added 1, in `github/utils/api.py` which imports requests - sound, committed with the honest 323->314 and the revealed defect named in the commit message. The instrument reported NOT CLEAN and was RIGHT to; the judgment on top is mine and is recorded here rather than hidden in a passing verdict.

Its VACUITY GUARD also earned its keep this session: when the editable rebuild broke mypy, the run produced 0 parsed errors and the guard rejected `323 -> 0` instead of reporting a spectacular improvement. Green-by-blinding, caught mechanically.

## D. RESUME STATE - a fresh session starts HERE

1. Boot Block 1. Verify both repos; confirm `5c102f1b` in `origin/chore/repo-hygiene`.
2. **Use the section B invocation.** Re-derive the count fresh (every carried count in this stream's history has drifted; every derived one has held).
3. **Cluster 3 remainder (12 import-untyped left):** 9 googleapiclient (`http`/`errors`/`discovery` x3 each) + 1 pypandoc + 1 google_auth_oauthlib -> scoped `# type: ignore[import-untyped]` on the import line with reason "no upstream type stubs available", per RULING-050. Then `quack_core.lib.registry` (1) -> RECON, never a blind ignore (RULING-050 is explicit); note section B - it may share the py.typed root cause, which would make it a finding rather than a fix.
4. **Cluster 5** (4 var-annotated) after cluster 3's googleapiclient ignores land - the 3 Gmail sites annotate against that boundary; `html_to_md.py:432` is a 2-3 line structural edit needing care.
5. **Cluster 2** (~99 integrations arg-type/call-arg) batched by sub-package, per-batch proof mandatory.
6. Then the queue (unchanged): RULING-2 deletion -> gate-widening recon -> drift repair (`_ops`->`operations`) -> pandoc-test-repair charter -> Stage-4 tests -> Stage-5 DoD.

**DoD:** `make verify` green from a fresh checkout EXCEPT explicitly-chartered deferrals (RULING-050). HELD is on that DoD, not on the grind: the gate's own typecheck step cannot run until the `f1c0f9ea` invocation fork is ruled, so "green" is not presently measurable end-to-end. The grind itself is unblocked and should continue.

**Cite:** RULING-050 (cluster dispositions, DoD refinement, types-requests approval, `dict[str, Any]` house convention), RULING-049 (instrument home), RULING-007 (own-branch push clearance), RULING-034/041 (header arc, complete and durable). Never cite RULING-042 or RULING-048 (both VOIDED).

**Deferred, not mine:** cluster 1's 29 contracts/core arg-type -> the `contracts-typing` charter (now filed). Ignores-with-pointer only if a red count blocks green.

---

**Channel audit:** all decisions / ruling-requests / findings this session are filed in the SOW chain: **yes.** The operator's hold-lift is recorded in section A's preamble; the five batch proofs are ledger rows with their verdicts; the four findings (measurement restoration, cluster-4 deferrals, the revealed api.py defect, my two lying instruments) are ledger rows with byte-evidence; the gate-invocation fork is cited to `f1c0f9ea` rather than re-escalated. Nothing is stranded in chat.

- repo-hygiene Claude, 2026-07-23
