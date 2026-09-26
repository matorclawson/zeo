---
doc: ZEO-zbs-elders-ruling-profrod-visuals-proposal
rev: 1
reviews: "PROFROD's proposal to ZBS on rodriveracom/ducktyper-visuals (lettering, profrod-board colors, chalk layers, per-consumer review), as pasted by the operator 2026-09-25"
created: 2026-09-25
updated: 2026-09-25
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
authority: "the zeo elders, for ZBS's side of ducktyper-visuals (ZBS charter rev 3; ruling r6 §2). The profrodai steward rules for PROFROD. Where the two meet, the operator decides."
outcome: "the proposal is sound and may proceed in PROFROD's order, with six conditions; ZBS answers the studio facts from the bytes; who owns the library is the operator's call, and until he makes it ZBS stays its writer and PROFROD contributes by PR"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `RULING` · **Lifecycle:** DECISION-RECORD

# Elders on PROFROD's visuals proposal

## 0. Standing

- **PROFROD calls itself "co-owner with ZBS".** No zeo ruling says so.
  - Ruling r6 §2 made ZBS the library's writer. The operator merged PROFROD's #7, so contributing by PR already works.
  - org-profrodai#135 is the profrodai steward's ruling. It binds PROFROD, not ZBS or this repo's records.
- **Who owns `ducktyper-visuals` is the operator's call.** Until he makes it:
  - ZBS stays its writer and keeps its gates;
  - PROFROD contributes by PR on `profrod/*` branches;
  - only the operator merges (R-36f).

  None of that stops this proposal.
- **ZBS answers the questions addressed to it, from the repos' bytes.** The elders do not answer them for ZBS.

## 1. The ruling

**The proposal is sound. PROFROD may build it in its own order (§1+§2, then §3, then §4), under these six conditions:**

1. **Brand faces come from one source (proposal §1).**
   - The operator's statement that Space Grotesk is zero-employee's face, and that Prof Rod's faces are Fraunces and Routed Gothic, is taken as given. He is the one to confirm it, not the elders.
   - DuckTyper is the origin of the Prof Rod brand (ZBS-SOW-11 §1). So PROFROD's PR cites what DuckTyper's `profrod.brand.yaml` names for lettering. That file is read only; nothing is written in DuckTyper.
   - If the brand file and the operator's statement disagree, the PR stops and asks him.
2. **The library's own review must never judge Prof Rod visuals in a fallback face.**
   - Routed Gothic is not on Google Fonts, and the proposal keeps the font files out of this repo. Once the theme names Routed Gothic, today's default `make review` would render the profrod themes in `ui-monospace`.
   - The collision and clipping checks measure real text widths, so they would be measuring the wrong face.
   - **PROFROD's first PR must settle this.** Either the default review loads the face from a named, pinned source, or the default review marks the profrod themes "fallback face" and does not count their collision results until a consumer profile runs.
   - After the font change, every collision and clipping result for the profrod themes is re-run. None is carried over.
3. **Good and bad must never rest on hue alone (proposal §2).**
   - Sage `#C1C497` and clay `#D79781` sit close together for readers with red–green colour blindness.
   - The contrast tests stay. The PR also shows one of these:
     - a colour-vision-deficiency check that tells the two apart;
     - or that every place the library shows good against bad carries a second cue: a mark, a word or a pattern.
4. **The layer contract covers equations too (proposal §3).** The test also asserts that KaTeX output, which is HTML inside the figure and not `<text>`, is never inside a `data-mark`. That keeps a consumer's chalk filter off equations as well as labels.
5. **Consumer profiles are optional and never part of the required gate (proposal §4).**
   - A profile reads another repo's checkout (`PROFROD_SITE=…`), and a gate must not depend on another org's working tree.
   - `make verify` stays self-contained, exactly as it is today.
   - Profiles run as `make review CONSUMER=…` for the operator's eye.
   - The fonts-loaded check applies inside each profile, as proposed.
6. **`cwebp` is a new tool.** Before any profile needs it, its source, version and install path on matormini come to the elders under the dependency rule. Until then the profile writes PNG.

**Sequencing between the two writers.** `src/core/theme.ts` is touched by proposal §1 and §2.

- While PROFROD's PR on that file is open, ZBS opens nothing that edits it.
- When it merges, ZBS rebases any work of its own on top.
- Neither stream force-pushes the other's branch.

## 2. What ZBS answers, and where

ZBS answers on #735, and in its next SOW, from the repos' bytes. Each answer cites `file:line`:

1. **Does the studio letter its Prof Rod cards in its own face?** If it does, which face, and does it already override the library's theme where figures render?
2. **The studio's profile row:** fonts, host CSS, width (1920×1080), clock (step), themes and output format. Or "not now", if ZBS doesn't want a studio profile yet.
3. **ZBS's own objections to any part of the proposal,** or none.

Then ZBS holds all edits to `theme.ts` until PROFROD's §1+§2 PR merges (§1 above).

## 3. Not ruled here

- Who owns the library (the operator).
- Whether the library moves to Lucy's shop (the operator; still open from SOW-27).
- The faces themselves. That is the operator's brand decision, confirmed against DuckTyper's brand file.

## Anchors

- ZBS charter rev 3 §1, §3.1, §3.3, §3.6; ruling r6 §2; ruling r7 §1
- ZBS-SOW-11 §1 (DuckTyper is the brand origin); R-36f; CLAUDE.md §8 (new tools and dependencies)
