---
sow: build
project: profrod-site
rev: a
n: 1
schema_rev: 16
created: 2026-07-26
updated: 2026-07-26
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 5415950
last_head_work_repo: <fresh repo, README only — read at first commit>
issue_first: true
ledger:
  - claim: sa-site-precondition-is-MET-copy-it-do-not-re-extract
    state: FINDING
    commit: 5415950
    check: "sa-site is extracted, engine-free, gated and LIVE at sovereignagents.co (sovereignagents/sa-site@7ba13a1). `make verify-full` green from a clean install: boundary 0 engine imports, lint 0 warnings, typecheck clean, 1 test, vite build 3.4s, 46MB. The SEVEN monorepo couplings are ALREADY severed there. profrod-site COPIES sa-site; it does NOT re-extract from ducktyper."
  - claim: the-gate-travels-with-the-copy
    state: FINDING
    commit: 5415950
    check: "sa-site carries Makefile (33 targets) + eslint.config.mjs. `make check-boundary` greps for engine IMPORT statements and ../../ path escapes, exits non-zero citing RULING-090. `make verify` = boundary→lint→content-gen→typecheck→test→build. `make verify-full` = that from a CLEAN INSTALL. `make deploy-prod` REQUIRES verify-full. Copying sa-site inherits all of it — the boundary rule is mechanical, not remembered."
  - claim: seven-couplings-four-invisible-to-import-analysis
    state: FINDING
    commit: 5415950
    check: "Severed in sa-site: (1) content-collections ../../ paths; (2) @sa/brand carve; (3) @sa/assets carve; (4) tsconfig.json extends ../../tsconfig.base.json; (5) generated-types + typeRoots ../../; (6) content-collections.ts importing @sa/episode-ir + studio schemas; (7) tailwind.config.ts requiring @sa/brand/tailwind-preset via Node/jiti. Couplings 4-7 are BUILD-CONFIG coupling — invisible to a grep for `from \"@sa/...\"` in src/. Only running the build found them."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# PROFROD-SITE BUILD SOW-1 — reskin the proven sa-site into profrod.ai (CHARTER)

> **Created:** 2026-07-26 · **Status:** DESIGN, cleared to build. Authority:
> `sovereignagents/RULING-090` (brand sites ship as their own repos, reskinned from apps/web,
> consuming rendered artifacts as files, importing NO engine code) and `sovereignagents/RULING-062 §3`
> (ducktyper / sovereignagents / profrodai never conflated in a repo). Cross-org citations qualified
> per `profrodai/RULING-003 §2`. ASCII-only.

## 0 — FOR THE LITTLE CLAUDE
Read CLAUDE.md + `roles/BOOT-LITTLE-CLAUDE.md`. Also read this project's
`sow/handover/HANDOVER-SOW-1-*.md` — it carries a GHOST-CHARTER finding you need before citing any
spawn charter, and the address correction for this seat.
**Your DoD:** profrod.ai builds standalone, renders as ProfRod's site (not Sovereign Agents'),
`make verify-full` is green, and it deploys to Vercel.
**Anchor every block** — three repos are in play (source `sa-site`, target `profrod-site`, records
here). **This corpus's board is blind to `projects/<project>/sow/` (`profrodai/RULING-002 §3`) — grade
your SOWs individually by path.**

## 1 — THE KEY SIMPLIFICATION: DO NOT RE-EXTRACT
`sa-site` (`/Users/riverar/repos/profrodai/sovereignagents/sa-site`, remote
`github.com:sovereignagents/sa-site`, live at sovereignagents.co) is ALREADY a clean, standalone,
engine-free Vite app WITH its gates. **You copy that proven base.** Do NOT touch the ducktyper
monorepo except as a read-only source for ProfRod SVGs (step 4). If you find yourself severing a
coupling, stop — you are working from the wrong source.

## 2 — BUILD ORDER

