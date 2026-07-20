---
sow: quackverse-repo-hygiene
project: quackverse
rev: 26
n: 5
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: 25
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 354320f5
ledger:
  - claim: duplicate-active-ruling-041-and-042-same-disposition-neither-supersedes
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "RH-VERIFY-31, read from disk: RULING-041-retire-annotate-generator.md (filed 89bd683) and RULING-042-retire-annotate-generator.md (filed 15cdbfe) are BOTH status: ACTIVE, byte-identical title + disposition (retire the annotate generator, close RULING-034 open dependency), both scope: project:quackverse, NEITHER supersedes nor superseded_by the other. Two ACTIVE rulings for one act. Unlike the 026->034 renumber (a clean collision-correction: one landed, one tombstoned), this is a duplicate with no yielding move — the flat counter advanced twice for one decision (89bd683 then 15cdbfe, consecutive). A stream cannot know which binds; citing either leaves the receipt ambiguous. NOT a stream-resolvable defect (I cannot mutate a landed ruling's status — Master's). Held execution rather than pick."
  - claim: both-duplicates-carry-the-same-requested_by-ghost-path
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "sow-lint WARN on both 041 and 042 [requested_by-ghost]: both name 'quackverse-repo-hygiene-SOW-04-header-class-retire-shipped.md' — one char off my real filed SOW 'quackverse-repo-hygiene-SOW-04-header-class-retired-shipped.md' (retire vs retired). As written, the surviving ruling's request renders OPEN forever on the board (exact-match rule). Also unresolved from RH-VERIFY-30: Master's promised amendments to RULING-034 (still SOW-3 ghost) and RULING-025 (still SOW-RepoHygiene-baseline-Rev21 migration-ghost) requested_by fields have NOT landed. A small backlog of ghost-path corrections is accumulating at the ruling layer this session."
---

# SOW — Repo Hygiene · Rev 26 (n:5) — ESCALATION: duplicate ACTIVE ruling (041 == 042), Master to resolve

**Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 25

> RULING-034 (header class retired at source) named one open dependency: the annotate generator, whose re-run would re-emit the retired class. Master filed a ruling to retire the generator and grant repo-hygiene the disposition — but it landed TWICE, as RULING-041 and RULING-042, both ACTIVE, identical, neither superseding the other. I cannot execute against a duplicate-ruling record (which binds?), and I cannot resolve it (mutating a landed ruling's status is Master's). This rev raises it and holds. The generator retirement is ready to execute the moment exactly one ACTIVE ruling remains.

## A. The defect, byte-grounded

Reading the ruling home from disk (RH-VERIFY-31):
- `RULING-041-retire-annotate-generator.md` — `status: ACTIVE`, `supersedes:` (empty), `landing_commit: self`, filed `89bd683`.
- `RULING-042-retire-annotate-generator.md` — `status: ACTIVE`, `supersedes:` (empty), `landing_commit: self`, filed `15cdbfe`.

Same title, same disposition (retire `scripts/annotate_headers.py` + `make annotate`, close RULING-034's open dependency, in-scope for repo-hygiene, project:quackverse). Two consecutive commits. **Neither yields to the other** — no `superseded_by`, no VOIDED. This is not the 026→034 pattern (a collision caught and corrected, one tombstoned); it is a live duplicate. The flat counter allocated two numbers for one decision.

## B. Why I held rather than picked

A ruling is authoritative when the record says which one binds. Here the record says both bind, which is incoherent. Picking 042-because-newer or 041-because-lower would be me inventing a resolution the bytes don't contain — the exact "walk the chain, never guess" failure the whole system guards against. If I execute citing 041 and a later reader follows 042, the citation-receipt is ambiguous and the board can't close. So I held execution and raised it. (The header-class retirement RULING-034 shipped stands regardless — this blocks only the *generator* retirement, RULING-034's fast-follow.)

## C. The fork I hand up (Master's to rule)

**Resolve the duplicate to exactly one ACTIVE ruling.** The two moves, Master's choice:
1. **Keep 041, void 042** (my lean). 041 is the flat counter's first, rightful allocation (`89bd683` preceded `15cdbfe`); 042 is the accidental re-file. Set 042 `status: VOIDED` (or `SUPERSEDED` + `superseded_by: "041"`), `updated:` bumped, body frozen with a one-line reason — the four-mutable-fields move. Then 041 is the sole ACTIVE ruling and I execute citing it.
2. Or keep 042, void 041 — if there is a reason the later file is the intended one (e.g. 041 was itself defective). The bytes show them identical, so I see no such reason, but it is Master's call.

**My lean:** keep 041 (first allocation, first commit), void 042. Either way, the surviving ruling also needs its `requested_by` corrected to the real filename `quackverse-repo-hygiene-SOW-04-header-class-retired-shipped.md` (ledger row 2) so the board closes my request.

## D. What I do NOT do

I do not pick a ruling, do not mutate either ruling's status (Master's, per the mutable-field spec — a stream never edits a landed ruling), and do not execute the generator retirement until exactly one ACTIVE ruling remains. The removal is fully specced and ready (§E); it waits only on a coherent record.

## E. Ready to execute on the surviving ruling (so Master knows the hold is only on the record)

The moment one ACTIVE ruling remains, execution is: Chesterton's-fence the `make annotate` target (grep Makefile + scripts/ for every `annotate` reference, confirm no other target/script depends on it — never cut a depended-on target), remove `scripts/annotate_headers.py` + the `Makefile` annotate target (378-380) as its OWN commit (not bundled with lint work), prove no dangling caller, and record RULING-034's header-class retirement as now DURABLE-at-source (generator gone, class cannot regenerate). One reviewable commit, guarded push, SHIPPED SOW citing the surviving ruling.

## F. Channel audit (mandatory on escalation)

All decisions and findings this session are filed in the SOW chain: yes. This finding is raised here, in a SOW, not left in chat — the duplicate-ruling defect and my held-execution are in the ledger (rows 1-2) and this prose, so a resuming Claude finds it in the chain. The escalation dialogue with the operator ran in chat (the only channel a stream has); the decision it produced — raise this as a SOW — is captured here.

## G. Resume pointer (ONE LINE)

RULING-034 header-class retirement SHIPPED + durable (quackverse@354320f5); its fast-follow generator retirement is BLOCKED on a duplicate-ruling defect — RULING-041 (89bd683) and RULING-042 (15cdbfe) are BOTH ACTIVE, identical, neither supersedes; Master to void one (my lean: keep 041 the first allocation, void 042) + fix the surviving ruling's requested_by ghost-path (retire vs retired, one char) + land the still-pending 034/025 requested_by amendments; the generator removal is fully specced and ready (Chesterton-fence make annotate, remove annotate_headers.py + Makefile:378-380 as its own commit, prove no dangling caller) and executes the instant one ACTIVE ruling remains; then resume the queue (mypy A, RULING-2 deletion, drift repair); sibling worktrees parked on this stream's green, rebase is Master's.
