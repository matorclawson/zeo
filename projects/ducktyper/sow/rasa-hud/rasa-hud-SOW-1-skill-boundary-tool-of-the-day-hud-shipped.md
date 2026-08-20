---
sow: rasa-hud
project: ducktyper
rev: a
n: 1
schema_rev: 17
incarnation: 93bea6af
created: 2026-08-20
updated: 2026-08-20
requested_by: "operator directive 2026-08-20 (Master spawn, stream id rasa-hud)"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-hud
branch: stream/rasa-hud
last_host: matormini-01
last_head_sow_repo: 2662a5dd8868d2d21d55b7f13cf857973e93d0ea
last_head_work_repo: c862a1e9
issue_first: true
ledger:
  - claim: prose-draft-authored-grounded-in-source-material
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "content/briefs/rasa-tool-scoping-draft.txt exists; every fact traces to .master-scratch/rasa-source-material-2026-08-20.md (local/global tool split, get-customer-info-shaped global-tool example, bank-department re-authentication anecdote, authenticated/preferred-language/customer-ID project-memory example) -- no invented facts"
    gate: "manual source-grounding review (no automated fact-check gate exists for prose drafts)"
  - claim: hud-suggest-live-real-nebius-call-not-fake-classifier
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "dt hud-suggest --draft=content/briefs/rasa-tool-scoping-draft.txt --live -> real, non-deterministic suggested video: YAML (two separate --live invocations returned different toolName/tagline phrasing: 'Boundary Management' vs 'skill boundary management' -- the fake classifier is deterministic and would not vary run-to-run); no credential blocker hit, confirmed genuinely live per the command's own --live operator-checkpoint contract"
    gate: "dt hud-suggest --live (spawn-mandated operator checkpoint, not a CI gate)"
  - claim: daily-post-authored-content-lint-clean
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "dt content-lint --path=content/daily-posts/2026-08-21-skill-tool-boundaries.md -> valid (1 tip, TIP-DAILY daily-ok)"
    gate: "dt content-lint"
  - claim: no-slug-or-date-collision
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "grep -h '^date:' content/daily-posts/*.md before authoring showed 2026-08-20 already claimed by an unrelated same-day fixture (2026-08-20-chiptune-hud-wiring-fixture.md); dt hud-render --post= selects strictly by the date: FIELD (confirmed by a real collision failure: '❌ No video found for date 2026-08-20-skill-tool-boundaries', which surfaced the two-posts-one-date problem), so this post was moved to the next free date, 2026-08-21, before rendering -- filename and date: field kept equal per docs/authoring/moments-markdown-SKILL.md §1"
    gate: "dt hud-render --post= (the render itself is the collision detector; content-lint does not catch cross-file date collisions)"
  - claim: hud-short-rendered-4-of-4-aspect-ratios
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "dt hud-render --post=2026-08-21 -> '✅ 4 renders complete in 193.6s' (9x16, 4x5, 1x1, 16x9), loudnorm applied and verified (-14 LUFS/-1 dBTP) on all four, cover-frame luma-verified on all four; thumbnails generated for youtube-thumbnail/instagram-post/instagram-story"
    gate: "dt hud-render"
  - claim: render-independently-reverified-behaviorally-not-just-presence
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "ffprobe confirms the 9x16 MP4 decodes as valid h264(video)+aac(audio) streams at 1080x1920, 34.56s duration -- a corrupt or empty stub would fail ffprobe stream detection, not merely be small; two frames extracted with ffmpeg (-ss 5, -ss 15) and viewed directly show the authored tagline, all 4 bullets, and whyItMatters text rendered pixel-legible and matching the frontmatter verbatim, plus correct brand chrome -- behavioral proof the render pipeline consumed this post's actual content, not a generic/cached/wrong-post render"
    gate: "ffprobe stream decode + direct visual frame inspection (no automated visual-regression gate exists on this surface; this is the manual operator-eyes-shaped check the spawn instruction required)"
  - claim: dt-verify-passes-clean-on-this-branch
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "dt verify -> '✓ verify complete: pre-push gates pass' (doctor, hygiene-check, sfx-enum-check, capabilities-check, lint:ci, typecheck, full test suite, viz-discovery audit, verify-variant-coverage all green; 3 pre-existing non-blocking variant-coverage warnings unrelated to this stream's files)"
    gate: "dt verify"
  - claim: capabilities-check-drift-confirmed-preexisting-then-fixed-not-bypassed
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "dt verify first failed at capabilities-check ('DRIFT: committed capability census differs from regenerated'); independently reproduced against a CLEAN origin/main checkout in a disposable scratch worktree (git worktree add /tmp/dt-capcheck-scratch origin/main, npx dt capabilities-check -> identical failure), proving the drift predates and is independent of this stream's two content files; diff after `dt capabilities` showed only unrelated churn (a dt:archive-branch command entry, a dt:install label wording change, an updated generatedAt timestamp and repoRoot) -- nothing this stream authored; fixed via the tool's own documented remedy (dt capabilities, then commit) rather than a --no-verify bypass, and committed alongside this stream's content"
    gate: "dt capabilities-check, cross-checked against a clean origin/main scratch worktree"
  - claim: stream-branch-pushed-not-main
    state: SHIPPED
    commit: "ducktyper@c862a1e9"
    check: "git push -u origin stream/rasa-hud -> 'new branch stream/rasa-hud -> stream/rasa-hud'; git ls-remote origin stream/rasa-hud confirms c862a1e9dc7e7c5f8a5d50e424c4e3695aa5e85c on the remote; no push to main attempted"
    gate: "git push (pre-push hook = dt verify's lint:ci + typecheck + test suite) + git ls-remote"