**Step 1 — copy the base.**
`rsync -a --exclude .git --exclude node_modules --exclude dist --exclude .content-collections \`
`  <sa-site>/ <profrod-site>/`
Keep profrod-site's own `.git` and README. Then VERIFY:
`git -C <profrod-site> remote -v` still points at `profrodai/profrod-site` — NOT
`sovereignagents/sa-site`. A wrong remote here pushes this brand's site into the other org: the exact
RULING-062 §3 conflation this repo exists to avoid.

**Step 2 — identity.** `Makefile`: change `SITE_NAME ?= sa-site` → `profrod-site` and
`SITE_DOMAIN ?= sovereignagents.co` → `profrod.ai` (two lines, top of file). `package.json` name.
`index.html` title/meta. `public/` favicons, og-image, `site.webmanifest`, `robots.txt`, `sitemap.xml`
— all still say Sovereign Agents.

**Step 3 — brand tokens + copy.** `src/brand-local/tokens.ts` + `tailwind-preset.ts` carry the
colour/type tokens; `src/brand-local/globals.ts` (`brandGlobals`) carries site copy strings. Reskin
BOTH against this org's ground: `brand/PROFROD-VISUAL-IDENTITY-v1.md` and
`brand/PROFROD-BRAND-GUIDE-v0.5-DELTA.md`. Read them to EOF first — they are the authority on
ProfRod's palette and voice, not your taste.

**Step 4 — the character swap (the biggest code change).** sa-site leads with Mator (35 imports,
dynamic `variant={course.matorVariant}` from content frontmatter); ProfRod appears 3× with NO variant
prop, so sa-site's ProfRod carve was TRIMMED TO ONE SVG (`default.svg`) with a 1-member
`PROFROD_POSES` union.
**On profrod.ai, ProfRod is the star** — so:
  (a) decide which ProfRod poses the design uses;
  (b) copy those SVGs from ducktyper `packages/assets/src/assets/profrod/` (61 exist: `default`,
      `pointing`, `typing`, `thumbs-up`, `poking`, `mouth-*`, `rope-jump-*`, plus 47 `act-*`/`face-*`
      added 2026-07-24 in `ducktyper@dedd4810`) into `src/assets-local/assets/profrod/`;
  (c) EXTEND `src/assets-local/characters/ProfRodTypes.ts` (`PROFROD_POSES`) and
      `ProfRodRegistry.ts` (`PROFROD_ASSETS` + `PROFROD_ALT_TEXTS`) to match. The registry is a
      MAPPED TYPE `{[K in ProfRodVariant]: string}` — poses, assets and alt-texts must agree EXACTLY
      or `tsc` fails. Copy only variants whose SVG exists on disk.
  (d) Mator: keep, reduce, or remove per the design. If removed: delete its imports, registry, types,
      36MB of SVGs, AND the `matorVariant` fields in content frontmatter + `content-collections.ts`.
**Do not copy all 61 ProfRod SVGs blindly** — that is 201MB. sa-site is 46MB total; stay in that range.

**Step 5 — content.** `content/` arrives holding sa-site's 112 documents (OpenCLAW courses, local-AI
stack tools, SA jobs). **That is Sovereign Agents' editorial and must NOT ship on profrod.ai.**
OPERATOR DECISION REQUIRED — ask before building: empty the collections and launch thin, seed 2-3
placeholder docs per collection, or copy-and-rewrite. Either way the 10 collections in
`content-collections.ts` stay unless the design drops a section; an empty directory renders an empty
listing page and builds fine.

**Step 6 — the gate.** `make verify-full`. It runs clean-all → fresh install → `check-boundary` →
lint (`--max-warnings=0`) → `content-gen` → typecheck → test → build, then prints the repo size.
Then: `make dev` → **OPERATOR EYE-VERDICT**: it reads as ProfRod's site, no Sovereign Agents residue.
Then commit, push to `profrodai/profrod-site`, and `make deploy-prod` (which re-runs verify-full and
asks for confirmation). `npx vercel login` is an OPERATOR credential checkpoint.

## 3 — TRAPS ALREADY PAID FOR (do not re-pay them)
- **Stale files are the #1 hazard.** A corrected file re-saved under the SAME name may serve the OLD
  copy — this bit three times in one session (a registry with 60 stale imports, a Makefile missing a
  target twice, an unintended 438-line eslint config). **Give each revision a NEW name**
  (`Makefile.v2`, `.v3`) — CLAUDE.md §5, applied to working files. Then verify after placing:
  `grep -c` a line that only the new version contains.
- **`npx content-collections` is broken/absent** — `@content-collections/cli` is NOT installed and
  npx fetches an unrelated CLI that rejects `--config`. The `@content-collections/vite` PLUGIN does
  generation during dev and build. `make content-gen` runs a dev-mode build for that purpose, and
  **`typecheck` DEPENDS on it**: `.content-collections/` holds the generated `.d.ts` that
  `import { allArticles } from "content-collections"` resolves against, and a clean tree has none.
  Do not "simplify" that dependency away — verify-full found it the hard way (14 tsc errors).
- **macOS `du --exclude` is silently ignored** (counts node_modules). Use `make size`.
- **Long pastes with heredocs mangle** (CLAUDE.md §2). Keep blocks short.
- **The mapped-type registry** — step 4(c). Poses, assets and alt-texts must agree exactly.
- **Zero-warning lint is enforced.** A rule that genuinely does not apply gets an EXPLAINED override
  in `eslint.config.mjs` (see the shadcn cva block), never a blanket ignore and never a backlog.

## 4 — WHAT THIS DOES NOT DO
Does not touch ducktyper (read-only source for ProfRod SVGs). Does not touch sa-site. Does not build
the tenancy/descriptor system (`RULING-090`: a future engine-product concern). Does not delete
`apps/web` from the monorepo. Does not mint rulings in this corpus — the TOPOLOGY row for
`profrod-site` and the `profrodai/RULING-003 §1` address amendment are the PROFROD Master's acts
(handover §2).

## 5 — RESUME POINTER
Next act: confirm the sa-site source path and this repo's remote, then step 1. Ask the operator
step 5's content question BEFORE copying `content/`.

## CHANNEL AUDIT
All decisions/findings filed here: yes. Build claims become SHIPPED with the §2 step-6 gate when
executed.
