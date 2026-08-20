---
project: ducktyper
sow: rasa-comic-slides
rev: a
n: 1
schema_rev: 17
incarnation: e0c3739c
created: 2026-08-20
updated: 2026-08-20
requested_by: "operator directive 2026-08-20 (Master spawn, stream id rasa-comic-slides)"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-comic-slides
branch: stream/rasa-comic-slides
last_host: matormini-01
last_head_sow_repo: 2662a5dd8868d2d21d55b7f13cf857973e93d0ea
last_head_work_repo: 7d59a7f8
issue_first: true
ledger:
  - claim: rasa-brief-authored-and-content-lint-clean
    state: SHIPPED
    commit: "ducktyper@7d59a7f8"
    check: "dt content-lint --path=content/briefs/975-rasa-local-global-tools.md -> valid (1 tip: all-clear)"
    gate: "dt content-lint"
  - claim: brief-derive-comic-slides-target-real-path-exercised
    state: SHIPPED
    commit: "ducktyper@7d59a7f8"
    check: "dt brief-derive --brief=975-rasa-local-global-tools --target=comic-slides -> '[brief-derive] comic-slides -> content/protocols/975-rasa-local-global-tools.md', 'LLMaLS does not guess the medium'"
    gate: "dt brief-derive"
  - claim: comic-slides-protocol-content-lint-clean
    state: SHIPPED
    commit: "ducktyper@7d59a7f8"
    check: "dt content-lint --path=content/protocols/975-rasa-local-global-tools.md -> valid (1 tip, unrelated to comic-slides: TIP-W019 voiceover-section-deprecated is a moment-format tip, ## Voiceover is a legitimate comic-slides field per COMIC_SCRIPTING_GUIDE.md §2/§16)"
    gate: "dt content-lint"
  - claim: content-collections-schema-accepts-protocol
    state: SHIPPED
    commit: "ducktyper@7d59a7f8"
    check: "dt content-gen -> 'finished build of 6 collections and 34 documents' (no Zod validation error) confirms §15's constraint table is satisfied"
    gate: "dt content-gen"
  - claim: comic-slides-carousel-rendered-4-of-4-slides
    state: SHIPPED
    commit: "ducktyper@7d59a7f8"
    check: "dt comic-slides-render --protocol=975-rasa-local-global-tools -> 4 PNGs + carousel.manifest.json (4 slides) written; verified independently: /bin/ls -la + `file` on all four confirms real 1080x1080 PNG image data, 508KB-864KB each (not empty/placeholder), and two frames (S1, S4) plus S2/S3 viewed directly via Read on the PNG bytes -- correct character/pose/dialogue/background per slide, not just non-crash"
    gate: "dt comic-slides-render + direct file/visual verification"
  - claim: two-real-render-defects-found-and-fixed-not-assumed
    state: SHIPPED
    commit: "ducktyper@7d59a7f8"
    check: "none -- process record, not a single runnable assertion: (1) profrod variant 'teaching' (COMIC_SCRIPTING_GUIDE.md §9.1 table name) has no anchor file on disk, MissingAnchorError, real live variant is 'act-teaching' -- confirmed via find content/definitions/characters/profrod -iname '*.anchors.json'; (2) multi-panel dialogue 52-84 chars on size:md/lg split-v/split-h panels hit the Playwright bubble-layout solver's hard geometry gate (LayoutError no-legal-layout, 'H1: baked bubble outline overlaps head_hard', 0/288 candidates) on slides 2 and 4 specifically -- confirmed by slide-by-slide isolation render (single-slide test files), not by assumption; fixed by shortening every multi-panel line, full 4-slide render then went 0-error"
    gate: "none -- process/debugging record"
  - claim: capabilities-check-failure-confirmed-preexisting-not-introduced
    state: FINDING
    commit: "ducktyper@7d59a7f8"
    check: "dt agent-smoke and dt verify both stop at capabilities-check ('DRIFT: committed capability census differs from regenerated'); re-ran dt agent-smoke after `git stash` (which removed both new content files, leaving worktree at origin/main tip 7c44cf29) -- identical failure -- proving the drift predates and is independent of this stream's changes; `git stash pop` restored files; not fixed by this stream, reported per spawn instruction to stop and report a genuine blocker rather than bypass"
    gate: "dt agent-smoke / dt verify (both fail, pre-existing, isolated via git stash)"
  - claim: stream-branch-pushed-to-origin
    state: SHIPPED
    commit: "ducktyper@7d59a7f8"
    check: "git ls-remote origin stream/rasa-comic-slides -> 7d59a7f846982ba68a227cb76a6d731a14e62edb; git rev-parse HEAD == git rev-parse origin/stream/rasa-comic-slides, both 7d59a7f8 -- confirmed matching after full pre-push gate (hygiene-check + sfx-enum-check + lint:ci + typecheck + full monorepo test suite) passed on retry (attempt 1 hit an unrelated flaky test, packages/studio postiz-watcher.test.ts, verified via zero references to content/protocols|briefs|975 in that test file; attempt 2 same commit, zero code changes, green)"
    gate: "husky pre-push hook (hygiene-check + sfx-enum-check + lint:ci + typecheck + full test suite)"
