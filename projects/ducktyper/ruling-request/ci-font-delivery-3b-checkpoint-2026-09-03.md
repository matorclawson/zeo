---
title: "RULING-424 3b checkpoint: pinned upstream font sources for Space Grotesk, Source Serif 4, JetBrains Mono - one of three byte-confirmed against fonts.manifest, two not"
authority: stream
scope: project:ducktyper
status: RULING-REQUESTED
created: 2026-09-03
updated: 2026-09-03
genre: ruling-request
binds: [ci-font-delivery]
requested_by: "RULING-424 s3b (Master dtm5), spawned by Master dtm6"
seat: "Stream (ducktyper) ci-font-delivery"
---

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** RULING-REQUESTED

# ci-font-delivery — RULING-424 3b new-dependency checkpoint

This is the standing checkpoint RULING-424 3b requires before any font-fetch URL
is committed to `.github/workflows/release.yml`: the exact pinned commit/tag,
upstream repo, and license for each of the three required lead families
(`packages/brand/src/tokens.ts` `fontTokens`), presented to Master **before**
any URL lands in the workflow. Nothing has been committed to the workflow.
Full detail and the literal delivery envelope are in
`ci-font-delivery-checkpoint-msg-2026-09-03.txt` (sibling file, same commit) —
this document is the citable, genre-graded record; that file is the
canonical fleet message-envelope wire format (per
`authoring/message-envelope-SKILL.md`), unchanged, so both stay byte-identical
to what was actually sent.

## Required files (both consumers, all already pinned in `fonts.manifest`)

Traced from `packages/render-remotion/src/FontRegistry.tsx`,
`packages/comic-episodes/src/{BrandFont,SerifFont,MonoFont}.tsx` (the Remotion
render path) and `content/fonts/registry.yaml` (the Studio-chrome path,
`apps/studio-web/src/server/brand-fonts.ts`) — the full set both paths need:

- Space Grotesk: `SpaceGrotesk-Regular.ttf`, `SpaceGrotesk-VariableFont_wght.ttf`
- Source Serif 4: `SourceSerif4-Regular.ttf`, `SourceSerif4-Italic.ttf`, `SourceSerif4-Bold.ttf`, `SourceSerif4-BoldItalic.ttf`
- JetBrains Mono: `JetBrainsMono-Regular.woff2`, `JetBrainsMono-Italic.woff2`, `JetBrainsMono-Bold.woff2`, `JetBrainsMono-BoldItalic.woff2`

## Per-family findings

### 1. JetBrains Mono — BYTE-CONFIRMED
- Repo: `https://github.com/JetBrains/JetBrainsMono`
- Pin: tag `v2.304`, commit `cd5227bd1f61dff3bbd6c814ceaf7ffd95e947d9`
- License: SIL Open Font License 1.1 (verified via GitHub license API —
  `spdx_id: OFL-1.1`; **not** Apache-2.0, correcting RULING-424's own
  unverified guess "comparably well-known SIL-OFL/Apache-2.0")
- Files: `fonts/webfonts/JetBrainsMono-{Regular,Italic,Bold,BoldItalic}.woff2`
  inside the `v2.304` release zip. All four downloaded and `sha256`-verified
  **byte-identical** to the existing `fonts.manifest` entries this session.

### 2. Space Grotesk — repo/license confirmed, bytes NOT matched
- Repo: `https://github.com/floriankarsten/space-grotesk` (same repo
  RULING-424 already named)
- License: SIL Open Font License 1.1 (verified via GitHub license API)
- Checked and hashed `SpaceGrotesk-Regular.ttf` / the variable font against
  `fonts.manifest`'s pins across tags `v1.0.0`, `v1.0.1`, `1.1.1`–`1.1.6`,
  `2.0.0`, the `master` branch HEAD, and `google/fonts`' `ofl/spacegrotesk`
  mirror — **none match**.
- Best candidate if a pin must be named now: tag `2.0.0`, commit
  `7220f5d04813fe83babe76d4fd23e02275021280` (current stable release) — not
  certified to pass the 3c hash gate.
- Working theory: the vendored `SpaceGrotesk-Regular.ttf` may be a locally
  fonttools-instanced derivative of the variable font rather than a
  pre-built static file from any upstream release — `fonts.manifest`'s own
  git history carries no source citation to confirm or refute this.

### 3. Source Serif 4 — repo/license confirmed, bytes NOT matched
- Repo: `https://github.com/adobe-fonts/source-serif` (Adobe's own repo)
- License: SIL Open Font License 1.1 (verified via GitHub license API)
- Checked releases `4.005R` (commit `2823e993c53fca27c5c8749f529b56a5a7c77b6b`)
  and `4.004R` (commit `a9eaef81588dddd479f2275d87b3707ed7ae2847`), both
  Desktop TTF packages — **neither matches**.
- Naming note: this repo's own release filenames abbreviate
  (`SourceSerif4-It.ttf`, `SourceSerif4-BoldIt.ttf`), not
  `fonts.manifest`'s `-Italic.ttf` / `-BoldItalic.ttf` — a fetch step would
  need an explicit rename map even before the hash question.
- Best candidate if a pin must be named now: tag `4.005R`, commit above —
  same certification caveat as Space Grotesk.

## The ask

Master's go-ahead on how to proceed given (2) and (3) are unconfirmed:

1. Approve the two best-candidate pins named above as-is — RULING-424 3c's
   own sha256 gate is the actual proof ("the hash comparison is the proof,
   not the source's name"); a wrong pin fails CI closed, not a security
   incident, just a second pass.
2. Direct further search (fontsource npm, other historical Google Fonts
   commits, an npm lockfile that might already record a provenance hash,
   etc.) before any pin is named as final.
3. Some other resolution — e.g. Master or Principal knows the original
   vendoring source from outside what this repo's own history records.

Stream is **not** proceeding to commit any font-fetch URL into
`release.yml` until one of these is chosen. This is the only blocked
portion of the ci-font-delivery stream; the independent Sparring
cancelRender-hygiene fix (RULING-424 s4 cosign) proceeds in parallel per
RULING-206's unfenced-direction rule and is reported separately (see
`ci-font-delivery-SOW-01-ruling-424-checkpoint-and-cancelrender.md`).
