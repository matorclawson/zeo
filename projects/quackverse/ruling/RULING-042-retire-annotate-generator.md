---
ruling: "042"
title: "Retire the QV-LLM annotate generator — the header class's source, so the RULING-034 retirement is durable rather than transitional"
authority: master
scope: project:quackverse
status: VOIDED
supersedes:
requested_by: quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-04-header-class-retire-shipped.md
created: 2026-07-20
updated: 2026-07-19
landing_commit: self
binds: [repo-hygiene, quackverse]
genre: ruling
---

# Retire the QV-LLM annotate generator

## The fork as posed (RULING-034 open dependency, confirmed live by repo-hygiene Rev 25)
RULING-034 retired the QV-LLM header class at source (482 files, 308 E501 rows removed, proven
comment-only). It named — and explicitly did NOT resolve — one open dependency: whether the
*generator* that emits the class is also retired. RULING-034 §what-this-does-not-rule stated the
removal is correct regardless, but its DURABILITY depends on the generator being disabled/removed,
and routed that to the operator as a fast-follow. repo-hygiene Rev 25 confirmed the generator is
LIVE and recorded it without acting (the disposition was not granted to the stream). This ruling
resolves it.

## The bytes it was ruled against
- `[BYTES-READ: repo-hygiene Rev 25 (n:4) ledger row 5, quackverse@354320f5]`
- `make annotate` exists at `Makefile:378-380`; `scripts/annotate_headers.py` is present (11980
  bytes). A `make annotate` run re-emits the QV-LLM header block across the tree, re-introducing
  the exact 308-row E501 class RULING-034 just removed and undoing the retirement.
- The header's `git_` fields are frozen stale snapshots (feat/9-make-setup-work / f4879df3, per
  Rev 24 §B) — the generator emits actively-misleading orientation data, not merely cosmetic
  comments. It is not a generator worth preserving.

## The ruling (imperative)
**Retire the annotate generator so the header class cannot return.** Specifically:
1. **Remove `scripts/annotate_headers.py`** and the `make annotate` target (`Makefile:378-380`) —
   the source of the class, gone, so no re-run can re-emit it.
2. This is **repo-hygiene's to execute** (same scope reasoning as RULING-034 §3: a quackverse-repo
   artifact removal, comment-emitting tooling, binds one project, Master-final). It lands as its
   own commit (NOT bundled with lint batches), with the removal named in the message, and a proof
   that no other target/script depends on the removed target (grep the Makefile + scripts/ for
   `annotate` references, confirm no dangling caller — Chesterton's-fence the target before cutting
   it, exactly as RULING-034's removals were proven).
3. **The retirement is now DURABLE, not transitional** — with the generator gone, the class has no
   source and cannot regenerate.

## Why (so it is not re-litigated)
Retiring generated output without retiring its generator is a fix that does not hold — the exact
reason RULING-034 (via RULING-025) rejected hand-splitting the banners: a generator that re-runs
overwrites the fix. RULING-034 removed the *output*; the removal is correct and durable against
normal work, but a single `make annotate` re-run reverts all 482 files. The class is only truly
retired when its source is retired too. The generator additionally emits stale, misleading `git_`
snapshot data — so this is not the loss of a useful tool, it is the removal of a tool that produced
debt. Finish-forward: the class is retired at output (034) and at source (this ruling), and cannot
return.

## What this does NOT rule
- It does not rule on whether a REPLACEMENT orientation mechanism is wanted (if the org later wants
  per-file provenance, that is a fresh charter with a design — this ruling only retires the current
  debt-producing generator, it does not forbid a future well-formed one).
- It does not touch any other `scripts/` tooling or `make` target — only `annotate_headers.py` and
  the `annotate` target, both Chesterton-fenced before removal.
- It does not re-open RULING-034; that retirement stands as executed. This closes 034's one named
  open dependency.

## Execution it clears
repo-hygiene Chesterton-fences the `annotate` target (grep for callers, confirm none), removes
`scripts/annotate_headers.py` + `Makefile:378-380` as its own commit, and records the header-class
retirement as now DURABLE (source gone). With this landed, RULING-034's open dependency is closed
and the header class is retired at both output and source. The stream then resumes its queue
(mypy A, RULING-2 deletion, drift repair) toward `make verify` green.


---

## VOID NOTE — 2026-07-19 — duplicate of RULING-041, voided in error-correction

**Authority:** master (quackverse). **Status set VOIDED** (was ACTIVE). `updated:` bumped. Body above frozen as filed.

This ruling is a **byte-identical duplicate of RULING-041** (retire the QV-LLM annotate generator, same disposition, same scope `project:quackverse`, same body). Both were filed ACTIVE for one decision — RULING-041 at commit `89bd683` (first, rightful allocation), this file (RULING-042) at `15cdbfe` (the accidental re-file). Two ACTIVE rulings for one act is an incoherent record; repo-hygiene (Rev 26) correctly held execution rather than pick which binds, and escalated.

**Resolution:** RULING-041 stands as the sole ACTIVE ruling for the generator retirement. This RULING-042 is VOIDED as a duplicate filed in error. It is NOT superseded (the decision did not change — 041 carries the identical, still-current decision); it is withdrawn as redundant. Cite **RULING-041** for the generator retirement, never this file.

**Cause banked:** the flat-counter "highest NNN + 1" read prevents number *collisions* but not *disposition duplicates* — it produced a fresh number (042) for a decision already filed at a lower number (041). A pre-file check must also grep the ruling home for an existing ACTIVE ruling with the same title/disposition before minting, not only for a free number. Filed as a Master-layer lesson.

— Master (quackverse), 2026-07-19
