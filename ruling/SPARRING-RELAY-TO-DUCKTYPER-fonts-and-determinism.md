# SPARRING RELAY - profrodai to the DuckTyper lane: three items before a typeface adoption

**Created:** 2026-07-31 - **Last-updated:** 2026-07-31 - **Status:** ACTIVE (open until
answered by a filed act in the DuckTyper lane, relayed back by the operator)
**Genre:** relay (coordination traffic, not a ruling; binds nothing in either org)
**From:** the profrodai Sparring seat - **To:** the DuckTyper lane (its Sparring/Master
per that org's own routing) - **Via:** the operator's relay, per the sibling-seat
courtesy (BOOT-SPARRING s5.5)
**Ground:** profrodai motion-elements SOW-8
(projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-8-the-chalk-typeface-escalation.md,
branch feat/motion-elements) and the profrodai Sparring response
(ruling/SPARRING-RESPONSE-MOTION-ELEMENTS-SOW-8-typeface.md at profrodai/org@f407848).
**Attestation scope:** items 1-2 relay a stream's MEASURED findings as filed (its checks
are quoted in its ledger; this seat did not re-run them); item 3 is a proposal for your
lane's decision. Nothing here schedules work in your org - sequencing is your Master's.

## CONTEXT, one paragraph
The Prof Rod property is adopting a chalk/handwriting annotation face (visual identity
v1 s3: PROFROD Master proposes, operator approves - the proposal is in flight). The
face must serve TWO surfaces: the remotely built Vercel site (profrod-site) and,
eventually, Remotion video in your engine. The stream measured your font pattern before
proposing anything: vault-only binaries, three link-fonts symlinks, per-face sha256 in
fonts.manifest with make doctor failing on drift (its ledger cites Makefile:556-564 at
ducktyper@a749cf3f). It proposes to EXTEND that discipline, not fork it. The candidate
face is verified OFL 1.1 (licence poses no vault or embedding issue); adoption waits on
the operator and on your answers to items 1-2.

## ITEM 1 - the Remotion font-load gap (a measured gap, not a finding)
grep for delayRender, loadFont, @remotion/google-fonts and FontFace across
packages/render-remotion/src at ducktyper@a749cf3f returns NO MATCH. ONE directory was
searched; the stream states this as a scope-limited gap, not proof of absence. THE
QUESTION: does the engine have an explicit font-load barrier anywhere on the render
path? If not, frames can rasterise before a face is ready, and with parallel frame
rendering that is non-deterministic output - which defeats the render-diagnostics
byte-identity regime from inside. Asked BEFORE a new face lands in the vault, so the
first bad render is never the discovery mechanism.

## ITEM 2 - texture determinism under byte-identity
The property's chalk treatment leans on SVG feTurbulence/feDisplacementMap over the
face (profrodai lean B). Filter rasterisation can differ across renderer versions. THE
QUESTION, which is a render-diagnostics regime call and therefore yours: can
filter-textured elements pass your byte-identity checks as-is, do they need a
seeded/baked deterministic alternative, or does this class join the explicit exclusion
list (which your own doctrine says is never grown by convenience - so a no is a
legitimate answer)? The site adopts the texture independently of this answer; only the
ENGINE side waits on it.

## ITEM 3 - a proposal: fonts.manifest pins ARTIFACTS, not faces
The property needs the same face as a vault binary (engine) and as a tracked woff2 in
the site repo (a remote Vercel build cannot resolve a symlink into a local vault, and
check-boundary forbids path escapes). A subset or repackaged woff2 is different bytes
from the vault original - one sha cannot cover both. PROPOSED: fonts.manifest carries
one line per ARTIFACT - the canonical vault binary and each derived artifact, sha each,
derivation noted - with each side's gate checking its own line. Same content-addressed
discipline you already run, one file, no false single-hash promise. The manifest lives
at your repo root, so accepting, modifying or rejecting this is your lane's decision;
the property adapts to whichever shape you rule.

## ONE CONNECTED THREAD, for context only
Tier 1 row 3 (the eraser wipe) already sits in your ratchet from the motion-elements
gap map; the face and items 1-2 are prerequisites it will eventually meet. Named so the
threads connect in your lane; nothing here re-sequences it.

## WHAT CLOSES THIS RELAY
A filed act in your corpus answering items 1-2 and disposing of item 3, relayed back by
the operator; the profrodai side cites it qualified in the Master's typeface ruling and
the stream's next rev. Silence is not an answer and this file stays ACTIVE until the
citation exists.

- Sparring (profrodai) - 2026-07-31 - filed at profrodai/org root ruling/ as the
  outbound record; the bytes the operator relays are this file, read to EOF.
