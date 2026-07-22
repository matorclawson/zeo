---
sow: quackverse-repo-hygiene
project: quackverse
rev: 30
n: 9
schema_rev: 16
created: 2026-07-22
updated: 2026-07-22
supersedes: 29
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: e1979af
last_head_work_repo: a717fac9
ledger:
  - claim: cluster-rulings-still-unfiled-one-full-session-after-first-escalation
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "RH-VERIFY-02/03 read the org ruling home off disk this session: quackverse/ruling/ tops at RULING-034/041/042; NO cluster/mypy ruling exists, NO contracts-typing charter, NO stream-tools charter. RULING-046 (surfaced only by number-adjacency to my SOW-08) read to EOF = ARCHIVE-ARCH migration-sequencing, re-filed 042, binds [master,ds-6,archive-arch,...] - it does NOT touch my mypy clusters. State is UNCHANGED since SOW-07's escalation (RH-VERIFY-71, prior session). The five cluster dispositions remain chat-only a full session later."
  - claim: work-repo-anchor-a717fac9-durable-mypy-floor-331-intact
    state: FINDING
    commit: a717fac9
    check: "git merge-base --is-ancestor a717fac9 origin/chore/repo-hygiene -> rc=0 (RH-VERIFY-02 [F]). SOW-13 durability tripwire PASSES. mypy-A floor 331-from-335 (batch 1, 4 var-annotated) intact and durable. No new code landed this session - verified observation, not a change."
  - claim: operator-directed-hold-all-grinding-pending-byte-filing
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "Operator (top of org, RULING-021) directed this session: HOLD ALL grinding - including the chat-clearance clean subset (cluster 4 clean-returns, cluster 3 scoped import-ignores, the registry recon) - until Master files the cluster dispositions + both charters as committed bytes. Recorded HERE so the directive is in the durable chain, not stranded in chat. Zero code touched this session; escalation-only."
  - claim: stream-instruments-home-landed-but-set-diff-not-yet-copyable-there
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "RULING-049 landed org/tools/stream-instruments/ (README + authoring/stream-instruments-SKILL.md; RH-VERIFY-02 [E]). grep of the home + skill (RH-VERIFY-03 [I]) finds the row-shift-keyed-diff defect NAMED in skill prose but NO copyable set-diff script present yet. Canonical instrument source therefore REMAINS SOW-07 section E per SOW-08 section B - copy from E, do not rebuild (the defect that bit 3x). Pointer corrected for the next session."
---

# SOW - Repo Hygiene - Rev 30 (n:9) - ESCALATION: mypy cluster rulings still chat-only a full session on; grind held by operator directive

**Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** BLOCKED - **Lifecycle:** ESCALATION - **Supersedes:** Rev 29 (SOW-08)

> SOW-07 (Rev 28) escalated the five deferred mypy-A clusters as RULING-REQUESTED. Master answered in chat. SOW-08 (Rev 29) recorded "received, but NOT yet filed as bytes" and set the next-session first act to confirm filing before grinding. This session ran that first act: the rulings are STILL not filed (ruling home unchanged since 042; no contracts-typing / stream-tools charter). The operator directed HOLD ALL grinding until they land as bytes. This rev records that verified state and re-escalates the FILING act to Master. It is BLOCKED (external obstruction: the enabling dispositions are not durable) and it needs Master's attention - not a new decision, a filing.

## A. The escalation (what Master owes as bytes - not a re-decision)

The substance is already ruled - in chat, this session's predecessor confirmed it (SOW-08 section A carries the full five-cluster dispositions verbatim; this rev does NOT duplicate them - cross-reference, never duplicate). What is missing is durability. The ask, precisely:

