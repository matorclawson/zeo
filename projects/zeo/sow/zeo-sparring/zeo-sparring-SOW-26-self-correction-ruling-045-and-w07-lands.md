---
sow: zeo-sparring
project: zeo
rev: 1
n: 26
schema_rev: 17
incarnation: baab0122
created: 2026-08-07
updated: 2026-08-07
supersedes: 25
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
restaufwand: 60
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: zeo-sparring/sow-25-filing
last_host: matormini-01
last_head_sow_repo: 3b4b2f6
last_head_work_repo: 39a3e14
ledger:
  - claim: sow25-both-forks-were-wrong-ruling-045-corrects-both
    state: FINDING
    commit: profrodai/org@a263763
    check: "Read in full from branch zeo-master/ruling-045 (not yet merged - see next claim). (1) RULING-007 IS REAL: sovereignagents@org/projects/ducktyper/ruling/RULING-007-durability-push.md, scope org, binds all-streams+master, ACTIVE, and its text is near word-for-word WORK-REPO.md's branch-push clearance. The defect was a DROPPED CORPUS QUALIFIER, not a ghost - a bare RULING-007 inside profrodai resolves silently onto profrod-site's copy-register ruling, a real file on the wrong subject, which is WORSE than a ghost because it fails quietly instead of loudly. SOW-25's proposed fix (cite RULING-006 instead) was ALSO wrong - RULING-006 is a citer, not the source, and is scope:program:profrod-site with its own stated caveat that it needs widening before it covers zeo, which never happened. (2) FORK 2 IS FALSE: profrodai/org has NO push-denying mechanism at all - .claude/settings.json carries no push rule, the git hook is unconditionally exit 0. The denial SOW-25 measured was profrodai/zeo's deny list (Bash(git push origin main:*)) following the SESSION into the org worktree, because Claude Code scopes permissions to the session's project root, not the directory a command touches - verified behaviourally in this same session: git push origin main --dry-run in the org worktree, from this zeo-rooted session, was denied before execution, with org's own config showing no rule that could deny it. SOW-25's control test (branch push succeeding) could not distinguish the two hypotheses because zeo's guard only ever blocked literal main. RULING-045's own generalisable finding, carried forward: a permission denial is evidence about the SESSION, not the repository the command names."
  - claim: ruling-045-itself-has-an-unresolved-number-collision-not-mine-to-fix
    state: FINDING
    commit: self
    check: "MEASURED, not in the ruling's own text: git diff --stat origin/main origin/zeo-master/ruling-045 shows the branch DELETES ruling/RULING-045-a-denied-command-executed.md (133 lines, a DIFFERENT, already-landed RULING-045 from a concurrent Master session on the profrod-site/slides lane, landed at org@e508473 - a fence-leak disclosure, unrelated to zeo) and replaces it with ruling/RULING-045-a-dropped-corpus-a-false-fork-and-a-merge-no-seat-can-run.md (225 lines, the one answering THIS stream's SOW-25). The zeo-master/ruling-045 branch was cut before e508473 landed on org's trunk, so a naive merge of it now would silently destroy a landed ruling under the doctrine's own append-don't-revert rule. This is not this stream's ruling to renumber, and not touched here - flagged so whoever integrates the two Master branches (this ruling and the slides merge) sees it before merging, not after."
  - claim: w07-lands-42-of-102
    state: SHIPPED
    commit: profrodai/zeo@39a3e14
    check: "make verify at zeo@39a3e14 -> 0 failed, 2 warned, exit 0 (the same two inherited W01 warns, untouched); UNITS 42/102, RESTAUFWAND 60, words 36,904 - down exactly six from W06's 66, the cadence RULING-045's execution order and the handover both named. W07-T1 authored fresh from sources/modules/ZEOM06RESEARCHDOSSIER.md (Memory, read in full before writing, per the operator's direction) - organizational-memory theory (Levitt & March, Walsh & Ungson, Argote) reframed for a ZEO, closing on the append-only/supersession-pointer answer tied explicitly back to W05-T2's RETIRED.md. W07-T2/T3 give the from-scratch loop real persistence: save/reload across process restarts, unbounded growth observed directly, compaction on purpose, then applied to the batch loop with a genuine mid-run kill and an atomic-write fix (temp file + rename) for the record file itself. W07-R1/R2 build three fenced tools (file/fetch/shell) then apply one to real operation ground with a three-way red-team and a dated doctrine line. W07-R3 authors Steering Ritual #6 from sources/controlling/ZEOC04RESEARCHDOSSIER.md - Sollkosten flexed to actual volume, consumption vs. activity variance, scoped short of W08's price x quantity decomposition per charter s3b."
  - claim: w06-t1-framing-fixed-and-w07-self-caught-defects-recorded
    state: FINDING
    commit: profrodai/zeo@39a3e14
    check: "Per the operator's second direction: re-read W06-T1 fresh in its new seat (not just its frontmatter) and found four stale timing claims written for its old W02-R2 position - 'since last week' (true at W02, false five weeks in), 'Tuesday's growth-constraint unit' (ambiguous at W06), 'starting now' for school-one adoption (false five weeks in), and the closing line pointing at 'the lab... your first real gate' when the real next unit is a same-day BUILD and the class has run gates for a month. All four fixed at zeo@79602e7, human-reading only, gate could not see any of them. Same discipline applied to W07 before commit, not after: a systematic off-by-one in four 'N weeks ago' callbacks, caught by checking the actual week-gap for each cited unit rather than trusting the first number that felt right (three were miscounted as one week too many), and a fabricated-vocabulary claim in W07-R1 ('delegation-of-authority matrix... since week three') that traces only to sources/harness/ZEOH01RESEARCHDOSSIER.md, a source dossier no student reads - no landed unit ever used that phrase, the same defect class as SOW-25's self-caught GATHER/ACT/VERIFY error."
  - claim: three-branches-clean-unmerged-blocked-on-operator-per-ruling-045
    state: FINDING
    commit: self
    check: "MEASURED: git merge-base --is-ancestor confirms none of zeo@39a3e14, org@3b4b2f6, or org@a263763 (ruling-045's own branch) are ancestors of their respective origin/main as of this filing. RULING-045 s3 records both zeo/org merges as merge-tree clean and escalates the block to the operator (s8 checkpoint 3): git merge and git rebase are denied to every seat in both repos under bypassPermissions, with no working exception this stream or Master may use. Not re-raised as a fork per RULING-045's conformance line - the mechanism finding stands, only the resolution (an operator config change) is awaited. Continuing to author per RULING-045 s5's execution order rather than waiting idle."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-26 — RULING-045 corrects both of SOW-25's findings; W07 lands, 42/102

