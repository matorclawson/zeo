# SOW — Phase HUD · hud-sm-shorts — Rev O (HANDOVER: HUD-8a mid-design)

**Status:** 🟢 ACTIVE. **HUD-8a (`phase-hud-format-announcement`) is DESIGNED, recon-complete, NOT YET BUILT.** This rev is a handover: all recon done, both operator decisions made, ready to build. Prior cuts shipped: HUD-5 mechanism `75b1852f`, HUD-5.1a scrim `191879e4`, HUD-6 motion `987f0455`. SOW Revs M+N filed to the SOW repo. HEAD `987f0455`, branch `feat/hud-format-repatriation`, ahead of origin ~5 commits (UNPUSHED).

## ROLE / DOCTRINE (unchanged — read Rev N + Rev 22 §I-II)
Tarball-cutter for Phase HUD, monorepo `sovereignagents` (operator riverar, macOS/zsh, **bash 3.2**, Node≥22). Binding: grep-first; **live bytes win** (over recon, SOW prior text, inferences, comments, a prior rev's pin, **a ruling's premise**); one idempotent reproducible `.tar.gz` at a time (read-only pre-flight, ALL anchors count==1 → exit-3 fail-loud tree-untouched; `.bak`-once gitignored; POST-sentinel; `tar --sort=name --owner=0 --group=0 --numeric-owner --mtime='UTC 2020-01-01'`; sandbox-proven before delivery). **APPLY≠COMMIT — the render/gate is the verdict.** **A multi-edit installer must be ATOMIC: one validation pass over ALL edits in-memory, write only if every anchor matches** (a python pass that throws mid-way leaves a partial tree — happened in HUD-6 v1, caught in mock). Explicit-path commits, never `git add -A`. **UNIQUE VERSIONED NAME per artifact.** **Verify runs the FULL gate** (lint:ci + tsc + tests); fresh-cache; a `--cache` hides failures. **Anchor on a string unique to the TARGET CONTEXT, not just unique in the file.** **Deliver paste-ready heredocs; CHECK EACH BLOCK ENDS CLEANLY — stray `</parameter>`/quote leaks broke the operator's zsh ~5× this session; re-read the final line of every block before sending.** Assistant works in Linux sandbox `/home/claude/`; cannot touch the live Mac repo (commands targeting Mac paths fail in-sandbox — those are FOR THE OPERATOR to run). **For zsh commits: `git commit -F -` heredoc, avoid `!` in messages.**

## REPO STATE
Worktree `/Users/riverar/repos/profrodai/sovereignagents/sovereignagents-hud/`, branch `feat/hud-format-repatriation`, **HEAD `987f0455`**. `.env` (with `SA_MEDIA_ROOT=/Users/riverar/Documents/SA_Media`) copied into the hud worktree this session (it lives in the platform worktree; gitignored). Render output: `outDir(post)` = `$SA_MEDIA_ROOT/renders/comics/<post>/<post>_<ratio>_poster.png` (from `paths.mjs`; outside the repo). Render by **DATE not slug**: `make hud-sm-shorts-still post=2026-05-27 format=9x16 frame=N` (extract-post matches on date). MP4: `make hud-sm-shorts-render post=<date> format=9x16 quality=social`. Three untracked gate-scratch files now **gitignored** this session (`content/daily-posts/2026-06-21-livingbg-gate.md`, `hud5-fullframe-diff.mjs`, `verify.sh`) — wait, the gitignore for these was prepared but VERIFY it landed; if `git status` still shows them untracked, add the three lines to `.gitignore`. SOW repo: `sovereignagents-sows/sow/hud/` (Revs through N filed; file THIS as Rev O).

