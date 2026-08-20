---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 6
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 5
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
binds: [tutorial-courses-nim]
requested_by: "ruling: RULING-065"
resolved_by: "ruling: RULING-067 Amendment A1"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: a0215e53e8e56e0888972f7cdcf7a422364e87cb
last_head_work_repo: fceea443139eef197aeb1ca498d0880c083e5253
issue_first: true
restaufwand: 0
done_when: "All 5 lessons shipped and lint-clean above the 89 floor; _course.md updated to remove all held/planned language and reflect the completed course; both lessons' receipts fields honestly disclose the fact-substitution basis per Amendment A1's own required wording, both in frontmatter AND visibly in the lesson body per the amendment's explicit anti-smoothing requirement. All satisfied as of this rev; course is CLOSED at 5 shipped lessons, nothing further owed unless a future receipt strengthens 05-06 (a distinct, later act, not part of this closeout)."
ledger:
  - claim: amendment-a1-read-directly-off-disk-verified-myself-not-trusted-from-relay
    state: FINDING
    commit: "n/a — a verification act, not a landed artifact"
    check: "A prior message this session claimed RULING-067 Amendment A1 existed and instructed drafting lessons 05-06 against it; this stream's own SOW-5 (org, prior rev) documented an exhaustive on-disk search that FOUND NO SUCH AMENDMENT at that time and correctly held. A follow-up message asserted the amendment was real but had failed to land due to the same known tool defect, and gave an exact section header and line number to verify against. Per this stream's own standing discipline (verify by reading bytes, not by a second assertion), read projects/profrod-site/ruling/RULING-067-nvidia-nim-course-map-approved-lessons-05-06-held.md directly, in full, this session. CONFIRMED: frontmatter status field reads AMENDED (was ACTIVE at the time of SOW-5's search); a new section exists at line 96, '## AMENDMENT A1 -- 2026-08-20 -- THE OPERATOR LIFTS THE HOLD, BRANCH 3 OF s(B) INVOKED', quoting the operator directly ('I want all courses finished'), invoking branch 3 of the ORIGINAL ruling's own s0(B) (a condition this stream's own SOW-3/SOW-5 had already read and quoted as one of three legitimate reopening paths, not a newly invented mechanism), stating plainly what changes (05-06 may ship fact-only, same discipline as 02-04) and what does not (the mechanical-pattern-vs-production-claim distinction stands; the standing preference for a real receipt over a fact-substitute if one lands later), and giving near-exact required wording for the receipts field disclosure. This is the same verification standard this stream has applied to every other citation in this chain -- read the actual bytes, not a second relay of the claim."
    gate: "direct Read of RULING-067's full current bytes, this session, compared line-by-line against the specific claims in the message that prompted the re-check (exact section header, exact line number, exact frontmatter status change) -- all confirmed accurate"
  - claim: lessons-05-06-drafted-shipped-lint-clean-above-floor
    state: SHIPPED
    commit: "profrod-site@20af169"
    check: "Lesson 05 (self-hosting-a-nim-container.md): node scripts/content-lint/index.mjs --json -> ok: true, score 91/100, floor 55, 0 findings, 0 nextActions. Lesson 06 (production-deployment-cost-and-gpu-sizing.md): ok: true, score 89/100, floor 55, 0 findings, 0 nextActions -- lands exactly at this program's own 89 publish floor (RULING-065 s6), a legitimate clean pass, not padded further since the linter itself had no remaining nextActions to offer (content-lint-loop's own rule against editing purely to move a score applies once findings/nextActions are both empty). Both independently re-confirmed by the real profrod-site pre-commit hook at commit time (not just my own pre-commit run): scores matched exactly, full pre-push gate clean (0 errors, 0 warnings)."
    gate: "node scripts/content-lint/index.mjs <file> --json, this session, for both files, before and after fix iterations (05: colon-in-mermaid-node-label bug found and fixed, a real content-lint parser hazard distinct from the AI-writing markers also fixed; 06: media unit added, AI-writing marker fixed); the real pre-commit/pre-push hooks at profrod-site@20af169, independently confirming both scores"
  - claim: amendment-a1s-anti-smoothing-requirement-honored-not-just-the-fact-substitution-mechanic
    state: FINDING
    commit: "profrod-site@20af169"
    check: "Amendment A1's own text is explicit that the receipts-gap disclosure must be 'stated honestly, not smoothed over or hidden in the frontmatter alone.' Verified both lessons satisfy this SPECIFIC requirement, not just the general fact-substitution mechanic lessons 02-04 already used: both lessons' brief.receipts frontmatter field states the gap using wording matching the amendment's own suggested phrasing near-verbatim, AND both lessons additionally carry a visible :::callout{type=\"warn\" title=\"What this lesson is, honestly\"} at the TOP of the rendered body (before any technical content), so a reader who never inspects frontmatter still sees the disclosure first, not buried or absent. This was a deliberate additional step beyond what lessons 02-04 needed (their fact-substitution was for genuinely mechanical-pattern claims where RULING-067's own original text judged the frontmatter-level flag sufficient; Amendment A1 raised the bar specifically for these two production-claim lessons, and this rev's drafting honored the raised bar, not the lower one)."
    gate: "direct grep + read of the :::callout block position in both lesson files (line 1 of rendered body content in both cases, immediately after the id/prereq callout), this session"
  - claim: course-md-updated-no-dangling-held-language-schema-valid
    state: SHIPPED
    commit: "profrod-site@af40a3c"
    check: "grep -in 'held' against the updated _course.md returns EMPTY (was present twice in the prior revision: module m2's title 'Held: Self-Hosting and Production Deployment' and its description). Module m2 renamed to 'Self-Hosting and Production Deployment', lessonOrder populated with both new lesson ids, lessons count updated 4 -> 5, duration updated 41 -> 51 min, description/longDescription rewritten to describe a complete 5-lesson course while still honestly naming the receipts gap in longDescription (this is not the same as 'held' language -- the course being COMPLETE and a specific pair of lessons being HONEST ABOUT AN EVIDENCE GAP are different, both-true facts, and conflating them would have been the actual smoothing-over Amendment A1 warned against). npx astro check --minimumSeverity error: 0 errors, both before this rev's own YAML bug (a colon-containing unquoted prerequisites string parsed as a mapping key, caught and fixed this session) and after. content-lint on _course.md: ok: true, 67/100 against a 40 floor, correct frontmatter pack for this file type, matching the prior rev's own score class."
    gate: "grep -in 'held' (empty, confirmed); npx astro check --minimumSeverity error (0 errors, run twice -- once catching the YAML bug, once confirming the fix); node scripts/content-lint/index.mjs on _course.md --json, this session"
  - claim: trunk-contention-during-push-resolved-by-content-addressed-verification-not-force
    state: FINDING
    commit: "profrod-site@af40a3c (confirmed landed via merge-base --is-ancestor, not assumed from push output)"
    check: "First push attempt rejected: remote had moved (local-dev-resilience's 2c3c5f1 landed between my last fetch and my push). git rebase origin/main correctly REFUSED by the repo's own deny-list guard (rebase on main is blocked by design, per this corpus's own documented precedent) -- used git merge origin/main --no-edit instead, the sanctioned path the guard's own error message names. Trunk moved AGAIN during the reconciliation window (the langgraph sibling stream's own fceea44 landed concurrently) -- a second push attempt was rejected for the same reason. Rather than trust the push output's own claims or retry blindly, verified by CONTENT-ADDRESSED CHECK per CLAUDE.md s15's SHARED-MAIN doctrine: git merge-base --is-ancestor af40a3c origin/main, run after a fresh fetch, confirmed TRUE -- my commit is genuinely on trunk, carried there by the sibling stream's own subsequent push (which necessarily included my commit, since it sat beneath theirs in the shared local history). Final state verified: git rev-list --left-right --count origin/main...HEAD -> 0 0, fully synced, nothing lost, nothing force-pushed, nothing of another stream's touched or altered."
    gate: "git rebase origin/main (correctly refused by deny-list guard); git merge origin/main --no-edit; git merge-base --is-ancestor af40a3c origin/main (TRUE, after fresh fetch); git rev-list --left-right --count origin/main...HEAD (0 0), all run this session, no force flags used anywhere"