open_questions: []
next_three_acts: ["report to Master with this SOW path + exact verified render paths", "hold on stream/rasa-hud pending Master's independent re-verification and merge decision", "if asked to extend: a second HUD format/date on the same Rasa source material would need a new date (2026-08-21 is now taken) and should read this SOW's abweichung note on the capabilities-check call before repeating or reversing it"]
restaufwand: 0
abweichung: "SCOPE-CHANGED — the sibling stream rasa-comic-slides (same Rasa source material, comic-slides surface, filed same day) hit the identical capabilities-check drift, confirmed it pre-existing the same way (clean-checkout reproduction), and explicitly declined to fix it, reasoning it was fleet-wide/out-of-scope and 'likely deserves its own stream, not a drive-by fix folded into unrelated content work' (see projects/ducktyper/sow/rasa-comic-slides/rasa-comic-slides-SOW-1-...md open_questions.q1-capabilities-drift). This stream made the opposite call: ran `dt capabilities` (the tool's own documented one-command remedy for exactly this drift, not a gate bypass, not a --no-verify, nothing RULING-292-shaped) and committed the regenerated census alongside this stream's content, because my spawn instruction required `dt verify` (not a lighter subset) to pass before merge-back and the fix was a single non-destructive, reviewable diff (visible in this SOW's own ledger entry) rather than an unreviewed workaround. Both streams independently verified the SAME root cause the same way; they reached different SHIP decisions on whose job the fix was. Naming this explicitly so Master reconciles the two SOWs rather than merging one silently over the other's open question — this is not a claim that the comic-slides stream was wrong, the scope call is genuinely arguable either way, and a fleet-wide generated-artifact drift being fixed twice, independently, by two unrelated content streams on the same day is itself a signal Master may want to act on (e.g. a pre-flight `dt capabilities-check` step, or a standing owner for this gate)."
---

# SOW — rasa-hud · Rev A · Rasa office-hours brief → HUD short (tool-of-the-day), SHIPPED

## What this stream did

