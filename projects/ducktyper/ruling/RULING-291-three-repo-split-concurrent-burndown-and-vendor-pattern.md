---
ruling: "291"
title: "Ducktyper splits into three repos -- a pure engine, a new zeroemployeeorg brand+content
  repo, and profrod-site as profrodai's equivalent -- via approach C (physical split and the
  RULING-053 leak-burndown proceed concurrently, converging on one combined DoD: real repo
  separation AND a verified zero-@sa/brand-import engine, checked together not sequentially),
  explicitly distinguished from RULING-090's own ship-now-hygiene-later precedent rather than
  silently diverging from it; the shared-character-component question is NOT reopened -- it is
  RULING-091 sec3a's already-binding vendor-with-provenance pattern, applied a third time, with
  no live shared-code repo and no live cross-repo import, per that ruling's own explicit
  rejection of a third shared-brand repo"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "operator, live in-session (2026-08-17): confirmed via direct clarifying
  question that the target is a full three-repo split including content, not tokens-only;
  REPO-SPLIT-DESIGN-01-sequencing-the-three-repo-split.md (DECIDED, approach C); real-time
  correction from zero-employee-c9 naming RULING-091's already-binding answer to this
  design's own open sub-question"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [repo-split, arch-sep]
binds-class: role
cosign: "Sparring's review is owed after the fact, not obtained before landing -- this ruling
  authorizes real physical repo separation and reopens ground RULING-090 deliberately
  deferred, org-scope-adjacent in size even though the operator's instruction and this
  ruling's authority are both real and direct; if Sparring's read differs, that lands as an
  amendment here, not a silent edit, per this corpus's own append-don't-revert discipline"
conformance: "the repo-split's closing SOW(s) demonstrate, together, not separately: (a) a
  real, physically separate zeroemployeeorg repo exists holding that brand's descriptor,
  tokens, and its own content (episodes/protocols moved out of ducktyper, not merely
  referenced); (b) ducktyper's engine packages (render-remotion, image, office-hours-scenes,
  and any other package the re-run leak-inventory grep finds) contain zero @sa/brand imports,
  verified by a real grep run at merge time, not the 5-week-stale SEAM-2 inventory; (c) the
  zeroemployeeorg repo and profrod-site both vendor shared character-component code from
  ducktyper per RULING-091 sec3a's standing pattern (SOURCE:/proven-at: provenance header,
  make check-vendor drift gate, freeze-time neutrality assertion) -- no live cross-repo
  import path exists anywhere in the resulting three-repo graph; (d) both brands are
  verified via a REAL RENDER, eye-judged, not merely gate-green, per the SEAM-2-Swap2-Pixel-
  Verdict-FAIL lesson that automated gates passed while a real render was subtly wrong"
genre: ruling
---

# RULING-291 — the three-repo split, sequenced and bounded

## 0 — what happened

The operator gave a real, confirmed instruction: split ducktyper into three repos. Ducktyper
stays a pure rendering engine with zero brand-specific code. A new zeroemployeeorg repo holds
that brand's own descriptor, tokens, AND its own content (episodes/comics/HUD scripts currently
in `content/episodes/`, `content/protocols/`) — moved out, not merely referenced. `profrod-site`
becomes profrodai's equivalent. Both brands share the same underlying characters (Mator, ProfRod,
Quackster) but differ in visual universe, adventures, and topics — confirmed via a direct
clarifying question that this is the full split, content included, not a tokens-only move.

`REPO-SPLIT-DESIGN-01` compared three real sequencing approaches after synthesizing real prior
history: `RULING-053`'s own Phase 0-1 engine/brand leak burndown is genuinely incomplete (4 of 6
originally-inventoried packages — `render-remotion`, `image`, `office-hours-scenes`, plus the
`image`-internal `pillarMaps` design fork — still directly import `@sa/brand`, confirmed via a
live `package.json` grep this session, not assumed from the 5-week-stale `SEAM-2-Leak-Inventory`
alone); `RULING-090` already cleared "brand sites ship as their own repo consuming rendered
artifacts" for the WEBSITE specifically, `profrod-site` being living proof it works, but
explicitly deferred moving actual engine CONTENT out as a "tenancy productization, not needed
now" concern — this instruction reopens exactly that deferred ground, deliberately, per the
operator's own words.

**A real correction landed mid-design and changed its shape, not merely added color**:
`RULING-091` (2026-07-29, operator-ratified via Amendment A1 the same day, status AMENDED — a
clarification, not a reversal, still active law) already, bindingly, answers what the design's
first draft wrongly treated as an open sub-question — whether shared character-component
mechanism moves to a shared repo. It does not. `RULING-091 §3a` rules, generalized to every
brand site: **each brand site VENDORS what it needs from ducktyper** (a `SOURCE:`/`proven-at:`
provenance header, a `make check-vendor` drift gate, a freeze-time neutrality assertion checked
once at freeze) — **no live cross-repo import, and explicitly no third shared-brand repo**,
rejected by name as "a structure that would have to be DISMANTLED" once tenancy productizes. The
new zeroemployeeorg content+brand repo this ruling authorizes is itself the THIRD brand site
`RULING-091 §3a`'s own "extract a shared package when a third brand site appears" revisit trigger
names — worth recording plainly rather than burying, though per that same section's own measured
finding, the shared surface between brands is DESIGNED TO SHRINK as each reskin diverges further
(profrod-site's Chalk motifs deliberately replacing, not sharing, sa-site's atomic-age motifs),
so the trigger firing does not by itself mean extraction is now warranted — that determination is
`RULING-091`'s own to make if and when it is revisited, not silently reopened by this ruling.