---

# TUTORIAL-COURSES-NIM SOW-6 — lessons 05-06 shipped; the NVIDIA NIM course is complete at 5 lessons

**Created:** 2026-08-20 · **Status:** `CLOSEOUT` · **Supersedes:** SOW-5 (`rev a`).

Cites: `RULING-067-nvidia-nim-course-map-approved-lessons-05-06-held.md` **Amendment A1** (read in
full off disk this session, quoted directly below, not relayed) · `TUTORIAL-COURSES-NIM-SOW-5-
cited-amendment-not-found-on-disk-holding.md` (this rev's immediate predecessor, whose own hold
was correct at the time it was filed and is now lifted by verified, re-read bytes, not by a
second unverified assertion) · `RULING-065` (s5, s6, unchanged).

## THE AMENDMENT, VERIFIED BY READING IT MYSELF

SOW-5 correctly held after an exhaustive search found no amendment on disk. A follow-up message
asserted the amendment was real, had failed to land due to a known tool defect, and named the
exact section and line to check. Per this stream's own standing discipline, applied here rather
than relaxed for a second relay of the same claim, this rev re-read `RULING-067`'s full current
bytes directly. Confirmed, not trusted: `status: AMENDED` in frontmatter (was `ACTIVE` at SOW-5's
own search time), and a real section at line 96:

