---
ruling: "099"
title: "The projects/ layout is doctrine and the governance docs are re-synced to it, the org/project ruling seam that BOOT-MASTER left open is CLOSED by the restructure, BOOT-LITTLE-CLAUDE's project-scoped learnings path is corrected against SOW-59 s5d which ruled the diary a genre-dir, and every role doc gains the tool's verbs because four of six were named in ZERO governance documents"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-08-02 (are the new capabilities in CLAUDE.md and the skills)
created: 2026-08-02
updated: 2026-08-02
landing_commit: self
folds_into: roles/BOOT-LITTLE-CLAUDE.md, roles/BOOT-MASTER.md, roles/BOOT-SPARRING.md, authoring/ruling-authoring-SKILL.md, authoring/learnings-authoring-SKILL.md
conformance: "a ruling that changes the corpus LAYOUT carries folds_into naming every doc that teaches a path"
cosign: "org-scope; corrects doctrine to match the landed structure. Rides the Sparring bundle."
binds: [all-streams, master, sparring, ds-6]
genre: ruling
---
# RULING-099 - the docs teach a layout that no longer exists

## 0 - THE ACT THAT BROKE THEM WAS THIS SEAT'S
GM-RS-186 moved seven projects under `projects/`. Nine path references across three governance
docs still teach the old shape, and a little Claude booting right now would look for
`ducktyper/sow/` and find nothing. RULING-096 predicted exactly this class: THE CURRENCY HEADER
TRACKS A CLAUDE.md REV, so a LAYOUT change that does not bump canonical is invisible to it -
the same blind spot in structural form. RULING-096 s2.1 also gave the remedy, `folds_into:`,
AND THIS SEAT DID NOT USE IT ON THE RESTRUCTURE. Measured: `folds_into` appears in RULING-096
(defining it) and once in 097. Zero other rulings. The rule-owner is the least-checked.

## 1 - THE LAYOUT IS DOCTRINE
`projects/<project>/sow/<stream>/` · `projects/<project>/ruling/` · root `ruling/` ·
root `learnings/<stream>/` · root `roles/`, `authoring/`, `claude-md/`, `tools/`.
Cleared by the RULING-046 A5 pre-flight (GM-PRE-185) on the failing SET and the DARK meter's
CONTENTS, not on a count - the count-only pass was WRONG and is recorded as such.

## 2 - THE ORG/PROJECT RULING SEAM IS CLOSED
BOOT-MASTER s4 carried an OPEN SEAM: "ruling/ lives under a project, but org rulings bind every
project - under <project>/<category>/ an org ruling has no home." THE RESTRUCTURE ANSWERS IT
STRUCTURALLY: **root `ruling/` is ORG-SCOPE. `projects/<project>/ruling/` is PROJECT-SCOPE.**
The seam is closed by where a file sits, not by a field a reader must trust. Sparring's
directives and co-signs, being org-scope, land at root `ruling/`.

## 3 - A CORRECTION THAT PREDATES THE RESTRUCTURE
BOOT-LITTLE-CLAUDE s3 and learnings-authoring both name `<project>/learnings/`. SOW-59 s5d RULED
THE OPPOSITE: learnings is a GENRE-dir, NOT a project - "a lesson is fleet memory, not one
product's record" - and the repo has carried root `learnings/` all along. That line was wrong
BEFORE the restructure; prefixing it with `projects/` would have hardened a contradiction
instead of fixing it. Corrected to root `learnings/<stream>/`, citing the ruling that governs.

## 4 - EVERY ROLE DOC GAINS THE TOOL'S VERBS
MEASURED: of six shipped verbs, `--resync-check`, `--backfill-project`, `--triage` and
`--inbox` are named in **ZERO** governance documents; `--promote` and `--migrate` in one each.
A capability nobody is told about is a capability the fleet does not have. Each boot doc gains a
compact verb list SCALED TO ITS ROLE - streams get `--inbox` and self-lint, Master gets
`--triage`/`--board`/`--promote`, Sparring gets `--board`/`--resync-check`. CLAUDE.md GAINS
NOTHING: s12's per-turn tax is real and tool usage belongs in the role doc a Claude reads once,
not in the file prepended to every session of every stream.

## 5 - THE CONFORMANCE THIS RULING ADDS
**A ruling that changes the corpus LAYOUT carries `folds_into:` naming every doc that teaches a
path.** That is this ruling's own frontmatter, and it is the gate that would have caught
GM-RS-186 before a stream booted into a missing directory.

## 6 - RECEPTION
DS-6: s5's check joins the register beside RULING-096's folds_into cross-check - one scan, both.
All roles: read your own boot doc's new verb block; it is the shortest path to what the tool can
now do for you. Sparring: the bundle.

- GOVERNANCE Master, 2026-08-02
