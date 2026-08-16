---
sow: props
project: ducktyper
rev: a
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: 6797d211
last_head_work_repo: 65e5f31e
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'PROP_ASSETS: Record<string, PropAssetEntry> = {}' packages/assets/src/props/PropsRegistry.ts (ducktyper repo, work_repo, on origin/main HEAD) -> hit, registry still empty as PROPS-SOW-2 left it, even though ducktyper@e9e1c781 was merged to origin/main via c0b636f4 on 2026-08-16 (git merge-base --is-ancestor e9e1c781 origin/main confirmed)"
    gate: "none - recon citation re-grep, not a project verify gate"
---

# RECON — props (RULING-241 chain-archaeology program)

**This stream is NOT dark.** `zeo --locate props` shows it board-visible at `n:2 rev:a
status:BLOCKED`. This RECON is read-only fact-finding over the existing chain — no stub is
filed, no status is changed, per the archaeology Master's variant instructions for
already-visible streams.

## Birth order — 2 files, both read to EOF this session; count matches disk

`ls projects/ducktyper/sow/props/` returns exactly 2 files before this filing:
`PROPS-SOW-1-category-and-data-surfaces-charter.md` and
`PROPS-SOW-2-ruling101-receipt-and-empty-registry-seam.md`. Both carry explicit `n:`/`rev:`
frontmatter (schema-era, RULING-098 genre-check not needed) and an explicit `supersedes:` chain
(SOW-2 `supersedes: 1`), so birth order is unambiguous from the frontmatter alone — no
filename-vs-git-history reconciliation was required. **N=2.**

`zeo --inbox props`: 2 documents, all readable, 0 truly open, 1 answered-by-ruling (`SOW-1 <-
RULING-101, 2026-08-03`), 0 resolved, 0 by-supersession. `learnings/props/` does not exist
(checked, absent).

## 3a — The DoD as first stated, and what the last rev claims

**First stated**, `PROPS-SOW-1-category-and-data-surfaces-charter.md:41-43`: "Your DoD: a
`props` category exists, TARS + zeppelin render with data in their declared region, and the
existing SVG backdrops have a home — BUT the category-creation and the backdrop-migration are
RULING-gated." Two of the three ruling-gated questions (create the category; confirm props are
a peer of characters) were resolved by `RULING-101` (`:22-129` of SOW-1's own §6-§7 ask,
answered per SOW-2 §1 below).

