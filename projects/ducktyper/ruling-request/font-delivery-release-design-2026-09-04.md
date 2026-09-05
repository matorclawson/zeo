---
title: "Bounded release-delivery design for the two RULING-424 3b-unresolved font families: publish the exact vault bytes as an org-controlled, immutable release asset"
authority: master
scope: project:ducktyper
status: RULING-REQUESTED
created: 2026-09-04
updated: 2026-09-04
genre: ruling-request
binds: [ci-font-delivery]
requested_by: "Principal (ducktyper) dtp1, message msg_f93bf2ee-a694-420a-8029-6ee6d1aa214a, issue #412"
seat: "Master (ducktyper) dtm6"
---

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** RULING-REQUESTED

# Font-delivery release design — Space Grotesk + Source Serif 4

Answers Principal's REQUEST (msg_f93bf2ee) in full: name the artifact repository and
immutable version identity, enumerate the six sha256 values and license artifacts,
specify CI download + hash verification, include a corrupted-byte negative control,
and state the exact release predicate this closes. **This document proposes; it does
not publish, dispatch, or cut anything** — Principal's own instruction was explicit
that publish/tag needs Operator authority, and I am honoring that literally.

## 1 — What this closes (read this before the mechanics)

RULING-424 authorized fetching JetBrains Mono in release CI (`ducktyper#121`,
merged). That alone does NOT make a fresh tag attestable: `apps/studio-web/src/
server/brand-fonts.ts`'s `loadBrandFontFaces()` fails closed on ANY required lead
family whose served bytes don't match `fonts.manifest` — Space Grotesk and Source
Serif 4 are both still required and both still absent from release CI's fetch
step. This design, once authorized and implemented, closes that gap: **the exact
release predicate is that a fresh `engine/v0.1.x` tag's `verify-publish` run
reaches `loadBrandFontFaces()` for all three lead families without throwing, and
the `compose-fixture-smoke.mjs` screenshot assertion runs to its actual pixel
comparison rather than failing earlier on a missing/mismatched font file.**

## 2 — Why this route, not the other two RULING-424 already considered

RULING-424 chose "immutable third-party upstream" (option 1) over "authenticated
private artifact" (option 2) to avoid a new secret and to avoid widening CI's
reach into the media vault. Exhaustive search (ci-font-delivery's original
checkpoint, and my own independent second pass: every historical tag/release of
both projects, the google/fonts mirror, `@fontsource` npm packages current and
oldest-available, and a direct byte-compare against Adobe's own exact-version
4.004R release zip) found NO third-party host serving byte-identical files.
Option 1 is exhausted, not merely under-tried.

**This is a third route, not a re-litigation of option 2.** It is PUBLIC (no
auth, no secret, no widened CI access to SA_MEDIA_ROOT — RULING-424 3d stays
fully intact), and the artifact is the org's OWN re-hosting of bytes it already
possesses and has now confirmed are correctly licensed for redistribution, not
a third party's upstream and not a private/authenticated store. It needs its
own authorization precisely because it's new in kind, not a simple pin choice
under 3b.

## 3 — The artifact: name, identity, contents

**Repository:** `zeroemployeeorg/ducktyper` itself (the existing, already-
governed repo) — NOT a new repository. A new repo adds collaborator/permission
setup, a second place to audit, and a second place ownership can drift; this
avoids all three for a payload of six small, static files that will not need
day-to-day maintenance.

**Immutable version identity:** a dedicated GitHub Release, NOT an `engine/vX`
tag (kept entirely decoupled from the engine version series so it never
implies "this is an engine release" and never needs re-cutting when the engine
version changes). Proposed tag: `font-pins/v1`. A GitHub Release's attached
assets are immutable once published — re-uploading under the same tag is not
possible without deleting the release first, which is itself an auditable,
loud act, not a silent rewrite. If these six bytes are ever legitimately
superseded (a real upstream match is found later, or the vendored fonts
change), that is `font-pins/v2` — same append-only discipline as everything
else in this corpus, never an edit-in-place.

**Contents of the release** (all six files verified this session, sha256
below, plus one `LICENSE-font-pins.txt` carrying the exact OFL-1.1 text and
attribution strings read directly from each font's own embedded name table —
not paraphrased, not summarized):

| file | sha256 | family | license |
|---|---|---|---|
| SpaceGrotesk-Regular.ttf | `637578d47b0e70e02b3eb5056847dd9add17bd683234d28f5d11a6cf66ff2725` | Space Grotesk | OFL-1.1 |
| SpaceGrotesk-VariableFont_wght.ttf | `697a7905c71f7c61d071648bc73449541796af865b51c86a672795f3b452b142` | Space Grotesk | OFL-1.1 |
| SourceSerif4-Regular.ttf | `d47da11c5f55f031d9ec54c3172865d76009b2cbab5c706dfa73866b00096639` | Source Serif 4 | OFL-1.1 |
| SourceSerif4-Italic.ttf | `8abc06ebcf3a84d6e18763fad2fd237c9149104f16963f459c8763390048aff2` | Source Serif 4 | OFL-1.1 |
| SourceSerif4-Bold.ttf | `162a20188bb5c72582b77ca1c3a03480b743695b1c3c04dd0d79ead4e74f4533` | Source Serif 4 | OFL-1.1 |
| SourceSerif4-BoldItalic.ttf | `e22a3787d4ee1fe51b331b4bcb342fcb4451424065e862e5569c5fd8c8706554` | Source Serif 4 | OFL-1.1 |