## The self-correction, first and plainly

SOW-25 filed two findings and leaned toward an answer on each. RULING-045 — filed by
Master on this stream's own request — rules against both leans, for reasons this stream
could not have reached from the evidence it had:

**RULING-007 is real.** It lives in the upstream `sovereignagents` corpus, not a bare
citation inside `profrodai`. `WORK-REPO.md` dropped its corpus qualifier, and a bare
`RULING-007` inside this corpus resolves — silently, correctly, to a real file — onto
`profrod-site`'s copy-register ruling instead. That is a **worse** failure than the ghost
SOW-25 reported: a ghost fails loudly when you grep for it, which is what happened. A
dropped qualifier resolves to real bytes on the wrong subject, and only checking the
*subject*, not just the *number*, catches it. Filing "ghost" when the true shape was
"silent misresolution" would have been the less accurate record, and Master's correction
is filed here rather than argued with.

**Fork 2 dissolves — org was never guarded.** `profrodai/org` has no push-denying
mechanism of any kind. The denial this stream measured was `profrodai/zeo`'s deny list
following the *session* into the org worktree — Claude Code scopes permissions to the
session's project root, not the directory a command touches. This stream's session was
rooted in `profrodai/zeo` throughout (`cd ~/code/profrodai/org && ...` does not re-root
the session), so every org-repo command this session ran carried zeo's guard with it. The
control test run at SOW-25 — a branch push succeeding where `main` failed — could not
distinguish "org has no guard" from "zeo's guard followed me here," because zeo's guard
only ever matched literal `main` and a branch push succeeds under either hypothesis. The
generalisable rule, worth carrying past this incident: **a permission denial is evidence
about the session, not the repository the command names.**

