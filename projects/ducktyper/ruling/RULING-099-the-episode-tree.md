---
ruling: "099"
title: "THE EPISODE TREE IS TARGET-FIRST AND DUAL-ROOTED - one script fans out to N platform targets, so the extensibility axis is the TARGET (a new platform is a new directory, never a schema change); authored and derived are separated by directory not by convention; text lives in git and binaries in the vault at IDENTICAL paths under both roots with a committed manifest as each binary's versioned proof; `.episode-cache` is retired because its NAME caused a seat to gitignore paid ASR data; numbering is 001-899 episodes and 900-999 fixtures; the tree is BRAND-owned and the engine keeps only format targets and the compiler"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-03, session record; RULING-082's tracked .episode-cache is the artifact under discussion"
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [episode-layout]
genre: ruling
conformance: "the implementing stream's first SOW records a RECON of content-collections' resolution of episode sources, measured, before any file moves"
---
# RULING-099 — the episode tree

## 1 — WHY THE CURRENT SHAPE FAILED, IN ONE MEASURED SENTENCE
`.episode-cache/` is 74 flat files holding **paid, non-reproducible API results** (Speechmatics word
timings, Rime synthesis durations) — and a competent seat read the name, concluded "build artifact,"
and asserted it should not be committed. `RULING-082` had already ruled the opposite, and
`git check-ignore` had already returned rc=1 saying so. **The directory's name overrode a landed
ruling and a live instrument.** (`SFX-VAULT SOW-17` §C.1, self-reported.)

Two further defects the flat shape produced, both measured this session:
- **Five orphaned slugs** survived a source rename with no source to recompile from, holding the
  902 variant-coverage gate RED for months, invisible because a flat directory cannot show that an
  artifact has lost its parent (`ASSET-ADDITIONS SOW-7` ledger 4).
- **`why-meetings.md` declares `id: "003"`** in its own frontmatter and carries no numeric prefix —
  the golden episode, unnumbered, beside `900`-series fixtures.

## 2 — THE PIPELINE THIS MUST FIT (the operator's description, which decides the shape)
**One script → LLMaLS → per-platform authored form → per-platform IR → per-platform artifacts**,
across **six platforms** varying in orientation, editorial register, and medium (video vs image
carousel). Intermediate stages will be ADDED over time.

**Therefore the extensibility axis is the TARGET, not the stage.** A stage-first tree
(`scripts/ moments/ ir/ renders/` as siblings) makes a new platform a change in every episode and
relates `moments/instagram.md` to `ir/instagram.json` only by filename convention. **Target-first
inverts both:** a new platform is a new directory; a new stage is a new file inside each target;
everything about one platform's derivation sits in one place, which is where its provenance
belongs.

## 3 — THE RULED SHAPE
```
episodes/003-why-meetings/
  script.md                      <- AUTHORED. the source atom. one per episode.
  targets/
    instagram-reel/
      moments.md                 <- DERIVED (LLMaLS). the authored form for THIS platform.
      compiled/
        ir.json                  <- DERIVED. carries the paid ASR/synthesis results.
        actions.json
        audio-report.json
        props/9x16.json
      renders.manifest.json      <- the binaries' versioned PROOF (see §5)
    x-carousel/
      slides.yaml                <- a DIFFERENT authored form, same episode
      compiled/ir.json
      renders.manifest.json
```
**`compiled/` is the load-bearing name.** Not "cache." A directory named `compiled/` says *"I am
output, regenerate me to change me"* plainly enough that gitignoring it or hand-editing it both
feel wrong — which is precisely what "cache" failed to say.

**And an orphan becomes VISIBLE**: a target directory whose episode has no `script.md` is a
directory with no parent, not a filename that happens to lack a numeric prefix.

## 4 — WHAT LIVES WHERE (the dual root, and the constraint that forces it)
**Versioning renders would explode the repo.** So:

| | GIT (versioned) | VAULT (`$SA_MEDIA_ROOT`) |
|---|---|---|
| holds | ALL TEXT — scripts, moments, IR, actions, props, manifests | binaries — mp4, png, mp3, recordings |
| path | `episodes/003-why-meetings/targets/instagram-reel/` | `episodes/003-why-meetings/targets/instagram-reel/` |