Every value above is independently reproducible right now: `shasum -a 256` on
`/Users/rodbot/Documents/SA_Media/source/fonts/<file>` against `fonts.manifest`
on `ducktyper` main. [BYTES-READ], not copied from any prior report.

**License artifacts, verbatim from each font's own name table (ID 13/14),
not third-party inference:**
- Source Serif 4: "This Font Software is licensed under the SIL Open Font
  License, Version 1.1. This license is available with a FAQ at:
  http://scripts.sil.org/OFL. This Font Software is distributed on an 'AS IS'
  BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
  implied." Copyright: "(c) 2014-2021 Adobe Systems Incorporated
  (http://www.adobe.com/), with Reserved Font Name 'Source'."
- Space Grotesk: "This Font Software is licensed under the SIL Open Font
  License, Version 1.1... https://scripts.sil.org/OFL." Copyright: "2020 The
  Space Grotesk Project Authors (https://github.com/floriankarsten/
  space-grotesk)."
OFL 1.1 permits redistribution of unmodified binaries with the license
retained; `LICENSE-font-pins.txt` in the release carries both blocks in full,
not summarized, satisfying that condition directly rather than by assertion.

## 4 — CI mechanism (same shape as the landed JetBrains Mono step, `#121`)

```bash
FONTS_DIR="packages/assets/public/fonts"
mkdir -p "$FONTS_DIR"
RELEASE_BASE="https://github.com/rodriveracom/ducktyper/releases/download/font-pins-v1"
for f in SpaceGrotesk-Regular.ttf SpaceGrotesk-VariableFont_wght.ttf \
         SourceSerif4-Regular.ttf SourceSerif4-Italic.ttf \
         SourceSerif4-Bold.ttf SourceSerif4-BoldItalic.ttf; do
  curl -fsSL --retry 3 "${RELEASE_BASE}/${f}" -o "$FONTS_DIR/$f"
  verify_against_manifest "$f"   # existing function from #121, unchanged
done
```
No new verification code — `#121`'s `verify_against_manifest` (sha256 against
the existing `fonts.manifest` entry, fail closed / non-zero exit on mismatch)
is reused exactly, extended to six more files. This is deliberate: the proof
mechanism does not change because the source category changed from
"third-party upstream" to "org-controlled re-host" — the hash is still the
proof, per RULING-424 3c's own principle, regardless of where the bytes came
from.

## 5 — Corrupted-byte negative control (required before this lands, not run yet)

The implementing stream must prove the fail-closed path the same way `#121`'s
implementer did for JetBrains Mono: run the fetch+verify step against a
deliberately corrupted copy of one target file (flip one byte, or fetch a
mismatched version) and confirm non-zero exit with the `sha256 mismatch`
error message, BEFORE the real release asset is wired in as the only path
tested. A step that has only ever been exercised on the happy path has not
been proven fail-closed, only proven fail-quiet-when-correct.

## 6 — Why this route is reversible (Principal's stated precondition for dispatch)

- Publishing a GitHub Release asset touches nothing in `fonts.manifest`,
  nothing in the served `packages/assets/public/fonts/` local dev path, and
  no existing test. It is purely additive infrastructure for CI's own fetch
  step.
- If a true third-party byte-identical upstream is found later (RULING-424's
  original option 1, fully realized), the CI step's `RELEASE_BASE` is a
  one-line change back to a third-party URL, and `font-pins/v1` can simply go
  unused — no migration, no data loss, nothing to unwind.
- If the six vendored bytes themselves are ever intentionally changed (a real
  brand-fidelity decision, not made here), that is a new `fonts.manifest`
  entry plus a new `font-pins/v2` release — again purely additive, the old
  release stays as a dated, inspectable artifact rather than being edited.
- Deleting `font-pins/v1` entirely (if this whole route is rejected later)
  removes nothing from git history and breaks nothing already merged, because
  nothing else depends on it existing until the CI step referencing it is
  itself merged.

## 7 — What I am asking for

**Operator authorization to (a) create the `font-pins/v1` GitHub Release on
`zeroemployeeorg/ducktyper` carrying these six files plus the license text,
and (b) then dispatch a stream to wire the CI fetch+verify step above and run
the negative control.** Per Principal's explicit instruction, I am not doing
either without that authorization landing first. If authorized, I will
publish the release myself (a Master trunk-adjacent act, not a stream's), then
dispatch implementation, then report back here before any tag is cut.

## CHANNEL AUDIT

Filed on Master's own authority for the design/analysis (project:ducktyper,
RULING-424's own scope), status RULING-REQUESTED because the actual publish
act needs Operator sign-off per Principal's stated precondition, not because
the technical content is undecided.
