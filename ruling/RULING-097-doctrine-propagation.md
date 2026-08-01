---
ruling: "097"
title: "Doctrine propagation across orgs - NO new skill files because no new genre was created and fields belong inside their genre's existing skill, the transform that carries doctrine between corpora is FILED at org/tools/doctrine/ because profrodai/RULING-001 A2 called it versioned while it lived in a Downloads folder, the trigger specced as sow-lint --resync-check reading the banner's UPSTREAM against TOPOLOGY's own path column so no new state is kept, and a new org corpus is FOUNDED by the versioned scaffold rather than hand-built"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator question 2026-08-01 (how do we propagate the new rules across all orgs; do we have new skill md files)
created: 2026-08-01
updated: 2026-08-01
landing_commit: self
conformance: "org/tools/doctrine/ holds the scaffold and resync transforms, each carrying the three-line provenance header"
cosign: "org-scope; files the propagation machinery and specs a tool check. Rides the Sparring bundle."
binds: [master, ds-6]
genre: ruling
---
# RULING-097 - the transform that carries doctrine was not itself carried

## 0 - THE QUESTION, ANSWERED FROM THE MEASUREMENT
**NO NEW SKILL FILES.** Measured at GM-PROP-126 [A]: exactly ONE skill file has been ADDED since
2026-07-20 - `stream-instruments-SKILL.md`, at RULING-049. The set is four:
sow-authoring, ruling-authoring, learnings-authoring, stream-instruments. Everything landed this
week was a FIELD INSIDE AN EXISTING GENRE - `seat:`, the five stand-down fields,
`predecessor:`/`corpus:`/`legacy_name:`, `conformance:`, the `<org-repo>@<path>` citation form -
and a field's home is its genre's skill (s14). A NEW SKILL FILE IS WARRANTED ONLY BY A NEW GENRE,
and this org has four genres plus one instrument discipline. None was added.

## 1 - THE DEFECT: THE TRANSFORM IS NOT VERSIONED, AND A RULING SAYS IT IS
`profrodai/RULING-001` A2 states an inherited copy is re-derived by a transform that is
"deterministic and VERSIONED". MEASURED at GM-PROP-126 [B]: `git ls-files | grep -iE
'resync|scaffold'` returns, in sovereignagents, only SOW FILENAMES containing those words; in
profrodai, NOTHING. THE SCAFFOLD AND THE RESYNC EXIST ONLY AS FILES IN THE OPERATOR'S DOWNLOADS
DIRECTORY. Deterministic, yes. Versioned, no.
THIS IS RULING-049'S OWN FAILURE, COMMITTED BY THE SEAT THAT RULED IT: an instrument that lives
outside version control evaporates and gets rebuilt from memory - paid three times in one
repo-hygiene session, which is why the instrument home exists. `tools/stream-instruments/` today
holds three real instruments filed correctly by STREAMS. The GOVERNANCE seat kept its own
propagation machinery in a transit folder, and then wrote a ruling in another corpus asserting
the opposite.

## 2 - THE HOME: `org/tools/doctrine/`
Beside `tools/hooks/` and `tools/stream-instruments/`, in THE CANONICAL CORPUS (sovereignagents),
because doctrine flows outward from there. Two transforms:
- **the SCAFFOLD** - founds a NEW org corpus from canonical (structure, inherited doctrine, the
  founding ruling, project trees). It already carries the RULING-001 s5 gate: a project name must
  resolve to a clone on disk or it refuses.
- **the RESYNC** - re-derives an EXISTING corpus's inherited files: upstream bytes + the fixed
  transform list + the banner. It carries the RULING-001 A3 exclusion (a file without the
  machine-written marker is locally authored and is SKIPPED and REPORTED, never re-derived) and
  the upstream-clean guards.
Each carries the three-line provenance header (RULING-049): PROVES / PAID-FAILURE / proven-at.
INVOCATION IS REFERENCE-AT-USE, the sow-lint pattern: run from the org path against the target
corpus; no transform file is ever copied into a downstream repo.

## 3 - THE TRIGGER: `sow-lint --resync-check`, and it needs NO new state
The machinery existed; nothing SAID when to run it. The check, fully derived:
1. In the target corpus, find files carrying `UPSTREAM-SHA:` - the machine-written marker
   (profrodai/RULING-001 A3 as hardened).
2. Read that file's banner `UPSTREAM:` field -> an org-repo NAME.
3. Resolve the name to a LOCAL PATH from `TOPOLOGY.md`'s own table, which already carries a
   `local path` column (GM-PROP-126 [C]/[D]).
4. Hash the upstream file; compare to the recorded `UPSTREAM-SHA`.
5. MISMATCH -> WARN naming the file and both hashes: the re-sync duty is DUE.
No database, no cache, no maintained state (RULING-076 s1) - every input is a committed byte or
a hash of one. THE PROPAGATION GAP WAS NEVER THE MECHANISM; IT WAS THE ABSENCE OF A TRIGGER, which
is the same shape as RULING-078's downward-notification gap one layer up: applied to doctrine
instead of to rulings.

## 4 - HOW A NEW ORG GETS DOCTRINE
Today: sovereignagents LIVE (canonical), profrodai LIVE (inherited), ducktyper-ai PENDING CREATION
per TOPOLOGY. WHEN ducktyper-ai/org or any future org repo is created, IT IS FOUNDED BY THE
VERSIONED SCAFFOLD, NEVER HAND-BUILT - the transform carries current doctrine by construction, and
its own founding ruling is generated with the corpus. A hand-built second corpus would start stale
on day one and nobody would know, which is exactly what s1 measured happening to the machinery
itself.

## 5 - RECEPTION
DS-6: s3 is the check; it joins the register beside defect (o)'s folds_into cross-check - both are
currency checks over the same discipline, and both are one scan. The profrodai corpus: RULING-001
A2's "versioned" claim is corrected there by amendment in this same landing, because a ruling that
overclaims in another corpus is corrected in that corpus, not silently here. All Masters: no new
skill exists to read; the four you have carry the new fields.

- GOVERNANCE Master, 2026-08-01