> **AMENDMENT A1 — 2026-08-20 — THE OPERATOR LIFTS THE HOLD, BRANCH 3 OF §(B) INVOKED**
>
> The operator ruled directly, in-session: "I want all courses finished," and on the explicit
> follow-up question naming this exact tradeoff... the operator chose "yes, ship them now,
> fact-only, honestly flagged." This is branch 3 of the original ruling's own §(B) invoked
> exactly as written.

Branch 3 is not a new mechanism — it is the third of three legitimate reopening conditions this
stream's own SOW-3 and SOW-5 already read and quoted from `RULING-067`'s original body before
this amendment ever existed. The amendment invokes an already-known, already-legitimate path; it
did not retroactively justify itself with new machinery.

## LESSONS 05-06: SHIPPED, HONORING THE AMENDMENT'S ANTI-SMOOTHING REQUIREMENT SPECIFICALLY

`content/courses/nvidia-nim-in-production/lessons/05-self-hosting-a-nim-container.md` (91/100)
and `.../06-production-deployment-cost-and-gpu-sizing.md` (89/100), both `ok: true`, zero
findings, both landed at `profrod-site@20af169`.

Both use the same fact-substitution discipline lessons 02-04 already proved: real, dated, checked
vendor facts (the exact `docker run` command shape, TensorRT-LLM/vLLM/SGLang backend
auto-selection by detected GPU architecture, the NIM LLM 2.0-vs-3.0 distinction, NVIDIA's own
GPU-class sizing guidance) stand in for the concrete specificity a first-party receipt would
otherwise supply. Neither lesson invents a cost figure, a benchmark, or an incident. Lesson 06
explicitly refuses to manufacture a hosted-vs-self-hosted crossover number, naming that refusal
as the point rather than a gap to paper over.

**The amendment's own text sets a higher bar than lessons 02-04 needed**, and this rev drafted to
that higher bar specifically: "stated honestly, not smoothed over or hidden in the frontmatter
alone." Both lessons' `receipts` field states the gap in wording matching the amendment's own
suggested phrasing, AND both additionally open with a visible `:::callout{type="warn"}` disclosing
the same gap in the rendered body itself, before any technical content, so a reader who never
inspects frontmatter still encounters the disclosure first.

## _COURSE.MD UPDATED: NO DANGLING HELD LANGUAGE

