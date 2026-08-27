# CHARTER - sparring-cosign-grader

> Created: 2026-08-27 · Status: PROPOSED · Authority when cut: Master
> Requested by: session-handover-2026-08-27-governance#2 (ledger FINDING
> "three-mechanical-gaps-found-in-the-currency-enforcement-layer": genre
> sparring-cosign has no grader - 8 Sparring verdicts entered the corpus
> ungraded in a single merge on 2026-08-27), carried into the successor
> Master's spawn as a named charter debt and re-verified live 2026-08-27:
> `sow-lint ruling/SPARRING-COSIGN-BRANCH-DURABILITY-TRIPWIRE-2026-08-27.md`
> prints `[genre-unknown] genre: sparring-cosign has no grader - SKIPPED ...
> If this genre should be checked, teach the linter`.
> Governs: teaching the zeo linter (zero-employee repo, `zero_employee/`
> package) to GRADE the sparring-cosign genre, plus one adjacent grader gap
> in the same surface found by github-workflow-adoption-implementation#1 and
> recorded in RULING-394 s5.
> work_repo when spawned: zero-employee (the linter's home). SOWs file here.

## WHY

The cosign is the ARMED GATE on every org-scope Master ruling (RULING-021
lifecycle: FILED -> COSIGNED -> ... - an org ruling is not in force without
it). Today the artifact that carries that gate's verdict is the ONLY genre in
the corpus the linter deliberately skips. The documents with the most
authority receive the least checking - the rule-owner-least-checked failure,
mechanized. Eight such files entered `ruling/` in one merge with zero
grading: no schema check, no ghost-target check, no verdict-enum check.
A cosign citing a ruling file that does not exist, or carrying no verdict at
all, would land silently green today.

## THE JOB

1. **Harvest the schema from the live corpus first, never invent it** (the
   ruling-authoring skill's own method). Enumerate every `genre:
   sparring-cosign` file in `ruling/` (8+ as of 2026-08-27, e.g.
   `SPARRING-COSIGN-BRANCH-DURABILITY-TRIPWIRE-2026-08-27.md`,
   `SPARRING-COSIGN-TRIPWIRE-PRINCIPAL-SCOPE-2026-08-27.md`), read them to
   EOF, and derive the field set they actually converged on (`from:`, `to:`,
   `authority:`, `scope:`, `created:`/`updated:`, the target ruling, the
   verdict). Where files disagree, report the fork to Master - do not pick.
2. **Write the grader** in the linter's genre-discriminator path so
   sparring-cosign files are GRADED, not skipped. Minimum checks, each one a
   failure class already seen or structurally implied: (a) the target ruling
   it cosigns resolves to a real file (ghost-target = ERROR, same posture as
   `requested_by` ghosts under `--commit-check`); (b) a verdict field from a
   closed enum (RATIFY | VETO | MODIFY at minimum - confirm against the
   harvested bytes); (c) dated per s13; (d) `authority: sparring`.
3. **The adjacent gap, same surface, fixed in the same stream:** ruling-genre
   `status:` is never validated against its enum - `grade_ruling()` skips
   unknown values silently and a dedicated `check_status()` exists at
   `core.py:516-523` as DEAD CODE, called from nowhere (found and
   deliberately not fixed by github-workflow-adoption-implementation#1 whose
   charter fenced it; named again in RULING-394 s5). Wire it or replace it;
   a ruling with `status: NOTAREALSTATUS` must FAIL, not pass.
4. **Tests prove the failing case first** (RULING-391 s6's own posture): a
   fixture cosign with a ghost target, one with a bogus verdict, one with a
   bogus ruling status - watch each fail, then the conformant corpus pass.
5. **Gate and versioning:** `make verify` in zero-employee green; version
   bump so the wheel actually reinstalls (the TOOL-RUNBOOK "verify the
   ARTIFACT, not the source" trap - uv caches by version); verify by RUNNING
   the verb against the live corpus, not by grepping --help.

## NOT THIS

- Do not regrade or rewrite the existing cosign FILES; they are landed
  records. If any fail the new grader, report the failures to Master -
  era-awareness (`schema_rev`-style grandfathering) is Master's call, not a
  silent fix.
- Do not touch the boot-doc/skill header matcher - that investigation is
  chartered separately (boot-subagent-currency-repair, org repo); if its
  stream hands you a verified matcher defect, that fix lands here as its own
  commit, cited both ways.
- No new genres, no schema invention beyond what the harvested bytes support.

## DONE WHEN

`sow-lint <a sparring-cosign file>` grades instead of skipping; the three
failing fixtures fail; the live corpus passes or its failures are reported;
ruling-status enum violations FAIL; zero-employee `make verify` green twice;
the SOW ledger binds each claim to a commit with a behavioral check.
