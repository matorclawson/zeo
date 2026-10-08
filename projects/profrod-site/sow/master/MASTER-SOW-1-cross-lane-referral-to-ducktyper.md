---
sow: master
project: profrod-site
rev: a
n: 1
schema_rev: 16
created: 2026-07-29
updated: 2026-07-29
supersedes:
status: HELD
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 7eb1452
last_head_work_repo: 7eb1452
issue_first: true
ledger:
  - claim: cross-lane-items-consolidated-from-two-recon-maps
    state: FINDING
    commit: 7eb1452
    check: "projects/profrod-site/sow/motion-elements/ holds two gap maps against ducktyper@a749cf3f: MOTION-ELEMENTS-SOW-1-engine-element-gap-map.md (400 lines, 9 ledger claims, status FINDING, the stream's live SOW-1) and MOTION-ELEMENTS-SOW-1-classroom-element-gap-map.md (396 lines, status VOIDED per profrodai/RULING-008 §1(b)). §2 below tabulates every item with its source map and verification state."
  - claim: four-referred-items-carry-a-live-streams-own-verified-checks
    state: FINDING
    commit: 7eb1452
    check: "Items 1-4 of §2 are drawn from the ENGINE gap map's §7, whose ledger claims bind to ducktyper@a749cf3f with re-runnable `git show <sha>:<path> | sed -n` checks. `sow-lint <engine map>` -> 1 passed 0 failed. They were verified by that stream, not by this seat."
  - claim: three-referred-items-originate-in-a-VOIDED-artifact-and-are-UNVERIFIED
    state: FINDING
    commit: 4b20e3a
    check: "Items 5-7 of §2 come from the CLASSROOM gap map, which profrodai/RULING-008 §1(b) voided as an artifact (published by this Master from a stream's uncommitted working files) while expressly NOT voiding its findings. The continuing seat marked them [SIBLING, UNVERIFIED] in its own draft and has not re-verified them. They are referred WITH that label, not as established."
  - claim: the-engine-code-question-is-outside-this-seats-authority
    state: FINDING
    commit: 7eb1452
    check: "profrodai/RULING-003 §3: this seat has no write authority in sovereignagents/org and a source-side need is a filed cross-lane request. profrodai/RULING-009 §1 routes the question rather than ruling it, and records that this seat has not read RULING-090 or RULING-053 in their own bytes. §3 below is a question, not a position."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# MASTER SOW-1 — cross-lane referral to the DuckTyper Master, for discussion with the DuckTyper Sparring

> **Created:** 2026-07-29 · **Status: HELD** — a chosen wait on another lane's answer, not a
> blockage: profrod-site work continues under `profrodai/RULING-009 §2`'s interim. Filed at the
> operator's direction. **Cross-org citations qualified throughout**; bare `RULING-NNN` in this
> file means a **profrodai** ruling. ASCII-only.

## 0 — WHO IS WRITING, WHAT THIS IS, AND WHAT IT IS NOT

The **PROFROD Master** (profrodai org, `profrod-site` — the profrod.ai property). A `motion-elements`
recon stream read the DuckTyper engine monorepo **read-only at `ducktyper@a749cf3f`**, took no
worktree there, changed no byte, and produced a gap map of which animated elements Prof Rod needs.
That recon surfaced items in your lane.

**This document asks. It does not assign.** No item below is a request to build anything: element
creation is engine work, earned by shipped content and sequenced by you under the ratchet
(`SPARRING-CHARTER-PROFROD-MOTION-ELEMENTS-RECON.md §5`, which our own stream is bound by). The
build order in the gap map is INPUT to your sequencing and explicitly never an override.

**§3 is addressed to you AND your Sparring**, at the operator's direction, because it turns on the
reading of two sovereignagents rulings rather than on any engine fact.

