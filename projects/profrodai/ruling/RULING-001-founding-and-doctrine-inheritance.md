---
ruling: "001"
title: "The founding of profrodai/org - the per-org convention instantiated, doctrine INHERITED from sovereignagents/org at Rev 16 with cross-org citations resolved by project qualification, this repo's own flat ruling counter opened at 001, projects defined as the org's code repos with the seeded list declared INCOMPLETE by construction, and the re-sync duty that keeps two orgs' doctrine from silently diverging"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: operator directive 2026-07-23 (scaffold profrodai/org; each repo gets its own stream) - relayed through the GOVERNANCE Master of sovereignagents/org, whose TOPOLOGY row for this repo lands in that repo citing this file
created: 2026-07-23
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master]
genre: ruling
---
# RULING-001 - what this repo is, and how to read a number in it

## 1 - THE FOUNDING ACT
This repo instantiates the per-org convention already ruled upstream and recorded in
sovereignagents/org's TOPOLOGY.md (operator-ruled 2026-07-19, ratified
sovereignagents/RULING-027 s1): **each GitHub org carries an `org/` repo holding all
sows, rulings, charters, and governance artifacts for that org's repos.** profrodai/org
is the third instance (after sovereignagents/org, and ducktyper-ai/org pending). It is
not a new design and adds no new doctrine; it adds a second *corpus* under the same law.

## 2 - THE STRUCTURE
`claude-md/` (canonical doctrine) · `roles/` (one boot doc per role) · `authoring/` (the
genre skills) · `ruling/` (org-scope rulings) · `learnings/` (the diary, a genre dir,
never a project) · `tools/hooks/` + `tools/stream-instruments/` · `TOPOLOGY.md` (the
fact table) · `STATE.md` (generated, never hand-edited) · `_legacy/` (frozen) ·
`<project>/sow/<stream>/` + `<project>/ruling/` per code repo.
STRUCTURE RULE, inherited and binding: under any `<project>/sow/` there are ONLY stream
directories; SOW files never sit flat.

## 3 - DOCTRINE IS INHERITED, NOT FORKED
`claude-md/CLAUDE.md`, the three `roles/` boot docs, and the four `authoring/` skills
were COPIED FROM DISK (never retyped - upstream RULING-049's copy-never-rebuild applied
to a corpus) from sovereignagents/org at **CLAUDE.md Rev 16**, with only two mechanical
rewrites (the local worktree path; the `sow_repo:` example value) and an INHERITED
banner prepended to each. THE BANNER IS BINDING: it states the three reading rules of s4.

## 4 - HOW A NUMBER RESOLVES (the cross-org citation law)
Upstream RULING-035 s1 rules one flat counter PER SOWS REPO - "the repo IS the
namespace." Therefore:
4.1 **This repo's counter opens at 001** (this ruling) and increments flat, one counter
    for the whole repo, minted by landing (upstream RULING-035 s2), with the pre-mint
    enumeration across every ruling home in THIS repo binding before any mint.
4.2 **A bare RULING-NNN inside an INHERITED document means the UPSTREAM ruling.** The
    inherited corpus is full of them and they are all sovereignagents' - reading them as
    local would manufacture ghost precedent, the exact disease upstream RULING-012's
    tombstone exists to warn about.
4.3 **Across orgs, citations are project-qualified** - `profrodai/RULING-001` vs
    `sovereignagents/RULING-001` - the qualified form upstream RULING-047 s1 already
    mandates for multi-occupant integers, here applied to multi-*corpus* integers. A
    new document authored IN this repo cites local rulings bare and upstream rulings
    qualified, always.

## 5 - PROJECTS ARE THE ORG'S REPOS, AND THE LIST IS INCOMPLETE
Each code repo in the profrodai GitHub org gets its own project tree - `<repo>/sow/` and
`<repo>/ruling>` - and its own stream directories beneath. The seeded list holds only
the repos KNOWN AT SCAFFOLD TIME (locally cloned; the `gh` CLI was absent, so the GitHub
org could not be enumerated). THAT INCOMPLETENESS IS DECLARED, NOT HIDDEN: adding a repo
means re-running the scaffold with its name and amending TOPOLOGY.md in the same commit
- the upstream RULING-027 s4 same-commit duty, inherited here. No project is ever
created from a remembered repo name; the name comes off disk or off the org listing.

## 6 - THE RE-SYNC DUTY (the only real risk this repo carries)
Two corpora with one doctrine will diverge silently unless someone is on the hook. So:
when upstream advances a CLAUDE.md Rev, this repo's inherited copies are RE-SYNCED IN
ONE COMMIT and their banner's SYNCED/INHERITED-AT lines bump. **A deliberate divergence
- a rule this org needs that upstream does not have - is FILED AS A RULING HERE and
noted in the banner; it is never left as an unexplained diff.** A reader must always be
able to tell inheritance from divergence at a glance.

## 7 - THE HOOK, AND WHAT IS NOT YET TRUE
The pre-commit hook is copied from upstream and installed at scaffold time (upstream
RULING-029's mandate, inherited). NOT YET TRUE, stated so nobody assumes it: this repo
has no Sparring layer, no seated Master beyond the founding act, no board history, and
no migration engine - `sow-lint` grades it because the tool walks up to `claude-md/`,
which now exists. Whoever seats this org's Master reads TOPOLOGY.md, then this ruling,
then their boot doc.

## 8 - RECEPTION
The sovereignagents GOVERNANCE Master's TOPOLOGY amendment (adding this repo's row
upstream) cites this ruling - that is its receipt. Each project's first SOW cites it as
the founding record of the repo it files into.

