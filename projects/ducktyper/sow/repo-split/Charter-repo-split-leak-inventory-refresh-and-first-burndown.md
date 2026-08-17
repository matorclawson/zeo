---
sow: repo-split
project: ducktyper
rev: charter
n: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: ACTIVE
lifecycle: WORKING
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "RULING-291-three-repo-split-concurrent-burndown-and-vendor-pattern.md sec1(a)"
landing_commit: self
done_when: "a fresh, real, current (not the 5-week-stale SEAM-2 inventory) grep-based leak
  inventory exists for all 6 originally-identified engine packages
  (office-hours-scenes/comic-primitives/image/comic-slides/render-remotion/comic-episodes)
  plus any other package the fresh grep surfaces that was not in the original list; at least
  one real, complete conversion ships (office-hours-scenes, already flagged by the original
  inventory as cheap/mechanical -- pure base-vocabulary usage needing no new schema slice)
  with zero remaining @sa/brand imports in that package, verified by grep and by a real
  render exercising it; the unmerged arch-sep/54-capability-manifest-layer2 branch (commit
  8f35b930) is evaluated for merge -- either merged if it is real, gate-clean, useful
  infrastructure for verifying descriptor completeness across brands, or a documented reason
  it is not merged yet; image's pillarMaps data-vs-logic fork (flagged unresolved in the
  original inventory) is at minimum given a real, evidenced recommendation in this charter's
  closing SOW, even if the conversion itself is sequenced as a separate follow-up given its
  real complexity; all 4 standard gates green"
restaufwand: 0
genre: charter
---

# Charter — refresh the leak inventory, ship the first real burndown, evaluate ready infrastructure

## 0 — provenance

`RULING-291 §1(a)` requires the engine-side leak burndown to proceed concurrently with the
physical repo split, converging on one combined DoD (real separation AND zero `@sa/brand`
imports in engine packages). This charter is the FIRST dispatchable piece of that concurrent
work — the safely-scoped, well-evidenced part that does not require the harder open questions
(new-repo creation mechanics, the actual content migration, `image`'s unresolved architecture
fork) to be solved first. `REPO-SPLIT-DESIGN-01` and `RULING-291 §0` name the real prior state:
only 2 of 6 originally-inventoried packages were ever converted (`comic-slides`,
`comic-primitives`), the inventory itself (`SEAM-2-Leak-Inventory-Rev1.md`) is over 5 weeks
stale and should not be trusted for exact counts, and real, useful, unmerged infrastructure
(`arch-sep/54-capability-manifest-layer2`) is sitting ready.

## 1 — what this authorizes

**(a) Refresh the leak inventory for real, current data.** Re-run the equivalent of
`grep -rnE "@sa/brand[\"'/]" packages/*/src --include="*.ts" --include="*.tsx" | grep -v
"@sa/brand-descriptor"` (or better, if the implementing stream finds a more precise method)
across ALL packages, not just the original 6 — the codebase has grown since 2026-07-09 and a
fresh sweep may surface packages the original inventory never saw. Produce a real, current,
file:line-level punch list as this charter's own closing SOW artifact.

**(b) Ship office-hours-scenes' full conversion.** The original inventory flagged this package
(23 `@sa/brand` import lines) as pure base-vocabulary usage needing no new descriptor schema
slice — the cheapest real conversion available. Convert it fully: zero remaining `@sa/brand`
imports, verified by grep AND by a real render exercising the package's own rendered output
(per `RULING-291 §1(d)`'s real-render-verification requirement — gate-green alone does not
satisfy this charter).

**(c) Evaluate `arch-sep/54-capability-manifest-layer2` for merge.** This branch (commit
`8f35b930`) ships a capability-manifest CLI reporting which brand descriptors are missing which
capability keys before render-time — directly useful for verifying descriptor completeness
across the eventual split brands. Check it out, gate it for real (rebase onto current main,
4 gates), and either merge it via the standard ritual if it holds up, or document precisely why
it does not (stale, conflicts with intervening work, etc.) rather than silently ignoring
ready infrastructure.

**(d) A real, evidenced recommendation on `image`'s `pillarMaps` fork.** The original inventory
flagged `image`'s `pillarMaps`/`resolvePillarVisuals` as a genuine data-vs-logic architecture
question, never resolved. This charter does not require solving it — but does require reading
the actual current code, understanding the real fork precisely (what would "data" vs. "logic"
concretely mean for this specific mechanism), and recording a real, evidenced recommendation
(even if the recommendation is "this needs its own design-genre filing, here is why") so the
next stream picking up `image`'s own conversion does not start from zero.

## 2 — what this does not authorize

- No new repo creation, no content migration (`content/episodes/`, `content/protocols/` stay
  in ducktyper for now) — that is separate, larger work under this same `repo-split` SOW chain,
  chartered separately once this charter's own findings (the refreshed inventory, in
  particular) inform how that work should be scoped.
- No conversion of `render-remotion` or `image` themselves — `render-remotion`'s own 7 import
  lines and `image`'s 11 (minus whatever the `pillarMaps` fork resolves to) are real work,
  correctly left to a follow-up charter once (d)'s recommendation exists to scope it against.
- No vendor-pattern implementation (`make check-vendor`, provenance headers) for
  `zeroemployeeorg`/`profrod-site` — that requires the new repo(s) to exist first, out of this
  charter's scope.
- No change to the covers, speech-bubble, or motion-residual-tuning work — separate,
  already-scoped lanes this session.

## 3 — governance

File the closing SOW under `projects/ducktyper/sow/repo-split/`, next sequence number (check
the listing first — this charter is n:1). Cite this charter and `RULING-291` as authorization.
`commit:` stays PLACEHOLDER_COMMIT / not-yet-merged until a Master lands it via the standard
merge ritual.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
