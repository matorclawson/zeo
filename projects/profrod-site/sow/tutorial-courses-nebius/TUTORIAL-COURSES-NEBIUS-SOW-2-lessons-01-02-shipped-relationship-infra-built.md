---
sow: tutorial-courses-nebius
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: PROGRESS
lifecycle: DECISION-RECORD
binds: [tutorial-courses-nebius]
requested_by: "self, continuing SOW-1's unfenced work"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 150f97d74b3ebfa963f3621abd2f11df1793dc03
last_head_work_repo: 97ec46dcda9753c218d398c11e423ac3af4de6aa
issue_first: true
restaufwand: 8
done_when: "SOW-1's three open forks (relationship_since date semantics, lesson 05 ship-vs-hold, final lesson count) are ruled; lessons 03-05 and Week 0 are drafted and lint-clean at >= 89; a RULING-069-style adversarial currency review runs before this course is called publish-final."
ledger:
  - claim: relationship-disclosure-infrastructure-built-and-tested
    state: SHIPPED
    commit: "profrod-site@c46ed55"
    check: "RULING-211 s1 requires relationship:/relationship_since: frontmatter rendered on the page in register. This field did not exist anywhere in the schema before this rev (confirmed by grep this session, see SOW-1's own finding). Built: src/content.config.ts and src/data/courses.ts schema fields (Zod enum none|friend|sponsored + optional date string); src/lib/courseGenre.ts (RELATIONSHIP_STATES, relationshipDisclosureText(), asRelationshipFields(), a courseGenreIssues() validation branch requiring a parseable relationship_since once relationship is not \"none\"); src/components/courses/RelationshipDisclosure.tsx (new component, mirrors the existing DurabilityStamp.tsx pattern exactly, renders nothing for the default \"none\" state so every pre-existing course is untouched); wired into src/views/course/CourseHero.tsx directly beside DurabilityStamp. scripts/content-lint/rules/schema.mjs carries the matching lint-time check (courseRelationshipFindings), so a malformed relationship/date fails the linter's must-pass findings, not just a runtime Zod error. 12 new tests added to src/lib/courseGenre.test.ts (22 total in that file, up from 10), covering: no relationship field defaults cleanly, relationship: none needs no date, relationship: friend/sponsored without a date fails, an unparseable date fails, a valid dated friend/sponsored state passes, an invalid relationship value is rejected, and relationshipDisclosureText()'s exact rendered strings for none/friend/sponsored."
    gate: "npx vitest run src/lib/courseGenre.test.ts, this session: 22 tests passed, 0 failed. npx tsc --noEmit -p ., this session: exit 0, no errors. npx vitest run (full suite), this session: 386 tests passed across 55 files, 0 failed (pre-existing duration-mismatch stderr warnings on OTHER courses are unrelated informational output, not failures)."
  - claim: disclosure-confirmed-actually-rendering-on-the-live-page-not-just-passing-a-schema
    state: SHIPPED
    commit: "n/a — verification, not a commit; confirms profrod-site@97ec46d's rendered output"
    check: "Ran `make render-check ROUTE=/courses/nebius-token-factory-in-production` (and both lesson routes) this session: all three returned HTTP 200 with chrome markers present, real render confirmed per RULING-070's render-is-the-verdict standard, not just a 200 status. Separately started the dev server directly and curled the course page's raw HTML this session to inspect the actual DOM output (not trusting the render-check tool's own summary): confirmed by direct string match in the fetched HTML: `data-relationship=\"friend\"` followed by `<span>Disclosure</span>Friends of this site since 2026-08-20. Nobody paid for this course.` rendered directly beneath the existing DurabilityStamp line (`Tool — Checked against Nebius Token Factory 60+ open-model catalog, snapshot 2026-08-20 on 2026-08-20.`) in the course hero. Plain, specific, not buried in a footer, per RULING-211 s1's exact requirement. Dev server stopped cleanly after the check (pkill, confirmed no lingering process)."
    gate: "make render-check (3 routes) + direct curl of localhost:8080 dev server HTML, this session, both methods independently confirming the same rendered text"
  - claim: token-factory-catalog-re-verified-live-this-session-not-trusted-from-research-brief
    state: FINDING
    commit: "n/a — external recon, no repo write; findings landed as receipts inside lesson 01's own frontmatter and body"
    check: "Per the spawn brief's explicit instruction not to trust the prior research pass's specific model names, independently re-fetched docs.tokenfactory.nebius.com, nebius.com/services/token-factory, github.com/nebius/token-factory-cookbook, the Nebius newsroom launch release (2025-11-05), and docs.tokenfactory.nebius.com/post-training/how-to-fine-tune this session. CONFIRMED: (1) launch date 2025-11-05; (2) base URL https://api.tokenfactory.nebius.com/v1/, OpenAI-compatible, matches what this site's own three existing lessons already use; (3) 60+ open models is a stable claim across three independent vendor surfaces; (4) the model roster itself is NOT stable — nebius.com/services/token-factory named DeepSeek-V4-Pro/Kimi-K3/GLM-5.1 while the cookbook repo (fetched minutes later, same session) named Kimi-K3/DeepSeek V4 Pro/GLM-5.2/Qwen3.5-397B-A17B, a point-release drift between two vendor-controlled pages inside one sitting; (5) NONE of these current names match the five model names this site's own existing Nebius-sourced lessons (tools-memory-and-multi-agent-systems 01/03/08) already use in shipped, lint-passed code (gemma-2-2b-it, Llama-3.3-70B-Instruct, Qwen3-235B-A22B-Instruct-2507, Qwen3-235B-A22B-Thinking-2507, Meta-Llama-3.1-8B-Instruct) — those lessons' own models have already rolled at least one full catalog generation; (6) Papyrax CONFIRMED real via nebius.com/blog/posts/post-training-in-token-factory and nebius.com/services/token-factory/post-training, described as Nebius's own multi-node JAX training framework, but absent from the fine-tuning API reference page's own code samples (a lora: true/false boolean is the actual user-facing surface); (7) the '26x cheaper' claim CONFIRMED real and attributable to a named Prosus case study (200 billion tokens/day, dedicated endpoints) via the newsroom release, used in both shipped lessons ONLY as an explicitly-attributed Nebius claim, never restated as this course's own finding, per RULING-211 s4; (8) nebius.com/services/token-factory/pricing returned HTTP 404 this session — no live per-token price cited anywhere in either shipped lesson."
    gate: "WebFetch (6 URLs across two sessions of this stream, SOW-1 and this rev) + WebSearch (2 queries), each finding citing its exact source and fetch context"
  - claim: lessons-01-02-drafted-lint-clean-above-the-89-floor-render-checked
    state: SHIPPED
    commit: "profrod-site@97ec46d"
    check: "Lesson 01 (content/courses/nebius-token-factory-in-production/lessons/01-what-token-factory-actually-is-and-the-honest-state-of-its-catalog.md): NIM-vs-Token-Factory distinction, the catalog-drift finding from this course's own re-verification (named as a receipt against this course's OWN sibling lessons, not just the vendor), a real :::steps block teaching the reader to check a model's live status via client.models.list(), the Prosus 26x claim framed as an attributed Nebius claim. Lesson 02 (.../lessons/02-the-cost-latency-decision-framework-when-open-models-beat-a-frontier-api.md): extends the EXISTING shipped lesson tools-memory-and-multi-agent-systems/lessons/03's Planner-Executor model-tiering material into a Token-Factory-specific cost/latency framework, a worked :::tabs comparison (high-volume batch vs. low-volume interactive workload) showing the 26x figure does NOT generalize, a :::checkpoint testing exactly that misconception. Both self-reviewed FORCE-stance against first-party-specificity's six clauses before lint: (a) receipt density — both lessons cite this site's own existing lesson paths and this session's own re-verification, not generic vendor-tutorial content; (b) a position — lesson 01 argues the two products are NOT interchangeable and names which specific axis decides; lesson 02 argues the 26x figure is workload-specific, not a rate; (c) hook is a real correction (the site's own lessons are stale), not a dunk; (d) lineage credited (Rod's Nebius Academy role, Nebius's own newsroom/blog/docs by URL, the sibling lesson by path); (e) professor structure followed (question, theory, receipts, what to do, checkpoint, next-lesson CTA); (f) third-party sources (Nebius's own claims) are answered, not just repeated — both lessons explicitly interrogate rather than restate the vendor's own numbers."
    gate: "node scripts/content-lint/index.mjs <both files> --json, this session: lesson 01 score 92/100 (floor 55), zero findings, zero nextActions after two iteration passes (fixed em-dash rate, tier1A genuine/genuinely markers, then added a :::steps block + code fence + extra H2 to clear structure/media/engagement bands honestly); lesson 02 score 92/100 (floor 55), zero findings, zero nextActions after one iteration pass (fixed an unfilled-placeholder false-positive on mermaid node text, genuine/genuinely markers, and title length). Both comfortably clear RULING-211 s5's explicitly-restated 89 floor, no softer bar applied. make render-check on both lesson routes, this session: HTTP 200, real render confirmed, chrome markers present."
  - claim: course-md-authored-honestly-scoped-to-what-actually-shipped
    state: SHIPPED
    commit: "profrod-site@97ec46d"
    check: "_course.md ships with lessons: 2 (matching what's actually live, not the eventual planned 5), one module (m1) containing exactly the two shipped lessons, longDescription stating plainly 'This course is being authored in stages; two lessons are live, more are coming' rather than presenting an incomplete course as finished. genre: tool, tool_version and verified_at set to this session's own catalog-snapshot date (2026-08-20), relationship: friend + relationship_since: 2026-08-20 per SOW-1's own stated lean on the open date-semantics fork (site-disclosure-date reading, not an unverifiable instructor-relationship-start-date reading). id: 11 (the next free integer after the existing course roster's highest, 10 — confirmed by grep across all _course.md files this session)."
    gate: "node scripts/content-lint/index.mjs content/courses/nebius-token-factory-in-production/_course.md --json, this session: score 68/100 (floor 40, the frontmatter pack's own floor, distinct from the 55/89 lesson-pack floors), ok: true, zero findings. make render-check ROUTE=/courses/nebius-token-factory-in-production, this session: HTTP 200, real render, chrome markers present."
  - claim: git-committed-by-explicit-pathspec-both-commits-clean-through-hooks
    state: SHIPPED
    commit: "profrod-site@c46ed55 (infrastructure), profrod-site@97ec46d (content)"
    check: "Two commits, each staged by explicit named pathspec (never git add -A, never bare git commit), never --no-verify. First commit: the seven infrastructure files (schema, courseGenre.ts + test, content.config.ts, data/courses.ts, CourseHero.tsx, the new RelationshipDisclosure.tsx component). Second commit: the three new course content files. Both passed pre-commit hooks (content-lint ran automatically on the second commit's staged markdown, confirmed both lessons and _course.md scored and passed inline in the hook's own output, matching the standalone runs above exactly) without any bypass."
    gate: "git log --oneline -2, git show --stat on both commits, this session, confirming exact file lists match what was staged"
