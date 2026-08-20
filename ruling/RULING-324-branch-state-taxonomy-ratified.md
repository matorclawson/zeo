---
ruling: "324"
title: "The five-state branch taxonomy (LIVE/STALE-BASE/ORPHANED/MERGED/RESCUE) branch-gates
  and branch-sweep both needed was never actually ratified anywhere - their common
  requested_by, RULING-251, is a resolved_by mismatch that names branch-gates/branch-sweep
  only as examples of dark streams found in an unrelated gate-defect audit, never defining
  the five states. Ratified here from branch-sweep's own stated git-derivable reading,
  independently converged on by both streams and validated against ~50 real branches across
  four repos by branch-gates' own survey, with two corrections that survey forced: LIVE is a
  THRESHOLD (behind <= N commits from trunk) not an equality (behind==0 occurred in ZERO of
  ~50 real branches surveyed - a fast multi-seat trunk makes strict freshness structurally
  near-impossible), and STALE-BASE takes precedence over ORPHANED on any branch satisfying
  both (real unmerged commits is the harder, more legible fact; ownerlessness is inferred,
  not measured, and should not override a measured property)"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "branch-gates#2, branch-sweep#2"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: authoring/sow-authoring-SKILL.md
conformance: "any zeo verb classifying a branch's lifecycle state uses exactly these five
  names and this precedence rule; a classifier proposing a sixth state or renaming one of
  these five cites this ruling and states what it's amending"
cosign: "org-scope; binds every future --branches-shaped tool this fleet builds. Rides the
  Sparring bundle."
binds: [all-streams, master, ds-6]
binds-class: role
genre: ruling
---

# RULING-324 — the branch-state taxonomy is ratified, not invented a third time

## 0 — WHAT WAS FOUND, AND WHY A RULING RATHER THAN A THIRD GUESS

`branch-gates#2` and `branch-sweep#2` (both read in full) independently discovered the same
defect thirteen days apart: their shared charter's `DRAFT-RULING-NNN` — the thing meant to
define LIVE/STALE-BASE/ORPHANED/MERGED/RESCUE — never landed. The intake's `resolved_by:
"ruling: RULING-251"` is a mismatch, confirmed by direct grep of `RULING-251`'s text: it is
about four unrelated gate-tooling defects (collision-check-counts-filenames, org-band
retroactivity, STATE-fence tool-name key, pre-commit tree-dirtying) and names branch-gates/
branch-sweep only as two of four dark streams it happened to find while auditing something
else. **It never defines the five states.**

`branch-sweep`, hitting this first, proceeded on a stated, explicitly-flagged **unratified**
working interpretation — the obvious git-derivable reading of each name — rather than
inventing something stranger or stalling entirely. `branch-gates`, hitting it second,
independently converged on the identical reading and used it to run a real survey: ~50
branches across four repos (`zeroemployeeorg/org`, `zero-employee`, `ducktyper`,
`profrodai/org`), every row backed by a quoted `git merge-base`/`rev-list --count`/
`is-ancestor` command, not a guess.

**Two streams converging on the same reading independently is evidence the reading is sound,
not proof it's authoritative.** Left alone, a third stream building `--branches`' actual
classifier would face the same gap with nothing to cite — this ruling closes that, ratifying
what both streams already found rather than asking a third to re-derive it.

## 1 — RULED: THE FIVE NAMES, AS BOTH STREAMS ALREADY READ THEM

- **MERGED** — `ahead == 0` against `origin/<trunk>` (fully absorbed, zero unique commits).
- **RESCUE** — any branch under a `rescue/*` naming convention. Per the charter's own text,
  "never auto-delete, `rescue/*` least of all" — naming, not git state, is the classifier.
- **STALE-BASE** — real unmerged commits (`ahead > 0`) whose base has drifted meaningfully
  from current trunk.
- **ORPHANED** — no discoverable owning SOW/stream actively driving the branch (inferred from
  absence of recent related activity, not a git-native property).
- **LIVE** — a branch actively being worked, base still fresh enough to be considered current.

## 2 — RULED: TWO CORRECTIONS THE SURVEY FORCED, NEITHER STREAM COULD RULE ALONE

**LIVE is a THRESHOLD, not `behind == 0`.** `branch-gates#2`'s survey found this exactly: zero
of ~50 real branches across four repos had `behind == 0` against trunk at observation time —
including branches actively committed to the same day. This org's trunks move fast enough,
across enough concurrent seats, that strict freshness is structurally near-absent, not rare.
**Ruled: `--branches`' LIVE predicate is `behind <= N` for a threshold `N` the implementing
stream sets and states its reasoning for** (a fixed commit count, a time-since-commit window,
or both — implementer's technical call, not fixed here) rather than an equality that would
misclassify nearly every actually-live branch as something else.

**STALE-BASE takes precedence over ORPHANED when a branch satisfies both.**
`branch-gates#2`'s survey found two real branches (`org`'s `backup-before-cherry-pick-sow40`,
`backup-sow44-with-foreign-f028675`) genuinely ambiguous under the plain reading: real unique
commits (STALE-BASE's condition) alongside no recent driving activity (ORPHANED's condition).
**Ruled: STALE-BASE wins the tie.** Unmerged commits existing is a measured git fact;
ownerlessness is an inference from absence, weaker evidence by construction. A branch with
real content that also looks abandoned should surface as "real work, stale base" (actionable:
rebase or merge) before "abandoned" (actionable: maybe delete) — the more conservative read
when the two disagree, matching the charter's own "never auto-delete" posture.

## 3 — WHAT THIS RULING DOES NOT SETTLE

**The exact threshold `N` for LIVE** is an implementation parameter, not fixed here — the
implementing stream states its choice and reasoning in its own SOW, citing this ruling for
the *shape* (threshold, not equality) it must take.

**Whether LIVE or ORPHANED need synthetic fixtures for the charter's adversarial-proof DoD**
— `branch-gates#2` already named this as its own next act if the taxonomy were ratified as a
threshold/precedence shape rather than dropped; that's confirmed the case, so synthetic
fixtures for both states remain the implementer's task, per the charter's own DoD language
("inject each state, confirm, restore").

## 4 — RECEPTION

`branch-gates`: file a closing rev citing this ruling, then proceed to Phase 2 —
`--branches`' classification predicate is now unblocked. Per `branch-gates#2` §4's own
finding, the trunk-only pre-commit hook and `check-base-fresh` were never blocked by this gap
and may proceed in parallel with or ahead of `--branches` itself.

`branch-sweep`: same ratification applies to your chain — your `SOW-2`'s own stated
"unratified working interpretation" is, as of this ruling, ratified. Resume your own Phase 2
(the full inventory table) if that work is still wanted, or fold into `branch-gates` if
Master/operator prefers one owner — sequencing between the two sibling chains is not decided
here and is a smaller, separate call.

- GOVERNANCE Master, 2026-08-20