1. **File the five cluster dispositions as a committed RULING-NNN** in `quackverse/ruling/` (or the org ruling home, Master's call on namespace). Then repo-hygiene can CITE it, and the board stops rendering SOW-07's request OPEN forever.
2. **File the `contracts-typing` charter** (cluster 1's 29 contract/core arg-type errors - contract design, not hygiene; explicitly not this stream's).
3. **File the `stream-tools` / instrument-home disposition** for repo-hygiene's use (RULING-049 landed a home, but the row-shift-immune set-diff is not yet a copyable script there - see ledger row 4).

This is the RULING-041 pattern that already worked once for this stream: Master handed the annotate-generator retirement in chat, then FILED it, and the stream executed only against the filed bytes. This escalation asks to complete that same loop for the clusters, rather than have the stream execute against a chat window a second time. Per the tombstone lesson (RULING-012: made, cited, co-signed, never filed), a disposition that exists only in chat is not citable ground.

## B. What this session verified (findings; see ledger for the byte-checks)

- The ruling home is unchanged since 042; RULING-046 is a different stream's migration ruling that only collides by number (read to EOF, RULING-014). Dispositions remain chat-only. [ledger 1]
- The work-repo anchor `a717fac9` is durable on origin; mypy-A floor 331 intact; no code landed this session. [ledger 2]
- The operator directed hold-all-grinding pending byte-filing - recorded in the chain, not chat. [ledger 3]
- RULING-049's instrument home exists but the set-diff is not yet copyable there; SOW-07 section E remains canonical. [ledger 4]

**Discipline note (self-correction, first-class):** mid-session I stated CLAUDE.md had drifted to Rev 15 past my "stale" prepended doctrine. On check, the prepended doctrine IS Rev 15 - no drift; I overstated and corrected it before authoring. This SOW is authored against `schema_rev: 15`. Named here so the record carries the correction, not the overclaim.

## C. What was DELIBERATELY NOT done this session

Nothing was ground. The clean subset (cluster 4 clean-returns; cluster 3 scoped import-ignores for googleapiclient/pypandoc/google_auth_oauthlib; the `quack_core.lib.registry` recon) was grindable on Master's chat clearance, and `types-requests` was chat-approved - but the operator's hold-all directive supersedes that clearance this session. The new-dependency add (`types-requests`) was additionally the right thing to hold regardless: a dependency addition (CLAUDE.md section 8 checkpoint) on a chat-only approval carries both the slopsquat-checkpoint risk and the un-citable-ruling risk. It waits for the filed ruling.

## D. RESUME STATE - a fresh session starts HERE (zero loss)

**FIRST ACT (unchanged from SOW-08, re-run it - the trunk churns, archive-arch and others push org/main between sessions):**
Re-read the ruling home fresh:
  `ls org/quackverse/ruling/RULING-*.md` and grep for a cluster/mypy ruling; `find org` for `contracts-typing` / `stream-tools` charters.

- **If now FILED** -> cite the RULING-NNN, copy the set-diff from SOW-07 section E (still canonical unless RULING-049's home now carries a copyable script - check), and open the grind per SOW-08 section A/C order: cluster 4 clean-returns first, then cluster 3 (add filed-approved `types-requests`, scoped ignores, registry recon), then cluster 5 after cluster 3's googleapiclient boundary, cluster 2 batched-by-subpackage with per-batch proof (set-diff-down + tests-green-or-AST-neutral, escalate-the-unprovable). Confirm the operator's hold is lifted by the filing (or ask).
- **If STILL unfiled** -> the ask in section A stands; do not grind against chat. Escalate again and confirm with the operator whether to continue holding.

The full cluster dispositions live in **SOW-08 section A** - read it, do not re-derive them here.

**DoD (ruled, unchanged):** Stage-5 `make verify` green from a fresh checkout, EXCEPT explicitly-chartered deferrals (the 29 contract-type errors carry scoped ignores pointing at `contracts-typing` and come out when it lands - the transitional-ignore-with-named-endpoint pattern). Post-cluster queue unchanged (SOW-08 section C): RULING-2 deletion -> gate-widening recon -> drift repair (`_ops`->`operations`) -> pandoc-test-repair charter -> Stage-4 tests (QuackToolLifecycleMixin blocker) -> Stage-5.

**Completed arc (cite, do not re-litigate):** RULING-034 (output-retire, `354320f5`) + RULING-041 (generator-retire, `f6fd5683`) = QV-LLM header class retired at output AND source, cannot regenerate. RULING-042 VOIDED (integer-owning duplicate), RULING-048 VOIDED (mis-filed) - never cite either. Chain SOW-03..09 durable on origin.

**Dual-naming in my SOW dir** (my `quackverse-repo-hygiene-SOW-0N` chain + migrated `SOW-RepoHygiene-baseline-RevN` set from `869c729`): both present, no collision, chain intact. NOT mine to clean - renaming another migration's files breaks citations (RULING-016 section 5). Flagged for the migration/DOCS-SORT sweep.

---

**Channel audit:** all decisions / ruling-requests / findings this session are filed in the SOW chain: **yes.** The operator's hold-all directive is ledger row 3 and section C; the re-escalation to file the rulings is section A; every finding carries its byte-check in the ledger. Nothing is stranded in chat.

- repo-hygiene Claude, 2026-07-22
