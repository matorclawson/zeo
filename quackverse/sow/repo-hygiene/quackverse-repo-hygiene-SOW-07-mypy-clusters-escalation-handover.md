---
sow: quackverse-repo-hygiene
project: quackverse
rev: 28
n: 7
schema_rev: 14
created: 2026-07-21
updated: 2026-07-21
supersedes: 27
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: c77110a
last_head_work_repo: a717fac9
ledger:
  - claim: mypy-A-baseline-335-and-batch-1-landed-331
    state: SHIPPED
    commit: a717fac9
    check: "mypy A (mypy -p quack_core, strict) baseline = 335 errors / 60 files (RH-RECON-45). Batch 1 landed a717fac9: 4 var-annotated collection initializers annotated (query_parts list[str]; 3x provider_args dict[str,Any] + 2 typing.Any imports). Proven 335->331 delta 4, ZERO errors added, via a row-shift-immune set-diff (keyed file+code+line-stripped-message, NOT raw line number). Annotation+import only, AST-neutral, py_compile valid, zero new E501 on added lines, ruff no new findings. Durable: HEAD-in-origin/chore/repo-hygiene rc=0."
  - claim: deferred-clusters-sized-exact-not-carried
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "RH-RECON-68 on the current tree (post batch-1, 331 total). Histogram: arg-type 68, call-arg 60, assignment 44, str 42, no-any-return 32, import-untyped 22, attr-defined 20, no-untyped-def 18, index 17, union-attr 12, return-value 12. CORRECTION of a carried number: I had said '128 contracts/core arg-type/call-arg'; the measured split is contracts/+core arg-type = 29, call-arg = 0. The other ~99 arg-type/call-arg are in integrations/ (llms, pandoc, google), a different scope. Carried-number-drifts, measured-holds, re-paid."
  - claim: stream-instruments-have-no-durable-home-root-cause-of-row-shift-recurrence
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "org/tools/ contains only hooks/ (RH-VERIFY-65). Stream proof instruments (the set-diff, the classifier) live in /tmp, evaporate between sessions, and get rebuilt from memory each block - reintroducing the row-shift-keyed-diff defect 3x this session (diary 2026-07-21 gotcha 1). No durable stream-instrument home exists in the sows repo. Interim fix: the canonical row-shift-immune diff is pinned in section E below, copied from a fixed source rather than rebuilt. A real fix (a stream-tools home) is a layout decision above this stream - flagged for Master."
---

# SOW - Repo Hygiene - Rev 28 (n:7) - ESCALATION+HANDOVER: mypy-A deferred clusters + clean-grind resume state

**Created:** 2026-07-21 - **Last-updated:** 2026-07-21 - **Status:** RULING-REQUESTED - **Lifecycle:** ESCALATION - **Supersedes:** Rev 27

> Master cleared the queue; I started mypy A (mypy -p quack_core, 335 strict errors). Batch 1 (4 clean var-annotated) landed durable at a717fac9 (335->331). The remaining 331 are mostly NOT mechanical: they split into clusters, several of which are real type-correctness or contract-design decisions above a greening stream's scope. Per Master's "grind clean, escalate ambiguous", this rev hands up the ambiguous clusters with exact sizes and a lean per cluster, and folds in full resume state so a fresh session continues the clean grind. Checkpointing at a clean boundary (batch-1 durable, everything on origin) after a long session.

## A. The fork - deferred clusters (Master to rule scope per cluster)

All counts measured on the current tree (RH-RECON-68), not carried:

1. **29 arg-type in contracts/+core/** - genuine contract-type construction errors (e.g. contracts/envelopes/result.py:218 splats a dict[str,object] into the typed CapabilityResult dataclass, spraying 9 errors on one site). MY LEAN: needs a ruling. Retyping how CapabilityResult is constructed is contract DESIGN, not lint hygiene, and my hard scope boundary excludes public-API/contract changes. Either a contract-owning stream takes it, or Master explicitly rules repo-hygiene may retype construction paths with a behavioral-proof requirement.

2. **~99 arg-type/call-arg in integrations/** (llms, pandoc, google) - real type fixes in integration code, NOT mechanical (each is a genuine correctness decision). MY LEAN: plausibly in-scope hygiene, but at this volume and with real-correctness risk I want Master's explicit confirmation that grinding integration typing (with per-batch behavioral proof: mypy set-diff down + tests green or AST-neutral) is in-charter before I touch it.

3. **22 import-untyped** - by lib: requests (10), googleapiclient.* (9), pypandoc (1), google_auth_oauthlib (1), quack_core.lib.registry (1). MY LEAN per sub-case: requests -> install types-requests, a NEW DEPENDENCY = Master checkpoint (never a stream's unilateral call); googleapiclient/pypandoc/google_auth_oauthlib have no upstream stubs -> scoped `# type: ignore[import-untyped]` with a reason-comment; quack_core.lib.registry is a FINDING (a first-party module mypy cannot analyze - why? possibly a missing py.typed or an analysis gap - worth its own look, not a blind ignore).

4. **18 no-untyped-def** - mixed. Some are clean `-> None`/`-> ReturnType` adds on obviously-void functions (health.py routes, run_local.py). Others hide a bare-generic decision (e.g. `messages: Sequence[dict]` - dict[str,Any] vs a real type is a judgment). MY LEAN: I grind the clean-return subset; the bare-generic ones need a typing-convention call (is `dict[str, Any]` acceptable as the house convention for these, or must each be precisely typed?).

5. **4 var-annotated (deferred from batch 1)** - 3 Gmail sites (email.py:104/166/167, coupled to the GmailResponse Protocol + the unstubbed googleapiclient - annotating them asserts an API shape I have not verified) + 1 html_to_md.py:432 (a tuple-unpack `valid_size, size_errors = True, []` - cannot annotate inline, needs a prior declaration line, so it is a small structural edit not a 1-line annotation). MY LEAN: grind once cluster 3 (import-untyped/stubs) is ruled, since the Gmail 3 depend on it.

## B. What is unambiguously mine to grind now (no ruling needed)

The clean-return subset of no-untyped-def (cluster 4) + any remaining simple var-annotated - a few dozen behavior-neutral annotations. I continue these in the next session (or now if directed), one batch per block, each proven with the row-shift-immune set-diff (section E). This is in-charter Stage-3; Master already cleared mypy A.

## C. Scope boundary held (why I escalated instead of grinding all 331)

mypy-strict is where the EASY fix (a `# type: ignore`, or an annotation that introduces a compensating error) greens the gate while degrading the code. Batch 1 proved the honest path costs care: 4 annotations took a reverted buggy-verdict, a re-proof, and a ruff/py_compile cross-check to land clean. Grinding 331 that way is real work, and the contract/dep clusters are decisions I do not own. Escalating the ambiguous while grinding the clean is the ruled shape (Master's clearance), not a stall.

## D. RESUME STATE (a fresh session resumes from here with zero loss)

- **work_repo** quackverse @ a717fac9 (origin/chore/repo-hygiene), clean. mypy A = 331 (from 335; batch 1 = 4 var-annotated).
- **Header-retirement arc COMPLETE + durable**: RULING-034 output-retire (354320f5), RULING-041 generator-retire (f6fd5683). Class cannot regenerate. Both ratified by Master.
- **Chain**: SOW-03 (escalation) -> 04 (header SHIPPED) -> 05 (duplicate escalation, Master-resolved) -> 06 (generator SHIPPED) -> 07 (this).
- **Diary**: org/learnings/repo-hygiene/2026-07-21-repo-hygiene.md (11040f9) - 2 gotchas (row-shift-diff, sandbox-vs-ground filing).
- **NEXT**: (1) await Master's ruling on clusters A1-A3; (2) grind clean subset B; (3) then the rest of the queue - RULING-2 deletion -> gate-widening recon -> drift repair (_ops->operations) -> pandoc-test-repair charter -> Stage-4 tests (QuackToolLifecycleMixin blocker) -> Stage-5 make verify green from fresh checkout (the DoD).
- **Standing scope backlog** (Master to charter, not mine): the ~2311 non-banner ruff backlog (ANN bulk is my Stage-3; F841-in-tests is possibly test-infra). make verify-full red on this is pre-existing, not a repo-hygiene regression.
- **Instruments** (all /tmp, VOLATILE - re-derive): rh-mypyA baselines; the row-shift-immune diff is pinned in E. v3 classifier only. Loop 5 steps.

## E. The row-shift-immune set-diff (pinned canonical - copy this, do NOT rebuild from memory)

The instrument that bit 3x this session (diary gotcha 1). Key on (file-basename, code, line-stripped-normalized-message), never raw line number. Pinned here as its interim durable home until a stream-tools home exists (ledger row 3):

    import re
    from collections import Counter
    def load(path):
        c = Counter()
        for line in open(path):
            if "error:" not in line: continue
            code = line.split("[")[-1].rstrip("]\n") if "[" in line else "?"
            m = re.match(r'^(.*?):(\d+):(?:\d+:)?\s*error:\s*(.*?)(?:\s*\[[a-z-]+\])?\s*$', line)
            if m:
                f = m.group(1).split("/")[-1]
                msg = re.sub(r'\b\d+\b', 'N', m.group(3))
                c[(f, code, msg)] += 1
        return c
    # gone = load(before) - load(after); added = load(after) - load(before)
    # CLEAN iff added is empty AND (before_total - after_total) == expected

## F. Channel audit (mandatory, learnings-skill closeout line)

Channel audit: all decisions/ruling-requests this session are filed in the SOW chain: yes. The header/generator arc is in SOW-04/06 + RULINGS 034/041; the duplicate defect in SOW-05; the mypy-A batch + deferred clusters in this SOW; two gotchas in the diary. The operator/Master dialogue ran in chat (the only channel a stream has); every decision is captured in the chain.

## G. Resume pointer (ONE LINE)

mypy A grind STARTED: baseline 335, batch 1 (4 var-annotated) landed a717fac9 durable -> 331; this rev ESCALATES the deferred clusters (29 contracts/core arg-type NEEDS RULING contract-design; ~99 integrations arg-type/call-arg CONFIRM in-charter; 22 import-untyped: requests->types-requests DEP CHECKPOINT, googleapiclient/others->scoped ignore, quack_core.lib.registry->FINDING; 18 no-untyped-def split clean-vs-bare-generic; 4 var-annotated stub-coupled) and HANDS OVER full resume state; clean subset B is mine to grind no-ruling; header arc COMPLETE+durable (034 output + 041 source); row-shift-immune diff pinned in E copy-don't-rebuild; stream-instruments-have-no-home flagged as root cause; NEXT after clusters ruled = clean grind -> RULING-2 deletion -> drift repair -> Stage-4/5 toward make verify green DoD; siblings parked on green, rebase is Master's.