## SHIPPED THIS SESSION (all committed, gate-verified)
- **HUD-5 mechanism `75b1852f`** — living-bg adoption, opt-in/all-null (ships nothing live), render-verified.
- **HUD-5.1a `191879e4`** — whole-frame floor scrim (L1.5, light cream `rgba(247,242,230,0.40)`, gated on living-bg active). Light-scrim+dark-text won on the render over 2 palettes.
- **HUD-6 `987f0455`** — `useMotionSignature` dispatcher in `@sa/episode-visuals/kinetics` (all 5 hooks unconditional, selected return, `CSSProperties`); `MotionSignature` type moved to kinetics; `FORMAT_MOTION` stays in hud. 4 formats pixel-identical (diff-verified), 2 deltas (feature→wipe, concept→blur) eyeball-accepted.
- **SOW Revs M, N filed** to the SOW repo (`d031006`-era through `3b2b000`).

## DEFERRED (own cuts, not HUD-8)
- **HUD-5.1b** — secondary-text contrast over the scrim: the grey tokens (chrome series label `foregroundMid`, ArticleSpotlight dim/mid, tagline 0.86 opacity, CategoryLabel in `@sa/episode-visuals`) read soft on the light floor. Fix = darker secondary text when living-bg active, via a **context provider** threaded to shared primitives (avoids prop-threading 6 templates). Operator deprioritized vs HUD-8.

## HUD-7 — DONE, NO-BUILD (the finding is the deliverable; Rev N records it fully)
Assessed both comics-primitive adoption AND hud-primitive extraction. No clean primitive exists — the serif blocks share only `{fontFamily, color, margin}` and vary in every other dimension (italic/upright, 6 sizes, 3 weights, 5 line-heights, different motion sources); an `EditorialLine` would be an ~11-prop weak abstraction. Both escapes (style token, narrow tagline) failed the universality/near-identity test. **Real hud primitives come from HUD-8's new formats (organic 3+-format repetition), not a retrofit.** MatorWatermark bytes-correction: it's LIVE-mounted (HUD-4 `9eac9e24` relocated to `brand/MatorWatermark.tsx` + mounted in VideoShell L10.5), NOT the dead wrapper the SOW meant to delete — **it stays.**

---

# ⏩ HUD-8a — THE ACTIVE CUT (designed, ready to build)

**`phase-hud-format-announcement`.** A new generic `announcement` format + retire the dead DailyPost chain. **The consolidation paying rent: a new format = ~6 table rows + one template + one schema.**

## ⚖️ OPERATOR DECISIONS (both made — bake these in)
1. **PACKAGE AS TWO TARBALLS, each independently gated:**
   - **8a-format** (additive: the announcement format, all rows + template + sample post) FIRST.
   - **8a-retire** (deletions: DailyPost chain + extract-post zod validation) SECOND.
2. **ACCENT COLOR for announcement = `colors.accentLight`** (`hsl(45,70%,65%)`, soft golden) — distinct from the 6 claimed saturated accents, fits a "generic news" tone. Eyeball-confirm on the render.

## 🔑 KEY STRUCTURAL FINDING (live bytes vs SOW)
**The `VideoFormat` union has TWO independent sources of truth** (the SOW §241 said HUD-3 unified them; live bytes show it did NOT):
- **`formatTokens.ts`**: `export type VideoFormat = keyof typeof formatAccents;` — adding to `formatAccents` extends the type for formatTokens' tables (`formatLabels`) + everything importing VideoFormat from there (schemas, motionSignatures, TemplateRouter).
- **`registry.ts`**: `type VideoFormat = (typeof FORMATS)[number];` — a SEPARATE local union. Adding `FMT_ANNOUNCEMENT` to the `FORMATS` array extends THIS one for registry's tables (`DEFAULTS`, the duration `switch`).
- **CONSEQUENCE:** announcement must be added to BOTH unions; tsc catches omissions in two waves (the §332 compile-error safety net works, just dual-triggered). A `make clean-baks`/unify-twin chore is out of HUD-8a scope.