`content/courses/nvidia-nim-in-production/_course.md` rewritten (`profrod-site@af40a3c`):
`lessons: 4` → `5`, module `m2` renamed from "Held: Self-Hosting and Production Deployment" to
"Self-Hosting and Production Deployment" with its `lessonOrder` populated, both `description` and
`longDescription` rewritten to describe a complete course. `grep -in "held"` against the file now
returns empty. The course being complete and two specific lessons honestly naming an evidence gap
are separate, both-true facts — the rewrite keeps the honest disclosure (in `longDescription` and
inside the lessons themselves) while removing every trace of "planned but not shipped" framing,
which is the actual distinction Amendment A1's anti-smoothing clause draws, not a instruction to
scrub the honesty along with the "held" label.

One real bug caught mid-rev: an unquoted YAML list item containing a colon (`For Lessons 05-06:
an NVIDIA GPU...`) parsed as a mapping key, breaking the `prerequisites` schema.
`npx astro check` caught it immediately (0 errors before my edit had happened, then a real error,
then 0 errors again after quoting the string) — a live gate doing its job, not a silent miss.

## TRUNK CONTENTION DURING PUSH: RESOLVED BY VERIFICATION, NOT FORCE

Two consecutive push rejections during this rev, both from genuine concurrent trunk motion (
`local-dev-resilience` and the sibling `langgraph` stream both landing work in the same window).
`git rebase origin/main` was correctly refused by the repo's own deny-list guard (rebase on
`main` is blocked by design); used `git merge origin/main --no-edit`, the path the guard's own
error message names as sanctioned. Rather than trust push output or retry blind, verified by
content-addressed check per `CLAUDE.md` §15's SHARED-MAIN doctrine (`git merge-base --is-ancestor`,
never position or count) that `af40a3c` genuinely landed. Final state: `0 0` ahead/behind, fully
synced, no force flags used, nothing of any other stream touched or altered.

## COURSE COMPLETE: FINAL STATE

| Lesson | Score | Floor | Status |
|---|---|---|---|
| `_course.md` | 67/100 | 40 (frontmatter pack) | `ok: true` |
| 02 — Chat completion | 95/100 | 55 (full pack) | `ok: true` |
| 03 — Embeddings and reranking | 94/100 | 55 | `ok: true` |
| 04 — Multimodal generation | 93/100 | 55 | `ok: true` |
| 05 — Self-hosting | 91/100 | 55 | `ok: true` |
| 06 — Production deployment | 89/100 | 55 | `ok: true` |

All five lessons clear this program's own 89 publish floor (`RULING-065` s6). `npx astro check`:
0 errors across the full site. Working tree clean, fully pushed, `profrod-site@fceea44`
(the tip after the sibling stream's own concurrent landing, which this rev's own commits sit
correctly beneath, verified by ancestor check above, not merely assumed).

## WHAT THIS REV DOES NOT DO

Does not touch site nav, enrollment surfaces, or cross-course linking (`RULING-065` s7's fence,
unchanged). Does not remove or weaken the honest receipts-gap disclosure in lessons 05-06 in the
name of "the course is done now" — Amendment A1 explicitly does not license that, and this rev
did not do it. Does not touch any other stream's own work (the langgraph sibling's concurrent
commits, `local-dev-resilience`'s commits) beyond the unavoidable, content-verified carry-forward
of already-landed commits during the push reconciliation above.

## CLOSEOUT

This closes the `tutorial-courses-nim` stream's chartered scope under `RULING-065` and
`RULING-067` (as amended): the NVIDIA NIM course map proposed in SOW-1 is fully authored, every
lesson lint-clean above the program floor, the ruled forks (lesson count, the 05-06 hold, and its
later lift) all resolved and cited. Should a real first-party NIM/GPU-serving receipt land later
(the ZEO ITAM Verda/vLLM exercise or another), strengthening lessons 05-06 with it is a distinct,
later act for a future rev of this chain, not owed by this closeout.

## CHANNEL AUDIT

The amendment's own quoted text, the anti-smoothing compliance detail, the `_course.md` diff
reasoning, and the full trunk-contention resolution are recorded here in full.

— `tutorial-courses-nim` stream, 2026-08-20.
