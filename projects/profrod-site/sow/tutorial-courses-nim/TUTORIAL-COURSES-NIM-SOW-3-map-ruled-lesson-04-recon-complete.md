---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 2
status: PROGRESS
lifecycle: DECISION-RECORD
binds: [tutorial-courses-nim]
requested_by: "ruling: RULING-065"
resolved_by: "ruling: RULING-067"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 5daec1d83634cc0f2636ba5312471974dd28f436
last_head_work_repo: 90b201068eda35e9cc66636d22b045294f10eb85
issue_first: true
restaufwand: 4
done_when: "Lesson 04 (image/video generation) is drafted and lint-clean above the 89 floor with its own genuinely-checked currency findings; _course.md is authored folding lesson 01 per RULING-067(A); lessons 05-06 remain HELD per RULING-067(B) until a real receipt lands or the operator directs otherwise; the course is reported complete to Master at 4 shipped lessons plus 2 held, not silently presented as a 6-lesson course."
ledger:
  - claim: both-open-forks-ruled-by-ruling-067-acknowledged-in-full
    state: FINDING
    commit: "n/a — reading a ruling, not landing one"
    check: "Read RULING-067 in full off the local worktree this session (org/projects/profrod-site/ruling/RULING-067-nvidia-nim-course-map-approved-lessons-05-06-held.md — staged, not yet committed to origin/main per the same --commit-check-corpus gate defect blocking this rev's own commit, confirmed via git show origin/main:<path> returning 'exists on disk, but not in origin/main'). Ruling (A): lesson count is 5, lesson 01 folds into _course.md's intro/prerequisites plus a short lesson-02 preamble, exactly as SOW-1's own lean proposed. Ruling (B): lessons 05-06 (self-hosting, production deployment) are HELD, not shipped fact-substituted like lessons 02/03 were — the ruling's own reasoning distinguishes a MECHANICAL PATTERN lesson (fact-substitution legitimate, per 02/03's own precedent) from a PRODUCTION CLAIM lesson (a vendor fact cannot stand in for 'did this actually work when someone ran it'). Held until the ZEO ITAM Verda/vLLM exercise produces a receipt, a different genuine receipt is found, or the operator explicitly directs otherwise (named in the ruling as the operator's own tradeoff call, not Master's to make unilaterally). Both SOW-1/SOW-2's open ledger entries are closed by this citation."
    gate: "direct Read of RULING-067 in full off the local worktree, this session"
  - claim: lesson-04-image-video-api-currency-recon-complete-mixed-precision-result-honestly-reported
    state: FINDING
    commit: "n/a — external recon, no repo write yet (lesson 04 itself not drafted this rev, per SOW-2's own stated next-act boundary: recon first, then drafting)"
    check: "WebSearch (3 queries) + WebFetch (2 of 4 attempted, 2 timed out) against NVIDIA's current NIM visual-generation and VLM docs, this session. RESULT, precise where evidence is direct, explicitly uncertain where it is not (per this corpus's own must-NOT-guess standard): (1) LLaVA and NVIDIA's own NeVA-22b are CONFIRMED superseded, fetched directly from docs.nvidia.com/nim/vision-language-models/latest/introduction.html: neither appears in the current VLM support matrix, which now lists Llama 3.2 Vision (11B/90B), Llama 3.1 Nemotron Nano VL 8B, Llama 4 Scout/Maverick, and several newer certified models (Kimi-K2.6, Mistral Medium 3.5, Nemotron-3-Nano-Omni) — a full-generation jump from the source tutorial's 2024 LLaVA-34B/NEVA-22b pairing. (2) Stable Diffusion XL: direct WebFetch to build.nvidia.com/stabilityai/stable-diffusion-xl timed out twice; NOT independently confirmed live or deprecated this session. Search-level evidence only: a newer sibling model, stable-diffusion-3.5-large, is confirmed present on the same catalog (build.nvidia.com/stabilityai/stable-diffusion-3_5-large) — SDXL's own current-vs-deprecated status is an OPEN ITEM, not resolved, and is named as such rather than assumed either way. (3) Stable Video Diffusion: search-level evidence only (docs.api.nvidia.com/nim/reference/stabilityai-stable-video-diffusion exists and was recently updated per search snippet), suggesting it is still listed, but a newer alternative model family (Wan2.2, 14B parameter, native i2v mode) is confirmed present on the same catalog as a newer option. SVD's own deprecated-or-not status is likewise NOT independently confirmed by direct fetch this session — named as open, not guessed."
    gate: "3 WebSearch queries + 2 successful WebFetch calls (VLM introduction page, neva-22b modelcard attempt timed out) + 2 timed-out WebFetch attempts (SDXL modelcard, twice), this session; every claim above is scoped to exactly what was fetched vs. what is search-snippet-only, per this corpus's own presence-vs-behavior verification doctrine"
  - claim: lesson-04-not-yet-drafted-recon-only-this-rev-per-stated-scope-boundary
    state: FINDING
    commit: "n/a"
    check: "SOW-2's own resume pointer named lesson 04's currency recon as the next unfenced act, distinct from drafting it. This rev completes the recon (partial: VLM roster fully confirmed via direct fetch; SDXL and SVD status confirmed only at search-snippet depth, with the direct-fetch gap named honestly rather than silently treated as equivalent evidence). Drafting lesson 04's body is the next act, not this rev's — the direct-fetch gap on SDXL/SVD should be closed first (a second WebFetch attempt or a different fetch target) so lesson 04's own body doesn't repeat this rev's precision-vs-uncertainty asymmetry inside a shipped lesson."
    gate: "n/a — a scope statement, not a runnable check"
