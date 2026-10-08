---
name: thought-authoring
description: "Use this skill whenever you author a THOUGHT — a short-form entry in profrod-site (content/notes/*.md), the surface published as Thoughts. Triggers: banking one observation worth sharing, converting a paid lesson into a public note, drafting the day's social post, or writing the seed of a piece you may flesh out later. Do NOT use for articles (long-form, article-authoring-SKILL.md), handouts, or workshop cards. A thought carries ONE observation and its own X and LinkedIn phrasings."
---

# Authoring a THOUGHT

> **Teaches CLAUDE.md Rev 16 · profrodai RULING-007, -017 A2, -030, -032 §3/§5 and A2, -033 §3.**
> Synced 2026-08-07. If canonical is past Rev 16, or `make check-content` rejects something this
> skill permits, treat this skill as STALE and re-sync — **the gate and this document are one
> contract.**

## What a thought IS

**One observation, complete, in the time it takes to read a card.**

It is not a short article. It is not a teaser for something else. **It is the thing itself, small** —
and if it needs a second idea to make sense, it is an article you have not written yet.

**It is also a seed.** The surface exists so a thought can later be fleshed out into a larger piece;
when that happens the article credits it and the thought stays as filed (append-don't-revert).

**80–250 words of body.** Under 80 is a sentence with a title on it; over 250 it stops fitting the
card and belongs somewhere else.

## The frontmatter

```yaml
---
slug: "the-two-correction-rule"
title: "After Two Corrections, Start Over"   # see below — OPTIONAL by ruling
publishedAt: "2026-08-05"
tags: [claude-code, context]
xVersion: |                                  # the post, written for X
  ...
linkedinVersion: |                           # the post, written for LinkedIn
  ...
---
```

**`title` is OPTIONAL by `RULING-030 §1`** — a captured tweet has none, and where it is absent the
card renders the first line of the body as its heading. **It is still REQUIRED by the live schema
until `build` lands that change in all three places** (collection schema, the Zod validator, the
type). **Until then, give a thought a title.** When the change lands, this line goes.

**`kind` is ruled and not yet built** (`RULING-030 §2`): `note | tweet | short | linkedin |
substack`, with `source_url` for captured posts. **Do not add the field before the schema accepts
it** — an unknown key is a build failure, not a head start.

## `xVersion` and `linkedinVersion` — the part that makes this worth doing

**Every thought carries its own phrasing for both platforms.** Not a copy of the body: written for
the medium.

**X** — 2–4 short lines. Front-load the surprise. No preamble, no "thread 🧵", no hashtags.

**LinkedIn** — 150–250 words. A one-line opener, a blank line, then the argument in short
paragraphs. It reads slower and rewards the setup that X punishes.

**Why this matters:** twenty-eight thoughts on this site are simultaneously twenty-eight X posts and
twenty-eight LinkedIn posts. **The surface is the publishing engine, not a diary.**

**They are AUTHORING DATA and they never render on the page** (`RULING-032 §5`). A control that only
makes sense to the person who wrote the content does not belong on the page the content is published
to.

## The register

`RULING-007 §3`. **Plainly spoken, and shorter is where the register is easiest to break.**

**The failure modes short form invites, all of them banned:** the fake-profound one-liner; the
engagement-bait question; scarcity; the humblebrag receipt; the unmeasured claim. **"3x faster"
needs its measurement or it does not appear** — in a thought as much as an article.

**What works instead: a specific thing that happened, or a specific thing that is true.**
*"`grep -c` exits 1 on zero matches, which kills an `&&` chain where zero is the passing
condition"* is worth reading. *"Small details matter in engineering"* is not.

**The ZEO guardrail holds here too** (`RULING-017` A2): first mention on any surface is the full
phrase with the acronym. **In an 80-word thought that is expensive — so most thoughts should simply
not mention the term.** Use it when the thought is about it.

## Shape

**Open on the problem the reader recognises**, in one line. *"It gets it wrong. You correct it. Still
wrong."*

**Name the mechanism.** Why it happens, not just that it does.

**Close on the move.** What to do instead, stated as an instruction rather than a suggestion.

**Three beats. No headings, no bullets** — a thought with subheadings is an article in a costume.

## Before you file

- **`make check-content` passes.**
- **80–250 words of body.** Count it.
- **`slug` is subject-first**, lowercase, hyphenated, no dates (`RULING-005` A1).
- **Both `xVersion` and `linkedinVersion` present**, each written for its platform rather than pasted.
- **`publishedAt` set deliberately** — a batch filed on one day should carry the dates it will
  publish on, not twenty identical timestamps.
- **No duplicate `slug`** across the collection.
- **One observation.** If you can find two, file two.
- **Read the X version aloud.** If it needs the article to make sense, it is not finished.

**And the render is the verdict** (`CLAUDE.md §6`): the card is 9:16 and truncates at its boundary
(`RULING-032 §3`). **A thought that only works at full length will be read as a fragment by everyone
scrolling past it.**

THOUGHT-AUTHORING-SKILL-v1 — PROFROD Master, 2026-08-07
