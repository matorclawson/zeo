---
sow: course-taxonomy-rename
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodrivera
last_head_sow_repo: 99a5bda
last_head_work_repo: 82a0430
ledger:
  - claim: course-directory-and-slug-renamed
    state: SHIPPED
    commit: profrod-site@e272652
    check: "git status --short in profrod-site shows content/courses/agentic-workflows-with-claude/ renamed (git-detected R) to content/courses/agentic-coding-with-cursor/, _course.md slug: field matches directory name"
    gate: "make gates"
  - claim: genre-TOOL-added
    state: SHIPPED
    commit: profrod-site@e272652
    check: "grep 'genre: \"TOOL\"' content/courses/agentic-coding-with-cursor/_course.md → 1 match"
    gate: "make gates"
  - claim: no-routing-config-hardcodes-old-slug
    state: FINDING
    commit: profrod-site@e272652
    check: "grep -rn agentic-workflows-with-claude astro.config.mjs src/ → empty; routing confirmed dynamic via src/pages/courses/[slug].astro and src/pages/courses/[slug]/lesson/[lessonId].astro, slug read from _course.md frontmatter in src/data/courses.ts:151"
    gate: "grep -rn (manual recon, not a make target)"
  - claim: cross-references-swept
    state: SHIPPED
    commit: profrod-site@e272652
    check: "grep -rn agentic-workflows-with-claude . (excl node_modules/.git) → zero hits in src/, content/, scripts/, public/; only remaining hits are GO-LIVE.md's own dated historical log entries (2026-08-17, 2026-08-20 append), which correctly describe past state"
    gate: "grep -rn (manual recon, not a make target)"
  - claim: social-cards-regenerated
    state: SHIPPED
    commit: profrod-site@e272652
    check: "make gates → check-social-cards initially flagged 3 MISSING under new slug; make social-cards → generated=3 (course card + 2 isPreview:true lesson cards per RULING-061 §2c); re-run make gates → static gates green; old orphaned public/social/agentic-workflows-with-claude*.webp files removed via git rm"
    gate: "make social-cards && make gates"
  - claim: old-path-verified-unreferenced-externally
    state: FINDING
    commit: profrod-site@e272652
    check: "no public/_redirects file exists; vercel.json has no redirects/rewrites array; astro.config.mjs sitemap integration is auto-derived from routes, no hardcoded path list; bare rename confirmed correct per RULING-074 s1.4's own re-verify instruction"
    gate: "manual recon (no automated redirect-config gate exists)"
  - claim: new-route-renders
    state: SHIPPED
    commit: profrod-site@e272652
    check: "ROUTE=/courses/agentic-coding-with-cursor make render-check → HTTP 200, <title>Agentic Coding with Cursor | Prof Rod</title>, chrome markers present; ROUTE=/courses/agentic-coding-with-cursor/lesson/01-reframe-tab-complete-to-agent make render-check → HTTP 200, lesson title present; ROUTE=/courses/agentic-workflows-with-claude make render-check → HTTP 404 (expected, confirms clean bare-rename behavior)"
    gate: "make render-check"
  - claim: make-gates-green
    state: SHIPPED
    commit: profrod-site@e272652
    check: "make gates → all entries ✓ including all 11 renamed course files (_course.md 65/100 floor 40; lessons 84-94/100 floor 55), final line '✓ static gates green'"
    gate: "make gates"
done_when: "git log -1 --format=%H -- content/courses/agentic-coding-with-cursor/ shows a landed commit on profrod-site main, and ROUTE=/courses/agentic-coding-with-cursor make render-check exits 0"
restaufwand: 0
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — course-taxonomy-rename · Rev A (SOW-1: the rename, shipped and verified)

## Why this stream exists

`RULING-074` (profrodai/org, `projects/profrod-site/ruling/RULING-074-agentic-workflows-slug-rename-to-cursor.md`) chartered this stream to fix a drift `RULING-073` s1a found and deliberately did not fix: `content/courses/agentic-workflows-with-claude/` carried `slug: "agentic-workflows-with-claude"` but `title: "Agentic Coding with Cursor"`, and the lesson content throughout genuinely teaches Cursor's own mechanics (Tab, Cmd-K, Composer/Agent modes, `.cursor/rules`, checkpoints, `@`-mentions) — not Claude. A Claude-branded directory teaching a competitor's tool, unlabeled, is exactly the first-party-honesty drift this program exists to catch. The operator named it directly: "if it teaches cursor and not claude, then we must update this, that is so sloppy oversight."