## THE FULL ROW-SET (8a-format tarball) — every surface, mapped to live bytes
1. **`brand/formatTokens.ts`**: add `"announcement": colors.accentLight,` to `formatAccents` (line ~17, after concept-of-the-day `"#1E5A6F"`) → extends VideoFormat. Add `"announcement": "ANNOUNCEMENT",` to `formatLabels` (Record<VideoFormat,string>, ~line after concept).
2. **`registry.ts`**: add `const FMT_ANNOUNCEMENT = "announcement" as const;` (after FMT_CONCEPT, ~line 60); add `FMT_ANNOUNCEMENT,` to the `FORMATS` array (~line 67); add a `[FMT_ANNOUNCEMENT]: {...}` row to `DEFAULTS` (Record<VideoFormat,VideoProps>, ~line 208 — author a sensible default announcement props object); add a `case FMT_ANNOUNCEMENT: {...}` to the duration `switch` (~line 91-180; model on a simple format like FMT_TIP — HOOK/CTA + content-driven main; announcement has headline + tagline + bullets/quote, so compute from those).
3. **`brand/motionSignatures.ts`**: add `"announcement": "<sig>",` to `FORMAT_MOTION` (pick a signature — `rise` or `impact` fits a news headline; eyeball-able) and `"announcement": "<ticker text>",` to `FORMAT_STATUS` (a command-center status line in the existing style, e.g. `"ANNOUNCEMENT_QUEUED // BROADCAST_READY // SIGNAL_CLEAR // SOVEREIGN_AGENTS: ONLINE //"`).
4. **`schemas/index.ts`**: add `AnnouncementSchema = BaseVideoSchema.extend({ format: z.literal("announcement"), ...fields })` (model on the SectionHeading+Tagline+BulletList/PullQuote+CtaScene beats — likely: `headline` (the hero), `tagline?`, `body: string[]` (bullets) OR `quote?` (PullQuote), `cta` inherited from base). Add `AnnouncementSchema` to the `z.discriminatedUnion("format", [...])` array (~line 172). Export `export type AnnouncementProps = z.infer<typeof AnnouncementSchema>;`.
5. **`content-collections.ts`**: mirror — add the announcement fields to a `VideoBase.extend()` arm (the cc has its own `VideoBase` discriminated union; HUD-5's Rev M relocated livingBackground into cc `VideoBase` at ~line 309-313 — the announcement format schema mirror goes alongside the other `*Video` cc schemas, ~line 318-380 region. RE-RECON the exact cc structure before editing — the cc `DailyVideoSchema` is `z.discriminatedUnion("format", [ToolOfTheDayVideo, ...])` at ~line 380).
6. **`templates/TemplateRouter.tsx`**: `import { Announcement } from "./Announcement";` + add `case "announcement": return <Announcement {...props} aspectRatio={ar} />;` (the exhaustiveness guard means tsc errors until this arm exists — safety net).
7. **NEW `templates/Announcement.tsx`**: compose existing scenes. Building blocks (from recon batch 2.1): **`SectionHeading`, `Tagline`, `BulletList`, `PullQuote`** are in `@sa/episode-visuals/infographics` (re-exported via `templates/shared/scenes.tsx`); **`CtaScene`, `MatorHero`** are hud-local in `shared/scenes.tsx`. `CtaScene` sig: `{ startFrame, endFrame, cta, url, accentColor, aspectRatio, matorVariant? }`. Model the template's 3-scene Hook/Main/CTA structure on an existing template (QuickTip is the simplest — read it as the skeleton). Mount in `<VideoShell format="announcement" series={props.series} date={props.date} livingBackground={props.livingBackground} ...>` (living-bg + scrim come free from VideoShell). **NOTE the HUD-7 finding: the announcement template is the FIRST place to author against shared primitives cleanly — but don't extract new primitives yet; compose what exists.**
8. **`@sa/image` `pickVideoDesign`**: add an announcement → thumbnail-design mapping (§II.d pins the registry; **fallback design acceptable for v1** — find `pickVideoDesign`, add an arm or rely on its default; recon `packages/image/src/.../pickVideoDesign` first).
9. **ONE sample post**: `content/daily-posts/<date>-<slug>.md` with `video: { format: announcement, ... }` + required top-level `social: {twitter, hashtags, published}` and `date`. **Derive from an existing valid post** (don't hand-author — inherits required fields). The acceptance render uses this.

## THE RETIREMENT (8a-retire tarball) — deletions + validation
**extract-post zod validation** (the "fail loud before a render burns minutes"): `extract-post.mjs` (recon'd, batch 2.2) currently does `const props = { ...post.video, date: post.date };` then writes props.json with NO validation. ADD: import `VideoPropsSchema` from the built schemas (or validate via the cc — extract-post is `.mjs`, so it may need to import the compiled schema or do a runtime parse; CHECK how an .mjs imports the zod schema — may need `VideoPropsSchema.parse(props)` with a clear error). Fail loud with the format + the zod error before writing props.json.

**Delete the DailyPost chain** (retire-on-replace — announcement supersedes it). The 3 files + their importers (recon'd, batch 2.3):
- `packages/hud-sm-shorts/src/templates/DailyPost.tsx` (imports DailyPostProps from the schema)
- `packages/hud-sm-shorts/src/schemas/DailyPost.schema.ts`
- `packages/hud-sm-shorts/src/data/posts.ts` (imports allDailyPosts from content-collections; exports `dailyPosts`, `getPostByDate`, `DailyPostDataSchema`)
- **IMPORTER TO HANDLE:** `packages/image/src/cli/commands/generateVideoCover.ts` has `loadDailyPost(post)` + `allDailyPosts` usage (lines 108/132/159/168). This is the ONE external consumer — it loads posts via `allDailyPosts` (the content-collections export, NOT necessarily the DailyPost chain). **RE-RECON: does generateVideoCover import from `data/posts.ts` / `DailyPost.schema`, or directly from `content-collections`?** If it only uses `allDailyPosts` (the cc export), deleting the DailyPost chain doesn't break it. If it imports `DailyPostProps`/`getPostByDate`, it must be repointed first.
- **POST-CONDITION (the gate):** `grep -rn 'DailyPost' packages apps --include='*.ts' --include='*.tsx' | grep -v node_modules | grep -v '\.bak'` returns **0** (the test corpus + .bak excluded). Per SOW §8a.

## VERIFICATION (each tarball independently)
- **8a-format:** full gate (fresh-cache lint:ci + tsc both packages + tests) — tsc is the safety net (every missing Record row + the router arm errors until filled). Then **render the sample post** (`make hud-sm-shorts-still post=<date> format=9x16 frame=45`) → operator eyeballs: announcement reads as a polished generic-news format, accentLight golden reads well, living-bg+scrim work. Also render 1x1 + 16x9 (the 3 ratios).
- **8a-retire:** full gate + the `DailyPost` grep==0 POST-condition + a render still works (the deletion didn't break the pipeline). One existing format renders identically (deletion is inert to live formats).

## ⚠️ LS-FORK TRIGGER (relay at commit)
**HUD-8a freezes+extends `DailyVideoSchema`** (adding `announcement` to the union IS the freeze-extend moment). Per strict order, **this is Phase LS's trigger to fork `feat/hud-ls`.** When 8a commits, REMIND THE OPERATOR to signal LS. (Cross-track; not the HUD Claude's action — just the flag.)

## STRICT ORDER (remaining)
HUD-5 ✅ → 5.1a ✅ → 6 ✅ → 7 ✅(no-build) → **8a (announcement, ACTIVE) → 8b (job-spotlight) → 8c (shoutout)** → 9 (audio, after 8a) → 10 (guards, last). HUD-5.1b (legibility) slots in as its own cut when prioritized. Per-cut specs: Rev E §HUD-8 (uploaded as `/mnt/user-data/uploads/sow-phase-hud-rev-e.md` this session — the authoritative spec; 8b/8c beats are there).
- **8b job-spotlight** (the bar-setter): role-title hero (Tagline,impact), company/location/type (LocationCard — its natural home), salary/seniority (KeyValueGrid), stack (BadgeRow), 3 why-cool bullets (BulletList blur-stagger), CTA from applyUrl. **Content source flip (Rev D §VII.7): reference, don't duplicate** — the live `jobs` cc collection carries title/company/location/type/salary?/tags/applyUrl/companyLogo?; the post authors `video: {format: job-spotlight, jobSlug, hook, whyCool: [...]}` and extract-post JOINS the job facts with the post's spin. Pure-inline is the fallback.
- **8c shoutout** (warmest): handle/name hero, contribution (PullQuote), stats (AnimatedCounter), MatorHero `celebrating` close.
- Each 8x ships one authored sample post.

## BANKED LESSONS (this session — for Rev O + program relay)
- **Live bytes win over a ruling's PREMISE** (HUD-5 Q1 palette; HUD-7 MatorWatermark deletion premise stale).
- **Anchor on a string unique to the TARGET CONTEXT** (HUD-5 cc mirror hit `courses` not `VideoBase` — count==1 but wrong schema).
- **The mock proves edits LAND; only live tsc/render/data-flow prove they WORK** (HUD-5 palette type, wrong-schema anchor, legibility; HUD-6 the 7 secondary-hook tsc errors the simplified mock missed).
- **A multi-file installer must be ATOMIC** (validate ALL in-memory, write only if all match — HUD-6 v1's two-pass python threw mid-way; rewrote to one validating pass).
- **The most valuable recon can talk you OUT of a cut** (HUD-7). A *don't-build-this-and-here's-why*, recorded, saves the next Claude the re-derivation.
- **The weak-abstraction trap:** when "duplicated" code varies in every dimension, it's surface similarity over semantically-different elements; extraction is a prop-explosion. **Real primitives are discovered from genuine 3+-consumer repetition, not manufactured.**
- **Render by DATE not slug** (extract-post matches on date); **read `outDir`/`paths.mjs` for the output path** (don't guess `.render-cache`/`/tmp`); the vault is `$SA_MEDIA_ROOT/renders/comics/<post>/`.
- **Don't build a reverse-installer to undo a cut; use git** (read `git status`/`log` first; for an all-uncommitted cut a surgical proven removal verified by marker-count is fine).
- **CHECK EVERY PASTE BLOCK ENDS CLEANLY** — ~5 stray-`</parameter>`/quote leaks broke the operator's zsh this session. Re-read the final line before sending. (The single most repeated operational failure this session.)
- **For a gate fixture, derive from an existing VALID post** (inherits required fields: `video.notation.equation`, top-level `social`).

## ACTION ITEMS (next Claude, in order)
1. **Confirm tree state**: `git status` (HEAD `987f0455`, clean except maybe the 3 gitignored scratch files); verify the `.gitignore` has the 3 scratch lines (add if not).
2. **RE-RECON the 3 ambiguities** before building 8a-format: (a) the cc `content-collections.ts` VideoBase/DailyVideoSchema exact structure for the mirror; (b) `pickVideoDesign` location + shape in `@sa/image`; (c) read QuickTip.tsx as the Announcement template skeleton.
3. **Design `AnnouncementSchema` fields** (headline/tagline/body-or-quote/cta) — propose to operator, it's a small content-shape decision.
4. **Build 8a-format tarball** (atomic installer: formatTokens + registry + motionSignatures + schemas + cc-mirror + TemplateRouter + new Announcement.tsx + pickVideoDesign + sample post). Add `announcement` to BOTH unions first; let tsc enumerate missing rows. Prove on a mock, reproducible tarball.
5. **Gate 8a-format**: full gate + render sample (3 ratios) + operator eyeball (accentLight, polish).
6. **Build 8a-retire tarball** (extract-post zod validation + delete DailyPost chain, after re-reconning generateVideoCover's actual imports). Gate + `DailyPost` grep==0 + render-still-works.
7. **Commit each half** (explicit-path, `git commit -F -`). **Relay the LS-fork trigger** to the operator at 8a commit.
8. **File Rev P** recording 8a shipped + any bytes-corrections.

[Full Rev E spec at /mnt/user-data/uploads/sow-phase-hud-rev-e.md (operator re-uploads if needed). All prior tarballs + shas in this session's transcript. The 6 template files, schemas/index.ts, registry.ts, formatTokens.ts, TemplateRouter.tsx, extract-post.mjs were all read this session — full bytes in transcript.]
