---
sow: tutorial-courses-nebius
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
binds: [tutorial-courses-nebius]
requested_by: "coordinator relay, 2026-08-20, delivering RULING-213 as this rev's binding continuation charter"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: ada76ec23630a975ad85ef79a1c033c8be115172
last_head_work_repo: f2874364583df7774e0f99269e4e525733d60954
issue_first: true
restaufwand: 0
done_when: "MET THIS REV: all four lessons shipped >= 89, RULING-069-style adversarial currency review run and its one STALE finding fixed and re-verified. Nothing left owed unless the operator wants a fifth lesson revisited later (e.g. a real fine-tuning receipt surfaces) or a courses-listing/nav wire-up, both out of this stream's charter."
ledger:
  - claim: relationship-since-fork-closed-by-ruling-no-change-needed
    state: SHIPPED
    commit: "n/a — confirms existing state, profrod-site@97ec46d (prior rev)"
    check: "RULING-213 s1 confirms relationship_since: 2026-08-20 (already shipped in SOW-2's rev) is correct and needs no change. Verified this rev: content/courses/nebius-token-factory-in-production/_course.md still carries relationship: \"friend\", relationship_since: \"2026-08-20\" unchanged."
    gate: "grep of _course.md, this session, confirming the field's unchanged value"
  - claim: lesson-03-fine-tuning-receipt-gap-recon-run-verdict-none-found-cut-applied
    state: SHIPPED
    commit: "profrod-site@a5e2902"
    check: "Per RULING-213 s2's pre-authorization ('the stream does not need a second ruling round-trip... cite this ruling's own s2 reasoning directly if lesson 03 turns out equally unreceipted'), spawned a general-purpose research agent to exhaustively search both repos for a first-party Rod fine-tuning/distillation receipt. Searched: full content/ tree in profrod-site (all collections) via targeted regex for fine-tun*/distill*/lora/papyrax/post-training/SFT/RLHF/checkpoint/train*-a-model, case-insensitive; org/ruling/ and org/projects/*/ruling|sow/ for any Rod fine-tuning mention, planned or executed; src/views/About.tsx (Rod's full public bio/credentials page) for any fine-tuning-adjacent claim. VERDICT: no first-party Rod fine-tuning receipt exists anywhere in either repo. The three existing Nebius Academy receipt lessons (tools-memory-and-multi-agent-systems 01/03/08) are all inference/serving/prompt-engineering demos, never training or weight modification. No planned-but-not-yet-run fine-tuning exercise exists anywhere (unlike the ZEO ITAM GPU self-hosting exercise that grounded a NIM-course future-receipt candidate). About.tsx's full bio (ITAM, CDTM/TUM, LBS, LSE, Nebius Academy, Alibaba/Huawei/Samsung/PMI/Rasa, PhD, Emplido) contains zero fine-tuning mentions. Applied RULING-213 s2's cut-not-flag logic directly: lesson 03 (fine-tuning) is CUT, matching lesson 05's own treatment, no second escalation."
    gate: "general-purpose subagent research pass, read-only, this session, reporting its exact search scope and confirming no ambiguous/private-source gap it couldn't rule out from repo content alone"
  - claim: lesson-03-reading-the-model-catalog-without-guessing-authored-shipped
    state: SHIPPED
    commit: "profrod-site@a5e2902"
    check: "The vacated slot filled by RULING-213 s2 item 4 (model-selection-at-scale, promoted from a weaker candidate). Re-fetched Nebius's live docs this session (independent of SOW-1/SOW-2's own re-verification) and found a sharper receipt than the original research anticipated: docs.tokenfactory.nebius.com/august-2026-deprecation-notice.md lists meta-llama/Llama-3.3-70B-Instruct (the exact model this site's own tools-memory-and-multi-agent-systems lesson 08 already uses in shipped code) discontinued August 31 2026, named replacement Qwen/Qwen3-30B-A3B-Instruct-2507, alongside 11 other models with named replacements. A separate June 2026 notice (fetched separately, confirmed distinct page) retired 11 further models with NO replacements named and the notice's own stated sentence 'Token Factory does not automatically reroute requests from deprecated models.' The live GET /v1/models endpoint (docs.tokenfactory.nebius.com/api-reference/models/list-models.md) confirmed as the actual mechanism taught. Lesson body: NIM-vs-Token-Factory prerequisite callback, the Llama-3.3-70B-Instruct-deprecation finding as the sharpened first-party-adjacent receipt (this site's own code, not just the vendor's abstract catalog churn), a :::diagram showing the deprecation-check causal chain, a :::steps block teaching the GET /v1/models + deprecation-notice cross-check habit, honest scoping that the deprecation is dated in the future (not claiming lesson 08 is currently broken)."
    gate: "node scripts/content-lint/index.mjs <file> --json, this session: first pass 86/100 with a hard finding (richness/media: needs a media unit) — ok: false, fixed by adding the diagram (a genuinely explanatory one, not decorative); re-run: 91/100, ok: true, zero findings, zero nextActions. make render-check on the lesson route, this session: HTTP 200, real render confirmed."
  - claim: week-0-authored-last-per-established-ordering-shipped
    state: SHIPPED
    commit: "profrod-site@a5e2902"
    check: "Per RULING-072 and this stream's own SOW-2 s4 reasoning (Week 0 authored last, matching the NIM course's own precedent — SOW-2 and RULING-213 both independently confirm this reasoning still holds), authored 00-week-0-friends-dont-let-friends-trust-a-model-name.md once the 4-lesson map was settled. Content: the friend disclosure stated in the register RULING-211 s1 prescribes, a checkpoint testing the exact misconception that 'friend' means a softer review, the course's own catalog-drift finding (the Llama-3.3-70B-Instruct deprecation) reported as proof the rule is real not a slogan, both cut lessons (fine-tuning, dedicated endpoints) named explicitly as the cost of the refusal rule applying rather than hidden, and a verbatim code block quoting exactly what renders on the course's own page (the durability stamp + relationship disclosure lines) so the claim is checkable, not just asserted. isPreview: true, matching RULING-072's Week-0-always-ungated rule. _course.md's modules array updated with an m0 module positioned before m1, per RULING-072 s2 item 4's structural requirement."
    gate: "node scripts/content-lint/index.mjs <file> --json, this session: iterated three times (84 -> 87 -> 88 -> 91) fixing tier1A AI-writing markers, adding a genuine second H2 split (not padding — the cut-lessons material earned two beats: what's cut, and why cutting beats padding), and adding the verbatim-render code block, which also gave the lesson's own honesty claim a checkable receipt. Final: 91/100, ok: true, zero findings. make render-check: HTTP 200, real render confirmed, chrome markers present."
  - claim: course-md-finalized-4-lessons-fine-tuning-promise-removed
    state: SHIPPED
    commit: "profrod-site@a5e2902"
    check: "_course.md updated: lessons: 4 (was 2), duration: 31 min read (3+9+10+9, matches each lesson's own declared duration exactly, no rounding), title/description/tags/longDescription/whatYouWillLearn all edited to remove the fine-tuning promise (the original title said 'Running and Fine-Tuning Open Models'; now 'Running Open Models Honestly'), longDescription now states plainly that a planned fine-tuning lesson was cut and cites RULING-213 by number. modules array: m0 (Week 0) before m1 (lessons 01-03), lessonOrder arrays correct against the actual file IDs on disk (confirmed by direct ls cross-check, not assumed)."
    gate: "node scripts/content-lint/index.mjs content/courses/nebius-token-factory-in-production/_course.md --json, this session: ok: true, score 69/100 (floor 40, frontmatter pack), zero findings. make render-check ROUTE=/courses/nebius-token-factory-in-production, this session: HTTP 200, real render, chrome markers present."
  - claim: adversarial-currency-review-run-by-fresh-seat-one-stale-finding-fixed
    state: SHIPPED
    commit: "profrod-site@f287436"
    check: "Per RULING-069's standing discipline (a seat with no authoring stake, assume-stale default) and the coordinator's own explicit instruction to flag back rather than self-serve if the separation couldn't be achieved: spawned a fresh general-purpose subagent with zero prior context on this course or this session, instructed to re-fetch every external claim live and report CURRENT/STALE/UNCERTAIN per claim, fix nothing itself. RESULTS: 13 numbered findings. CURRENT (re-verified independently, matching this stream's own prior claims): base API URL/OpenAI-compatible shape (live-tested with real HTTP calls returning 401-not-404, confirming the routes exist), the August 2026 deprecation notice's Llama-3.3-70B-Instruct/date/replacement triple (word-for-word re-fetch), the June 2026 notice's 11-models/no-replacement/no-auto-reroute claim (word-for-word re-fetch, confirmed as a verbatim quote in the lesson, not a paraphrase), the 60+ model catalog claim, the Prosus 26x/200B-tokens claim AND its correct attribution (checked that neither lesson states it as a neutral fact), the November 5 2025 launch date, the GET /v1/models field spec, the relationship-disclosure frontmatter and its exact rendered text (independently traced through lib/courseGenre.ts's own function, not just trusted from lesson prose), and the cross-course receipt citations (independently re-read the actual sibling-course lesson files and confirmed the cited model strings and the 0.33s figure are real, present, accurate). STALE (one real, must-fix finding): lesson 02's closing CTA linked to a slug (03-fine-tuning-and-distillation-through-post-training) that was never authored — a leftover from the pre-cut course map, would have 404'd for a real reader. Related lower-severity staleness: lesson 01's body text and both lessons' non-rendering brief blocks (not-this/receipts fields) still described a 5-lesson map with fine-tuning as lesson 03 and dedicated endpoints as lesson 05. UNCERTAIN (reported, not resolved by guessing): whether Qwen/Qwen3-30B-A3B-Instruct-2507 (the named deprecation replacement) is itself currently live — the models-list endpoint requires auth this stream doesn't hold, confirmed by a direct 401 on a fresh WebFetch attempt this session; and the pricing-404 claim, independently re-confirmed this session with a fresh WebFetch returning 404 again. Both UNCERTAIN items are non-blocking: neither is asserted as settled fact in any shipped lesson."
    gate: "general-purpose subagent, fresh context, this session, 32 tool calls including direct curl/WebFetch against 6+ live Nebius URLs and direct reads of src/lib/courseGenre.ts and the sibling course's actual lesson files (not trusted from this course's own citations); its full report captured verbatim in this SOW's body s3"
  - claim: stale-cta-and-cross-references-fixed-reverified-rendered
    state: SHIPPED
    commit: "profrod-site@f287436"
    check: "Fixed per the review's findings: lesson 02's CTA href/label/description corrected to point at the real 03-reading-the-model-catalog-without-guessing lesson. Lesson 01's body text ('a managed fine-tuning pipeline, covered in lesson 03') corrected to state the fine-tuning gap honestly instead of pointing at a lesson that doesn't cover it. Both lessons' brief-block not-this/receipts fields corrected to describe the actual 4-lesson map (fine-tuning and dedicated endpoints both CUT, not assigned to lesson numbers that no longer mean that). Did NOT touch the correct, non-stale references to 'lesson 03 of tools-memory-and-multi-agent-systems' (the sibling course), which the review confirmed were accurate and should not be conflated with this course's own now-renumbered lesson 03."
    gate: "node scripts/content-lint/index.mjs on both files, this session: both re-scored 92/100 (unchanged from before the fix, confirming the correction didn't regress the score), ok: true, zero findings both. make render-check on lesson 02's route: HTTP 200. Direct verification beyond render-check: started the dev server, curled the rendered lesson 02 HTML, grepped for the actual href attribute, confirmed it now reads /courses/nebius-token-factory-in-production/lesson/03-reading-the-model-catalog-without-guessing, then curled that exact URL directly and confirmed HTTP 200 — the fix was verified end-to-end (link text AND link target), not just that the page hosting the link still renders."
  - claim: full-repo-regression-clean-both-revs
    state: SHIPPED
    commit: "n/a — verification only"
    check: "npx vitest run (full suite): 386 tests passed across 55 files, 0 failed, both after the lesson-03/Week-0 authoring pass and again after the currency-review fixes. npx tsc --noEmit -p .: exit 0, both times."
    gate: "direct command execution, this session, output captured both times"
  - claim: git-committed-explicit-pathspec-three-commits-this-rev-none-bypassed
    state: SHIPPED
    commit: "profrod-site@a5e2902 (lesson 03 + Week 0 + _course.md update), profrod-site@f287436 (currency-review fixes)"
    check: "Two work_repo commits this rev, each staged by explicit named pathspec, never git add -A, never bare git commit, never --no-verify. Both passed pre-commit hooks (content-lint ran automatically on staged markdown both times, scores matched standalone runs exactly)."
    gate: "git log --oneline, git show --stat on both commits, this session"
