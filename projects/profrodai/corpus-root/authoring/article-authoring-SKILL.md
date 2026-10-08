---
name: article-authoring
description: "Use this skill whenever you author or revise an ARTICLE in profrod-site (content/articles/*.md) — the long-form teaching pieces that carry the property's ranking and its argument. Triggers: writing a new article, rewriting a placeholder, adapting research into a published piece, or fixing an article the content linter rejected. Do NOT use for thoughts (short-form, thought-authoring-SKILL.md), handouts (the gated companion artifact), workshop cards (five facts, no prose), or course lessons (slides-derived, different contract)."
---

# Authoring a profrod.ai ARTICLE

> **Teaches CLAUDE.md Rev 16 · profrodai RULING-005 A1, -007, -017 A2, -026, -029 §4, -033 §§2/3.**
> Synced 2026-08-07. If canonical is past Rev 16, or `make check-content` rejects something this
> skill permits, treat this skill as STALE and re-sync — **the gate and this document are one
> contract and the gate wins** (`RULING-033 §4`).

**This skill is the specification `make check-content` implements.** Every rule below with a number
in it is a linter check. Where they disagree, that is a defect in one of them and it gets filed.

## What an article IS, and the three things it is not

**An article teaches one thing to a stranger who arrived from a search result.** It ranks, it
persuades, and it is complete on the page — nothing withheld.

| genre | job | length | gated |
|---|---|---|---|
| **ARTICLE** | teach one thing completely; rank | 1500–4000 words | never |
| **THOUGHT** | one observation, shareable | 80–250 words | never |
| **HANDOUT** | the part that cannot be read — prompts, scripts, checklists | any | **yes, by email** |
| **WORKSHOP CARD** | five facts an inviter matches against | ~80 words | never |

**If your piece is a list of tips, it is probably four thoughts.** If it is mostly commands to paste,
it is a handout. **Write the genre you actually have.**

## The frontmatter

```yaml
---
slug: "what-claude-code-actually-costs"   # SUBJECT-FIRST. see below
category: "Harness Engineering"           # one of the live set; do not invent
title: "What Claude Code Actually Costs — and Which Dials Move It"
excerpt: "..."                            # 120-160 chars. the search snippet AND the social card
readTime: "17 min read"                   # "N min read", honest
views: "New"
image: "/profrod-act-explaining-desk-edge.svg"   # 16:9, UNIQUE across the collection
author:
  name: "Rod Rivera"
  avatar: "/rod-headshot.jpg"             # THE HUMAN. never the character
publishedAt: "2026-08-06"                 # ISO
tags: [...]
keyTakeaways: [...]                       # 3-5, each a complete claim
---
```

**`slug` — the subject, never the occasion or the campaign** (`RULING-005` A1). What would a stranger
type into a search box? `clean-a-messy-customer-list-with-claude-code`, not `lse-2026` and not
`post-14`. Lowercase, hyphenated, no dates.

**`title` ≤ 60 characters** or it truncates in results and previews. A title that needs its own
explanation has already failed (`RULING-032` A2).

**`excerpt` 120–160 characters.** Shorter wastes the snippet; longer gets cut mid-sentence. **It is
read by three audiences — a searcher, a social card, and the listing page — so write it as a
standalone sentence, not a lead-in.**

**`image` — 16:9, unique, under the weight budget** (`RULING-033 §2`). **Two articles sharing an
image is a lint failure**; five once shipped identical and the index looked broken
(`RULING-029 §4`).

**`author.avatar` is the photograph.** **An article is written BY a person and ILLUSTRATED by a
character** (`RULING-029 §4(b)`). Prof Rod appears in the artwork and never in the byline. This binds
every article, forever.

## The register

`RULING-007 §3` and it is not decoration.

**A classroom, plainly spoken.** Explain rather than announce. **No hype, no scarcity, no unmeasured
productivity claims** — *"3x faster"* needs the measurement and its conditions, or it does not
appear.

**Say what you do not know.** The strongest pieces on this site carry a falsifier, a named limit, or
a published disagreement. **A page that only lists advantages reads as marketing to exactly the
reader this property wants.**

**Credit the lineage.** Coase, Simon, Beer, Williamson, Taylor, Nonaka — the ideas have parents.
**Coinage is claimed only for the formalized term** (`RULING-017 §3(b)`).

## The ZEO guardrails, binding on every public surface

**First mention is the full phrase with the acronym in parentheses:**
*Zero-Employee Organization (ZEO)*. **Bare acronym is in-context shorthand only.** This is both the
confusion fence and the winnable search position — the exact phrase is open, the bare acronym is not
(`RULING-017` A2 guardrail 1).

**The canonical definition page disambiguates ZBO** — zero-based organization, one letter away, same
semantic space (guardrail 3). Other articles need not, but must not conflate them.

## Structure that works

**Open on the reader's problem or a fact that reorganises it.** Not on your thesis, and never on a
definition. *"Anthropic measured it: users approve about 93% of permission prompts"* does more work
than three paragraphs of framing.

**One argument, developed.** An article that covers three things is three articles competing for one
slug.

**A visual beat every screenful.** A callout, a table, a diagram, a step block — `build` measured
four page rejections in one session and the shape was identical each time: **prose blocks where a
page needs composition** (`BUILD-SOW-23 §2`).

**Use the block kit, and only where it earns its place** (`/articles/the-content-kit` is the live
reference). **A block used because it exists is worse than the paragraph it replaced.**

**Close on what the reader does next**, then one `:::cta`. Never two.

## The rot register — required for product claims

**Any article making claims about a product that ships weekly ends with a dated table**: the claims
most likely to be stale within ninety days, and where to re-check each.

**No page about a fast-moving product should pretend to be timeless.**

**And it is applied with judgement, not ritual** — the Controlling article carries none, and says
why: contribution margin was settled in the 1950s and will outlast the pricing page.

## Before you file

- **`make check-content` passes.** It is in `make verify`; a red gate is not filed.
- **`title` ≤ 60, `excerpt` 120–160, `slug` subject-first, `image` 16:9 and unique.**
- **`author.avatar` is the headshot.** Not the character. Check it every time; it has been wrong
  before.
- **Every internal link resolves to a live route.** Four articles once pointed at `/school` before
  the route existed (`RULING-032 §0`). **Load the URL.**
- **First ZEO mention is the full phrase with the acronym.**
- **No unmeasured productivity claim survives in the body.**
- **A rot register if the piece makes product claims; a stated reason if it deliberately has none.**
- **Read it once as a stranger who arrived from a search result.** If the first screen does not tell
  them whether they are in the right place, rewrite the opening.

**And the one that is not mechanical:** the render is the verdict (`CLAUDE.md §6`). **A piece that
passes every check and reads as a wall of text has failed** — the operator has said so four times in
one session, and every one of those pages passed the gate first.

ARTICLE-AUTHORING-SKILL-v1 — PROFROD Master, 2026-08-07