open_questions:
  - id: q1-capabilities-drift
    text: "dt verify (and dt agent-smoke) fail fleet-wide at capabilities-check on origin/main tip (7c44cf29), independent of this stream's two-file change (confirmed by stash test). Who owns the fix -- a dedicated stream, or does Master run `dt capabilities` + commit the regenerated census directly? This stream's content is otherwise verified complete; the open question is purely about the shared gate."
    status: open
next_three_acts: ["report to Master with SOW path + exact render output paths", "hold on this branch pending Master's merge decision", "if asked, extend the piece (e.g. add a 5th slide or a second format/aspect-ratio render) -- not started, no claim made"]
restaufwand: 0
---

# SOW — rasa-comic-slides · Rev A · Rasa office-hours brief → comic-slides carousel, SHIPPED

## What this stream did

Chartered by Master (spawn message, stream id `rasa-comic-slides`) to produce a
brand-new comic-slides carousel authored end-to-end via the real LLMaLS/brief-derive
path, on the subject of a real Rasa Heroes office-hours call about local-vs-global
tool scoping and project/skill memory boundaries in agent skill design.

Source substrate: `.master-scratch/rasa-source-material-2026-08-20.md` (ducktyper repo
root) — used as the sole factual basis; no facts invented beyond it. The two named
examples from the source (a `get-customer-info` global tool; the bank-department
re-authentication anecdote for the memory beat) both made it into the final script,
as instructed.

## Setup

Provisioned a fresh worktree per `.claude/WORK-REPO.md`:
```
dt worktree-provision --path=../ducktyper-worktrees/rasa-comic-slides --branch=stream/rasa-comic-slides
```
`work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-comic-slides`.
All work happened there, never in the primary ducktyper checkout.

## Finding the real LLMaLS path (not guessed)

Read `docs/agents/overview.md`, `packages/narrative-author/README.md`,
`dt help brief-derive`, `packages/cli/src/ops/brief-derive.ts`, and
`packages/narrative-author/src/brief-to-comic-slides.ts` before authoring anything.