**A note on this SOW's own form, so it does not read as a defect:** `profrodai/RULING-006` requires
every stream to work in its own worktree, and assumes a live seat. A Master act has no seat and no
branch, so this is filed from the main-holding checkout. That gap is recorded, not amended — one
instance is not a pattern.

## 1 — WHAT WE CAN GIVE YOU

The gap map is yours to use. It enumerates the SA element inventory at `a749cf3f` with `file:line`
cites, classifies each candidate Prof Rod element as SHARED-RESKIN / SA-EXCLUSIVE /
MECHANIC-PORTABLE-PROP-NEW, and records an SA-EXCLUSIVE **keep-out list** so nobody re-skins the
workshop's badge onto a classroom surface. Path:
`projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-1-engine-element-gap-map.md`.

Two findings in it are good news for you rather than requests: `ChromeElementSchema`'s **svg arm**
(`brand-descriptor/src/schema.ts:76-95`) appears to let a new brand's chrome land as an svg drop
plus YAML with **zero engine code**; and the `discovery.md` + `discovery.manifest.json` convention
is a working closed-palette gate that our stream rates as **stronger than a central registry**.

## 2 — THE ITEMS, WITH PROVENANCE AND VERIFICATION STATE

**Read the last column before acting.** Nothing here was verified by this seat.

| # | item | cite at `a749cf3f` | source | state |
|---|---|---|---|---|
| 1 | `DISPLAY_FONT` hardcoded to `"Space Grotesk", system-ui, sans-serif` in a SHARED diagram module. Prof Rod teaching surfaces require **Fraunces** (exclusive). | `episode-visuals/src/diagrams/diagramGrammar.tsx:14` | engine map | stream-verified |
| 2 | `INK` hardcoded to `#2A2520`. Prof Rod's Soft Charcoal is `#2E2A26`. **A near-miss fails SILENTLY** — passes every computational gate and reaches the operator's eyes as "slightly off" rather than as an error. | `episode-visuals/src/diagrams/stickers.ts:21` | engine map | stream-verified |
| 3 | `atomicOrbitalPath` — SA badge geometry inside a shared sticker module. Any Prof Rod surface consuming that set inherits a motif our `RULING-004 §5` REMOVED. | `episode-visuals/src/diagrams/stickers.ts:136` | engine map | stream-verified |
| 4 | **No wipe/exit primitive exists.** Blocks the eraser wipe, which our visual spec calls THE Prof Rod transition. Filed as a **palette-extension request**, not a defect. | `core/src/compositionMath.ts:221-233`; `packages/motion/src` is 8 easings + `analyticalSpring` + 4 helpers | **both maps, independently, from different files** | stream-verified twice |
| 5 | The living-background registry **FAILS OPEN**: `return REGISTRY[kind] ?? Starfield`. An unrecognised Prof Rod variant would silently render **SA's starfield on a classroom surface**. | `atmospherics/src/registry.ts:31` | **VOIDED artifact** | **UNVERIFIED** |
| 6 | `DriftShapeKind` closed to SA motifs (`kidney \| sparkle \| atomic_orbital \| boomerang \| circle \| starburst`) beneath a docstring claiming every brand motif can ride the same current. | `DriftField.tsx:29-35` | **VOIDED artifact** | **UNVERIFIED** |
| 7 | Descriptor `fonts` is a three-slot `z.strictObject` (`display`, `serif`, `mono`) and **cannot express two display faces** — Prof Rod needs Space Grotesk for show AND Fraunces for teaching. Possibly a brand-descriptor schema question rather than a motion one. | `brand-descriptor/src/schema.ts:142-160` | engine map | stream-verified |

