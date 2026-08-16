---
sow: T-6
project: ducktyper
rev: c
n: 3
schema_rev: 17
genre: sow
created: 2026-08-17
updated: 2026-08-17
supersedes: T-6-SOW-2-archaeology-stub.md
status: FINDING
lifecycle: RECON
requested_by: T-6-parent-agent
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: a10d0b0a
last_head_work_repo: a10d0b0a
done_when: "n/a - RECON, not a WORKING artifact"
restaufwand: 0
carry_forward:
  - "T-6-SOW-2's four carry-forward items (T14 IR-consolidation drop, projectService lint migration, normalize-stickers decision-not-made, and the authenticity/impersonation standing risk) are UNCHANGED by this recon and remain open — none were in this round's scope."
ledger:
  - claim: unknown-a-ssr-to-png-contract-pinned
    state: FINDING
    commit: self
    check: "Read packages/image/src/ssr/renderBrandPrimitive.ts in full (78 lines) → renderBrandPrimitive()/renderBrandComponent() SSR a React element to an SVG STRING via react-dom/server.renderToStaticMarkup; neither Playwright nor resvg is invoked by this module. The actual source-card SSR->PNG path does not call renderBrandPrimitive at all — it is packages/image/src/sourceCards/renderSourceCard.ts, which builds an SVG string directly (buildArxivCardSvg/buildXCardSvg, plain string templates, no React/SSR) and rasterises it via rasteriseSVG (packages/image/src/backgrounds/raster.ts, resvg-based, confirmed by packages/image/src/backgrounds/index.ts re-export) with pinned font files for determinism."
    gate: "none - recon citation, not a project verify gate"
  - claim: unknown-b-overlaycachekey-signature-pinned
    state: FINDING
    commit: self
    check: "grep -n -A9 'function overlayCacheKey' packages/episode-compiler/src/stages/04-resolve.ts:674-682 → sha256(kind|source|mode) UNCHANGED from T6-source-card-SOW.md §8's citation. Source-card overlays do NOT use this function: packages/episode-compiler/src/stages/04-resolve.ts:635-653 defines a separate sourceCardCacheKey(o) = sha256(source-card|<content-fields>|CARD_STYLE_VERSION), selected by a branch at 04-resolve.ts:717-720 (o.kind === source-card ? sourceCardCacheKey(...) : overlayCacheKey(...)). This is exactly the extension shape T6-source-card-SOW.md §5.4.1 proposed, already built, sitting beside the untouched original function rather than inside it."
    gate: "none - recon citation, not a project verify gate"
  - claim: sc-chain-already-shipped-on-main
    state: FINDING
    commit: self
    check: "git log --oneline --all | grep -i 'arxiv\\|source-card' on ducktyper HEAD a10d0b0a shows commit 41723def 'adding arxiv cards' (2026-06-03), a46784f1 'feat(episode-visuals): render deterministic source cards (T6 pivot)' (2026-06-05), 17f3f411 'adding the tweet card' (2026-06-03), and c3dfa3ea 'extract avatar resolver to @sa/image, inject into resolve-overlays' (2026-07-04), all ancestors of HEAD (git merge-base --is-ancestor 41723def HEAD => true). packages/image/src/sourceCards/{arxivCard,xCard,renderSourceCard,resolveAvatar,index}.ts all exist and export a working renderArxivCard/renderXCard pair. content/episodes/903-fixture-e2-paper-anchor.md is already migrated to source-card/arxiv + source-card/x beats (not the old paper-anchor screenshot fixture)."
    gate: "none - recon citation, not a project verify gate"
---

# RECON — T-6 source-card pivot: SC-1..SC-8 already shipped, both pending unknowns pinned

Per `T6-source-card-SOW.md` §7, this round pinned the two named unknowns against
current ducktyper bytes (HEAD `a10d0b0a`, 2026-08-16, branch `main`) before any
`SC-1` build. **Both unknowns are answered. Neither answer matches the SOW's own
framing of the question, and the finding that supersedes both: the entire SC-*
chain the SOW gates on this recon is already built, committed, and running on
`main` — this stream's own governance never tracked it.**

No building was done this round (explicit instruction; also moot — see below).
Read-only against `ducktyper`; no commits, no branches touched there. This SOW
filing is the only write, in `org`.

## 0 — the repo itself has moved

