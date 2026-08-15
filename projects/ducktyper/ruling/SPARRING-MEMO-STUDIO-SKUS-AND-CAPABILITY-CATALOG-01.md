---
genre: sparring-memo
from: sparring
to: [operator, ducktyper-master]
authority: sparring
scope: project:ducktyper
created: 2026-08-15
updated: 2026-08-15
status: ACTIVE
answers: "operator consult 2026-08-15: CLI integration into the studio, the tweet-video fast path, and the capability iceberg"
cites: ["CLAUDE.md Rev 17 trigger (a capability nobody is told about is a capability the fleet does not have)", "SPARRING-MEMO-COMPOSITION-CANVAS-01", "SPARRING-DIRECTIVE-DUCKTYPER-MULTITARGET-DERIVATION", "SPARRING-CENSUS-COMPLETION-SYNC-CLASS-2026-08-04", "MASTER-FINDING-01 (the hand-written fleet report that never landed)"]
landing_commit: self
resolved_by: RULING-116
---
# SPARRING MEMO — STUDIO SKUS AND THE CAPABILITY CATALOG (the iceberg gets a census)

## 0 — THE DIAGNOSIS, PRECISELY

The iceberg is not a feature gap; it is a COVERAGE gap between what exists
and what is discoverable — the Rev 17 disease at the product layer ("a
capability nobody is told about is a capability the fleet does not
have": four of six shipped tool verbs were named in zero documents; the
engine's primitives, templates, and registries are in the same state).
The cure is the org's standing cure: derived manifests, never
docs-by-discipline. Build MORE is the wrong reflex; INVENTORY AND EXPOSE
is the move.

## 1 — CLI INTEGRATION: THE ONE IRON RULE

The studio is A FACE ON THE PIPELINE, NEVER A SECOND PIPELINE. Every
studio button invokes the SAME make target / command the CLI ran — thin
shell over certified machinery. A button that reimplements a script
splits studio-green from gate-green: presence-vs-behavior with a nicer
UI. Audio, sfx, voice-casting panels land as INVOCATIONS. The lint form:
studio actions declare the pipeline command they wrap, and a studio
action with no declared command fails review.

## 2 — THE TWEET-VIDEO IS THE FIRST SKU (and the best cadence-per-cost work on the board)

Bill of materials — ALL EXISTING: xCard/arxivCard templates, dynamic
backgrounds + palettes, characters/logo, BGM/ambient registries, text
effects from the motion grammar. SILENT BY DESIGN, so the narration
pipeline (the most expensive stage) is skipped, not compromised. Under
the derivation contract it is a RECIPE: source atom (tweet, paper link)
+ channel profile -> branded ambient video, one command. Strategy:
episodes are the flagship at weekly cadence; tweet-videos are the DAILY
BREAD — volume through the cheap SKU, same certified engine, near-zero
marginal cost, and the composition canvas's perfect first workload (a
one-off IS a frame-level composition question). Provenance tuple and
gates apply unchanged; "fast" never means "ungated."

## 3 — THE CAPABILITY CATALOG: CENSUS -> BOARD -> MENU, in that order

1. **CENSUS (measured, off the bytes — the sync-census discipline):**
   walk the repo for exported primitives, composition-ids, templates,
   manifests, make targets, sfx/bgm/voice/font registries. One
   read-only instrumented pass; contaminants classified, not guessed.
2. **BOARD (derived, never maintained):** generate CAPABILITIES.md whole
   from the census, like STATE.md — a hand-written capability list is
   MASTER-FINDING-01's fleet report reborn and rots in a week.
   Regenerated on every run; navigation, not evidence.
3. **MENU (the harness):** the STUDIO'S palettes and pickers read the
   SAME generated catalog — one source, two consumers, no keep-in-sync
   comment ever born (the census class, pre-empted at birth). Above the
   catalog sits the RECIPE layer: named, versioned SKUs (tweet-video,
   arxiv-card-video, quote-video, episode), each a one-command path from
   input to branded output. The iceberg becomes a menu.

## 4 — SEQUENCING OFFERED, NOT RULED

The capability census is a day of read-only blocks and unblocks
everything else (the catalog, the studio menus, the SKU definitions all
consume it). The tweet-video SKU is the highest-value first recipe and a
natural pilot for the canvas + catalog together. The CLI panel work
prices independently under the iron rule. The ratchet orders them; this
memo only insists on the order WITHIN the catalog work: census before
board before menu — measurement before generation before consumption.

## 5 — ONE LINE FOR THE RECORD

A month of shipping verified pieces faster than anyone cataloged them is
the GOOD version of this problem — and it is solved by the one thing
this org does better than anything: measurement. The engine is not
hiding; it is unindexed.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-15