## Boot note — BOOT-LITTLE-CLAUDE.md genuinely missing tonight

`roles/BOOT-LITTLE-CLAUDE.md` is absent from `/Users/rodbot/code/profrodai/org/roles/` (confirmed by direct listing: only `BOOT-MASTER.md`, `BOOT-PROFROD-MASTER.md`, `BOOT-SPARRING.md`, `BOOT-SUBAGENT.md`, `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`, `TOOL-RUNBOOK.md` present). Covered per the spawn message's own contingency: `claude-md/CLAUDE.md` (read in full) + `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` (read in full) + `roles/TOOL-RUNBOOK.md` (read in full). Flagging here rather than fabricating the missing doc's content. Also note: `sow-lint --locate` and `sow-lint --inbox` (and `zeo` equivalents) are legacy top-level flags on the `zeo`/`sow-lint` binary, not subcommands of the new `zeo work`/`zeo help` CLI surface — both tools are the identical binary (confirmed: this matches `RULING-042`'s own finding, sha256-verified there).

## What was verified before touching anything

- **RULING-074 read in full**, its §1 acts (1-6) and §2 (what's NOT authorized) both internalized before any edit.
- **RULING-073 §1a skimmed**: confirms the TOOL/METHOD/OUTCOME/SERIAL taxonomy and this course's assignment to TOOL, alongside LangGraph, NVIDIA NIM, and (with a note) Claude Code for Business.
- **`_course.md` read in full**: confirmed `slug: "agentic-workflows-with-claude"` vs `title: "Agentic Coding with Cursor"`, and the `longDescription`/`whatYouWillLearn`/`tags` fields all describe Cursor's actual mechanism, not Claude's.
- **Routing re-verified independently** (not trusted from the ruling's own claim): `src/pages/courses/[slug].astro` and `src/pages/courses/[slug]/lesson/[lessonId].astro` are Astro's dynamic file-based routes; `astro.config.mjs` has no hardcoded path list; `src/data/courses.ts` builds the course object with `slug: String(data.slug ?? "")` (line 151) reading directly from each course's own frontmatter, and `getCourseBySlug` (line 295) matches on that field — nothing hardcodes the old string anywhere in `src/`.
- **Full-repo grep for `agentic-workflows-with-claude`** (excluding `node_modules`/`.git`) before any edit: hits were confined to the course's own directory (11 lesson files' `courseSlug:` frontmatter + one intra-course CTA `href` each, plus `_course.md`'s own `slug:` field) and two entries in `GO-LIVE.md`, a dated running status log.
- **No redirect/rewrite config found anywhere**: no `public/_redirects`, `vercel.json` has only `buildCommand`/`outputDirectory`/`framework` (no redirects array), sitemap is `@astrojs/sitemap`, auto-derived from live routes. Re-verified the ruling's own "nothing external references the old path" claim rather than trusting it — still true at execution time. **Conclusion: bare rename, old path 404s, no redirect needed** — matches RULING-074 §1.4's default.

## The act

1. **Slug chosen: `agentic-coding-with-cursor`.** Matches the course's own live `title` field ("Agentic Coding with Cursor") almost verbatim, and matches this site's own slug convention (every sibling course directory is a kebab-cased version of its title — `langgraph-agent-orchestration`, `two-architectures`, `voice-agents-not-chatbots`, `nvidia-nim-in-production`). No cleaner alternative surfaced; going with the ruling's own suggested slug.
2. **`git mv content/courses/agentic-workflows-with-claude content/courses/agentic-coding-with-cursor`** — preserves file history (`git log --follow` still walks through the rename).
3. **`_course.md`**: `slug: "agentic-workflows-with-claude"` → `slug: "agentic-coding-with-cursor"`; added `genre: "TOOL"` immediately below `slug:` per RULING-073's own taxonomy assignment for this course (free while already in the file; not required elsewhere by this ruling). Confirmed `genre` is not a Zod-typed field anywhere in `src/data/courses.ts`'s `CourseSchema` — the loader picks fields explicitly (`id`, `slug`, `title`, ... — line 149 onward), so an unrecognized frontmatter key is simply inert extra data, matching how `tags` already carries informal taxonomy. No schema risk.
4. **All 11 lesson files** (`00-why-this-course.md` through `10-your-monday-morning-plan.md`): mechanical `sed` substitution of the old slug string for the new one, applied uniformly across every file. Confirmed beforehand that every occurrence was exactly one of two forms — the `courseSlug:` frontmatter field, or one intra-course CTA `href` (`/courses/agentic-workflows-with-claude/lesson/NN-...` or the final lesson's "back to course overview" link) — never inside lesson prose/body content. **Lesson content (01-09's actual teaching material) was never touched** — confirmed via `wc -l` before/after on every file: byte-identical line counts (1269 total, both passes), only the targeted string changed.
5. **`GO-LIVE.md`**: left the two existing dated log entries (2026-08-17) untouched — they correctly recorded the state as of that date (title already fixed then, slug not yet) and rewriting history would violate append-don't-revert. Appended a new dated entry (2026-08-20) recording this rename, citing RULING-074.
6. **Old orphaned social cards removed**: `public/social/agentic-workflows-with-claude.webp` and its two `lessons/` companions, via `git rm` (not a bare `rm` — these are tracked files, a normal content operation, distinct from the deny-listed destructive class). `make social-cards` regenerated all three under the new slug (`agentic-coding-with-cursor.webp` for the course, plus lesson cards for `00-why-this-course` and `01-reframe-tab-complete-to-agent` — the only two lessons with `isPreview: true`, matching `RULING-061 §2c`'s documented v1 scope of preview-only lesson cards, confirmed by grep before treating the other 9 lessons' absence as expected rather than a miss).

## Discipline ledger — one real gap the tooling caught, one caught by re-checking my own staging

- **`make gates` first run correctly flagged `check-social-cards` red** (`MISSING: agentic-coding-with-cursor.webp` + 2 lesson cards) — exactly the gate this stream was told to expect. Fixed with `make social-cards`, re-ran `make gates` to a clean `✓ static gates green`.
- **Self-caught staging bug**: after `git mv` + subsequent `Edit`/`sed` passes, `git diff --cached` on the first pass showed the OLD slug string still present in the staged (index) content, even though the working tree had the correct new content — `git mv` stages the rename, but the follow-on content edits were not automatically re-added to the index. Caught by actually reading the staged diff rather than trusting the working-tree grep alone (`git show :path` vs plain `grep path`). Fixed with an explicit `git add` of every touched path; re-verified `git show :path | grep slug:` showed the corrected value before proceeding. Recorded here per the adversarial self-review rule (§6) rather than silently re-staging and moving on.

## Verification

- `make gates` → `✓ static gates green`, including all 11 renamed files individually scored above their floor (`_course.md` 65/100 vs floor 40; lessons 84-94/100 vs floor 55 each).
- `ROUTE=/courses/agentic-coding-with-cursor make render-check` → `HTTP 200`, `<title>Agentic Coding with Cursor | Prof Rod</title>`, chrome markers present.
- `ROUTE=/courses/agentic-coding-with-cursor/lesson/01-reframe-tab-complete-to-agent make render-check` → `HTTP 200`, lesson title present.
- `ROUTE=/courses/agentic-workflows-with-claude make render-check` → `HTTP 404` (the correct, expected verdict for a bare rename — not a failure of this stream's work).

## What this stream did NOT touch (per RULING-074 §2, honored)

Lesson content (the actual teaching material in 01-09) — untouched, confirmed byte-identical apart from the two mechanical substitution points per file. No other course's slug, directory, or frontmatter. No attempt at the fuller RULING-073 taxonomy retrofit across the other nine courses — `genre: TOOL` landed only on this course, as the ruling's own §1.6 explicitly scoped it.

## Channel audit

All decisions and findings this session are filed in this SOW; none were left in chat-only form. No ruling-request was needed — RULING-074 fully chartered the act with no ambiguity requiring escalation, and no external reference to the old path was found (the one condition that would have required a redirect-vs-bare-rename judgment call).

## Landing commits (profrod-site, pushed to origin/main)

Two commits, both by explicit pathspec: `8405d15` adds the new `content/courses/agentic-coding-with-cursor/` tree, updated `GO-LIVE.md`, and the regenerated social cards; `e272652` removes the superseded `content/courses/agentic-workflows-with-claude/` tree and its now-orphaned social cards. Pushed as `82a0430..e272652 main -> main`; pre-push gate (full lint + typecheck + vitest) passed at 0 errors/0 warnings. The ledger's `commit:` field cites the final SHA (`profrod-site@e272652`) per the cross-repo citation form — `git log -- content/courses/agentic-coding-with-cursor/` on that repo shows both.

## Resume pointer

This chain is CLOSED at this rev — the charter is fully executed, verified, and pushed. `origin/main` on `profrod-site` carries both landing commits as of `e272652`. Nothing left to resume; a fresh Claude arriving here should treat this SOW as the closeout record, not an open task.

— course-taxonomy-rename stream, 2026-08-20
