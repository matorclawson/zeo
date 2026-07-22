---
sow: quackverse-repo-hygiene
project: quackverse
rev: 29
n: 8
schema_rev: 14
created: 2026-07-22
updated: 2026-07-22
supersedes: 28
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 420602a
last_head_work_repo: a717fac9
ledger:
  - claim: master-ruled-all-five-clusters-in-chat-received-not-yet-filed
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "Master answered SOW-07's escalation in chat this session, ruling every deferred cluster (see section A). VERIFIED from disk (RH-VERIFY-71/72): the ruling home is UNCHANGED since RULING-042 - NO cluster ruling and NEITHER charter (contracts-typing, stream-tools) is filed as bytes yet. So these dispositions are ruled-in-chat, actionable as Master's stated clearance for the clean subset, but the deferred/charter parts are NOT yet citable rulings. The next session's first act is to confirm they landed as committed RULING-NNN / charter files before grinding against the parts that need them (the RULING-041 pattern: Master handed it in chat, then filed it, executed only against filed bytes)."
  - claim: mypy-A-state-331-batch-1-durable
    state: SHIPPED
    commit: a717fac9
    check: "mypy A (mypy -p quack_core strict) = 331 (from 335 baseline). Batch 1 (4 var-annotated) durable at a717fac9 on origin/chore/repo-hygiene. Unchanged since SOW-07; restated here as the grind's current floor."
  - claim: stream-dir-carries-two-naming-conventions-flagged-not-touched
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "My stream dir holds my quackverse-repo-hygiene-SOW-01..08 chain AND a migrated SOW-RepoHygiene-baseline-Rev1..22 set (from commit 869c729 'restructuring repo', Jul 19, pre-session, additive). Both present, no collision, my chain intact (RH-VERIFY-72 full ls). The dual-naming is a cleanup for the migration/DOCS-SORT sweep - NOT mine to touch (renaming another migration's files breaks citations, RULING-016 s5). Flagged, not acted on."
---

# SOW - Repo Hygiene - Rev 29 (n:8) - HANDOVER: Master's cluster rulings received, clean grind cleared

**Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** HELD - **Lifecycle:** HANDOVER - **Supersedes:** Rev 28 (SOW-07)

> SOW-07 escalated the mypy-A deferred clusters as RULING-REQUESTED. Master ANSWERED (in chat, this session): every cluster ruled, types-requests approved, DoD defined, two charters promised. SOW-07 now reads stale (it says "awaiting"); this rev records the decided state so the chain head reflects what is actually ruled, not a superseded request. HELD because the clean subset is cleared to grind NOW but the deferred/charter parts wait on Master filing the rulings as bytes. A fresh session resumes from section C.

## A. What Master ruled (received in chat; filing-status per ledger row 1)

1. **Cluster 1 - 29 arg-type in contracts/+core/:** DEFERRED to a `contracts-typing` charter (Master writes it). NOT repo-hygiene's - contract design, not hygiene. Disposition: scoped `# type: ignore[arg-type]` with a reason-comment pointing at the charter, OR leave as a named deferred cluster - my choice based on whether DoD needs zero mypy errors. (See DoD, section D: it does not - so leaving them red as a named deferral is acceptable; ignore-with-pointer only if a red count blocks the green.)
2. **Cluster 2 - ~99 arg-type/call-arg in integrations/:** IN-CHARTER, confirmed. MANDATORY per-batch proof: mypy set-diff down + (tests green OR AST-neutral). AST-neutral (pure annotation) is proven by set-diff alone; a runtime-behavior fix (cast/guard/coercion) needs tests green; a fix needing an unprovable behavioral change ESCALATES (e.g. the hollow/missing-test pandoc case). Batch by sub-package (llms, pandoc, google).
3. **Cluster 3 - 22 import-untyped:** types-requests (10) - NEW DEP APPROVED by Master (official typeshed stub, dev-only, no runtime/supply-chain risk); add to dev deps, clears 10. googleapiclient.* (9) / pypandoc (1) / google_auth_oauthlib (1) - no upstream stubs - scoped `# type: ignore[import-untyped]` reason-commented on the import line. quack_core.lib.registry (1) - FINDING, recon why a first-party module is unanalyzable (probably a missing py.typed) - one recon block, then know if it is a trivial in-scope fix or a repo-restructure finding.
4. **Cluster 4 - 18 no-untyped-def:** clean-return subset (`-> None`/`-> ReturnType` on void funcs) - grind NOW. Bare-generics - RULED: `dict[str, Any]` is the accepted house convention where a precise type is not obvious (precise-typing every dict at a hygiene stage is scope creep); use a precise type only where obvious. Converts most of cluster 4 to grindable NOW.
5. **Cluster 5 - 4 var-annotated (deferred):** hold behind cluster 3. The 3 Gmail sites annotate against the now-explicitly-untyped googleapiclient boundary AFTER cluster 3's ignore lands; html_to_md.py:432 tuple-unpack is a 2-3 line structural edit (prior declaration line), proven AST-neutral-modulo-the-declaration.

