---
name: stream-instruments
description: "Use this skill whenever you create, use, or re-prove a stream proof-instrument - any script whose job is to PROVE something about work-repo state (a set-diff, an AST-identity check, a lint classifier). Triggers: you are about to write a verification script in /tmp or a work repo; you need an instrument a prior session already proved; an instrument's verdict will back a SOW claim. Do NOT use for product tooling that ships with a public repo (a separate product decision) or for one-off greps that prove nothing a claim will cite."
---
<!-- ═══ INHERITED DOCTRINE - READ THIS FIRST ═══
This document was COPIED, not authored, from the UPSTREAM corpus sovereignagents/org
(at its CLAUDE.md Rev 16) when profrodai/org was scaffolded, per profrodai/RULING-001.
THREE READING RULES, binding on every Claude in this repo:
 1. A bare RULING-NNN citation inside this inherited text means the UPSTREAM ruling -
    read it as sovereignagents/RULING-NNN. THIS repo's own counter starts at 001 and
    its rulings are cited profrodai/RULING-NNN when named across orgs.
 2. Named projects/streams in inherited text (ducktyper, quackverse, docs-sort, ...)
    are UPSTREAM records. They do not exist here. This org's projects are its own repos.
 3. Local worktree paths have been rewritten to this repo. Everything else is verbatim.
RE-SYNC DUTY: when upstream doctrine advances a Rev, this copy is re-synced in ONE
commit and the line below is bumped. A deliberate divergence is filed as a ruling here,
never left as silent drift.
UPSTREAM: sovereignagents/org · INHERITED-AT: CLAUDE.md Rev 16 · SYNCED: 2026-07-23
DIVERGENCE (profrodai/RULING-002, 2026-07-23): this org places project trees under
`projects/<project>/` - NOT at the repo root as the upstream corpus still does. Layout
references below are rewritten accordingly; every other line is verbatim upstream.
═══ END INHERITED BANNER ═══ -->



# Stream proof-instruments - copy from the home, never rebuild from memory

> **Teaches CLAUDE.md Rev 16 (re-synced 2026-07-22: Rev 16 added the §5 terminal-state rule, no change to what this skill teaches; born Rev 15 2026-07-21 with the fold this skill
> accompanies; the stream-instruments-home ruling + Sparring pre-mint cosign are its
> ground).** If canonical is past Rev 15 and this line has not moved, treat this skill
> as STALE and re-sync. sow-lint grades this line automatically.

## The one rule, and the failure that paid for it
An instrument rebuilt from memory is a fresh, UNPROVEN re-implementation wearing a
proven one's name. The row-shift-keyed-diff defect recurred THREE times in one
repo-hygiene session because the instrument lived in /tmp, evaporated, and was rebuilt
each session - each rebuild reintroducing the same bug. So: **proven instruments live at
`org/tools/stream-instruments/` (the PRIVATE org repo), and you COPY from there. You do
not rebuild. Ever.**

## Where instruments live, and where they NEVER live
- HOME: `org/tools/stream-instruments/` - version-controlled, beside `org/tools/hooks/`.
- NEVER in a public work repo (quackverse or any open-source tree): instruments are
  relay verification machinery, not product. A public tools/ dir implies supported
  project tooling; internal org process does not leak into a contributor-facing tree.
  The load-bearing clause of the home ruling - not yours to waive.
- INVOCATION is reference-at-use: run the instrument FROM its org path AGAINST the work
  repo (the sow-lint pattern). No instrument file is ever written into a public tree.

## The provenance header (every instrument, three facts, no exceptions)
```
# PROVES: <the exact question this instrument answers>
# PAID-FAILURE: <the incident that hardened it, with its diary/SOW ref>
# proven-at: <work-repo>@<sha>   # the work-repo state it was last proven against
```
`proven-at` is the Sparring amendment: an instrument frozen in org rots silently against
a moving work repo - proven-at X is not proven-at Y. Before you TRUST a verdict that
will back a SHIPPED/FINDING claim, check the SHA: if the work repo has moved materially
in what the instrument reads, RE-PROVE it (run it against a known case, confirm the
expected verdict) and bump the line. A stale proven-at is a WARN to yourself; an
instrument you re-proved without bumping the line is a lie to the next stream.

## Adding an instrument (the AUTHOR move)
1. It earned its place: it proved something a claim cited, and it survived contact with
   a real failure. One-off greps stay one-off.
2. File it AT the home with the full header, by explicit path, in its own commit citing
   the home ruling.
3. If it was born in a SOW pin (the interim pattern), the move commit notes the origin;
   the SOW copy stays frozen as history.

## Using an instrument (the every-stream move)
1. COPY or reference from `org/tools/stream-instruments/` - never from memory, never
   from a chat transcript, never from a /tmp survivor.
2. Read its header: does PROVES match your question? Is proven-at fresh enough for your
   use? If either fails, that is a re-prove or an escalation, not a shrug.
3. Cite verdicts with the instrument's path + proven-at SHA, so the check is re-runnable
   by a fresh Claude.

## Before you file
- The header carries all three facts; proven-at resolves (`git -C <work-repo> cat-file
  -e <sha>`).
- Nothing landed in a public tree.
- The commit cites the home ruling (project-qualified if the integer is multi-occupant).

STREAM-INSTRUMENTS-SKILL-v1 - harvested from the home ruling + Sparring cosign by the
GOVERNANCE Master, 2026-07-21
