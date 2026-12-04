---
slug: profrod-note-treat-upgrade-as-reviewed-change
title: "Review a Model Upgrade: Count the Regressions (Prof Rod note, 2026-10-08)"
format: brief
cast:
  - profrod
  - mator
  - quackster
targets:
  - comic-slides
description: |
  Source-faithful facts for the existing engine route (dt brief-derive --target=comic-slides, Prof Rod brand).
  Supplied by ducktyper-ops as INPUT ONLY: plain facts from one primary source, no dialogue, no slide layout,
  no arc choice. The worked example is ILLUSTRATIVE (the note says so); it is not a real incident, so a
  story built on it must keep the "worked example, not a measurement" status. If the arc selector returns
  none-of-fit, that is an honest result, not a failure to work around.
tags: [brief, evals, model-upgrade, illustrative-example]
---

# Source facts

Source (linked, not copied): https://www.profrod.ai/notes/treat-a-model-upgrade-as-a-reviewed-change (2026-10-08; fetched 2026-10-15, page sha256 8f7ed876...b8e9c7). The note cites OpenAI's prompt engineering guide: https://developers.openai.com/api/docs/guides/prompt-engineering

## Story

A new model snapshot can raise an eval score and still break items that used to pass.

The way to review an upgrade is to treat it as a diff. Run the pinned current snapshot and the candidate on the same frozen eval set, with the same prompt, and compare item by item.

Two counts matter more than the headline difference. b is the number of items the current model got right and the candidate got wrong (regressions). c is the number of items the current model got wrong and the candidate got right (fixes).

Worked example, not a measurement of any model: suppose n = 300, b = 12 and c = 30. The accuracy gain is (30 - 12) / 300 = 6 points. Because both models answered the same items, the paired interval is tighter than comparing two separate accuracies, and the gain is 6 plus or minus 4 points at 95%.

The 12 regressions are the review. Read each one. If they cluster in one category, such as a tool the candidate stops calling or an output format it changes, that cluster is the finding, whatever the average says.

The check before the next upgrade: record b and c, not just two accuracies. File the list of regressed item ids with both model identifiers and the prompt version. Run the unchanged record twice first: if two identical runs already disagree beyond sampling noise, something unrecorded is varying, and the upgrade comparison has to wait. If the new model also needs a new prompt, evaluate that pair as its own configuration, so you know which change moved which items.

## Constraints from the source (for the author and the council)
- No real event occurred; the n=300, b=12, c=30 case is the note's worked example and must not be presented as something Prof Rod ran or measured.
- Caption, not slides, carries the source link, the illustrative qualifier and the OpenAI guide link (named only as the guide the note cites).
- Final slide is the follow call, handle @profrodai (existing brand outro; the engine's CTA adapter currently lets a source URL displace it, see SOW-49 gaps).