**IDENTICAL PATHS UNDER BOTH ROOTS.** Given a git path you know the vault path by substitution —
no lookup table, no convention to remember, no per-asset-class directory to reason about. This
inverts today's vault, which is asset-class-first (`renders/`, `recordings/`, `music/`) with
episodes nested inside; that inversion is a real break with the existing convention and is ruled
deliberately, not drifted into.

**Consequence worth naming:** a fresh clone with NO VAULT still holds the complete shape of every
episode and can say exactly which binaries are missing, rather than failing obscurely at render.

## 5 — THE MANIFEST IS THE BINARY'S PROOF, AND THE PATTERN ALREADY EXISTS
`renders.manifest.json` is committed TEXT recording, per artifact: its path, its hash, and its
provenance tuple (source commit, brand descriptor rev, channel profile rev, format target version,
engine version — the derivation contract's tuple).

**This is not a new mechanism.** `fonts.manifest` at the repo root already does exactly this for
the font vault: 75 lines of `<sha256>  <filename>`, verified by `make doctor` against
`$SA_MEDIA_ROOT/fonts` with a hard exit on missing-or-drifted. The episode tree generalises a
working precedent rather than inventing one.

**And its known failure mode is already measured:** the gate checks only what the manifest LISTS.
JetBrains Mono was in the vault, registered by `MonoFont.tsx`, rendering code in shipped videos —
and absent from the manifest, therefore unguarded (`DT-MANIFEST-COVERAGE-432`, fixed at
`ducktyper@059587b6`). **A renders manifest must therefore carry a COVERAGE check too**: every
target directory that has rendered must have a manifest entry. Membership, not just integrity.

## 6 — NUMBERING
`001–899` episodes · `900–999` fixtures. The convention already half-exists (001, 002 real; 900–950
fixtures) and was never stated, which is how `why-meetings` drifted. **`why-meetings.md` reconciles
to its own declared `id: "003"`** — that is the one item here with real blast radius (the golden
episode's slug changes, and its IR, actions, props and audio-report follow), so it is its own step,
never a side effect of the move.

## 7 — BRAND / ENGINE
The episode tree is **BRAND-owned** and belongs in the per-brand content repos (profrodai's, SA's)
as the monorepo splits. **The engine keeps the format-target definitions and the compiler** — the
machinery, not the shows. This is `RULING-090`/`091`'s fence expressed as a filesystem, and it is
what makes the same engine serve two brands without either one's content being in it.

## 8 — RECON BEFORE ANY FILE MOVES (the implementing stream's first act)
The cause above is this seat's reading; falsify it at bytes (`CLAUDE.md` §3).
1. **How does `content-collections` resolve episode sources?** If `include` is a flat glob against
   `content/episodes`, nesting needs a one-line change. **If the collection keys documents by
   FILENAME for slug/id, nesting changes every document's identity** and ripples into `content:gen`
   output and every consumer. Measure this FIRST; it decides whether §3's `script.md` co-location
   is cheap or a migration of its own.
2. **~13 files assume `content/episodes/<slug>.md`** (`DT-COLOCATE-COST-408`), mostly
   narrative-author's generate and review CLIs. Enumerate them exactly.
3. **9 code files and 6 Makefile sites reference `.episode-cache`** (`DT-MIGRATION-SCOPE-407`).
   That half is mechanical.
4. **The phasing this seat recommends, if (1) proves expensive:** move the DERIVED side first
   (`.episode-cache/` → `episodes/<NNN>-<slug>/targets/<t>/compiled/`), leave sources in place,
   co-locate in phase 2. It fixes the defect that caused this ruling — a directory that lied about
   what it held — at a fraction of the blast radius.

## 9 — WHAT THIS RULING DOES NOT DECIDE
The six platform target IDs and their format definitions (the derivation contract's charters own
those); whether `moments.md` and `slides.yaml` unify; the vault migration's mechanics; and the
repo-split timing. All downstream, all bounded by §3's shape and §4's dual root.

**One line:** the directory that held the receipts for every dollar of API spend was called a
cache, and a careful seat believed it — a name is a load-bearing part of a contract, and this
ruling is mostly about giving four directories names that tell the truth.

— filed by the DUCKTYPER/GOVERNANCE Master on the operator's authority, 2026-08-03
