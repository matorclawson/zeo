---
name: ruling-authoring
description: "Use this skill whenever you author, amend, supersede, or co-sign a RULING in the profrodai/org repo (ruling/RULING-NNN-<slug>.md). Triggers: answering a stream RULING-REQUESTED escalation, closing a design round, recording a Sparring co-sign, amending a landed ruling, voiding one. Do NOT use for SOWs (sow-authoring-SKILL.md), charters (they assign work, they do not bind), or learnings (learnings/README.md)."
---
<!-- ═══ INHERITED DOCTRINE - READ THIS FIRST ═══
This document is RE-DERIVED, not authored and not hand-copied, from the UPSTREAM corpus
sovereignagents/org: upstream bytes + a fixed transform list (pr-resync). Re-running the
derivation yields the same bytes, so this copy cannot drift by hand.
THREE READING RULES, binding on every Claude in this repo:
 1. A bare RULING-NNN citation inside this inherited text means the UPSTREAM ruling -
    read it as sovereignagents/RULING-NNN. THIS repo's own counter starts at 001, and a
    cross-corpus citation is written `<org-repo>@<path>` (profrodai/RULING-013).
 2. Named projects/streams in inherited text (ducktyper, quackverse, docs-sort, ...) are
    UPSTREAM records. They do not exist here.
 3. Local worktree paths, the sow_repo/corpus example values, and the layout references
    are rewritten by the transform. Everything else is verbatim upstream.
DIVERGENCE (profrodai/RULING-002): project trees live under `projects/<project>/` - NOT at
the repo root as the upstream corpus still does.
RE-SYNC DUTY (profrodai/RULING-001 §6): when upstream doctrine moves, re-run the derivation
in ONE commit. UPSTREAM-SHA below is the check - hash the upstream file; a mismatch means
the re-sync is due.
UPSTREAM: sovereignagents/org · INHERITED-AT: CLAUDE.md Rev 16 · SYNCED: 2026-08-01
UPSTREAM-SHA: 01b44ecd7afc6fb4ec90db2fb42b2705ac918536e76fb75d55d39ae3d9e54137
═══ END INHERITED BANNER ═══ -->



# Authoring a canonical RULING