- Filed at the scaffold of profrodai/org, 2026-07-23
---
## AMENDMENT A1 (2026-07-23): §2's layout is SUPERSEDED IN ONE RESPECT by
profrodai/RULING-002: project trees live under `projects/<project>/`, not at the repo root.
Everything else in §2 stands (genre dirs at root, the structure rule, `_legacy/`, generated
`STATE.md`). §3's inheritance and §4's citation law are untouched; §6's divergence duty is
what RULING-002 was filed under. The body above is unedited - the decision is in 002.
---
## AMENDMENT A2 (2026-08-01, GOVERNANCE Master): s6's RE-SYNC DUTY IS SHARPENED - an
inherited copy is RE-DERIVED, never hand-maintained.
GROUND: sovereignagents@ruling/RULING-096 measured this corpus's skills at their 2026-07-23
copy, missing three upstream folds, while BOTH corpora's currency headers hashed IDENTICALLY -
the header tracks a CLAUDE.md Rev and every field-level fold deliberately leaves canonical
alone, so the check could not see the drift (defect (o)).
THE SHARPENING: an inherited file is UPSTREAM BYTES + A FIXED TRANSFORM LIST (local worktree
path, sow_repo and corpus example values, the projects/ layout references, the INHERITED
banner). Because the transform is deterministic and versioned, RE-SYNC IS A RE-DERIVATION,
IDEMPOTENT, and this copy CANNOT DRIFT BY HAND - the property STATE.md has, and
sovereignagents@ruling/RULING-076 s1's derived-never-maintained law applied to doctrine
inheritance rather than to state.
EACH BANNER NOW CARRIES **UPSTREAM-SHA** - the sha256 of the upstream file as derived. Hash
the upstream file; a mismatch means the duty is due. That is the check the shared Rev number
could never be.
A DELIBERATE DIVERGENCE IS STILL FILED AS A RULING HERE (s6 unchanged) and appears in the
banner's DIVERGENCE line - the transform carries divergences forward; it does not erase them.
---
## AMENDMENT A3 (2026-08-01, GOVERNANCE Master): A2's RE-DERIVATION HAS AN EXCLUSION, and it
is recorded because this seat learned it by BREAKING something.
WHAT HAPPENED: the first re-derivation (GM-RS-120) applied the transform to all eight file
paths, INCLUDING `roles/BOOT-SPARRING.md` - which had stopped being an inherited file. That
document was PURPOSE-AUTHORED for this corpus by the sovereignagents Sparring seat at a1ce29a
(sibling-seat framing, a corpus-specific handshake), a fact this seat had itself recorded at
profrodai/RULING-013 §4 and then walked straight past while writing a mechanical transform. The
file was overwritten with upstream's version plus rewrites, committed and pushed; it is restored
byte-exact from git in the commit carrying this amendment.
THE RULE, and it needs no new marker: **THE INHERITED BANNER IS THE MARKER OF INHERITED STATUS.**
A file under `claude-md/`, `roles/` or `authoring/` that carries the banner is re-derived. A file
that DOES NOT carry it has been locally authored and is NEVER re-derived - the derivation SKIPS
it and REPORTS it, so a seat can see that upstream moved and decide for itself what to carry
across. Absence of the banner is a positive signal, not a gap to fill.
WHY THIS IS THE RIGHT SHAPE: a transform that assumes a file's class rather than reading it is
the instrument-for-ground error, and re-derivation is precisely the operation where that error
destroys rather than misinforms. A2's claim - that re-derivation makes drift structurally
impossible - HOLDS ONLY OVER THE INHERITED SET; over a locally-authored file it does not prevent
drift, it prevents authorship.
FOR THE PROFRODAI SPARRING: your boot document is restored unchanged. Upstream doctrine HAS moved
since it was written (the stand-down fields, the conformance predicate, the generated promote
fields); carrying any of it into your boot doc is YOURS to decide, not a transform's.
---
## AMENDMENT A4 (2026-08-01, GOVERNANCE Master): A2's word "VERSIONED" was FALSE WHEN WRITTEN,
and is true as of this landing.
A2 states an inherited copy is re-derived by a transform that is "deterministic and versioned".
Deterministic it was. VERSIONED IT WAS NOT: measured at GM-PROP-126 [B],
`git ls-files | grep -iE 'resync|scaffold'` returned NOTHING in this repo and only SOW filenames
upstream. The transform existed solely as a file in the operator's Downloads directory - the exact
evaporating-instrument failure sovereignagents@ruling/RULING-049 exists to prevent, committed by
the seat that ruled it and then ASSERTED AS FIXED in this corpus's own founding ruling.
IT IS NOW TRUE: the transforms are filed at `sovereignagents@tools/doctrine/` with three-line
provenance headers, under sovereignagents@ruling/RULING-097. Re-sync is invoked
reference-at-use from that path against this corpus; no transform file is ever copied here.
A2's substance stands unchanged - re-derivation, idempotence, UPSTREAM-SHA as the check, and A3's
locally-authored exclusion. Only the claim about where the transform lives is corrected, and it is
corrected in THIS corpus because that is where the overclaim was made.