Both corrections are recorded with `commit: self` per the still-open schema question — see
below — because the correction is a verified reading of `RULING-045`'s own text, not a
code landing.

## A finding RULING-045 itself does not know about yet

`RULING-045`'s own branch, `zeo-master/ruling-045` (`a263763`), was cut from `org`'s trunk
before a *different* Master session's `RULING-045` — an unrelated fence-leak disclosure on
the `profrod-site`/slides lane — landed at `org@e508473`. The two are a genuine numbering
collision: `git diff --stat origin/main origin/zeo-master/ruling-045` shows the branch
**deletes** the landed slides `RULING-045` (133 lines) and writes this stream's answer
under the same number (225 lines). Merged naively, in either order, one ruling erases the
other — exactly the failure the append-don't-revert rule exists to prevent. This is not
this stream's ruling to renumber and it is not touched here; it is named so that whoever
integrates the pending Master branches sees it before merging, not after.

## W07 shipped

Six units, all from charter ground: `sources/modules/ZEOM06RESEARCHDOSSIER.md` for the
concept unit (read in full, not assumed, per the operator's direction that M06 "Memory"
needed confirming before committing to it), `sources/controlling/ZEOC04RESEARCHDOSSIER.md`
for Ritual #6 — a second, deeper pass on the dossier already used lightly at W03-R3,
scoped short of W08's price-times-quantity decomposition per the charter. `make verify` at
`zeo@39a3e14`: 0 failed, 2 warned (the same two inherited), UNITS 42/102, RESTAUFWAND 60 —
down exactly six, the cadence check named at handover.

## Read every unit as a student, before filing — done twice more, held to it

Per the operator's direction, W06-T1 was re-read fresh in its new seat, not just checked
for frontmatter: it closed by pointing at "the lab" and "your first real gate" when it now
opens a same-day build after a month of real gates, plus three smaller stale-timing
claims. All four fixed at `zeo@79602e7`. The same read applied to W07 before commit caught
a systematic off-by-one across four "N weeks ago" callbacks — verified against each cited
unit's actual week number, not trusted on the first count — and a fabricated-vocabulary
claim ("delegation-of-authority matrix... since week three") that exists only in a source
dossier no student reads, never in a landed unit. Every one of these passes `make verify`
clean; none of them would be visible to anyone who trusted the gate alone.

## Inherited, still unruled — cited per SOW-23/24/25, not re-argued

`commit: self` on ledger entries with no code landing of their own, and `rev: 1` with
`supersedes: <n-1>` conflating the rev chain with the file chain. Both still open, both
still in use this filing for the same reason as always: changing either mid-chain without
a ruling is worse than the conflation.

## Resume pointer

`zeo@39a3e14` on branch `zeo-sparring/w06-authoring` (now carrying both W06 and W07),
pushed. This SOW on branch `zeo-sparring/sow-25-filing`, pushed. Three branches remain
clean and merge-tree-verified but unmerged, per `RULING-045` §3: `zeo@39a3e14`,
`org@3b4b2f6`, and `org@a263763` (which itself needs its number collision resolved before
it can land) — all blocked on the same operator-level configuration checkpoint, not on
anything a stream or Master can resolve. Per `RULING-045`'s execution order, continuing to
author rather than waiting idle: **W08** next, per the charter — variance decomposition,
price × quantity (completing the C4 pair W07 opened), plus its build-spine pair and Ritual
#7. `RULING-007` is now cited with its corpus in this filing and will be in every filing
after it; the dissolved sow_repo-mechanism fork is not re-raised, per `RULING-045`'s
conformance line.

Channel audit: all decisions, corrections, and findings this session are filed in the SOW
chain: yes.

- Agent seat (zeo lane, RELAY, continuing zeo-sparring) — 2026-08-07
