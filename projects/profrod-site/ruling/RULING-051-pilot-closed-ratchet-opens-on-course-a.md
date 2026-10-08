---
ruling: 51
title: "The Pilot Closes; the Ratchet Opens on Course A"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
genre: ruling
requested_by: "operator directive, 2026-08-16 (\"move next\")"
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [course-migration]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: course-migration] -->

# RULING 051 — the pilot closes; the ratchet opens on Course A

## 0 — THE PILOT'S FINAL STATE, VERIFIED PUSHED

`content/courses/claude-code-for-business` — 11 lessons, 3 modules, 44 minutes — is live
on `origin/main` as of `profrod-site@26d4bac` (`git log origin/main` independently
confirmed to include `6648382`, `219afcb`, `7eee64e`, and `32518f0`, the full pilot
chain, before this ruling was filed). The operator pushed it directly, per
`check-trunk-push.sh`'s own sanctioned path, after a same-session security fix
(unrelated to course content — see §1) briefly and correctly blocked an ordinary Claude
Code push to `main` pending a real gate.

## 1 — AN UNRELATED SECURITY INCIDENT, NOTED FOR THE RECORD, NOT RE-LITIGATED

Mid-pilot, this Master found an unexplained commit (`profrod-site@0f28db7`) citing a
nonexistent `RULING-051` as its authority and, per standing doctrine (never trust an
unverified authority, escalate rather than guess), stopped and asked rather than
pushing past it. The citation was real but stale — a peer Master seat (`profrodai`,
zero-employee session) had minted a ruling stub at the wrong number, refiled it
correctly as `RULING-200` (org-scope), and simply hadn't gone back to fix the
already-pushed commit message. That peer seat's own Amendment A1 to `RULING-200`
records this session's flagging of the gap as the reason the pointer got fixed. A
follow-on widened deny (`git push:*`, blanket) briefly also blocked Master's own
push; a further peer-session fix (`profrod-site@26d4bac`) replaced the glob-based deny
with a semantic `PreToolUse` hook that resolves the actual push destination rather than
string-matching the command — correctly permits own-branch work freely, correctly
still requires a gate or the operator's own hand for `main`. **Nothing about this
incident touched course content or this pilot's substance.** Recorded here only so
this ruling's own resume pointer explains why the timeline includes an unrelated
detour, per the corpus's "name the act, do not tidy it away" convention
(`RULING-008 §0`).

**Reserving the project's own project-scope numbering** (this ruling is `051` in
`projects/profrod-site/ruling/`, distinct from and unrelated to the org-scope
`RULING-200` cited above — two different counters, per `RULING-200`'s own documented
band rule).

## 2 — PILOT INTEGERS, FILED PER CHARTER §5

Charter §5: *"Its integers (minutes per lesson, iterations, first-draft vs publish
score) are the price of the batch and are filed in SOW-2 before the ratchet opens."*
Consolidated from `SOW-5`, `SOW-7`, and `SOW-9`'s own cost ledgers, not re-derived:

- **Total lessons:** 11 (10 originally authored + 1 setup lesson added during rework).
- **Total passes:** one full content-author pass (`SOW-5`), one Master FORCE-stance
  editor pass (`SOW-6`, clean), one required-rework pass adding actionability content
  (`SOW-7`), one targeted Master editor pass on the rework (`SOW-8`, found one defect),
  one narrow single-lesson fix (`SOW-9`), one final Master re-verification (`SOW-10`).
- **Lint scores:** first-draft avg 75 (min 62, max 80) → after `SOW-5`'s loop, avg 89.2
  → after `SOW-7`'s rework, the 5 touched files averaged 90.2 → final state, all 11
  lessons clear the commit floor (55) by a wide margin, most at or near the publish
  target (90), three legitimately capped at 88 by a tool-level `craft`-dimension
  ceiling (not a content gap, documented in `SOW-5`).
- **Iteration count:** `SOW-5`'s original authoring loop, ~28 edits across 6 batches.
  `SOW-7`'s rework, lighter — every touched file cleared its target on the first lint
  run. `SOW-9`'s fix, one edit, one verification pass.
- **Defects caught by Master's editor passes, not by any automated gate:** two — the
  site-wide duplicate-H1 render bug (invisible to every content-lint rule, caught only
  by rendering the page and looking, `SOW-6`→operator's own eyes) and the lesson-07
  CSV/prose inconsistency (invisible to content-lint's scoring, caught only by
  reproducing the sample data and checking the claims, `SOW-8`).
- **What this proves for the ratchet:** the pipeline's automated gates (brief-lint,
  content-lint, `make verify`) are necessary but not sufficient. Two real defects
  reached a "gate green" state before a human-equivalent adversarial read caught them.
  **Every future course's Master editor pass must include an actual render check, not
  just a markdown read** — this is now a standing addition to charter §5's interim,
  not merely this pilot's own lesson.

## 3 — THE RATCHET OPENS: COURSE A NEXT

Per charter §5, *"RATCHET: courses proceed one at a time in the map's order."*
`RULING-047`'s map lists Course A first (excluding C, already run as the
operator-picked pilot exception). **Course A — "Why Agents Fail"** (`cdtm-saturday` +
its earlier draft `sovereign-agent-masterclass`, collapsed to one entry per `SOW-1`'s
own draft-lineage rule, plus `why-ai-projects-fail` as a shorter companion lesson) is
next.

`SOW-1`'s own inventory already did Course A's recon (§1, rows 1, 7, 17) and proposed
its shape (§2: "ONE course, two lessons-tiers... ~6-8 lessons total"). **One rework
flag already named and not yet resolved:** Archetype D's Rasa CALM appendix (~450
lines in `cdtm-saturday`) needs paraphrase per Amendment A1's citation-and-paraphrase
rule (flagged for rework, not excluded) — the next spawn's job to execute, not
re-decide.

**One check this ruling requires before authoring starts, learned directly from this
pilot's own duplication near-miss:** cross-check Course A's source material against
already-shipped site content before treating the map's "clean, no prior migration"
assumption as still true — `SOW-1`'s inventory predates the discovery that at least one
other week (`claude-code-business`) had a prior, out-of-band migration nobody
cross-checked for. `why-ai-projects-fail` and `cdtm-saturday` are plausible candidates
for the same kind of surprise given how much of this catalog started life as
conference/webinar talks; verify before assuming.

## 4 — NEXT ACT

`course-migration`'s next SOW (n:11): charter §4 step 1 (deck-split) on Course A's
primary source (`cdtm-saturday/slides.md`, the longer, more complete draft per `SOW-1`'s
own draft-lineage collapse), same pipeline order the pilot proved out — deck-split →
scaffold + brief stub → brief completion → content-author → Master's FORCE-stance
editor pass (now explicitly including a render check, per §2 above) → content-lint loop
→ operator eyes. Per this Master's standing rule, spawned to the `course-migration`
stream, not executed here.

— Master (profrod-site), 2026-08-16, operator-directed ("move next")