> **Teaches CLAUDE.md Rev 17 (re-synced 2026-08-02: RULING-099 - the projects/ layout, the org/project ruling scope, and the tool's verbs; prior re-sync 2026-07-22: Rev 16 added the §5 terminal-state rule; prior re-syncs 2026-07-21 Rev 15 instrument-home, 2026-07-18 Rev 14 identity/routing) + RULING-004 (incl. the Sparring mutable-field append)** . synced
> 2026-07-15. If canonical is past Rev 13 or RULING-004 is superseded and this line has not
> moved, treat this skill as STALE and re-sync before authoring (the section 13 staleness
> discipline applied to the skill itself). Convention below was HARVESTED from the live corpus
> (RULING-001..006), not invented - where this skill and the bytes disagree, the bytes win.

## The four genres (RULING-004)
| genre | job | home | direction |
|---|---|---|---|
| **CHARTER** | ASSIGNS work, opens a stream | `projects/<p>/sow/<stream>/` | top-down |
| **SOW** | RECORDS work-state | `projects/<p>/sow/<stream>/` | bottom-up (Master files SOWs too) |
| **RULING** | **BINDS** | `ruling/` (org) · `projects/<p>/ruling/` (project) | top-down |
| **LEARNINGS** | TEACHES, binds nothing | `learnings/<stream>/` | lateral |

**The seam, one rule: cross-reference, never duplicate.** A SOW cites `RULING-NNN`; it never
contains a rulings body. A streams ruling-REQUEST stays in its SOW (`status: RULING-REQUESTED`);
the ANSWER lands as a ruling; the streams next rev CITES it. Relay messages and directives are
coordination traffic, not decisions - they stay as dated Rev-files, they are not RULING-NNN.

## The frontmatter (required - harvested from RULING-001..006)
```yaml
---
ruling: 004                      # the NNN. Master-owned monotonic counter, flat namespace
title: "The ruling/ structure - consolidated design record closing the joint round"
authority: master                # who BINDS with this: master | sparring | operator
scope: org                       # stream:<id> | program:<name> | org
status: ACTIVE                   # ACTIVE | AMENDED | SUPERSEDED | VOIDED
supersedes:                      # the RULING-NNN this replaces, or empty
requested_by: sow/docs-sort/DOCS-SORT-SOW-59-ruling-structure-feedback.md   # the asking artifact, by PATH
created: 2026-07-14              # ISO
updated: 2026-07-14              # ISO - bumps on every in-place mutation
landing_commit: ccce184          # THE IN-FORCE GATE. `self` is valid (this files own commit)
binds: [all-streams, master]     # who must obey
genre: ruling                    # REQUIRED - explicit, never inferred
conformance: "the stream's latest SOW carries a RESTING status"   # `acknowledged` is the FLOOR and
                                 # the default when absent; the behavioral form above is PREFERRED. Required when scope is org|program:* AND
                                 # binds names all-streams. A machine-checkable condition on a stream's NEXT
                                 # FILING that is true exactly when that stream has COMPLIED. Written by the
                                 # filing Master, at filing time. Display only - it never gates a commit.
---
```

## The one hard rule: a ruling is not in force until it has landed
**`status: ACTIVE` REQUIRES a non-empty `landing_commit`.** An ACTIVE ruling with no landing
commit is a decision that exists only in someone chat window - the exact failure the SOW
keystone exists to prevent, one layer up. `landing_commit: self` is valid and means the commit
that files this ruling. The linter FAILS an ACTIVE ruling with an empty landing_commit.

## Amending vs superseding (RULING-004 + the binding Sparring append)
A landed ruling is a fixed point in the record. Two moves, and only two:

**AMEND** - a sharpening that does NOT change the decision (wording, a worked example, a
clarification, a co-sign note). Append it as a dated amendment section IN the ruling; bump
`updated:`; set `status: AMENDED`. **Only these four fields may mutate in place on a landed
ruling:** `status`, `superseded_by`, `updated`, `landing_commit`. **Everything else is
append-only. A mutation of any other field is a lint FAILURE**, not a style note - it rewrites
a decision the fleet already acted on.

**SUPERSEDE** - the decision itself changes. Do NOT edit the old ruling body. File a NEW
RULING-NNN with `supersedes: <old NNN>`, and on the old one set `status: SUPERSEDED` +
`superseded_by: <new NNN>` + `updated:` (all four are mutable-in-place fields, so this is legal).
The old ruling keeps its bytes. A future Claude must be able to read WHY the old shape existed -
append-don t-revert (section 5) at the decision layer.

**Do not record an amendment in a YAML comment.** A comment is prose; the distiller, the linter,
and the next Claude all read fields. (Live instance: RULING-003 carries an amended-same-day note
as a trailing comment on `updated:`. Frozen as filed, backfilled by pointer, never rewritten -
but do not copy the shape.)

## The enums
`status:` **ACTIVE** (in force; needs landing_commit) | **AMENDED** (in force, carries dated
amendment sections) | **SUPERSEDED** (replaced; needs superseded_by) | **VOIDED** (withdrawn;
say why in the body).
`authority:` who binds - `master` | `sparring` | `operator`.
`scope:` `stream:<id>` (binds one stream) | `program:<name>` (binds a cross-stream program) |
`org` (binds everyone, every project).
`binds:` the explicit roster - `[arch-sep]`, `[all-streams]`, `[all-streams, master]`. `scope` is
the class; `binds` is the roster. State both; do not make a reader infer one from the other.

## The body
Frontmatter is the machine-checkable mirror; the body is where the ruling is ARGUED. Best-in-
class (RULING-002, RULING-004): the fork as posed, the bytes it was ruled against, the ruling
itself stated as an imperative, WHY (so a future Claude does not re-litigate it), what it
explicitly does NOT rule, and the execution order it clears. A ruling that states a verdict
without its ground is an assertion; the fleet obeys it and cannot check it.

## Naming
`ruling/RULING-<NNN>-<slug>.md` - NNN is identity and increments (Master-owned, flat namespace,
one counter per sows repo - the repo IS the namespace). One short slug. NO `-RevN` suffix: a
ruling does not carry revs (amend in place per the mutable-field spec, or supersede with a new
NNN). Never overwrite a landed ruling.

## Before you file
**HOW to use the tool: `roles/TOOL-RUNBOOK.md`** - organised by the question you have, not by flag.
- **After it lands, the asking stream sees it via `sow-lint --inbox <stream>`.** That is the
  delivery path - `requested_by` MUST name the file or the stream renders OPEN forever.
- **Self-lint.** Run the linter on your own ruling before filing (section 5 SELF-LINT-BEFORE-YOU-
  FILE, binding - governance is NOT exempt). A ruling that fails its own linter is not filed.
  The rule-owner is otherwise the least-checked.
- `status: ACTIVE` carries a non-empty `landing_commit` (or `self`).
- `genre: ruling` present. Explicit, never inferred - the discriminator reads it.
- `supersedes:`/`superseded_by:` point at real NNNs; the superseded ruling was updated in place
  using ONLY the four mutable fields.
- The body carries the ground, not just the verdict.
- **Cross-corpus citations:** a `requested_by`/`resolved_by` naming an artifact in ANOTHER org's
  corpus is written `<org-repo>@<path>` (e.g. `sovereignagents@ruling/RULING-046-...md`).
  Same-corpus references stay bare repo-root paths. A bare cross-corpus path is unresolvable by
  reader or tool; the `@` says which corpus to look in.
- **Conformance (fleet-binding rulings):** if `scope` is `org`/`program:*` and `binds` names
  all-streams, carry a `conformance:` predicate. TWO TIERS: `acknowledged` (the floor -
  receipt is the stream's next SOW CITING this ruling) or a `"<behavioral condition>"` on a
  stream's next filing (the strong form - PREFERRED where one exists, because it proves
  compliance where citation proves only receipt). There is NO `none`. An ABSENT field defaults
  to `acknowledged`. A fake behavioral predicate that passes without compliance is worse than
  the honest floor - when in doubt, `acknowledged`.
- **Channel audit:** the decision is HERE, in `ruling/`, not in a chat reply. If you ruled it in
  conversation and did not file it, it is not decided - it was just said.

RULING-AUTHORING-SKILL-v1 - harvested from RULING-001..006 by DOCS-SORT-5, 2026-07-15