---

# TUTORIAL-COURSES-NEBIUS SOW-3 — course complete at 4 lessons, adversarial currency review clean

**Created:** 2026-08-20 · **Status:** `SHIPPED` · **Supersedes:** none (continues the chain; SOW-1
and SOW-2's open items are now all closed).

Cites: `RULING-213-nebius-course-shape-four-lessons-relationship-date-today.md` (this rev's binding
continuation charter — s1 relationship_since confirmed, s2 lesson 05 cut and lesson 03's own
pre-authorized cut-if-unreceipted logic, s4 the execution order this SOW completes in full) ·
`RULING-069` (the adversarial currency review's standing discipline — assume-stale default, a seat
with no authoring stake) · `RULING-211` s5 (no softer floor, held throughout) · `RULING-072` (Week
0's spec and ordering, both satisfied) · `TUTORIAL-COURSES-NEBIUS-SOW-1` and `SOW-2` (this chain's
prior revs, both of whose open items this rev closes).

## 0 — WHAT THIS REV CLOSES

RULING-213 named a complete execution order: run lesson 03's receipt-gap recon and cut or author
accordingly; author lesson 04 (folded into the sequence as lesson 03 once the original lesson 03 was
cut); author Week 0 once the map settles; run the adversarial currency review before calling the
course publish-final. All four steps are done, in that order, this rev. Nothing from RULING-213's own
execution order remains open.

## 1 — LESSON 03'S RECEIPT-GAP RECON: NONE FOUND, CUT APPLIED

A dedicated research pass (full method in the ledger above) searched this repo's entire `content/`
tree and the org corpus's rulings/SOWs for any real, first-party record of Rod having fine-tuned or
distilled a model. Found none. The existing Nebius Academy relationship — real, dated, already
grounding lessons 01 and 02 — is entirely inference/serving/prompt-engineering work, never training.
Per RULING-213 s2's own pre-authorization, applied the identical cut-not-flag logic already used for
lesson 05: **fine-tuning is cut from this course's map**, not shipped as a generic vendor-tutorial
with a receipts-field admission.

## 2 — THE VACATED SLOT: A SHARPER RECEIPT THAN PLANNED

RULING-213 s2 item 4 named "model-selection-at-scale" as the promoted angle to fill the map. Fresh
recon this rev turned up something better than the original research anticipated: **Nebius's own
August 2026 deprecation notice lists `meta-llama/Llama-3.3-70B-Instruct`, discontinued August 31,
2026** — the exact model this site's own `tools-memory-and-multi-agent-systems` lesson 08 already
uses in shipped, lint-passed code. This turns "check the catalog, it moves fast" from generic advice
into a first-party-adjacent fact about this site's own prior work, with a real date and a named
replacement (`Qwen/Qwen3-30B-A3B-Instruct-2507`). Lesson 03 (`reading-the-model-catalog-without-
guessing`) is built entirely around this finding, plus the live `GET /v1/models` endpoint as the
actual mechanism a reader should use instead of trusting any snapshot, including this course's own.

## 3 — THE ADVERSARIAL CURRENCY REVIEW, IN FULL

Spawned a fresh subagent with zero prior context on this course, instructed per RULING-069's
discipline: assume every claim is stale until re-verified live, fix nothing, report CURRENT / STALE
/ UNCERTAIN per claim. Full findings (13 numbered items) are in the ledger's
`adversarial-currency-review-run-by-fresh-seat-one-stale-finding-fixed` entry verbatim. Summary:

- **CURRENT (10 of 13 checkable claims):** base API URL and shape, both deprecation notices
  word-for-word, the 60+ model catalog claim, the Prosus 26x/200B claim and its correct attribution,
  the launch date, the `GET /v1/models` field spec, the relationship-disclosure frontmatter and its
  exact rendered text (traced through the actual rendering function, not trusted from prose), and the
  cross-course receipt citations (independently re-read against the sibling course's real files).
- **STALE (1 real defect, fixed this rev):** lesson 02's closing CTA linked to a lesson slug that was
  never authored (a leftover from before the fine-tuning cut) — would have 404'd for a real reader.
  Plus lower-severity leftover prose in lesson 01's body and both lessons' non-rendering brief blocks
  still describing the pre-cut 5-lesson map.
- **UNCERTAIN (2 items, reported not resolved by guessing):** whether the named deprecation
  replacement model is itself currently live (the models-list endpoint requires auth this stream
  doesn't hold — confirmed by a direct 401, not assumed), and independently re-confirmed the pricing
  404 is still current. Neither is asserted as settled fact anywhere in a shipped lesson, so neither
  blocks anything.

The STALE finding was fixed through the same pipeline original authoring used (per RULING-069 s3):
corrected, re-linted (both lessons stayed at 92/100, zero findings, confirming the fix didn't cost
score), and verified end-to-end — not just that the page renders, but that the link's actual `href`
attribute now points at the real slug and that slug independently returns HTTP 200.

## 4 — FINAL COURSE SHAPE

**4 lessons + Week 0, all shipped, all >= 89:**

| # | Lesson | Score |
|---|---|---|
| 00 | Week 0: Friends Don't Let Friends Trust a Model Name (isPreview: true) | 91/100 |
| 01 | What Token Factory Actually Is, and the Honest State of Its Catalog (isPreview: true) | 92/100 |
| 02 | The Cost/Latency Framework: When Open Models Beat a Frontier API (isPreview: false) | 92/100 |
| 03 | Reading a 60+ Model Catalog Without Guessing (isPreview: false) | 91/100 |

`_course.md`: 69/100 against its own frontmatter-pack floor of 40, `relationship: "friend"`,
`relationship_since: "2026-08-20"`, `genre: "tool"`, `verified_at: "2026-08-20"`. Two lessons
(fine-tuning, dedicated endpoints) named as CUT in the course's own body text, not silently dropped.

## 5 — WHAT REMAINS, NAMED HONESTLY

Nothing owed against RULING-213's execution order. Two items exist only as future possibilities, not
open work: (1) if a genuine first-party Rod fine-tuning receipt ever surfaces, a fine-tuning lesson
could be authored then, same append-don't-revert logic RULING-211 s2 already establishes for
sponsorship; (2) the two UNCERTAIN currency-review items (a specific model's live status, behind an
auth wall this stream can't reach) could be closed by a seat holding a real Token Factory API key,
but neither blocks anything shipped. Courses-listing/nav wire-up is out of this stream's charter
entirely (per the sibling NIM/LangGraph streams' own precedent, that's the build stream's lane).

## CHANNEL AUDIT

The recon method and verdict, the sharper receipt found for lesson 03, the full currency-review
findings (all 13, not summarized away), the exact fix applied and how it was verified end-to-end, and
the final course shape with every score are all filed here in full — nothing left only in chat for a
resuming Claude to rediscover.

— `tutorial-courses-nebius` stream, 2026-08-20.