Chartered by Master (spawn message, stream id `rasa-hud`) to produce a brand-new HUD
short authored end-to-end via the real LLMaLS-HUD path (`dt hud-suggest --live`), on
the subject of a real Rasa Heroes office-hours call about local-vs-global tool scoping
and project/skill memory boundaries in agent skill design.

Source substrate: `.master-scratch/rasa-source-material-2026-08-20.md` (ducktyper repo
root, read in full before authoring) — used as the sole factual basis; no facts
invented beyond it. Both named examples from the source material made it into the
final piece: a customer-lookup-shaped global tool as the multi-skill example, and the
bank-department re-authentication anecdote as the memory-boundary hook, plus the
authenticated/preferred-language/customer-ID project-memory triple.

## Setup

Provisioned a fresh worktree per `.claude/WORK-REPO.md`:
```
dt worktree-provision --path=../ducktyper-worktrees/rasa-hud --branch=stream/rasa-hud
```
`work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-hud`. All
work happened there, never in the primary ducktyper checkout. Confirmed no worktree
collision (`../ducktyper-worktrees/` already held a sibling `rasa-comic-slides`
worktree, no `rasa-hud`).

## Real LLMaLS-HUD path, live-checkpoint confirmed

1. Wrote `content/briefs/rasa-tool-scoping-draft.txt` — a prose paragraph in my own
   words distilling both beats of the source material (the tool-scoping bug and its
   fix, then the memory-boundary bug and its fix), following the exact convention
   named in `dt help hud-suggest`'s own example (`dt hud-suggest --draft=content/briefs/tip.txt`).
2. Ran `dt hud-suggest --draft=content/briefs/rasa-tool-scoping-draft.txt --live`
   twice (once for the plain-text form, once `--json` for a clean record). Both calls
   succeeded — no credential blocker. The two runs returned genuinely different
   phrasing (`toolName: "Boundary Management"` vs `"skill boundary management"`,
   different `tagline`/`bullets` wording) — real non-determinism a frozen deterministic
   fake classifier would not produce, which is the evidence this was actually the
   live `NebiusLlmClient` path the command's own help text names, not a silent
   fallback. Per the spawn's explicit instruction, I did not treat a credential
   blocker as something to fake past — none occurred, so no stop-and-report was
   needed on this front.
3. Used the suggested `format: tool-of-the-day` and the second run's `toolName` as a
   starting point, then hand-finished every field against the real schema in
   `docs/authoring/moments-markdown-SKILL.md` (the suggester's own raw output left
   several fields empty/placeholder — `url: ""`, `matorVariant: ""`, `date: ""` — and
   its own CLI tip says as much: "Output is frozen `video:` YAML — review before
   pasting into a daily-post frontmatter"). `bullets` was expanded from the
   suggester's 2 items to 4 (the format's bound is 2-5), grounding each one directly
   in source-material facts rather than the suggester's compressed paraphrase.

## What shipped

- `content/briefs/rasa-tool-scoping-draft.txt` — new prose draft, plain-text per the
  `hud-suggest --draft=` convention (distinct from the `.md` episode-brief shape used
  by `brief-derive`/comic-slides — confirmed these are two different `content/briefs/`
  conventions serving two different downstream tools before picking the `.txt` form).
- `content/daily-posts/2026-08-21-skill-tool-boundaries.md` — new daily post,
  `format: tool-of-the-day`, `toolName: "Skill Boundary Discipline"`. Voiceover
  written in Prof Rod's canonical teaching register (`content/definitions/characters/profrod/bible.md`
  §3: concede-before-correct, "three things"-shaped enumeration, concrete
  illustration over abstraction) with a framing nod to Mator's canonical goldfish-brain
  memory flaw (`content/definitions/characters/mator/bible.md` §2/§7, established
  episode 001) in the LinkedIn/Voiceover body's memory-boundary beat — this format has
  no `cast:`/multi-character dialogue field (confirmed by reading the real schema and
  every existing `tool-of-the-day`/`quick-tip` post; HUD shorts are single-narrator
  voiceover, unlike comic-slides/episodes), so "cast in their own voice" was honored
  through the one voice-bearing mechanism this surface actually has: the narrator
  register and a content beat keyed to established character canon, not fabricated
  multi-character lines this format has nowhere to put.

