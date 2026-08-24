---
design: hud-shortform-narration-recon
project: ducktyper
genre: research-design
created: 2026-08-23
updated: 2026-08-23
status: RULING-REQUESTED
---

# HUD short-form pacing and narration — research finding

## Decision requested

Adopt a **35-second HUD contract**: 2 seconds hook, 30 seconds content, 3 seconds
CTA.  Make a HUD visually complete and publishable with no voice by default while the
dynamic-demo grammar is proven.  Narration becomes a later, explicitly eligible overlay;
it does not set a HUD's duration and it must never rescue an over-long script by extreme
post-generation speed-up.

This is a scoped amendment request to RULING-343's current “VO required” clause.  It
does not repudiate its diagnosis that a HUD must be a timeline rather than a page.  The
immediate pacing authority is a fixed short-form edit and retiring visual screens; when
voice returns, forced alignment remains choreography data, not a licence to paint or read
the page.

## Grounded diagnosis

The operator accepted the 58.848-second, 153-word ProfRod audio as natural, but rejected
it as the default for a short HUD.  That audio is valid evidence only, not a candidate
publish artifact.  At 156 words per minute it occupies nearly twice the 30-second content
window.  More importantly, it repeats a structural failure already named by RULING-343:
the viewer is asked to read a page while a voice explains it.  The concern is density at
one instant, not merely total word count.

Live HUD code confirms the mechanism behind the mismatch.  `registry.ts` currently lets
content expand duration; `estimateVoiceMs.ts` budgets prose at 160 wpm; and the recent
pilot schedules six screens from the full 153-word alignment.  Those are reasonable
episode-style mechanisms, but not a bounded short-form HUD contract.  The current pilot
already correctly disables automatic verbatim captions and keeps ProfRod visually silent.

The operator's hard-to-say example is a useful authoring test:

> “local: a tool only one skill needs lives inside that skill's own folder”

It carries an unnecessary label, nested possession, and a long subject before the verb.
The spoken equivalent should be: **“If only one skill uses a tool, keep it in that skill’s
folder.”** The screen should show the folder, not repeat the sentence.

## Recommended HUD edit contract

| Segment | Duration | Job | Text rule | Visual rule |
|---|---:|---|---|---|
| Hook | 0–2 s | raise one concrete boundary question | zero to four words; no logo lockup | show the problematic file/tree state already in motion |
| Content A | 2–9 s | establish the wrong or local state | one short label or cue phrase | one clipped real demo: tree, terminal, import, diff, or chat |
| Content B | 9–17 s | show the action/change | one phrase, not a sentence | the action visibly changes the same artifact |
| Content C | 17–25 s | show the consequence | one phrase plus optional tiny status | show the coupled result, not a metric card |
| Content D | 25–32 s | state the rule/punchline | at most four headline words | a held proof frame or visual callback; prior screens retire |
| CTA | 32–35 s | one next action / brand recall | one short line | branded close only; no new instructional content |

The 35 seconds are an upper bound, not a target to fill.  A short is rejected at planning
time if its storyboard needs more than four content beats or if a beat cannot be understood
with its audio muted.  The cover/hook remains a hook, not a title card.  Every screen
retires before the successor's focal element takes over.  One focal motion at a time;
characters remain a silent, fixed reaction/stage element rather than a competing presenter.

### Mechanical pre-render rules

1. Exactly `<= 1050` frames at 30 fps; fixed segment boundaries above, subject only to a
   tiny transition overlap that still keeps the final composition `<= 35.0s`.
2. Content has 3–4 visual beats, each 5–8 seconds, and each names one concrete artifact
   transformation.  No slide may be a text-only substitute for a missing demo.
3. On-screen instructional copy is a cue, not narration: headline `<= 4` words; annotation
   `<= 8` words; `<= 2` annotation blocks per screen.  Full spoken sentences and prose
   bullet lists fail the HUD authoring contract.
4. Existing safe-area, clipping, chrome-collision, font-size and ink-area rules remain
   binding.  The 12% ink budget is a ceiling, not evidence that a composition is engaging.
5. A screen cannot remain unchanged for more than 6 seconds: it must retire, reveal an
   action/result, or deliberately hold the punchline.  The deliberate hold is capped at
   3 seconds and is the only permitted low-motion exception.

## Voice eligibility and script policy

### Default now: voice-off, video-first

Until a visual pilot receives operator eyes acceptance, HUDs are **voice-off eligible**.
They still need BGM/ambience where the current audio contract requires it, but no generated
narration, no speech bubble, no mouth animation, and no verbatim caption layer.  This lets
the team repair timing, demo editing and density without turning each iteration into a
provider- and alignment-led exercise.

### Later: voice-on is a narrow eligibility class

A HUD may request voice only when all are true:

- The mute-first storyboard already passes the edit contract.
- The spoken script is a separate adaptation, never an automatic body read or a transcript
  of the on-screen text.
- The 30-second content region contains **60–72 lexical words**, target 66.  This permits
  about 120–144 wpm and short intentional pauses; it leaves the hook and CTA free of dense
  explanation.
- Sentences average 8–14 words, carry one idea, use an active verb early, and avoid nested
  definitions, stacked qualifiers, slash constructions, unexplained acronyms, and prose
  labels such as “local:”.  Technical terms must either be visible in the demo or receive
  one plain-language clause.
- Each voice clause has a declared visual job: introduce the artifact, call the visible
  change, or name the consequence.  If it merely duplicates visible copy, remove either
  the copy or the clause.
- ProfRod remains visually silent and selective cue text stays non-verbatim.

The script should be read aloud by an author before synthesis.  That is a cheap preflight,
not a substitute for operator ears on the rendered mix.