---

# TUTORIAL-COURSES-NIM SOW-3 — both forks ruled and acknowledged; lesson 04 recon complete (mixed precision, honestly reported)

**Created:** 2026-08-20 · **Status:** `PROGRESS` · **Supersedes:** SOW-2 (`rev a`).

Cites: `RULING-067-nvidia-nim-course-map-approved-lessons-05-06-held.md` (both forks named in
SOW-1/SOW-2, ruled here — s0 A the lesson-count fold, s0 B the harder self-hosting-receipt call)
· `RULING-065` (this program's charter, unchanged) · `TUTORIAL-COURSES-NIM-SOW-1` and `-SOW-2`
(both fully superseded by this rev's citation, per the corpus's own citation-is-the-receipt
closure mechanism).

## BOTH FORKS RULED, ACKNOWLEDGED IN FULL

`RULING-067` was read in full off the local worktree this session (it is staged, not yet
committed to `origin/main`, per the same `--commit-check-corpus` gate defect this rev's own
commit is about to hit — confirmed directly: `git show origin/main:<path>` returns "exists on
disk, but not in origin/main"). Per this stream's own prior precedent (SOW-1's citation of
RULING-065 before that file had landed either, matching `MASTER-SOW-10 s3`'s allowance for
building against a self-lint-clean, not-yet-landed file by its bytes), this SOW cites RULING-067
now rather than waiting on its own landing.

**(A) Lesson count: 5, approved as proposed.** Lesson 01 (the landscape-survey lesson with no
receipt path even in principle) folds into `_course.md`'s intro/prerequisites framing plus a
short preamble inside lesson 02, exactly as this stream's own SOW-1 lean recommended.

**(B) Lessons 05-06: HELD, not shipped fact-substituted.** The ruling draws a real distinction
this stream had named but not fully resolved itself: lessons 02/03's fact-substitution (a dated,
checked vendor fact standing in for a first-party receipt) was legitimate because those lessons
teach a MECHANICAL PATTERN whose evidence is the worked example itself. Lessons 05-06 teach a
PRODUCTION CLAIM (self-hosting actually works, GPU sizing actually holds) where a vendor fact
substituted the same way would be exactly the generic-tutorial-with-serial-numbers-filed-off
failure the refusal rule bans. Held until a real receipt exists (ZEO ITAM week 3-4, or another),
or the operator explicitly weighs the ship-now-vs-wait tradeoff and directs otherwise. Not cut,
not folded to notes, not silently dropped: named, held, visible, exactly as `RULING-067` states.

## LESSON 04 CURRENCY RECON: DONE, MIXED PRECISION, REPORTED HONESTLY

Per this corpus's own must-NOT-guess standard and the presence-vs-behavior verification
doctrine, this rev reports exactly what was directly fetched versus what is search-snippet-level
evidence only, rather than treating both as equally solid:

**Confirmed by direct fetch (`docs.nvidia.com/nim/vision-language-models/latest/introduction.html`):**
LLaVA and NVIDIA's own NeVA-22b are fully superseded. Neither appears in the current VLM support
matrix. The catalog has moved a full generation: Llama 3.2 Vision (11B/90B), Llama 3.1 Nemotron
Nano VL 8B, Llama 4 Scout/Maverick, plus several newer certified models. This matches the same
staleness shape SOW-1 already found in the chat and reranking rosters.

**NOT independently confirmed, named as open rather than guessed:** Stable Diffusion XL's own
current-vs-deprecated status (two direct `WebFetch` attempts to its model card both timed out;
search-level evidence only shows a newer sibling, Stable Diffusion 3.5 Large, exists on the same
catalog) and Stable Video Diffusion's own status (search-level evidence only; still appears
listed, but a newer model family, Wan2.2, exists as an alternative). Both are flagged for a
second recon pass, not silently treated as either "still current" or "deprecated" on
snippet-level evidence alone.

## WHAT THIS REV DOES NOT DO

Lesson 04 is not drafted this rev — recon and drafting are separate acts, per SOW-2's own stated
boundary. `_course.md` is not yet written (correctly sequenced after all shipping lessons are
known, matching the `why-agents-fail` precedent's own order). Lessons 05-06 are untouched, per
`RULING-067`(B)'s explicit "no brief, no draft" instruction.

## RESUME POINTER

Next act: close the SDXL/Stable-Video-Diffusion direct-fetch gap (a second `WebFetch` attempt or
a different fetch target, e.g. the NIM Visual GenAI models page rather than an individual model
card) so lesson 04's own body doesn't inherit this rev's precision asymmetry. Then draft lesson
04, run it through the same brief -> avoid-ai-writing -> FORCE self-review -> content-lint-loop
sequence lessons 02/03 used. Then author `_course.md` folding lesson 01 per `RULING-067`(A).
Report the course complete at 4 shipped lessons (02-04 plus the folded intro) with lessons 05-06
explicitly named as held, not silently omitted, matching `RULING-067`'s own append-don't-revert
instruction.

## CHANNEL AUDIT

Both rulings' reasoning, the recon's honest precision/uncertainty split, and the resume pointer
are recorded here in full.

— `tutorial-courses-nim` stream, 2026-08-20.