`T6-source-card-SOW.md:10` names the work repo `sovereignagents-platform`,
branch `feat/54-arxiv`. Current reality: `package.json:2` → `"name":
"ducktyper-studio"`, remote `git@github.com:zeroemployeeorg/ducktyper.git`,
current branch `main`. `feat/54-arxiv` does not exist as a branch (local or
remote) — its history is fully merged (`git log --oneline --all | grep
54-arxiv` shows ~20 `Merge ... into feat/54-arxiv` commits, all now ancestors
of `main`). This is cosmetic (a rename the org already tracks elsewhere) but
confirms the SOW's "Repo:" header is stale and any future doc in this chain
should stop citing it.

## (a) — the `@sa/image` SSR→PNG contract, pinned

**The SOW's own framing of this question no longer matches the shipped
mechanism.** §7a asked whether `ssr/renderBrandPrimitive` is Playwright- or
resvg-based. Read in full: `packages/image/src/ssr/renderBrandPrimitive.ts`
(78 lines). It does neither — `renderBrandPrimitive(element, opts)` and
`renderBrandComponent(Component, props, opts)` SSR a **pure `@sa/brand` SVG
React primitive to an SVG string** via `react-dom/server.renderToStaticMarkup`
(dynamically imported), with an optional `extractInner` to strip the outer
`<svg>` tag for composition. It returns a **string**, never a PNG buffer, and
it has nothing to do with Playwright or the cover-render path the SOW was
trying to infer from. This function exists for a different purpose (compositing
`@sa/brand` primitives like `Starburst`/`AtomicOrbital` into other SVG
documents) and is **not called anywhere in the source-card path**.

The actual SSR→PNG contract source cards use is
`packages/image/src/sourceCards/renderSourceCard.ts` (77 lines,
`renderArxivCard` / `renderXCard`, both exported from
`packages/image/src/sourceCards/index.ts`). The real pipeline:

1. `buildArxivCardSvg(fields)` / `buildXCardSvg(fields, opts)`
   (`packages/image/src/sourceCards/arxivCard.ts`,
   `packages/image/src/sourceCards/xCard.ts`) build an **SVG string directly**
   — plain string templates over the card fields, no React, no SSR step at
   all for the card markup itself.
