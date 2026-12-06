---
id: "902"
slug: fixture-attention-video-overlay
title: "Fixture — Why Do We Even Need Attention? (video-overlay smoke test)"
description: "End-to-end fixture for T5 phase-e1-video-overlay: Rod (video-human host) poses the framing question; Prof Rod teaches; Mator tries; Quackster deadpans. Exercises the video overlay + extract + transcribe + bubble path."
series: "Sovereign Agents"
pillar: architecture
format: moments
characters: [profrod, profrod, mator, quackster]
tags: [fixture, video-overlay, attention, smoke-test]
cta:
  text: "This is a fixture episode, not for publication."
---

# Fixture: Why Do We Even Need Attention?

This is a **test fixture** for the T5 video-overlay pipeline, not a real episode.
It exists to drive a real end-to-end render with a video-human character (Rod)
interacting with the three drawn characters. See
`docs/runbooks/video-overlay-fixture.md` for how to run it.

Cast roles (do not "fix" these — they're the point of the test):
- **profrod** — video-human **host**. Opens, poses the framing question, observes,
  follows up. His moments are the ones that exercise extract + transcribe +
  the video overlay. His on-screen caption text comes from his recorded clip's
  transcription, so the `text:` below for profrod is an *expected/placeholder*
  line — the real caption is whatever Rod actually says on tape.
- **profrod** — drawn **teacher**. Answers Rod's question. Rime-synthesized.
- **mator** — drawn **eager student**. Tries, gets it slightly wrong first.
- **quackster** — drawn **comic relief**. Deadpan one-liner.

```yaml moments
- id: intro-profrod-01
  audio:
    kind: speech
    speaker: profrod
    register: intro
    text: "Okay, so everyone's talking about attention. But hang on — we already had ways for models to use earlier words. Why do we even need a whole new mechanism? What's the actual point?"
  visual:
    scene: lab
    camera: push-in
  characters:
    - id: profrod
      position: center
      size: lg
      variant: intro
      videoShape: rounded-rect
  bubbleStyle: speech
  frameCaption: "Episode 900 · Fixture"

- id: teach-profrod-01
  audio:
    kind: speech
    speaker: profrod
    register: explainer
    text: "Good question — and here's the thing. The old approach forced every earlier word through one fixed-size summary. Attention drops that bottleneck: each word can look directly at every other word, and decide for itself which ones matter."
  visual:
    scene: lab
  characters:
    - id: profrod
      position: left
      size: md
      videoShape: circle
    - id: profrod
      position: center
      size: lg

- id: try-mator-01
  audio:
    kind: speech
    speaker: mator
    register: confused
    text: "Wait — so every word looks at every other word? Doesn't that get expensive fast?"
  visual:
    scene: lab
  characters:
    - id: profrod
      position: left
      size: md
      videoShape: circle
    - id: profrod
      position: right
      size: md
    - id: mator
      position: center
      size: md

- id: quip-quackster-01
  audio:
    kind: speech
    speaker: quackster
    register: default
    text: "Quadratic. It's quadratic, Mator. Your GPU is already crying."
  visual:
    scene: lab
  characters:
    - id: mator
      position: left
      size: md
    - id: quackster
      position: center
      size: md

- id: observe-profrod-02
  audio:
    kind: speech
    speaker: profrod
    register: closing
    text: "Ha — okay. So the trade is: more flexibility, but it costs you. That's the part I actually wanted to understand."
  visual:
    scene: lab
    camera: pull-back
  characters:
    - id: profrod
      position: left
      size: lg
      variant: closing
      videoShape: sticker-card-tilted
    - id: profrod
      position: right
      variant: thumbs-up
      size: sm
  bubbleStyle: speech
```
