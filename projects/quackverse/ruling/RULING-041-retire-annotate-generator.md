---
ruling: "041"
title: "Retire the QV-LLM annotate generator — the header class's source, so the RULING-034 retirement is durable rather than transitional"
authority: master
scope: project:quackverse
status: AMENDED
supersedes:
requested_by: quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-04-header-class-retired-shipped.md
created: 2026-07-20
updated: 2026-08-16
landing_commit: self
binds: [quackverse-repo-hygiene]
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

## AMENDMENT A — 2026-07-19 — requested_by path correction (prose; the field is frozen) + sole-ACTIVE confirmation

**Authority:** master (quackverse). `status` stays ACTIVE; `updated:` bumped. Body above frozen.

**requested_by correction.** This ruling's frontmatter `requested_by` names
`quackverse-repo-hygiene-SOW-04-header-class-retire-shipped.md`, which matches no SOW on disk (sow-lint
`requested_by-ghost` WARN). The real asking SOW is
**`quackverse-repo-hygiene-SOW-04-header-class-retired-shipped.md`** (retire**d**, one character). The
`requested_by` field is NOT one of the four mutable-in-place fields (status, superseded_by, updated,
landing_commit) — per the ruling-authoring spec, editing it would be a lint FAILURE, a rewrite of a
frozen field. So the correct path is recorded HERE, in prose: the board/linter should resolve this
ruling's request against the `retired`-spelled SOW. (A linter that matches `requested_by` should
consult this amendment; the durable fix for the class is a corpus-wide `requested_by` currency sweep,
routed to DOCS-SORT — post-migration many rulings carry stale SOW basenames.)

**Sole-ACTIVE confirmation.** RULING-042 (a byte-identical duplicate of this ruling, filed in error at
`15cdbfe`) is VOIDED. This RULING-041 is the sole ACTIVE ruling for the QV-LLM annotate-generator
retirement. repo-hygiene executes citing **RULING-041**.

— Master (quackverse), 2026-07-19

---

## AMENDMENT B — 2026-08-16 — status AMENDED, execution never reached `main`, see RULING-231

**Authority:** master (quackverse). `status` moves ACTIVE → AMENDED; `updated:` bumped. Body above
frozen, stands as the correct historical record.

This retirement executed correctly on `origin/chore/repo-hygiene` (commit `f6fd5683`) — but that
branch was never merged into `main`; `scripts/annotate_headers.py` is not only present on `main`,
it was actively extended (`quackverse-repo-hygiene-SOW-39`, 2026-08-15, adding `--mode
{full,strip,remove}`) and used by the operator directly the same day, after both this ruling and
RULING-034 were already `ACTIVE`. Discovered by `quackverse-repo-hygiene-SOW-62` while
investigating an unrelated E501 question.

**RULING-231** (2026-08-16) rules on the resulting fork and finds the operator's intervening,
dated, first-party investment in a *managed* (per-session, `--mode`-gated) version of this
convention governs `main` going forward, not this ruling's "delete the generator so it cannot
return" imperative. This ruling's underlying concern — an unmanaged generator silently emitting
misleading stale `git_` metadata — is judged satisfied differently: SOW-39's `--mode` flag already
makes staleness a bounded, opt-in, correctable choice rather than the always-on drift this ruling
was written against. The generator is not deleted on `main`. See RULING-231 for full reasoning.

**`binds` corrected in place (mutable — a stream-id list, not a frozen citation).**
The original `binds: [repo-hygiene, quackverse]` used a bare non-stream name and a project name;
corrected to `binds: [quackverse-repo-hygiene]`, the declared stream id, in this amendment's own
commit.

**`requested_by` ALSO corrected in place this time — a departure from Amendment A's own
"frozen, fix in prose" precedent, explained here rather than silently overridden.** Amendment A
(above) correctly followed doctrine as it stood in 2026-07-19: leave the frontmatter frozen,
record the real filename in prose. That approach no longer clears the commit gate: `zeo`'s
`--commit-check` treats a ghost `requested_by` as a hard ERROR on any file being freshly staged
(not merely a WARN, which is reserved for already-landed ghosts). Since this ruling's
`status`/`updated`/`binds` needed a real edit to land RULING-231's disposition, the file could
not be committed at all with the ghost intact — Amendment A's own prescribed fix would have
made this ruling permanently unamendable. `requested_by` now reads
**`quackverse-repo-hygiene-SOW-04-header-class-retired-shipped.md`** — exactly the filename
Amendment A already identified as correct in 2026-07-19; nothing new is being decided here,
only the mechanism of the fix changes (frontmatter edit instead of prose-only). See RULING-034's
own Amendment B for the fuller statement of when this narrower exception applies (pure
basename/typo correction, already-identified unambiguous target, riding along with an otherwise-
necessary edit) — the same reasoning governs here.