2. `rasteriseSVG(svg, { format: "png", targetWidth, fontFiles,
   defaultFontFamily })` — imported from `../backgrounds/index.js`, defined in
   `packages/image/src/backgrounds/raster.ts` — turns that SVG into a PNG
   `RenderedImage`. `renderSourceCard.ts:6` states explicitly: "Resvg ignores
   embedded @font-face, hence the explicit font files," confirming this
   rasteriser **is resvg-based**, not Playwright. Fonts are pinned as local
   TTF files under `packages/image/assets/fonts/` (Source Serif 4 for arxiv,
   Inter for X — note: Inter, not the SOW's Space Grotesk mention, and the
   file's own comment says Inter "replaces the earlier Space Grotesk").
3. Output is a `RenderedImage` (PNG buffer + metadata, from `../types.js`),
   2x-supersampled at `DEFAULT_TARGET_WIDTH = 1640` for an 820px card.

**Consequence for §5.6's literal-color rule:** it still holds, but for a
different reason than the SOW gave. The SOW worried about Playwright CSS-var
resolution; the actual renderer is a hand-built SVG string with resvg
rasterization — there was never a CSS/DOM layer to resolve variables in, so
the components in `arxivCard.ts`/`xCard.ts` use literal hex colors as string
constants (confirmed: `RED = "#b31b1b"`, `INK`, `BORDER`, `WHITE` in
`arxivCard.ts:19-24`) by construction, not by following a documented
constraint.

**No Playwright dependency in this path at all.** `captureScreenshot` (the
Playwright-based live-capture function) still exists
(`packages/image/src/screenshots/capture.ts`) and is still used —by
`paper-anchor`, which was NOT retired (see §b/architecture-drift below) — but
the source-card render path never touches it.

## (b) — the `overlayCacheKey` / `04-resolve` signature, pinned

**This part of the design holds exactly as documented.**
`packages/episode-compiler/src/stages/04-resolve.ts:674-682`:

```ts
function overlayCacheKey(
  kind: ResolvedOverlay["kind"],
  source: string,
  mode: string | undefined,
): string {
  return createHash("sha256")
    .update(`${kind}|${source}|${mode ?? ""}`)
    .digest("hex");
}
```

Byte-identical to `T6-source-card-SOW.md:397-399`'s citation. **Unchanged**
since the last recon this chain recorded.

The content-hash extension §5.4.1 proposed is **already built**, sitting
beside (not inside) the original function, exactly the "extend, don't fork"
shape the SOW asked for:

- `04-resolve.ts:611-621` defines `SourceCardContent` and a module comment:
  "Bump when the `@sa/image` source-card visual design changes, to invalidate
  cached source-card PNGs."
- `04-resolve.ts:638-653` — `sourceCardCacheKey(o: SourceCardContent)` hashes
  `` `source-card|${parts}|${CARD_STYLE_VERSION}` `` where `parts` is the
  stable-stringified content fields. This is precisely the
  `overlayCacheKey(source-card) = sha256("source-card|" + outlet + "|" +
  stableStringify(contentFields) + "|" + CARD_STYLE_VERSION)` the SOW proposed
  at line 258-261, now real code, not a proposal.
- `04-resolve.ts:711-730` (`resolveOverlays`) branches per overlay:
  `o.kind === "source-card" ? sourceCardCacheKey(o) : overlayCacheKey(o.kind,
  o.source, mode)` (line 717-720), then always sets `resolvedPath =
  anchors/${cacheKey}.png` (line 726) — the `resolvedPath` computation itself
  is untouched, confirming the SOW's "same anchors/<cacheKey>.png convention"
  assumption also holds.

**One drift inside an otherwise-confirmed answer:** `episode-ir/src/constants.ts:307`
— `SCHEMA_VERSION` is **8**, not the SOW's cited "currently 4" (`§8` line 387)
and not the "4→5" bump the SOW proposed for this exact change (`§5.2` line
219). It has been bumped repeatedly since for unrelated work (the inline
comment: `"T10-auto-variety: +ResolvedBackground.seed (was 7)"`) — one of
those intervening bumps was almost certainly the source-card `overlayKind`
addition itself, now absorbed into a much later version number. This is not a
blocker (the version is a monotonic invalidation counter, not a pinned
constant anything downstream depends on by value) but it means §8's "binding
as-built contracts" table is stale on this one line.

## Architecture drift beyond the two named unknowns

The SOW's own proposal at §5.2 was tentative on one point: "`paper-anchor` may
be dropped from the IR enum... **confirm during SC-1** whether to keep
`paper-anchor` in the IR enum for a softer migration or collapse it." The
as-built answer is now settled, and it is the "keep both, don't collapse"
branch, going further than a soft migration:

- `packages/episode-ir/src/schema.ts:1093` — `overlayKind: z.enum(["paper-anchor",
  "sticker-image", "source-card"])`. All three are live, first-class,
  co-equal `overlayKind` values — not an alias.
- `packages/episode-compiler/src/stages/resolve-overlays.ts:260-261` —
  `materializeOverlay` branches three ways: `paper-anchor` still goes through
  `capturePaperAnchor` (a **live Playwright screenshot** of
  `arxiv.org/abs/<id>`, `resolve-overlays.ts:231-248`, `PAPER_ANCHOR_FULL_PAGE
  = true` unchanged), `source-card` goes through `renderSourceCardOverlay`
  (the render path above), `sticker-image` is unchanged (pre-normalized
  asset, fail-loud if absent).
- `packages/episode-compiler/src/errors.ts:107,271-275` — **`E251`
  (`overlay-firstpage-unavailable`) is still registered and active**, not
  retired as `T6-source-card-SOW.md:39-40,232-234,311` explicitly planned
  ("the entire deferred PDF-raster decision... are retired... No poppler, no
  pdfium"). The live-capture path and its `first-page` gate were never torn
  out; source-card was added alongside it, not in place of it.
- `content-collections.ts:637-679` — `OverlayAuthoringSchema` is a
  3-member discriminated union (`PaperAnchorAuthoringSchema` +
  `StickerImageAuthoringSchema` + `SourceCardAuthoringSchema`), not the
  2-member union with a `paper-anchor`→`arxiv` normalization alias the SOW's
  §5.1 described. Authors choosing `kind: paper-anchor` still get the live
  screenshot path; nothing routes them into `source-card`.

Net: the operator's original complaint (§0 of the SOW — the arXiv screenshot
is an unreadable dud on a 9×16 frame) is fixed by giving authors a *second,
better* primitive to opt into, not by fixing or retiring the first one. The
903 fixture (now titled "Fixture — Source Card (overlay render smoke test)")
uses `source-card` exclusively — but the `paper-anchor` kind, its live capture,
and `E251` all remain reachable, live code paths in the repo today.

Additionally, the X-card outgrew the SOW's own locked decision #6 ("light mode
only, no avatars"): `packages/image/src/sourceCards/xCard.ts:28-30` accepts
`theme?: "light" | "dark"` and `verified?: boolean`; `avatar` resolution is a
whole extracted subsystem (`packages/image/src/sourceCards/resolveAvatar.ts`,
`resolve-overlays.ts:71-88`'s `ResolveAvatarFn`, injected the same DI pattern
as `capture`). The 903 fixture's `tweet-x-03` beat exercises all three
(`theme: dark`, `verified: true`, `avatar: karpathy`) with an inline comment
`# <- exercise SC-8` — i.e. an `SC-8` tarball happened, is referenced by name
in-repo, and appears nowhere in `T6-source-card-SOW.md`'s SC-1..SC-5 chain or
any later document this stream's own SOW chain tracked.

## Timeline reconstruction (why this stream's governance missed it)

```
git log --format="%h %ad %s" --date=short -- packages/image/src/sourceCards/
```

- `2026-06-03` `17f3f411` "adding the tweet card"
- `2026-06-03` `41723def` "adding arxiv cards" (content-collections.ts,
  02-validate.ts, 04-resolve.ts, episode-ir constants.ts/schema.ts, errors.ts
  — the SC-1 schema-layer scope, by file list)
- `2026-06-05` `a46784f1` "feat(episode-visuals): render deterministic source
  cards (T6 pivot)"
- `2026-06-07` `1f3f1400`/`666be850` "adding narrated code blocks and also
  separating episode-compiler" (touches the same dir incidentally)
- `2026-07-04` `c3dfa3ea` "extract avatar resolver to @sa/image, inject into
  resolve-overlays" (the SC-8 avatar work)

`T6-source-card-SOW.md`'s own embedded timestamp (`T6-fix` apply,
`2026-06-03T15:05:51Z`) sits **between** `17f3f411` and `41723def` on the same
calendar day — the pivot SOW was being written at almost the exact moment the
first SC-* commits landed. The chain's own archaeology (`T-6-SOW-1`) correctly
found no ruling, no `learnings/T-6/` dir, and zero board visibility for this
stream (pre-schema throughout) — this is consistent with what git shows: the
build happened, but never went through this stream's SOW/ruling machinery at
any point, before or after the pivot doc. `zeo --inbox T-6` finding 0
open/answered/resolved still holds; there is nothing to reconcile in the
ruling ledger because nothing was ever filed there for the SC-* work either.

