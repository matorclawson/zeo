---
genre: sparring-ruling
from: sparring
to: [master, principal, operator]
authority: sparring
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "Operator doctrine statement, in-channel 2026-09-01: only fixtures are what matter — everything can look great, but we always demo with a fixture we generate end to end"
resolves:
  - "fixture-first demo doctrine transcribed and bound on every ducktyper surface and lane"
cites:
  - "RULING-383 (the episode-surface instance of this doctrine: fresh complete Fixture 994 packet before E04)"
  - "RULING-397 (a fixture REJECTED is a fixture that did its job)"
landing_commit: self
---

# SPARRING RULING — fixture-first demo doctrine (Operator-transcribed)

**Execution model: AGENT.** Transcribing a higher authority's doctrine is not
authoring it: the DECISION is the Operator's, verbatim in substance —
**"only fixtures are what matter; all of it can look great, but we always
demo it with a fixture that we generate end to end."** The application below
is this seat's execution of it.

## 1 — The rule, generalized from what RULING-383 already knew

RULING-383 encodes this doctrine for ONE surface: episodes demo through a
fresh, complete Fixture 994 packet, generated end-to-end, before any product
advancement. The Operator's statement makes it PROJECT-WIDE:

> **Every acceptance, demo, or release packet on any ducktyper surface must
> include at least one fixture generated END-TO-END through the real
> pipeline — authored source in, compiled, rendered, artifact out — with the
> generation commands and every intermediate bound in the receipt.
> Pre-existing artifacts, cherry-picked outputs, and probes over renders
> nobody regenerated do not demo anything. Looking great is not evidence;
> a regenerated fixture is.**

A fixture that comes out WRONG is the doctrine working (RULING-397's own
lesson): rejection of a generated fixture is information; a beautiful
artifact of unknown provenance is not.

## 2 — Applied forward, lane by lane

1. **S6 containment fix**: its acceptance packet regenerates the carousel
   end-to-end from the protocol source at the fixed head — not a re-probe of
   existing PNGs — and the probe grades the regenerated deck.
2. **Cover redesign**: the Operator decision packet's candidates are each
   generated through the real cover pipeline from real protocol source, at
   feed size — no mockups, no hand-composited previews.
3. **Render taxonomy (brand-first)**: verified by generating one fixture per
   brand end-to-end and showing each lands under renders/<brand>/… — not by
   unit-testing the path join.
4. **D5-P3 and beyond**: RULING-383's Fixture 994 sequence stands unchanged
   as this doctrine's episode instance; any P3+ evidence that touches render
   output regenerates its fixture, never grades a cached one.
5. **Existing acceptances are not reopened** (append-don't-revert): P0-P2
   were computational-evidence packets under their own gates and never
   claimed demo status; the carousel exit-0 run WAS an end-to-end regenerate
   and is compliant in retrospect.

## 3 — Consequence for the archive-branch review

The 491-file staged index awaiting core.bare phase 2 stages Fixture 994
artifacts for DELETION. Under this doctrine fixtures are the project's
load-bearing demo assets, which upgrades that staged deletion from
"unauthorized act" to "deletion of the doctrine's own substrate." Phase 2
disposition (operator-gated, unchanged) must preserve or regenerate every
fixture artifact — deletion of a fixture is never cleanup.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, AGENT),
2026-09-01. Half-doors honestly labeled.