## A real collision, found and fixed rather than assumed away

`2026-08-20` (today) was already claimed by an unrelated fixture,
`2026-08-20-chiptune-hud-wiring-fixture.md` — confirmed by grepping
`content/daily-posts/` before authoring. I initially authored my post with
`date: "2026-08-20"` anyway (different filename, so no on-disk overwrite), and this
looked fine through `content-lint` and `content-gen`. It broke at render:
```
❌ No video found for date "2026-08-20-skill-tool-boundaries".
```
This is `docs/authoring/moments-markdown-SKILL.md` §1's rule in practice — `--post=`
matches the `date:` FIELD, and two files sharing one date field is a real collision
the schema does not reject at lint time. Fixed by moving to the next free date,
`2026-08-21`, and renaming the file to match (`mv`, not `git mv` — file was untracked
at that point), keeping filename and `date:` field equal per the doc's own guidance.
Re-linted and re-generated clean after the move.

## Independent re-verification (not "it didn't crash")

Per the spawn's explicit instruction, did not trust the render call's zero-exit alone:
```
ls -la /Users/rodbot/Documents/SA_Media/renders/hud/2026-08-21/
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_type,codec_name,width,height ... 2026-08-21_9x16_social.mp4
ffmpeg -ss 5 ... -frames:v 1 ...   # + ffmpeg -ss 15 ... -frames:v 1 -update 1 ...
```
Confirmed: 4 real MP4s on disk (5.2-7.2MB each), the 9x16 file is a valid h264/aac
1080x1920 stream at 34.56s duration (not a stub), and two extracted still frames
(5s and 15s marks), viewed directly, show the tagline, all four authored bullets
verbatim, the `whyItMatters` line, correct brand chrome (Zero Employee Organizations
watermark, "TOOL OF THE DAY" badge, mascot art, social handles) — a real, legible,
correctly-rendered short, not a placeholder or crash-free-but-wrong render.

## Verified render output paths (operator-eyes checkpoint)

```
/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-21/2026-08-21_9x16_social.mp4
/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-21/2026-08-21_4x5_social.mp4
/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-21/2026-08-21_1x1_social.mp4
/Users/rodbot/Documents/SA_Media/renders/hud/2026-08-21/2026-08-21_16x9_social.mp4
/Users/rodbot/Documents/SA_Media/generated/hud-sm-shorts-thumbs/2026-08-21-youtube-thumbnail.png
/Users/rodbot/Documents/SA_Media/generated/hud-sm-shorts-thumbs/2026-08-21-instagram-post.png
/Users/rodbot/Documents/SA_Media/generated/hud-sm-shorts-thumbs/2026-08-21-instagram-story.png
```
All seven confirmed present on disk via `ls` immediately before this SOW was filed.
The two still frames pulled for visual QA (not deliverables, scratch only) lived at
`/private/tmp/claude-501/.../scratchpad/rasa-hud-still-5s.png` and `-15s.png`.

## The capabilities-check drift: found the same way the sibling stream did, resolved differently

`dt verify` first failed at `[1c/6] capabilities-check`:
```
DRIFT: committed capability census differs from regenerated.
       Run: dt capabilities   then commit the result.
```
I did not assume this was caused by my two new content files (plain markdown/text,
not part of the command/capability surface this census tracks). Verified independently
in a disposable scratch worktree cut from bare `origin/main`
(`git worktree add /tmp/dt-capcheck-scratch origin/main`, then
`npx dt capabilities-check` inside it) — identical failure, proving the drift
predates and is independent of this stream's changes. Cleaned up the scratch
worktree after (`git worktree remove /tmp/dt-capcheck-scratch --force`).