## Verdict

**Do not cut `SC-1`.** It would either duplicate already-shipped work
(schema/IR/validate layer, `41723def`) or conflict with it. The gate this
recon was asked to clear ("build nothing until both unknowns return") is
satisfied, but the conclusion it unlocks is not "proceed to SC-1" — it is
**"the SC-* chain this SOW describes is stale; go read the shipped code as the
new baseline."** If the operator wants further source-card work (a new
outlet preset, e.g.), the next stream round should scope it as a fresh
addition against the current `sourceCards/` surface, not as a continuation of
`SC-1..SC-5`.

What a next round needs, if any further source-card work is wanted:
- The real render entrypoint is `packages/image/src/sourceCards/index.ts`
  (`renderArxivCard`, `renderXCard`, `resolveAvatarDataUri`), not
  `ssr/renderBrandPrimitive`.
- New outlet presets should follow the `buildXCardSvg`/`buildArxivCardSvg`
  pattern (hand-built SVG string → `rasteriseSVG`), not attempt to route
  through `@sa/brand`'s React-SSR path — that path is unrelated plumbing for
  a different subsystem.
- `paper-anchor` (live capture) and `E251` are still live; any decision to
  retire them (as originally planned) is still undone and would need its own
  scoped SOW — it is not a safe assumption for future work to make.
- `SCHEMA_VERSION` is 8 as of this recon (`a10d0b0a`); re-read it fresh again
  before assuming any specific value.

## Recon method note

All claims in this document are grep/Read citations against ducktyper HEAD
`a10d0b0a` (2026-08-16, `main`, working tree clean at time of recon,
confirmed via `git status --short`). No file in ducktyper was modified,
staged, or committed this round. `ps aux` / `git status --short` were checked
in both `org` and `ducktyper` before starting; no other seat's uncommitted
work was present in either repo at the time of this recon.