## 1 — the ruling: approach C, distinguished from RULING-090's own precedent

**(a) Physical repo separation and the engine-side leak burndown proceed CONCURRENTLY, as
coordinated but independently-dispatchable streams, converging on one combined DoD** — a real
three-repo structure exists, AND a re-run grep for `@sa/brand`-imports-in-engine-packages returns
zero hits, checked TOGETHER at the same gate, not sequentially. Neither "3 repos exist but the
engine still secretly imports brand code" nor "the engine is clean but nothing has actually moved"
satisfies this ruling's own closure.

**(b) Why this does not silently diverge from `RULING-090`'s own precedent for the identical
shape of fork.** `RULING-090` chose "ship the brand-site repos now, defer the tenancy-
productization hygiene as non-blocking cleanup" for a fork that looks, on its face, like the same
tension this ruling faces (visible outcome now vs. structural cleanliness first). The two forks
are not the same fork, and the distinction is the reason this ruling does not follow
`RULING-090`'s own sequencing: `RULING-090`'s deferred tenancy system carries **no standing
exposure while unbuilt** — a multi-tenant descriptor/template/CONTRACT system nobody needs yet
costs nothing sitting unbuilt. This ruling's deferred item, by contrast, would be **3 packages
ACTIVELY importing brand-specific code inside a repo the operator explicitly asked to be
risk-free from exactly that** — every day the cleanup is pending is a day the stated goal (no risk
of brand work affecting the engine) is not actually true, not merely a feature not yet built. That
is a materially different cost profile, and it is why this ruling requires the burndown to be part
of the same closing gate rather than a tracked-but-non-blocking follow-up the way `RULING-090`
correctly allowed for its own, differently-shaped fork.

**(c) The shared-character-component question is not reopened; it is `RULING-091 §3a` applied a
third time.** The zeroemployeeorg repo and `profrod-site` both vendor what they need from
ducktyper's character-component mechanism using the already-ruled pattern — provenance header,
drift gate, freeze-time neutrality — never a live import, never a fourth-repo-in-disguise shared
package. `RULING-091 §4`'s named-but-deliberately-uncharted "DEP-LINT neutrality assertion for a
live shared dependency" mechanism class stays uncharted here too — nothing in this ruling's own
coordination plan for (a) may require or informally grow into a live shared package between the
split repos. If either brand site's own vendor pattern is not yet actually live (Amendment A1
named `sa-site`'s as still owed as of 2026-07-29), verify and close that gap as part of this
ruling's own execution, not as a separately-discovered surprise.

**(d) Real render verification, not gate-green alone, closes this ruling.** Per the
`SEAM-2-Swap2-Pixel-Verdict-FAIL` lesson recorded in this project's own history — a brand-token
conversion passed every automated gate and still failed the operator's real eye-verdict on the
rendered output — and the separate "nameplate leak" lesson that single-brand testing cannot prove
brand-blindness, this ruling's conformance requires BOTH brands (sovereignagents/zeroemployeeorg
and profrodai) to be exercised through a real render, in a properly font/asset-linked environment,
and eye-judged, before the split is declared done. Green CI on its own does not close this ruling.

## 2 — what this does not decide

The exact administrative mechanics (GitHub org/repo naming for the new zeroemployeeorg repo,
whether it forks/reskins an existing template the way `profrod-site` did from `apps/web`, or is
built fresh) are execution-time calls for whichever stream(s) this ruling's charter dispatches,
not fixed here. Whether the concurrent streams in (a) are one Master's dispatch of two sub-streams
or two genuinely separate Master seats coordinating is Master's ordinary dispatch call. Whether
`RULING-091 §3a`'s revisit trigger (now technically fired, per §0 above) should actually be acted
on — i.e., whether shared mechanism should eventually move into the engine via the descriptor
work as that ruling's own long-term-home language anticipates — is explicitly NOT decided here;
that is `RULING-091`'s own question to revisit if and when its authors choose to, not something
this ruling's mere existence silently triggers.

## 3 — SEQUENCING HOLD (amendment, 2026-08-18)

The operator gave an explicit validation order spanning this ruling and the concurrent
covers work (RULING-294): **covers land and get a real operator eye-verdict FIRST** (both
the slot-system format-grammar extension per RULING-294's own follow-on amendment, and a
render sweep across fixtures/episodes wide enough to judge at scale), **THEN** the full
episode re-render sweep runs, **THEN** the physical 3-repo split executes. Explicit
reasoning captured live: doing the split while the cover system is still actively changing
adds real risk (files moving across repo boundaries while their content is mid-revision) for
no benefit, since nothing about the split makes the cover work faster or better.

**This ruling's own approach-C authorization (§1) is UNCHANGED and still binding** — this
amendment holds the START of execution, not the decision. Chartering/dispatch-prep work
(the "what exactly moves where" administrative planning §2 already left open) MAY proceed
now if useful, but no worktree-moving, no repo-creation, no content-migration commits land
until Master confirms the covers gate (RULING-294's own acceptance criteria, judged by the
operator on real rendered output) has actually passed. Also folds in the operator's
separate, real instruction that profrodai needs dedicated outro animations and chrome —
that work is real and chartered but ALSO held behind the same covers-first gate, since it
is brand-surface work of the same class (visual output the operator needs to see and judge)
and the operator's own sequencing language covered it in the same breath as the repo split.

— ducktyper Master (AGENT, RULING-206), 2026-08-18