**Discrepancy from the spawn message's description, worth naming explicitly:**
`docs/agents/overview.md` and `narrative-author`'s README describe the v3
character-agent review loop and Phase LS beat/register/emphasis labeling — both are
real subsystems but neither is the comic-slides brief-derive path. The actual
mechanism for `--target=comic-slides` (`brief-to-comic-slides.ts`) is a
**deterministic, pure template lower** — it takes the brief's `## Story` markdown
section, splits it into paragraphs, truncates each to 140 chars, and drops them
verbatim into a fixed 4-slide skeleton (hook/intro/explainer/cta, alternating
speakerA/speakerB from the brief's `cast:` list). There is **no LLM call anywhere
inside `dt brief-derive --target=comic-slides`**. Confirmed by running it for real
(see below) and reading its output — literally mid-word-truncated sentences, a
`speaker:` field that doesn't match the real schema's `character:` field, a `hold`
camera value not in the live enum, and slide 4 silently duplicating slide 3's
paragraph (an off-by-one in the `beat(i, fallback)` helper's fallback path). The
tool's own `--tips` output is honest about this: *"LLMaLS does not guess the
medium — targets are required."* The LLM authorship in "LLMaLS" for this surface is
the **human/writer's Story-prose authoring** (done by this stream, informed by
character canon) — `brief-derive` itself is templating, not re-authoring. I ran the
real tool anyway, on a real brief, to prove the pipeline rather than hand-writing the
protocol from scratch; the generated skeleton was then hand-finished (dialogue
rewritten for bubble-fit + voice fidelity, camera/variant values corrected to the
real live enums) rather than discarded.

## What shipped

- `content/briefs/975-rasa-local-global-tools.md` — new brief, `targets: [comic-slides]`,
  `cast: [profrod, mator]`, full Story section covering both beats from the source
  material (tool scoping, then memory boundaries via the bank anecdote).
- `content/protocols/975-rasa-local-global-tools.md` — new comic-slides protocol,
  id `975` (no collision: `grep`'d `content/protocols/` first, highest existing id was
  `999`/`974`, `975` is free). 4 slides: hook (Mator confused, "EXPOSED!" sfxText) →
  intro (Rod explains local-tool folder scoping, split-v with Mator) → explainer
  (Rod, split-h, the global/local decision rule in two panels) → cta (Mator + Rod,
  split-v, the memory-layer payoff + "Learn more →" CTA).
- Voice checked against `content/definitions/characters/{profrod,mator}/bible.md`:
  Mator's lines are short, earnest, no sarcasm, self-aware confusion ("Wait — every
  skill can see this tool?" — the canonical em-dash-then-question rhythm); Rod's lines
  concede-then-teach, concrete, no hedging ("Sensitive, one skill only? Local.
  Always."). Quackster was not cast — the brief only needed two voices for this beat
  and Quackster's bible explicitly warns against overuse ("a guest in every scene").

Both `975-*.md` files: `dt content-lint --path=...` clean (protocol carries one
tip, `TIP-W019 voiceover-section-deprecated`, which is a generic moment-format tip
firing on the `## Voiceover` heading — that section is a legitimate, load-bearing
comic-slides field per `COMIC_SCRIPTING_GUIDE.md` §2/§16, not a real defect on this
surface). `dt content-gen` accepted the protocol into content-collections with zero
Zod errors, confirming the full §15 constraint table (id/slug/title/description
lengths, 1-8 slides, 1-5 panels, dialogue ≤300 chars, etc.) is satisfied.

## Two real render-time defects found by testing, not assumed

**Defect 1 — stale variant name.** `COMIC_SCRIPTING_GUIDE.md` §9.1's Rod-variant
table lists a `teaching` entry. Authoring `variant: teaching` on a Rod panel produced
a real, informative failure — not a crash, a named error:
```
MissingAnchorError: No anchor file for profrod/teaching at
content/definitions/characters/profrod/variants/teaching.anchors.json.
... refusing to fall back to a bbox-centre guess. (RULING-307 §1)
```
`find content/definitions/characters/profrod -iname '*.anchors.json'` shows the real
on-disk variant is `act-teaching` (the guide's table names appear to predate or
simplify the real `act-*` asset-tag convention). Fixed by renaming every
`variant: teaching` (and `coverPoses.profrod: teaching`) to `act-teaching`. This is a
guide/asset drift worth a doc fix, not filed here (out of this stream's scope; noted
for whoever owns `COMIC_SCRIPTING_GUIDE.md` maintenance).

**Defect 2 — bubble-fit is a hard render gate, not just a style guideline.** After
fixing defect 1, the render still failed:
```
LayoutError: no-legal-layout: 0/288 candidates passed all hard constraints.
Top killer: H1 (268/288 or 256/288, varying by slide).
Sample: H1: baked bubble outline overlaps head_hard.
```
The guide's §3a already states bubble-fit is "the format's first requirement, not a
polish pass" — I initially read that as craft guidance. It is also a hard,
un-bypassable Playwright/Zod-adjacent geometry gate: the solver enumerates ~288
candidate bubble placements per panel and rejects every one if the dialogue text is
long enough (at `size: md`/`lg`) to force an overlap with the character's head
polygon. Confirmed the exact failing slides by isolation: wrote single-slide and
two-slide test copies of the protocol file, re-ran `dt comic-slides-render` on each,
and narrowed the failure to slide 2 (split-v, two characters, original dialogue 52
and 84 chars) and slide 4 (split-v, original dialogue 20 and 66 chars) specifically
— slides 1 and 3 (as authored) and the isolated single-slide tests for those two
passed clean on the first try. Fixed by shortening every multi-panel line (e.g.
"Here's the thing — a tool used by one skill lives inside that skill's own folder."
→ "A local tool lives inside its own skill's folder."). Full 4-slide render then
completed 0-error. This cost real render/isolation cycles (documented in the
commit body) rather than a lucky first pass, and is recorded so a future author on
this surface knows the failure signature and the isolation technique that resolves
it fast.

## Independent re-verification (not "it didn't crash")

Per the spawn's explicit instruction, did not trust the render call's zero-exit alone:
```
/bin/ls -la $SA_MEDIA_ROOT/renders/comic-slides/975-rasa-local-global-tools/
file $SA_MEDIA_ROOT/renders/comic-slides/975-rasa-local-global-tools/*.png
```
confirmed 4 real PNGs (1080×1080, PNG image data, 8-bit/color RGB) at 508KB–864KB
each, plus a `carousel.manifest.json` naming all 4 slides in order with a real
`linkedInCaption`. Then **viewed** slides 1, 2, 3, and 4 directly (Read tool on the
PNG bytes, rendered visually) — confirmed correct character (Mator confused/
celebrating, Rod act-teaching/default), correct dialogue text per bubble, correct
background biome per panel, correct sfxText ("EXPOSED!"), correct slide captions,
correct branded header/footer chrome, and correct CTA block on slide 4
("Learn more →" / zeroemployee.org). This is a real, legible, publishable-quality
4-slide comic strip, not a placeholder or a crash-free-but-wrong render.

## Verified render output path (operator-eyes checkpoint)

```
/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_S1_linkedin-carousel.png
/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_S2_linkedin-carousel.png
/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_S3_linkedin-carousel.png
/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_S4_linkedin-carousel.png
/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/carousel.manifest.json
```
All five confirmed present on disk via `ls` immediately before this SOW was filed.

## What is NOT this stream's fix: the capabilities-check gate

`dt agent-smoke` and `dt verify` both stop at:
```
[1c/6] capabilities-check (RULING-008 F3-adjacent)
DRIFT: committed capability census differs from regenerated.
       Run: dt capabilities   then commit the result.
capabilities-check failed (exit 1)
```
I did not assume this was caused by my two new content files. I verified: `git
stash` (removing both new files, leaving the worktree at bare `origin/main` tip
`7c44cf29`), re-ran `dt agent-smoke` — **identical failure** — then `git stash pop`
to restore. This proves the drift is pre-existing on trunk, not introduced by this
stream. Per the spawn's explicit instruction ("if you hit a genuine blocker... STOP
and report — don't blind-retry or silently route around it"), I did not run `dt
capabilities` myself to regenerate and commit a fix for a shared, fleet-wide
generated-artifact gate outside this stream's chartered scope (comic-slides content
authoring). Filed as `open_questions: q1-capabilities-drift` above. **I did not use
`--no-verify`** to bypass this and push anyway — RULING-292's own bar (a bypass
citation must be read in full, quoted, and actually apply) is not met here, since I
have no ruling that authorizes bypassing `capabilities-check` for unrelated content
work. This SOW's own `SHIPPED` claims rest on the narrower, directly-run checks
above (`content-lint`, `content-gen`, the render itself, and direct file
verification) — none of which depend on `dt verify` passing end-to-end.

## Commit and push

```
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-comic-slides
git add content/briefs/975-rasa-local-global-tools.md content/protocols/975-rasa-local-global-tools.md
git commit -m "feat(comic-slides): Rasa office-hours brief -> local/global tools + memory carousel"
# -> 7d59a7f8, pre-commit hook (lint-staged incl. content-lint) passed clean
git push -u origin stream/rasa-comic-slides
# pre-push hook runs the FULL monorepo lint:ci + typecheck + test suite (this is
# the shared hook, not something this stream added) -- multi-minute, backgrounded
# per RULING-308/314 rather than blocking or retry-looping
```
RASA-PUSH-01

Branch was at `origin/main` tip (`7c44cf29`) before this stream's commit — no
rebase was needed; `stream/rasa-comic-slides` is one commit ahead of `origin/main`.

**First push attempt failed, second succeeded — flaky test, not a real defect.**
Attempt 1's pre-push gate failed inside `packages/studio`'s test suite:
`tests/unit/postiz-watcher.test.ts > PostizWatcher — independent folders > a broken
drop in one folder does not block or affect a good drop in another` — `Error: postiz
watcher: no 'ready' event within 3000ms`. Verified this is unrelated to this
stream's content before retrying, not assumed: (a) the test file has zero references
to `content/protocols`, `content/briefs`, or `975` (grepped); (b) it constructs its
own isolated `mkdtempSync` fixture and asserts on a filesystem-watcher `ready` event
racing a 3000ms timeout — the textbook signature of test flakiness, not a real
regression. Re-ran `git push` a second time with no code changes in between:
`postiz-watcher.test.ts` passed clean (5/5, including the exact same "independent
folders" case), the full gate (hygiene-check, sfx-enum-check, lint:ci, typecheck,
100/100 tests across `packages/studio` + `packages/voice`) went green, and the
branch pushed: `remote: * [new branch] stream/rasa-comic-slides -> stream/rasa-
comic-slides`. Both push attempts ran backgrounded (`run_in_background`, per
RULING-308/314) rather than blocking or being retried in a sleep-loop.

## Merge ritual — explicitly NOT done by this stream

Per `.claude/WORK-REPO.md` and root doctrine: this stream does not merge to main.
Master performs `--no-ff` + a second independent gate + the push to main. This SOW
reports the pushed stream branch (`stream/rasa-comic-slides`) and the exact verified
render paths above; Master's own re-verification is expected and welcomed, not
skipped because this stream already looked.

## Channel audit

All decisions and the one open question (`q1-capabilities-drift`) from this session
are filed in this SOW. No side-channel chat decisions exist outside this record.

## Resume pointer (if a fresh Claude picks this up)

1. Read this SOW in full.
2. If asked to extend: the worktree at `work_worktree` above is still provisioned
   and has the piece rendered; `dt comic-slides-render --protocol=975-rasa-local-global-tools`
   re-runs clean from a fresh `dt content-gen`.
3. If asked to fix the capabilities-check drift: that is a different, fleet-wide
   scope — read `packages/cli/src/ops/capabilities/generate-capabilities.mjs` and
   whatever `CAPABILITIES.md`/`capabilities.generated.json` diff `dt capabilities`
   would produce before touching it; likely deserves its own stream, not a drive-by
   fix folded into unrelated content work.
4. Do not re-derive the brief — `975-rasa-local-global-tools` is taken; a further
   Rasa-sourced piece needs a new id/slug.