**Last rev's claim** (`PROPS-SOW-2-ruling101-receipt-and-empty-registry-seam.md`, `status:
BLOCKED`): the DoD is explicitly NOT met. The registry seam landed but is **empty by
construction** (ledger claim `props-registry-seam-landed-empty-by-construction`, `:33-45`); the
`<Prop>` render component was **deliberately not built** (`:168-171`, "Building it with no real
art to point it at... would be exactly the PRESENT_BEHAVIOR_UNVERIFIED / HOLLOW risk"); and
neither TARS nor zeppelin renders anything because the source art "does not exist anywhere
reachable" (`:98-125`, exhaustive negative recon across every branch, the sow_repo, `mdfind`
across the authoring machine, and `SA_MEDIA_ROOT`). The chain's own `done_when:` gate
(`:204`) — real prop art on disk, >=1 real yaml authored, `@sa/comic-primitives` tests green —
is stated but **not satisfied** by anything in the chain.

**External corroboration, same-day, this session:** `ducktyper@e9e1c781` (the commit SOW-2's
SHIPPED claim cites) was merged into `origin/main` via `c0b636f4` "Merge origin/feat/props:
props category infrastructure (RULING-101)" dated 2026-08-16 (`git merge-base --is-ancestor
e9e1c781 origin/main` confirms ancestry). `packages/assets/src/props/PropsRegistry.ts` on
`origin/main` HEAD still reads `export const PROP_ASSETS: Record<string, PropAssetEntry> =
{};` — the merge landed the empty scaffold exactly as SOW-2 left it; it did not (and could not)
resolve the missing-art block. The chain's BLOCKED status is therefore still accurate as of
this session — merged infrastructure, still no art, still nothing rendering.

## 3b — Ideas raised and dropped

- **The two provisional `dataRegion` rectangles**, `PROPS-SOW-1-category-and-data-surfaces-charter.md:102-103`:
  `tars.yaml (vertical): { x: 0.51, y: 0.45, w: 0.36, h: 0.60 }` and `zeppelin.yaml
  (horizontal): { x: 0.49, y: 0.71, w: 0.53, h: 0.24 }`, operator-measured via macOS screen
  capture, explicitly marked "provisional... FREEZE only after render-nudge" (`:96-100`).
  Grepped SOW-2 for every one of these eight numbers (`0.51`, `0.45`, `0.36`, `0.60`, `0.49`,
  `0.71`, `0.53`, `0.24`) — zero hits anywhere in the file. **Last appears:** SOW-1:102-103.
  **Vanishes:** SOW-2 (whole file, confirmed absent). **Why:** SOW-2 §2 explains the art these
  regions were measured against was never found, so freezing them was impossible this session
  (`:98-125`) — not abandoned as an idea, but the concrete numbers are not carried forward
  anywhere machine-readable; a future stream resuming from SOW-2 alone (without re-reading
  SOW-1) would not know these operator-measured starting values ever existed.
- **The worked `tars.yaml` example** (full skeleton with `id`, `kind`, `role`, `art`,
  `orientation`, `dataRegion`, `region_frozen_against_art_sha` placeholder — SOW-1:107-115) is
  not reproduced verbatim in SOW-2; it is referenced by pointer only ("documents the per-id
  yaml contract from `PROPS-SOW-1` §3/§5", SOW-2:160-163) via a new
  `content/definitions/props/README.md`. Not dropped — carried forward by reference — but the
  concrete example itself lives only in SOW-1.

## 3c — Claims asserted without a check

- SOW-2's SHIPPED claim `props-registry-seam-landed-empty-by-construction`
  (`:33-45`) is backed by `npm run typecheck` + `npm run lint:ci` + `npm run test` scoped to
  touched packages — real runnable checks, not presence-only. But the SOW's own §5
  (`:173-187`) discloses that the project's mandated full gate, `make verify`/`make doctor`
  (CLAUDE.md §6a), **could not run to completion** in that session's environment: neither
  worktree had a real `.env` (only `.env.example` existed anywhere on the machine), so
  `make doctor`'s font-vault check failed on a missing `SA_MEDIA_ROOT`, and authoring a `.env`
  to work around it was attempted and mechanically denied. The SHIPPED claim is therefore
  backed by a **narrower-than-mandated** substitute gate (component typecheck/lint/test, not
  the repo's own `make verify`) — self-disclosed, not hidden, but the mandated gate itself was
  never actually run against this change.
- SOW-1's two FINDING claims (`:22-29`) both carry non-empty, descriptive `check:` fields
  (measured SVG dimensions and aspect ratios) — no bare/unchecked claim there.

## 3d — Open questions answered in prose

- **Question** (implicit in SOW-1 §6, `:117-121`): does the newly-discovered
  `worldProps.tsx`/`sceneEngine.ts` "world-prop" concept (procedural scene-decoration
  components, unrelated to id-addressable art props) collide with the identifiers `RULING-101`
  authorized, and does that collision require a fresh ruling-request? **Answered in prose**,
  SOW-2:127-139: "no identifier collides... this is therefore recorded as a vocabulary-adjacency
  finding for Master's awareness, **not** raised as a fork requiring a ruling-request." This is
  a self-made escalation judgment (per CLAUDE.md §7, ESCALATE is the default for an ambiguous
  cross-scope naming question) resolved unilaterally within the SOW rather than routed to
  Master — recorded here as a prose-only answer, not verified independently by this recon
  beyond confirming (by reading `RULING-101` in full) that none of its four named identifiers
  (`content/definitions/props/`, `PROP_ASSETS`, `resolveProp`, `<Prop>`) appears in the
  `worldProps.tsx` export list as described.
- **Question**: did `RULING-101` fully answer `PROPS-SOW-1` §7's three asks (A/B/C)? SOW-2 §1
  (`:80-96`) answers this in prose with a direct clause-by-clause mapping (A -> RULING-101 s1,
  B -> s2, C -> s3) and concludes "no gap to report on that axis." This recon independently
  re-read `RULING-101` in full and confirms the mapping is accurate: s1 (`RULING-101:22-36`)
  answers (A) with the exact identifiers SOW-1 §3 proposed; s2 (`:38-46`) answers (B) and adds
  the migration-note requirement; s3 (`:48-57`) answers (C) via the `RULING-086`
  `profrod`/`humanrod` precedent. The prose claim checks out against the ruling's bytes.

## 3e — Blocked / held / deferred to a ruling

- `PROPS-SOW-1` was filed `status: RULING-REQUESTED` on 2026-07-24 (`:6-10`), asking Master to
  rule three things (§7, `:126-129`). `RULING-101-props-are-a-peer-category.md` landed
  2026-08-03 (`RULING-101:9`) and answers all three (3d above). `zeo --inbox props` confirms **0
  truly open** — nothing in this chain awaits an unanswered ruling.
- `RULING-101` s6 (`RULING-101:81-85`) explicitly **declines to decide** four items and defers
  them to "a separate seam and its own memo when the stream reaches it": the actual `dataRegion`
  values, migration order, whether `orientation` stays a field or derives from the art, and any
  data-BINDING contract (how a data-surface learns what to display). None of these has been
  taken up in any SOW since — SOW-2 is the chain's last word and does not revisit them.
- `RULING-101`'s own `conformance:` clause (`RULING-101:14`) states: "the props stream's next
  filing records the two FROZEN dataRegions with their art shas and cites this ruling." SOW-2
  *cites* the ruling (throughout §1) but does **not** record two frozen `dataRegion`s — it
  explains why it could not (§2, missing art) rather than silently skipping the conformance
  clause. This is a stated, not silent, non-conformance.
- SOW-2's own §6 (`:189-204`) states the chain is BLOCKED on the **operator** supplying (a) the
  TARS/zeppelin raster art, and (b) either the pre-existing SVG backdrops or confirmation they
  do not exist. Its `CHANNEL AUDIT` (`:206-209`) is explicit that this is **not** a Master
  question: "No new ruling-request opened... the missing art in §2 is an operator-supply gap,
  not a Master question." Consistent with `--inbox` showing 0 open ruling-requests: the block is
  external (an artifact-supply gap), not governance.
