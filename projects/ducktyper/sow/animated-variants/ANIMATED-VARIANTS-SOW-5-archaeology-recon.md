---
sow: animated-variants
project: ducktyper
rev: b
n: 5
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 4
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 3baf0be2
last_head_work_repo: 3baf0be2
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'never acquire an entry of its own' projects/ducktyper/ruling/RULING-114-a-second-map-already-existed.md -> hit at line 82; grep -rn 'lint\\|enforce' projects/ducktyper/sow/animated-variants/*.md matching PROFROD_STATIC_ASSETS -> empty (the binding constraint RULING-114 s3 names has no carried-forward check anywhere in this chain)"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — animated-variants stream chain archaeology (RULING-241)

**Scope note (variant):** this stream is already board-visible (`zeo --locate animated-variants`
shows `latest ANIMATED-VARIANTS-SOW-4-ruling115-receipt-and-three-defects-fixed.md, n:4 rev:a
status:HELD`; `zeo --board` confirms `ducktyper animated-variants 4 HELD 2026-08-07`). This is a
RECON-ONLY filing per the operating Master's variant instruction — no stub is filed, and this
recon does not alter the stream's status (still `HELD`, unchanged by this filing).

## 0. Corpus and true birth order

4 files, all read to EOF this session. Filenames and the visible restructure commit (`9ea53bc`,
2026-08-02, the `projects/` move) partially lie about order for SOW-1: a plain
`git log --diff-filter=A` on it surfaces only the restructure move as its "add," but
`git log --follow --diff-filter=A` recovers the true birth:

1. `ANIMATED-VARIANTS-SOW-1-frame-sequence.md` — true birth `c68aa10` (2026-07-26), "file
   ANIMATED-VARIANTS SOW-1 frame-sequence design build class 1 record taxonomy" (frontmatter's own
   `created: 2026-07-24` is two days earlier than the landing commit — an authoring/commit gap, not
   a contradiction).
2. `ANIMATED-VARIANTS-SOW-2-tagged-union-wired-second-mechanism-found.md` — `be96f0a` (2026-08-07).
3. `ANIMATED-VARIANTS-SOW-3-ruling114-receipt-and-s4-recon-delivered.md` — `4c37b35` (2026-08-07).
4. `ANIMATED-VARIANTS-SOW-4-ruling115-receipt-and-three-defects-fixed.md` — `69744b5` (2026-08-07).

Verified strict ancestry for the same-day trio (`git merge-base --is-ancestor`): `be96f0a` is an
ancestor of `4c37b35`, and `4c37b35` is an ancestor of `69744b5` — filename/n order and true birth
order agree for SOW-2/3/4; only SOW-1's superficial `git log` (without `--follow`) misleads.

`zeo --inbox animated-variants`: 4 documents, all readable, **0 truly open · 1
answered-by-ruling · 0 resolved · 0 by-supersession**. The one `ANSWERED-BY-RULING` line is
`SOW-1 <- RULING-102 (2026-08-03)`. SOW-2 and SOW-3's own ruling-requests are not separately
listed as open OR answered by the tool — each was closed by the *next* rev's citation
(SOW-3 §1 cites RULING-114; SOW-4 §1 cites RULING-115), which the tool appears to treat as
resolved-by-supersession-of-citation rather than a distinct inbox line. `learnings/animated-
variants/`: absent (`find learnings -iname '*animated-variants*'` → empty).

Three rulings bind this stream: `RULING-102` (2026-08-03, answers SOW-1 §7 — schema shape),
`RULING-114` (2026-08-07, answers SOW-2 §4 — holds the two-mechanism fork pending recon),
`RULING-115` (2026-08-07, answers SOW-3's delivered recon — dissolves the fork, rules three
defects fixable). All three read in full this session, cited below by section.

## 3a. DoD as first stated vs. what the last rev claims

**First-stated DoD** (`ANIMATED-VARIANTS-SOW-1-frame-sequence.md:42-43`, §0 "FOR THE LITTLE
CLAUDE"): *"the rope-jump variant plays its 5-frame loop in the render, driven by a schema that
expresses 'this variant is animated' — WITHOUT breaking the 60 static variants."* Two parts: (i)
a schema (ruled — see below) and (ii) **an actual render showing the loop play**, judged by
operator eyes (`SOW-1:92-94`, §5 step 5).

**What the last rev claims** (`ANIMATED-VARIANTS-SOW-4-ruling115-receipt-and-three-defects-
fixed.md`): the schema half is done — the tagged union shipped (SOW-2, `ducktyper@33bc3c64`) and
three defects blocking the *content-authored* path to rope-jump were fixed this rev (SOW-4 §2-4,
commits `4487c509`, `782da32d`, `f32c1dbc`). But **part (ii) of the original DoD — the actual
render, fps frozen by eye — has never happened in this chain's four revs**, and SOW-4 says so
explicitly at §5 (`SOW-4:227-231`, "STOPPED THERE... Still blocked, correctly... the rope-jump
`fps`/cadence freeze — do not freeze a cadence against a schema that is mid-change") and again at
§6 restaufwand item 3 (`SOW-4:242-244`, "`.env`/`SA_MEDIA_ROOT` provisioned on a renderable
machine, then the rope-jump fps freeze + operator render/eyes verdict (still correctly
blocked...)"). **Every one of the four revs states the same environment gap** — no
`.env`/`SA_MEDIA_ROOT` on any host this stream ran on (`SOW-2:107-108`, `SOW-3:242-243`,
`SOW-4:229-231`; three different `last_host` values across the chain — `ENG-UK-0006`,
`rodbot-desktop`, `matormini-01.local` — none renderable). **The chain's tail status is `HELD`,
and the original DoD's render half remains unmet at n:4.**

## 3b. Dropped ideas (raised in one rev, absent from every later rev)

**i. Option A, the parallel-map schema shape — raised in SOW-1, ruled against, never mentioned
again (expected, ruled, not silent).** `SOW-1:69-70` names `PROFROD_ANIMATIONS: {[K]: {frames,
fps, loop}}` as a live alternative to the tagged union. `grep -n "PARALLEL MAP\|PROFROD_ANIMATIONS"
ANIMATED-VARIANTS-SOW-{2,3,4}*.md` → zero hits in all three later revs. `RULING-102:21-24` rules
option B by name and the parallel map is not referenced again anywhere in the chain or the three
rulings. This is a *ruled* drop, not a silent one — recorded for completeness per method step 3b.

**ii. Animation classes 2 (region-overlay) and 3 (transform) — raised in SOW-1's taxonomy,
acknowledged once by RULING-102, then never mentioned again by the stream itself in any later
rev.** `SOW-1:46-55` records all three classes as a taxonomy with classes 2/3 explicitly "recorded
... NOT this SOW's work" pending a separate raster→SVG/Recraft pipeline project. `RULING-102:63-67`
(§4) confirms scope: *"Classes 2 (region-overlay) and 3 (transform) stay unbuilt and correctly
blocked on layered art."* `grep -n "region-overlay\|REGION-OVERLAY\|class 2\|class 3\|TRANSFORM"
ANIMATED-VARIANTS-SOW-{2,3,4}*.md` → **zero hits** in all three later stream revs. Last appears in
stream prose at `SOW-1:50-53`; vanishes after `RULING-102`'s §4 restates the block. No restaufwand
item in SOW-2 (`SOW-2:213-222`), SOW-3 (`SOW-3:246-260`), or SOW-4 (`SOW-4:233-244`) ever lists
"classes 2/3" or "raster→svg pipeline" as outstanding work — it simply drops off the stream's own
punch lists after RULING-102, even though RULING-102 §5 (`RULING-102:70-72`) explicitly left "the
shape of classes 2 and 3" as future, unbuilt work with "their own memo when layered art exists."
No later rev of this stream, nor either subsequent ruling (114, 115), re-raises it.

**iii. `PROFROD_STATIC_ASSETS`'s binding "never acquire an entry of its own" constraint —
ratified by ruling, never carried forward as a check.** `SOW-2:96-101` proposes the static-poster
projection and explicitly flags it "for Master to override, not silently authorized." `RULING-
114:76-82` (§3) accepts it with one binding constraint stated in the ruling's own words: *"It must
derive from `PROFROD_ASSETS` at all times and never acquire an entry of its own — the moment
someone can add a pose to one and not the other, it becomes precisely the second map `RULING-102`
§1 forbade."* `grep -n "PROFROD_STATIC_ASSETS"` across SOW-3/SOW-4 → two hits, both `SOW-3:84,173`,
neither restating or operationalizing the constraint as a check (a lint, a test, a CI assertion).
No later rev names how this invariant is verified going forward; it is accepted in RULING-114 and
never mentioned in SOW-4's discipline ledger or restaufwand at all.

## 3c. Claims asserted without a check

**The `PROFROD_STATIC_ASSETS` "pure projection, never a second registry" invariant (see 3b-iii)
is a binding rule with no runnable check anywhere in this chain.** `RULING-114:78-82` states the
rule in prose only; no `ledger[]` entry in SOW-2, SOW-3, or SOW-4 carries a claim naming this
invariant with a `check:` (e.g., a script asserting `Object.keys(PROFROD_STATIC_ASSETS)` is always
a pure map over `Object.keys(PROFROD_ASSETS)`). This is exactly the shape RULING-102's own §1
warned against for a *second map generally* — "a coverage boundary nobody checks" — now recreated
in miniature for the projection RULING-114 approved as the exception.

**`loop: 'pingpong'` — typed and shipped, never exercised by any check or render.** `SOW-2:79-80`
ships `AnimatedVariant`'s `loop: 'forward'|'pingpong'` field and `RemotionProfRod.tsx`'s
`resolveCel()` helper branches on it (`SOW-2:86-89`), but rope-jump — the only wired consumer — is
set to `loop:'forward'` only (`SOW-2:84`, "loop:'forward'"). `RULING-102:70-72` (§5) itself names
this: *"whether `pingpong` is ever used"* is explicitly something the ruling does NOT decide.
`SOW-3:199` repeats the observation ("pingpong is typed but... it's unproven/unused") but
**misattributes the citation** — it credits "RULING-114 s5," but the actual source is `RULING-
102:70` (§5); `RULING-114`'s own §5 (`RULING-114:126-131`) makes no mention of pingpong at all.
Re-grepped this session: `grep -n pingpong` on `RULING-114...md` → zero hits; on
`RULING-102...md` → two hits (lines 23, 70). A citation-integrity slip inside the chain, not a
misread of ground truth (the underlying claim — pingpong is unproven — is itself accurate).

## 3d. Open questions answered in prose

None found. `grep -n '?' ANIMATED-VARIANTS-SOW-{1,2,3,4}*.md` returns only rhetorical/code
fragments (`SOW-1:92`'s parenthetical "does it read as jumping, is fps right?" inside a VERDICT
step description; optional-chaining `?.`/nullish-coalescing `??` operators quoted from source code
in SOW-2/3/4). No file poses a genuine open question that a later rev in this chain answers in
prose — every real fork in this chain (schema shape, mechanism-A-vs-B, the three defects) is
routed through a formal `RULING-REQUESTED`/`resolved_by` cycle, never settled by unstructured prose
mid-chain.

## 3e. Blocked / held / deferred, and ruling status

**SOW-1 → RULING-102 (landed, answered cleanly).** `SOW-1:102-105` (§7) asks Master to rule the
schema shape (§4 A-vs-B) and confirm the renderer-stays-dumb principle. `RULING-102` (2026-08-03)
answers both directly (§1 rules B; §2 confirms `RULING-053`'s boundary). `SOW-2:59-72` (§1)
independently re-verifies this match at bytes and finds no gap. `zeo --inbox` confirms:
`ANSWERED-BY-RULING`.

**SOW-2 → RULING-114 (landed, HELD-pending-recon, not a final answer).** `SOW-2:171-194` (§4)
asks Master to choose among three options (A retire the actions system / B wire it to real art /
C something narrower) for the two-mechanism fork, explicitly declining to lean. `RULING-114`
(2026-08-07) does not choose; it **bans the silent fallback outright** (§2), **ratifies the landed
union + `PROFROD_STATIC_ASSETS` as a constrained projection** (§3), and **holds the merge fork**
(§4) pending four named recon items, naming why deciding on partial evidence would repeat the
error that produced the situation (`RULING-114:97-100`).

**SOW-3 → RULING-115 (landed, dissolves the fork).** `SOW-3:246-260` (§7) delivers all four
recon items RULING-114 asked for and restates the s4 hold. `RULING-115` (2026-08-07) rules the
fork was malformed — `action:` and `variant:` are different axes, not competitors (§2) —
carries `timingCurve`/`endBehaviour` forward into a future union extension (§3), and names three
defects as fixable regardless of the fork's outcome (§4). **Amendment A1** (same file,
`RULING-115:146-194`) further corrects the ruling's own §4(a) after the stream implementing it
found the named "existing guard" was dead code — self-documented as a "presence != behavior at
the reviewing seat" failure.

**SOW-4 → answers RULING-115's three named defects; the chain's own remaining ask sits
UN-formalized.** `SOW-4:44-56` fixes defects (a), (b), (c) per RULING-115 §5's sequence, each
proven by a run (§2-4). But `SOW-4:236-240` (§6 restaufwand item 2) states outstanding work of
its own: *"The union-extension design memo (RULING-115 §5(3)/§6) — a NEW ruling-request, not
built here."* **This request was never formally filed**: SOW-4's own frontmatter `status:` is
`HELD`, not `RULING-REQUESTED`, and `zeo --inbox animated-variants`'s OPEN section (re-run this
session) shows `(none)` — no live ruling-request is tracked for this stream at all, despite two
named outstanding asks in SOW-4's own restaufwand (§6 items 2 and 3: the design memo, and the
`.env`/render/fps-freeze checkpoint). **The chain sits `HELD` nine days (2026-08-07 → today,
2026-08-16) on an ask that exists only in prose, not as a tracked open ruling-request** — the
render/fps freeze remains blocked purely on environment (no `.env`/`SA_MEDIA_ROOT` on any host
this stream has run on, three different hosts across four revs), independent of any ruling.

## Self-check: every citation re-grepped

- `SOW-1:42-43`, `:69-70`, `:92-94`, `:102-105` — all present at stated line ranges (confirmed by
  the full-file read captured this session).
- `SOW-2:59-72`, `:79-101`, `:107-108`, `:171-194`, `:213-222` — all present as cited.
- `SOW-3:84,173`, `:199`, `:242-243`, `:246-260` — all present as cited.
- `SOW-4:44-56`, `:227-244` — all present as cited.
- `grep -n "PARALLEL MAP\|PROFROD_ANIMATIONS" ANIMATED-VARIANTS-SOW-{2,3,4}*.md` → empty (re-run
  this session).
- `grep -n "region-overlay\|REGION-OVERLAY\|class 2\|class 3\|TRANSFORM" ANIMATED-VARIANTS-SOW-
  {2,3,4}*.md` → empty (re-run this session).
- `grep -n "PROFROD_STATIC_ASSETS" ANIMATED-VARIANTS-SOW-{3,4}*.md` → two hits, both in SOW-3
  (lines 84, 173); confirmed no SOW-4 hit.
- `grep -n pingpong RULING-114-a-second-map-already-existed.md` → empty;
  `grep -n pingpong RULING-102-animated-variants-are-a-tagged-union.md` → lines 23, 70. Confirms
  the 3c misattribution finding.
- `RULING-102:21-24,63-67,70-72`; `RULING-114:76-82,97-100`; `RULING-115:146-194` — all present
  as cited, read in full this session.
- `zeo --locate animated-variants`, `zeo --board`, `zeo --inbox animated-variants` outputs quoted
  above are live tool output from this session, re-runnable.