## B. Instrument-home finding - Master owns the fix

Master ruled the stream-instruments-have-no-durable-home finding (SOW-07 ledger row 3) REAL and will charter a `stream-tools` home (durable, version-controlled, copy-from-source not rebuild-from-memory). Until it lands, the canonical row-shift-immune set-diff is pinned in SOW-07 section E - COPY it, do not rebuild it (the defect that bit 3x this session).

## C. RESUME STATE - a fresh session starts HERE (zero loss)

**FIRST ACT (before any grind): confirm Master filed the rulings + charters as bytes.**
Re-read the ruling home fresh (trunk is churning - archive-arch is live):
  `ls quackverse/ruling/RULING-*.md` and grep for a cluster/mypy ruling; `find` for contracts-typing / stream-tools charters.
As of this filing (RH-VERIFY-71/72) NONE are filed - the ruling home is unchanged since RULING-042. If still unfiled, the clean subset (below) is grindable on Master's chat clearance, but the deferred/charter-dependent parts wait; ask Master rather than grind against unfiled rulings.

**CLEARED TO GRIND NOW (Master's chat clearance, no filed ruling needed):**
- Cluster 4 clean-return subset + bare-generics as `dict[str, Any]`.
- Cluster 3: add types-requests (approved); scoped ignores for no-stub libs; recon quack_core.lib.registry.
- Cluster 2 integrations: batched by sub-package, per-batch proof (set-diff down + tests-green-or-AST-neutral), escalate any unprovable fix.
- Cluster 5: AFTER cluster 3's googleapiclient ignore lands.
Each batch: work_repo quackverse @ a717fac9 (origin/chore/repo-hygiene), one batch per block, row-shift-immune set-diff (SOW-07 E), commit + guarded push per batch.

**DEFERRED (not mine):** Cluster 1's 29 contract-type errors -> contracts-typing charter; scoped-ignore-with-pointer only if a red count blocks the green.

**DoD (ruled, section D).** After clusters: RULING-2 deletion -> gate-widening recon -> drift repair (_ops->operations) -> pandoc-test-repair charter -> Stage-4 tests (QuackToolLifecycleMixin blocker) -> Stage-5 make verify green-except-chartered-deferrals from fresh checkout.

**Standing (Master to charter, not mine):** ~2311 non-banner ruff backlog (ANN bulk is my Stage-3; F841-in-tests possibly test-infra). Instruments VOLATILE in /tmp - re-derive; diff pinned SOW-07 E.

## D. The DoD, ruled

Master ruled the Stage-5 DoD is "make verify green EXCEPT explicitly-chartered deferrals" - the 29 contract-type errors (contracts-typing charter) carry scoped ignores pointing at the charter and come out when it lands (the transitional-ignore-with-named-endpoint pattern, same as the banner class). This unblocks my green from a charter I do not own. My mypy-green target: zero mypy errors except the chartered contracts-typing set.

## E. Header arc (complete, restated for the resuming Claude)

RULING-034 (output-retire, 354320f5) + RULING-041 (generator-retire, f6fd5683) = QV-LLM header class retired at output AND source, cannot regenerate. Both ratified. Chain: SOW-03..07 all durable on origin. Diary: org/learnings/repo-hygiene/2026-07-21-repo-hygiene.md (11040f9).

## F. Channel audit (mandatory, handover)

Channel audit: all decisions/ruling-requests this session are filed in the SOW chain: yes. Master's cluster rulings were received in chat and are RECORDED here (section A) so the chain head reflects the decided state; the caveat that they are not-yet-filed-as-bytes is ledger row 1, so the next session confirms before citing. No decision is stranded in chat.

## G. Resume pointer (ONE LINE)

Master RULED all mypy-A clusters in chat (SOW-07 escalation answered) but NONE filed as bytes yet (ruling home unchanged since 042, RH-VERIFY-71) - so FIRST ACT next session = confirm cluster rulings + contracts-typing/stream-tools charters landed on disk before grinding the parts that need them; CLEARED NOW on Master's chat clearance = cluster 4 clean-return + dict[str,Any] bare-generics, cluster 3 (types-requests APPROVED add to dev deps, scoped ignores for googleapiclient/pypandoc/google_auth_oauthlib, recon quack_core.lib.registry finding), cluster 2 integrations batched-by-subpackage with per-batch proof set-diff-down-plus-tests-or-AST-neutral escalate-unprovable; cluster 5 after cluster 3 googleapiclient ignore; DEFERRED not-mine = cluster 1 29 contract-type -> contracts-typing charter scoped-ignore-with-pointer; DoD ruled = make verify green-except-chartered-deferrals; mypy A at 331 from 335 batch-1 a717fac9 durable; header arc COMPLETE 034+041; row-shift diff pinned SOW-07 E copy-dont-rebuild; instruments /tmp volatile; dual-naming in my sow dir flagged for migration sweep not mine; trunk churning archive-arch live re-read fresh every push.