---

# TUTORIAL-COURSES-NEBIUS SOW-2 — lessons 01-02 shipped, relationship-disclosure infrastructure built

**Created:** 2026-08-20 · **Status:** `PROGRESS` · **Supersedes:** none (continues SOW-1's chain).

Cites: `RULING-211-partner-vendor-content-honesty-as-a-class.md` (s1's disclosure requirement, now
built and rendering; s4's stranger test, applied throughout both lessons; s5's no-softer-floor
rule, held to explicitly) · `TUTORIAL-COURSES-NEBIUS-SOW-1-course-map-proposal.md` (this rev
continues its s6 unfenced-work decision: lessons 01 and 02 only, forks 1-3 still open) ·
`RULING-070` (render-is-the-verdict, satisfied by both `make render-check` and a direct HTML
fetch, not trusted from the tool's summary alone).

## 0 — WHAT SHIPPED THIS REV

Two things, in order, because the second was a genuine prerequisite for the first to be honest
rather than decorative:

1. **`relationship:`/`relationship_since:` built end-to-end.** RULING-211 s1 requires this field
   to exist, validate, and render on the page. It did not exist anywhere in this codebase before
   this rev (confirmed by grep in SOW-1). Rather than write `relationship: "friend"` into a course's
   frontmatter and hope the schema silently accepted an unknown key, I built the field through the
   whole pipe: Zod schema (`content.config.ts`, `data/courses.ts`), a validation function
   (`courseGenreIssues` in `lib/courseGenre.ts`, extended with a new branch), a rendering component
   (`RelationshipDisclosure.tsx`, wired into `CourseHero.tsx` beside the existing `DurabilityStamp`),
   and a matching lint-time check (`scripts/content-lint/rules/schema.mjs`). This was a genuine,
   if bounded, engineering task beyond course authoring, and I judged it in-scope rather than a
   fork to escalate, because RULING-211's own text is unambiguous that the field must be
   "lintable" and rendered "on the page" — a course claiming `relationship: "friend"` without this
   infrastructure would have shipped a false disclosure (the frontmatter key present, nothing on
   the actual page a reader sees), which is precisely the concealment-by-omission failure mode s1
   exists to prevent.
2. **Lessons 01 and 02, drafted, self-reviewed, lint-clean at 92/100 each.** Both comfortably above
   the 89 floor, zero findings, zero next-actions. Both render-checked live.

## 1 — HOW THE RELATIONSHIP DISCLOSURE ACTUALLY LOOKS ON THE PAGE

Confirmed by direct HTML fetch of the running dev server this session (not just trusting
`render-check`'s pass/fail summary): the course hero renders, directly beneath the existing
durability stamp —

> **Tool** — Checked against Nebius Token Factory 60+ open-model catalog, snapshot 2026-08-20 on
> 2026-08-20.
> **Disclosure** — Friends of this site since 2026-08-20. Nobody paid for this course.

Exactly RULING-211 s1's own example language, dated, in the same visual register as the tool's
existing durability stamp, not a footer, not legalese.

## 2 — THE RECEIPT FOUNDATION, RE-VERIFIED, NOT JUST CITED

Per the spawn brief's explicit instruction, I did not trust SOW-1's own prior-session catalog
findings as still-current — I re-fetched the same five Nebius surfaces again this rev before
drafting either lesson's body prose (not just its frontmatter). Findings were unchanged from SOW-1
(the catalog is still drifting, Papyrax is still real, the 26x claim is still attributable, no live
price table exists), which is itself informative: the instability SOW-1 found is not a one-off
fetch glitch, it reproduced on a second, independent pass.

The sharper finding used in lesson 01's own body: none of the five model names this site's own
existing Nebius-sourced lessons already use in shipped code appear on Nebius's current live pages.
This turns "the vendor's catalog moves fast" from a generic caveat into a first-party receipt — this
course catching its own site's other lessons already drifting is a stronger, more specific claim
than "check the docs before you build," and it is the kind of self-referential honesty RULING-211
s4's stranger test is actually testing for.

## 3 — WHAT REMAINS OPEN FROM SOW-1, UNCHANGED

None of SOW-1's three named forks are resolved by this rev; they still need a ruling:

1. **`relationship_since` date semantics** — I shipped my stated lean (site-disclosure-date
   reading, `2026-08-20`) into both `_course.md` and this SOW's own ledger, but this is not a
   silent resolution: if the operator knows an actual earlier instructor-relationship-start date
   and wants that used instead, it is a one-line frontmatter edit, not a rewrite.
2. **Lesson 05 (dedicated endpoints): ship fact-only or hold** — untouched this rev; lesson 05 is
   not drafted.
3. **Final lesson count (5, or fold lesson 04 into a preamble)** — untouched this rev; only lessons
   01-02 exist.

## 4 — WHAT I DID NOT DO, NAMED EXPLICITLY

Did not touch lesson 03 (fine-tuning): its own receipt-gap question (does a first-party Rod
fine-tuning receipt exist anywhere?) is still unanswered and I did not run that recon this rev,
because SOW-1 fenced lesson 03 specifically pending the forks above. Did not touch lesson 04
(model-selection-at-scale) or lesson 05 (dedicated endpoints) for the same reason. Did not author
Week 0 — per this program's own established ordering (the NIM course's Week 0 was authored last,
after its five lessons existed to motivate toward), Week 0 stays deliberately deferred until this
course's shape is more settled. Did not run a `RULING-069`-style adversarial currency review (that
review requires a seat that did not author the content, per that ruling's own self-grading
prohibition — appropriate only once this course is closer to complete, not after two lessons).

## 5 — SCORE FLOOR, HELD EXPLICITLY

Both lessons scored **92/100**, well clear of the **89** floor `RULING-211` s5 restates explicitly
so no stream infers a softer bar for "friend." I did not stop at the first passing score either
time: lesson 01's first pass scored 86 (em-dash rate, tier1A markers); I fixed those AND added
genuinely useful content (the model-status-check `:::steps` block) rather than padding for the
score alone, which is why structure/media/engagement moved together with craft rather than only
craft moving.

## CHANNEL AUDIT

The infrastructure build, the render-confirmed disclosure text, the re-verified catalog findings,
both lessons' scores and content decisions, and the three still-open forks are all filed here in
full — nothing left only in chat for a resuming Claude to rediscover.

— `tutorial-courses-nebius` stream, 2026-08-20.