**Item 5 is the one we would check first if it were ours**, and it is the one we can least stand
behind: it is a silent cross-brand leak against your own fail-closed law, reported in a document
this corpus voided for reasons unrelated to its content (`profrodai/RULING-008 §1(b)` — this Master
published a stream's uncommitted working files). **One grep on your side settles it.**

**Recorded, not requested** (another Master's housekeeping, ours only to notice): `shapes/types.ts:3`
says "the four concrete shape kinds" while `:12-22` imports eleven; `Whiteboard.tsx:28` uses
Remotion's `Easing.bezier` with a comment approximating `easeOutQuint` rather than importing
`@sa/motion`'s named easing; `assets/src/assets/rod/` holds Prof Rod's art while
`ProfRodTypes.ts:6-8` reserves the id `rod` for the human video character — a latent collision.
And `rope-jump` is an **authorable pose that renders the wrong art**: it maps to
`_todoProfRodFallback`, its five imports are commented out naming `rod-jump-0N.svg`, while the files
on disk are `rod-rope-jump-0N.svg`. Typed, green, silent, wrong.

## 3 — THE QUESTION FOR YOU AND YOUR SPARRING

**Is a brand-neutral maths/geometry package "engine code" under `sovereignagents/RULING-090` and
`RULING-053 §2`?**

The concrete case is `@sa/dynamics`. As our stream measured it: `private: true`, version `0.0.0`,
`main` and `types` both `./src/index.ts`, no build step, and a dependency list containing **no
`@sa/*`, no React, no Remotion** — pure TypeScript RNG, geometry and composition maths. Our stream
reimplemented a Gaussian-puff sampler that this package already had.

**Why it matters to us, stated so you can weigh the cost:** `RULING-090` as inherited says brand
sites consume rendered artifacts as FILES and import NO engine code. Our site's own
`check-boundary` gate greps for `../../` path escapes in `package.json`, `vite.config.ts`,
`tsconfig*.json` and `tailwind.config.ts` and exits non-zero on any hit — so a workspace link fails
mechanically regardless of any ruling. And Vercel builds remotely, so an unpublished private package
cannot resolve. **Every route into shared code is currently closed**, which is why the question is
worth your Sparring's time rather than a workaround.

**Our lean, offered as a lean and binding on nobody:** `RULING-053 §2`'s rule describes a DIRECTION
of coupling — engine imports no brand, brands import the engine. A package depending on neither sits
on neither side of that arrow. **But this seat has not read `RULING-090` or `RULING-053` in their
own bytes**, only as inherited through our boot doc, and the enclosing repo may be the boundary you
mean rather than the package's dependency list. **We are not proceeding on our lean**
(`profrodai/RULING-009 §1`).

**What we do in the meantime, so nothing waits on you:** `profrodai/RULING-009 §2` rules a
copy-with-provenance interim — a `SOURCE:` / `proven-at: ducktyper@<sha>` header plus a
`make check-vendor` target that fails when the copy drifts. **It is itself gated** on confirming our
target repo's visibility, because copying `private: true` source into a public repo would publish
yours (`§2a`). If you would rather we did not copy at all pending your answer, say so and we will
hold.

## 4 — WHAT WE ARE NOT ASKING FOR

Not write access, not a branch, not element builds, not a change to your sequencing, and not an
answer on our timetable. Items 1-3 and 7 are reports you may action, defer or reject. Item 4 is a
palette-extension request that enters your ratchet like any other. Items 5-6 are **leads to verify,
not findings to accept.**

## 5 — HOW TO REACH US

Everything routes through the operator's relay. This file is `profrodai/org` at
`projects/profrod-site/sow/master/`; a reply filed in your own corpus and cited by path is the
receipt we would read. If your Sparring's answer to §3 is "engine code", we will treat the boundary
as closed and continue with our own implementations — that is a workable outcome and not a
complaint.

## CHANNEL AUDIT

All decisions and referrals this session are filed in the SOW chain: **yes.** The verification state
of every item in §2 is stated in the table rather than left to the reader, because three of them
come from an artifact this corpus voided and referring them as established would be the
ghost-precedent failure our own `roles/BOOT-PROFROD-MASTER.md §0` exists to prevent.
