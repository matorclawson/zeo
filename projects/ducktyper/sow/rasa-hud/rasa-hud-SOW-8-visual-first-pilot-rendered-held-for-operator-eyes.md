---
sow: rasa-hud
project: ducktyper
n: 8
rev: 2
schema_rev: 17
incarnation: 7a1abf19
created: 2026-08-23
updated: 2026-08-23
supersedes: 7
predecessor: rasa-hud-SOW-7-visual-first-35-second-profrod-pilot.md
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-visual-pilot-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-20260822-profrod
branch: stream/rasa-hud-20260822-profrod-20260823
last_host: mator-mini-01
last_head_sow_repo: fed08d3
last_head_work_repo: ed671dd9
requested_by: "operator directive 2026-08-23"
status: HELD
lifecycle: HANDOVER
issue_first: true
done_when: "Operator eyes judge the complete visual-first 2026-08-22 ProfRod MP4 and its full-duration contact sheet; only after that verdict may this pilot be accepted, revised, or generalized."
restaufwand: 1
standdown_cause: GATE-CLOSED
standdown_ground: "The code and render gates passed; visual pacing and product-demo readability require the operator's perceptual verdict."
next_three_acts:
  - "Operator watches the MP4 and checks the full-duration contact sheet for density, action clarity, and the 35-second pacing target."
  - "If accepted, push/open the DuckTyper and org stream branches for Sparring/operator review; if rejected, revise only the pilot mode and rerender."
  - "Keep HUD narration disabled until the visual-first grammar is accepted; voice pacing remains a separate follow-up."
ledger:
  - claim: post-scoped-visual-first-contract
    state: SHIPPED
    commit: "ducktyper@8b6eb37c"
    check: "npm run typecheck -w @sa/hud-sm-shorts && npm test -w @sa/hud-sm-shorts → 144 tests green; beatBudget.test.ts proves demoMode skill-boundary computes a 35-second timeline."
  - claim: content-collection-and-extractor-preserve-the-pilot-mode
    state: SHIPPED
    commit: "ducktyper@ed671dd9"
    check: "npm run content:gen && node packages/hud-sm-shorts/src/render/extract-post.mjs --post=2026-08-22 → demoMode skill-boundary present and voiceoverDurationMs absent; focused HUD typecheck/tests green."
  - claim: profrod-visual-first-mp4-rendered
    state: SHIPPED
    commit: "ducktyper@ed671dd9"
    check: "ffprobe renders/hud/2026-08-22/20260823212203/2026-08-22_9x16_social.mp4 → h264, 30fps, 1035 frames / 34.5 seconds; manifest records brand=profrod and source SHA ed671dd9."
  - claim: full-duration-contact-sheet-produced
    state: SHIPPED
    commit: "ducktyper@ed671dd9"
    check: "ffmpeg sampled the full MP4 at 0.5fps into SA_Media/tmp/hud-review/20260823212203/2026-08-22_9x16_full-duration-contact-sheet.png; visual review remains operator-owned."
---

# SOW — Rasa HUD 8: visual-first ProfRod pilot rendered, held for eyes

SOW-7's post-scoped pilot is now a real 9:16 MP4. The design route did not
rewrite the generic `tool-of-the-day` reading template. It adds an opt-in
`demoMode: skill-boundary` that reaches the rendered props through both the
content collection and HUD extractor, then runs a concrete skill-folder/root
interaction.

The first render exposed a real false-green risk: the initial HUD schema accepted
the pilot field, but `content-collections.ts` stripped it before extraction. That
made the old voice-timed logic win. The correction is landed at `ed671dd9` and
was proved by reading the generated props: `demoMode` is present and
`voiceoverDurationMs` is absent. The final render is therefore visual-first,
with no narration or word captions.

The final video is 34.5 seconds (1,035 frames at 30fps), which is under the
operator's 35-second maximum. It presents a two-second question hook, a local
skill-folder action, a root-to-skill explicit import action, and a compact final
rule. The contact sheet samples the entire duration; its job is coverage, not a
substitute for watching the video.

## Operator eyes requested

Please watch the MP4 and inspect the contact sheet. The exact review question is:
**does the local-to-global action read as a dynamic product demo, with one focal
thing to read at a time, rather than as an animated text slide?** Also judge
whether the 34.5-second pace feels short and intentional.

No narration work follows from this SOW until that visual verdict is received.