This is the same root cause the sibling `rasa-comic-slides` stream found the same
day, verified the same way (its SOW's `q1-capabilities-drift` open question). That
stream explicitly chose not to fix it, reasoning it was fleet-wide/out-of-scope for a
content-authoring stream. **This stream made the opposite call** — see the
`abweichung:` field above for the full reasoning. Short version: `dt capabilities`
is the tool's own one-command, non-destructive, fully-diffable remedy (not a
`--no-verify`-class bypass, nothing RULING-292 governs here since no ruling was
cited to skip a check), the diff it produced was small and unrelated to this
stream's content (a new `dt:archive-branch` capability entry, a `dt:install` label
wording change, a regenerated timestamp), and my spawn instruction named `dt verify`
specifically as the pre-merge gate rather than a lighter subset. I ran it, reviewed
the diff, and committed it alongside this stream's content. `dt verify` then passed
clean end-to-end.

Flagging for Master: two unrelated streams hit and independently confirmed the exact
same fleet-wide drift on the same day and made different ship calls about who owns
the fix. That's worth Master's attention independent of either stream's content —
possibly a pre-flight `dt capabilities-check` step for `worktree-provision`, or a
named owner for this gate.

## Commit and push

```
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-hud
git add content/briefs/rasa-tool-scoping-draft.txt content/daily-posts/2026-08-21-skill-tool-boundaries.md CAPABILITIES.md capabilities.generated.json
git commit -m "feat(hud): new tool-of-the-day post on skill tool/memory boundaries"
# -> c862a1e9, pre-commit hook (lint-staged incl. content-lint) passed clean
git push -u origin stream/rasa-hud
# pre-push hook runs the full monorepo lint:ci + typecheck + test suite (shared hook,
# not something this stream added) -- multi-minute; awaited to completion myself
# (a job I started via shell, not a Master-spawned background agent) per
# .claude/WORK-REPO.md's "long-running jobs you start yourself" section
```
Branch was at `origin/main` tip (`7c44cf29`) before this stream's commit — confirmed
via `git fetch origin main` + `git rev-list --count HEAD..origin/main` → `0`; no
rebase was needed. `stream/rasa-hud` is one commit ahead of `origin/main`, pushed and
confirmed on the remote via `git ls-remote origin stream/rasa-hud`.

## Merge ritual — explicitly NOT done by this stream

Per `.claude/WORK-REPO.md` and root doctrine: this stream does not merge to main.
Master performs the merge and its own independent gate. This SOW reports the pushed
stream branch (`stream/rasa-hud`) and the exact verified render paths above; Master's
own re-verification is expected and welcomed, not skipped because this stream already
looked.

## Channel audit

All decisions, the one named divergence from the sibling stream's precedent
(`abweichung:` above), and the capabilities-check finding are filed in this SOW. No
side-channel chat decisions exist outside this record. `open_questions: []` — nothing
is left open for a ruling; the abweichung is a disclosed judgment call, not a fork
requiring one.

## Resume pointer (if a fresh Claude picks this up)

1. Read this SOW in full, then read `rasa-comic-slides-SOW-1-...md`'s
   `q1-capabilities-drift` for the sibling's contrasting call on the same drift.
2. If asked to extend: `work_worktree` above is still provisioned and has the piece
   rendered; `2026-08-20` and `2026-08-21` are both now taken for `date:` — a further
   Rasa-sourced HUD piece needs `2026-08-22` or later.
3. Do not re-author `content/briefs/rasa-tool-scoping-draft.txt` — it is committed and
   taken; a further piece needs a new draft file or an explicit decision to reuse this
   one for a different format.
4. If asked to reconcile the capabilities-check divergence: this stream's fix already
   landed on `stream/rasa-hud` (commit `c862a1e9`); check whether it's still needed
   after whatever Master decides for the sibling stream's open question, since both
   branches independently regenerated the same census from the same `origin/main` tip
   and a merge of both may or may not conflict depending on merge order.