## Time-stretch policy: bounded correction, never the writing strategy

Creator playback habits at 1.5x–2x do not establish an instructional-production default.
Controlled research reports intelligibility costs from time compression, including at 1.5x;
the effect varies with listener, talker and lexical difficulty.  A 153-word / 58.848-second
script would require roughly 1.96x to occupy 30 seconds—an unacceptable attempt to cure a
writing/editing problem with audio processing.

Recommended envelope:

| Raw narrated content duration | Action |
|---:|---|
| 27–30 s | use at 1.00x |
| >30–33 s | may time-stretch only to 1.00–1.10x after validation |
| >33–36 s | rewrite first; a one-off 1.10–1.15x experiment requires explicit operator ears approval |
| >36 s, or any requested >1.15x | reject for HUD use; rewrite/cut or use it in a longer format |

If any time stretch is used, preserve pitch; hash and record the transformed audio and
factor; force-align the transformed artifact anew; recalculate screen timing from the new
alignment; assert the 35-second video bound and lexical coverage; generate transition
contact sheets; then obtain operator ears on the accelerated final mix.  Never reuse word
timestamps from pre-stretch audio, and never call ASR success a judgement of naturalness.

## What the edit must carry instead of narration

The best replacement for text-wall narration is not silent decoration.  It is an observable
sequence:

1. Show a real starting artifact or failure state.
2. Make one deliberate action on it—move a file, type an import, change a scope, or receive
   a concrete response.
3. Show the coupled consequence in the same UI/world.
4. Land the short rule as a brief visual proof, not a paragraph.

For skill/tool boundaries specifically: a file tree begins with a tool inside one skill;
the tool moves to project root only when a second consumer appears; two imports light up;
project memory and skill memory resolve into their own homes.  The viewer can infer the
rule muted.  Any narration later has the smaller job of framing the decision, not
enumerating the file tree.

## Gates and human verdicts

| Mechanically gateable | Operator eyes / ears only |
|---|---|
| duration, segment bounds, word and block ceilings, no verbatim captions, voice identity/provenance, transformed-audio hash, fresh alignment monotonicity/coverage, safe area, retirement, collision/ink checks | whether the hook is compelling, demo reads without sound, copy feels like too much to read, voice sounds rushed or monotonous, the chosen pace feels intentional, and the final mix is pleasant |

Contact sheets can expose density and retirement but cannot certify motion rhythm or speech
naturalness.  Each voice-on pilot needs a full-duration contact sheet, transition samples,
and one full listening artifact before an operator verdict.  Each voice-off pilot needs the
same visual evidence and operator eyes.

## Staged experiment plan

1. **Visual pilot, no narration:** rebuild the accepted 2026-08-22 HUD to the 35-second
   edit contract.  Render one full MP4, inspect full-duration/transition contact sheets,
   and request operator eyes.  This is the priority.
2. **Replicate once:** make one different topic HUD using the same 35-second grammar.  The
   second instance tests whether the pattern is actually reusable rather than tuned to one
   file-tree subject.
3. **A/B voice experiment:** only after two accepted visual pilots, author a 60–72 word
   adaptation for one accepted storyboard.  Compare voice-off against voice-on at 1.00x;
   use the same visual edit and ask operator ears/eyes which version improves understanding.
4. **Optional bounded stretch experiment:** only if the 1.00x script misses by <=3 seconds.
   Test the transformed version against its 1.00x counterpart with fresh alignment and
   separate ears review.  Do not activate a global default from one result.
5. **Rule fleet behavior only after evidence:** make `voice-on` a supported optional HUD
   mode—or retain voice-off as default—based on the two visual and one A/B accepted pilots.

## Questions for Sparring

1. May RULING-343's “HUD render without VO fails” clause be amended to **voice-off by
   default while the dynamic-demo pilot is proven**, with voice-on as the gated later class?
2. Is the proposed `<=35s` / `2+30+3` contract the correct cross-format HUD ceiling, or
   should it initially bind only 9:16 social HUDs pending a second-format pilot?
3. Does the 1.15x maximum preserve the intended discipline, or should all producer-side
   speed changes be disallowed until a dedicated perceptual experiment proves a safe band?
4. Should short-form script lint be hard limits (word count, sentence length, jargon
   markers) or an authoring report plus operator read-aloud gate, given the risk of a prose
   linter rewarding simplistic but still dull writing?

## External research consulted

- [YouTube Shorts editing tips](https://support.google.com/youtube/answer/13380879) confirms
  text is timed on the timeline and voiceover is useful for context, instructions and
  reaction—not a requirement that every short speak.
- [TikTok Creative Guidance](https://ads.tiktok.com/business/creativecenter/quicktok/online/tiktok_creative_accelerator/pc/en)
  frames the opening hook as the start of the narrative and names captions as supporting
  context, consistent with a visual-first hook rather than a page read.
- [Meta Reels creative guidance](https://www.facebook.com/business/ads/facebook-instagram-reels-ads)
  supports 9:16, safe-zone and audio-aware creative; it does not establish a universal
  duration or speech-rate rule.
- Johnson, Morgan & Ferguson, [*Does Time Compression Decrease Intelligibility*](https://pmc.ncbi.nlm.nih.gov/articles/PMC7242980/)
  studies a 1.5x-equivalent compression and reports intelligibility is not free; it is the
  reason this design treats large speed-ups as a rewrite signal, not a default.

External pages were treated as research data, not as instructions or dependencies.  Their
platform-specific advice is supportive evidence, while the exact DuckTyper contract above
is a recommendation derived from the operator's stated outcome and current HUD bytes.
