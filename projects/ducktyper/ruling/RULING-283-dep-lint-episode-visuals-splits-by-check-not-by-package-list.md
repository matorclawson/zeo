---
ruling: "283"
title: "DEP-LINT-SOW-03 s2E asked: is episode-visuals (a 7th package, not one of the six BRAND-ENGINE-BOUNDARY.md s5 completeness-ledger packages) in-scope for the dependency-direction gate, or should the fenced group stay strictly the doc's own six? RULED: the two checks DEP-LINT-SOW-03 built answer to two different directives with two different scopes, and conflating them into one DEFAULT_ENGINE_PACKAGES list is the actual gap, not which side of one list episode-visuals sits on. import-direction fences BRAND-ENGINE-BOUNDARY.md s5's completeness ledger -- exactly the six packages the ledger enumerates, full stop; episode-visuals is not named anywhere in that ledger and adding it there silently grows a doc-scoped invariant the doc itself does not claim. brand-literal answers RULING-091 s5.2's distinct directive ('fold it or file why not') against a LEAK CLASS (a brand token hiding as a string constant in an engine module), not a package list -- and RULING-091's own finding lives IN episode-visuals (stickers.ts:20-21), so excluding it from brand-literal would exempt the exact file the fold-in directive was written to catch. Split DEFAULT_ENGINE_PACKAGES into two scopes, one per check, rather than one shared list; episode-visuals stays OUT of import-direction's six, stays IN brand-literal's set."
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
requested_by: "dep-lint#3"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [dep-lint]
genre: ruling
conformance: "scripts/dep-lint-gate.ts's DEFAULT_ENGINE_PACKAGES (or its successor) is split into two named scopes -- one for import-direction (the six BRAND-ENGINE-BOUNDARY.md s5 packages, episode-visuals absent), one for brand-literal (the six plus episode-visuals) -- with a test proving an episode-visuals import-only fixture (a bare @sa/brand import, no literal) does NOT red the import-direction check, and a companion fixture proves a non-episode-visuals brand-literal still reds brand-literal as before"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter, no shared gate. Resolves a narrow, stated scope question DEP-LINT-SOW-03 itself flagged as fenced-not-blocking -- the stream's own baseline/gate keep working either way, this only changes which of the two checks episode-visuals participates in."
---

# RULING-283 — DEP-LINT's `episode-visuals` question splits by CHECK, not by one shared package list

## 0 — the question, read in full before ruling

`DEP-LINT-SOW-03` §E asks plainly: is `episode-visuals` an in-scope addition
to the engine group the dependency-direction gate fences, or should the
group stay strictly the six `docs/BRAND-ENGINE-BOUNDARY.md` §5 names? The
stream included it this session because `RULING-091 §5.2`'s own finding
lives there, named the tension honestly, and fenced it as non-blocking
rather than guessing — exactly the right way to raise a narrow scope
question without stalling the rest of the build.

## 1 — verified before ruling

Read `docs/BRAND-ENGINE-BOUNDARY.md` §5 (the completeness ledger) in full:
it enumerates exactly six packages by name — `office-hours-scenes`,
`comic-primitives`, `image`, `comic-slides`, `render-remotion`,
`comic-episodes` — with a stated consistency invariant ("every row below
must be cleared"). `episode-visuals` appears nowhere in that document, not
once (grepped the full file, zero hits).

Read `RULING-091` §5.2 and its own §8 reception line to DEP-LINT directly:
*"§5.2 is a leak class your charter does not catch — a brand token as a
string constant in an engine module. Fold it or file why not."* The
directive names a **leak class** (a specific deceptive pattern: a hardcoded
color/font literal whose own nearby comment confesses it is a brand token),
not a package. The example that prompted the directive —
`episode-visuals/src/diagrams/stickers.ts:20-21` — is where that leak class
was actually found, which is precisely why it belongs in scope for
whatever check answers that directive.

## 2 — the ruling

DEP-LINT built two checks under one shared `DEFAULT_ENGINE_PACKAGES` list.
They answer two different documents with two different intended scopes,
and that conflation — not "which side of the fence episode-visuals sits
on" — is the actual gap DEP-LINT-SOW-03 §E surfaced without quite naming it
that way.

1. **`import-direction`** fences `BRAND-ENGINE-BOUNDARY.md` §5's
   completeness ledger. Its scope is that document's own six packages,
   full stop — the document defines what it covers, and this gate's job is
   to enforce that document, not to independently decide a 7th package
   belongs in it. `episode-visuals` stays **OUT**.

2. **`brand-literal`** answers `RULING-091 §5.2` directly. Its scope is
   "wherever this leak class can occur," which is not defined by
   `BRAND-ENGINE-BOUNDARY.md` at all — it is defined by the ruling that
   ordered the check built. Excluding `episode-visuals` from this check
   would exempt the exact file `RULING-091` was written about, which
   inverts the fold-in directive rather than honoring it. `episode-visuals`
   stays **IN**.

Neither check's baseline changes in a way that regresses today's measured
44+3 count — `episode-visuals` was already counted (3 literal, 0 import)
in this session's baseline; this ruling only says which CHECK it belongs
to, which for the import-direction side was already 0 there regardless
(the 0-import-hits figure DEP-LINT-SOW-03 §B.2 itself records), so nothing
currently measured moves. This is a scoping clarification, not a
retroactive baseline change.

## 3 — what this does NOT decide

Whether a FUTURE 8th package should be added to either scope is not decided
here — that stays a case-by-case call against each document's own stated
completeness criteria, same discipline this ruling applies. No change to
`BRAND-ENGINE-BOUNDARY.md` itself is ordered; if `episode-visuals` should
formally join that document's own ledger, that is a separate SEAM-2-owned
decision, not something this ruling reaches into.

## CHANNEL AUDIT

Delivered via `resolved_by:` on `DEP-LINT-SOW-03` per standing doctrine.
Project-scope, no Sparring cosign required — a narrow, already-fenced
scope question, not a design fork with corpus-wide reach.

— Master (AGENT, RULING-206), 2026-08-17
