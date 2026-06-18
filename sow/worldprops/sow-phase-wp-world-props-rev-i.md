# SOW — Phase WP: World Props & Scene System (Rev I — the cut-2b recon, for master's ruling)

> **cut-2b is sequenced (master's Call 3), shape unruled.** master leaned *unify-furniture-into-the-
> same-`y`-depth*, to rule when cut-2b's recon landed. The recon has landed, read against the
> confirmed WP worktree — and it **inverts the lean**: furniture is slot-positioned, not
> `y`-positioned, so "unify" is not a reuse of `placeAnchored`'s model but a real refactor, while
> retire-to-flat is the small grep-safe cut. This brief convicts that in current bytes and asks
> master to rule the shape. No furniture byte moves until then.

**Worktree:** `sovereignagents-wp/` · **Branch:** `feat/wp-world-props` (cut-2 + tune committed,
ahead 4, unpushed) · **Recon:** read-only, identity-gated.

---

## 1. The decider (#4): furniture is SLOT-positioned, props are Y-positioned — two different models

A furniture item declares its place as a **grid keyword**, not a coordinate:

- Schema: `position: FurniturePosition` — a 9-cell grid (`"bottom-left"`, `"top-right"`,
  `"center"`, `"bottom"`…), `constants.ts:288`, the *same vocabulary characters use*.
- Dispatcher: `POSITION_STYLE[item.position]` → a CSS box (`position:absolute` + `top/left/...`),
  then the depth `transform` layered on (`FurnitureDispatcher.tsx:195, 217–218`).
- **There is no `floorY` and no `y` coordinate in the furniture placement path.** Every `y:` in the
  furniture tree is *internal SVG drawing* — Dashboard's sparkline points, StickyNotes' note
  offsets, FramedPosters' wall-jitter — never placement (4d).

Contrast `placeAnchored`: numeric `y` on a `floorY` line, depth from the prop's drawn scale, the
whole cut-2 mechanism keyed on `y`. **So props and furniture run two genuinely different
positioning systems: a numeric floor line vs a grid slot.**

**Consequence for the ruling:** "unify furniture into the same `y`-keyed depth as props" is **not a
reuse — it's an invention.** Furniture has no `y` to spread; unify would require giving furniture a
numeric floor/`y` it doesn't have — inventing a slot→`y` projection or rebuilding furniture
placement onto `buildScene`'s coordinate model — touching the schema, the dispatcher, and authored
items. That is a real refactor, not the small cleanup cut-2b was scoped as. The recon inverts the
prior lean: **unify is the big cut; retire-to-flat is the small one.**

---

## 2. Reachability (#1): live across 8 fixtures, but still fixtures-only

`activeFurniture = activeMoment?.furniture ?? []` (`EpisodeComposition.tsx:97`) — **any** moment can
carry furniture, fed straight to `<FurnitureDispatcher>` (:124). **8 episode files author furniture**
(901 coverage **plus 903–909**), not the single dead 901 track I'd assumed. So the depth path is
exercised broadly across the fixture suite. No evidence of a *shipping content* episode using it yet
— it's fixtures-only — but it is not a one-fixture dead path. Retiring its depth changes how those 8
fixtures render furniture (flat instead of slot-depth CSS); each wants a glance, none is a shipping
episode.

---

## 3. The depth path (#2) + orphan cascade (#3): exactly as predicted, grep-clean

The block to retire (`FurnitureDispatcher.tsx:200–204, 218`):
`const depth = slotDepth(item.position)` → `const dt = depthTransform(depth)` → a CSS
`scale(dt.scale) translateY(-dt.yOffsetPct%)` applied to the furniture div. Self-contained in this
one file; no cross-program consumer (confirmed cut-2's grep, re-confirmed here).

`slotDepth` orphaning: its **only** non-test consumer repo-wide is this single call (3a). Retiring
the path orphans `slotDepth` (`depthTransform.ts:51–56`) **and** its 6-line unit test
(`depthTransform.test.ts:36–42`) — the cleanup tail. `depthTransform` itself **stays** (cut-1's
render adapter consumes it), so only `slotDepth` cascades. Grep-clean, WP-internal.

---

## 4. The shape, honestly framed — and why the recon inverts the lean

| | **Retire-to-flat** | **Unify into `y`-depth** |
|---|---|---|
| Scope | delete depth block + orphaned `slotDepth`/test | invent furniture `y`/floor, rewire placement onto buildScene's model |
| Files | 1 dispatcher + 1 helper + 1 test | schema + dispatcher + every authored item |
| Cut-2b as scoped? | yes — small, grep-safe | no — a real refactor |
| Cost | loses furniture's slot-depth CSS (fixtures render flatter) | furniture + props share one depth pipeline (S5 single-source) |
| Risk | low; 8 fixtures lose a subtle CSS depth | high; touches the furniture authoring contract |

The unify *end-state* is still the nicer architecture (one depth pipeline, S5). But the recon shows
the **path** there is a positioning-model refactor, not the small reuse the lean assumed — because
furniture has no `y` and props are `y`-only. master's "read whether unifying is a clean reuse or a
tangle" — **it's a tangle**: the two models don't share a coordinate.

**A third option the recon surfaces, which may be what master actually wants:** *defer.* The
furniture depth path is not broken and not shipping — it's a working slot-depth CSS on 8 fixtures.
cut-2 already delivered the real depth win (props, the live path). Retiring furniture's depth buys a
small cleanup (orphan `slotDepth`) at the cost of flattening 8 fixtures; unifying buys the clean
pipeline at the cost of a furniture-placement refactor. Neither is urgent now that props read with
depth. Deferring cut-2b until a shipping episode actually authors furniture keeps the working path,
avoids a refactor with no current payoff, and lets unify be designed properly when there's a real
consumer to design against.

---

## 5. Master's call requested

Rule cut-2b's shape, now that the model conflict is convicted:

1. **Retire-to-flat** — the small grep-safe cut: delete the dispatcher depth block, remove orphaned
   `slotDepth` + its test; furniture renders flat on the 8 fixtures. (WP can deliver immediately,
   cut-2-style: explicit paths, fixture re-render to confirm.)
2. **Unify into `y`-depth** — the refactor: give furniture a numeric floor and route it through
   buildScene's depth model. (Needs its own design pass; not a small cut. WP would write the design
   first, as with cut-2.)
3. **Defer** — leave the working slot-depth path; revisit when a shipping episode authors furniture.
   (WP closes cut-2 as the depth deliverable; `slotDepth` stays consumed; no furniture byte moves.)

WP's read, stated plainly so master can discount it: the recon makes **defer** the honest call —
retire-to-flat discards a working capability for a marginal cleanup, and unify is a refactor with no
shipping consumer to justify it yet. But the architecture argument for unify is real, and it's
master's pipeline call, not WP's. Ruling needed before any furniture byte moves.

---

## 6. Ledger

WP-00…03 ✅ → 04a Part A/B ✅ → **04a-depth cut-1 ✅** (render-adapter prop depth, grounded-gated) →
**cut-2 ✅** (anchored `y`-spread, draw-neutral; `BAND_RISE=155`, committed unpushed; operator notes
~170 the eventual target — a one-commit tune away) → **cut-2b (Rev I — shape unruled; recon
inverts the unify lean; retire/unify/defer for master)** → WP-04a-slice (living-as-atmosphere) →
WP-04b (art pass, haze + knob tuning incl. the pending ~170). WP-05 (PixiJS) out of scope.
