---
ruling: "330"
title: "guide-sweep#9's own corrected sow-lint-location doctrine is already fully
  taught by roles/TOOL-RUNBOOK.md:8 and already cross-pointed from
  authoring/sow-authoring-SKILL.md:201 - no further doc change is owed. SOW-01's
  original F-bis item 1 proposal (canonize a local checkout path) is confirmed
  dead on two independent grounds: the path itself no longer exists
  (RULING-319/zeo-release-SOW-6), and the doctrine it proposed adding was already
  independently superseded by the runbook before this stream ever ran."
authority: master
scope: ducktyper
status: ACTIVE
supersedes:
requested_by: "guide-sweep#9's own ruling-request (SS D): 'confirm no further doc
  change owed, or charter the small addition if Master disagrees'"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: projects/ducktyper/sow/guide-sweep/
conformance: "no conformance predicate - this ruling confirms an absence of
  required work, it does not bind future stream behavior"
cosign: "ducktyper-scope, small, no design fork - a straightforward confirm/
  decline-to-charter call. Not routed to Sparring."
binds: [guide-sweep]
binds-class: stream
genre: ruling
---

# RULING-330 — guide-sweep#9: confirmed, no further doc change owed

## The question

`GUIDE-SWEEP-SOW-09` asked Master to rule on one narrow fork: its own
investigation found `GUIDE-SWEEP-SOW-01`'s F-bis item 1 (propose canonizing a
local filesystem checkout path — `/Users/riverar/repos/profrodai/sovereignagents/sow-lint`
— as the documented way to find `sow-lint`) was dead twice over: the path no
longer exists (confirmed by `zeo-release-SOW-6`'s own cleanup), and — more
fundamentally — the *shape* of the proposed fix (a canonical local path for a
globally-installed `uv tool`) is wrong regardless of which path, since it
reproduces the exact multi-checkout ghost-binary failure `RULING-319` diagnosed.
SOW-09 found `roles/TOOL-RUNBOOK.md:8` already teaches the corrected doctrine
("The tool is a `uv tool` on PATH. No repo, no cd, no flags to find it.") and
`authoring/sow-authoring-SKILL.md:201` already cross-points to that runbook.
Its own stated lean: no further doc change needed. Ruling requested on (a)
confirm, or (b) charter the small addition if Master disagrees.

## Independently re-verified before ruling

Not accepted on the stream's citation alone:

```
$ grep -n "uv tool\|No repo, no cd" roles/TOOL-RUNBOOK.md | head -3
8:sow-lint is a uv tool on PATH. No repo, no cd, no flags to find it.
...
$ grep -n "TOOL-RUNBOOK" authoring/sow-authoring-SKILL.md
201:...see roles/TOOL-RUNBOOK.md for how to invoke it...
$ zeo --version
0.4.1
```

Both citations check out at the stated line numbers, read directly, not
paraphrased from the SOW. The runbook's own doctrine is correct and current
(matches `RULING-319 §4`'s bare-distribution-name install rule exactly) and
was authored independently of `GUIDE-SWEEP-SOW-01` — it never cites or adopts
SOW-01's dead path proposal, confirming SOW-09's own claim that the corrected
doctrine predates this ruling rather than depending on it.

## Ruling

**(a) Confirmed. No further doc change is owed.** The cross-pointer
`authoring/sow-authoring-SKILL.md:201 → roles/TOOL-RUNBOOK.md` already puts a
fresh stream one hop away from the correct, current doctrine before it ever
files a SOW. Adding a second, inline restatement of `TOOL-RUNBOOK.md:8`'s own
content directly into the skill's "Before you file" section would create a
second place the same fact lives — exactly the two-sources-of-truth shape
`RULING-076`/`RULING-319` exist to prevent, applied here to documentation
rather than to a binary install. One canonical statement (the runbook), one
pointer to it (the skill), is the correct shape; a third copy is not an
improvement.

**guide-sweep's own self-correction discipline, worth naming:** this chain
reopened itself from a resting `CLOSEOUT` specifically to fix a dead proposal
*before* any ruling could land on it, rather than let a stale fork sit and
wait to be caught later. That is the right instinct and is why this ruling
closes cleanly rather than chartering rework.

## A separate finding, surfaced while reading this chain to rule on it

While reading `guide-sweep#9` and the five other SOWs `zeo --triage .`
currently lists under "NEEDS MASTER" alongside it
(`comic-slides-bubbles#10`, `covers#30`, `covers-palette#5`, `covers-palette#6`,
`gsd-adoption#1`), Master independently confirmed — by reading each chain
forward to its actual current tip, not trusting the SOW number the triage
line names — that **all five of those other entries are stale**. Every one of
those chains has a later rev already `SHIPPED` or `HELD` with a ruling landed
(`comic-slides-bubbles` → SOW-20, `RULING-322`; `covers` → SOW-36; both
`covers-palette` entries → SOW-8, `SPARRING-RULING-COVERS-PALETTE-F3-PRIME`;
`gsd-adoption` → SOW-3, `RULING-321`). `guide-sweep#9` is the only one of the
six that is genuinely current and open.

This is not this ruling's scope to fix (it is a `zeo --triage` mechanism
question, not a doctrine question this ruling's own `binds:` reaches), but it
is named here plainly rather than silently worked around, per this corpus's
own "an instrument names the state it read" discipline (`RULING-220`) — a
future Master or the tool's own maintainers should treat "NEEDS MASTER"
staleness on same-day multi-rev chains as a real, reproduced gap, not a
one-off. Worth a line in `cli-productivity`'s own friction list if that
charter is picked up, since it is the same shape of problem (a mechanism
that looks authoritative sitting beside an uncorrected, stale result) as
several of tonight's other findings.

## Reception

`guide-sweep` may file its closing rev citing this ruling. No correction is
owed back to the chain — its own investigation, citations, and lean were
all independently confirmed correct.

- DUCKTYPER Master, 2026-08-20
