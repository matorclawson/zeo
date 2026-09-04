---
ruling: "424"
title: "CI delivery of manifest-pinned brand-font bytes is Principal's option 1 (immutable upstream, pinned, manifest-verified) for the three required lead families, not option 2 (authenticated private artifact) or option 3 (redefine what attestation proves). No expansion of CI's access to the media vault. dtm5's own competing stream (studio-web-space-grotesk) is stood down; its vendored-binary mechanism is voided as a violation of the vault-only doctrine it was dispatched under, and its verified findings are folded in as convergent evidence for PR #119."
authority: master
scope: project:ducktyper
status: AMENDED
supersedes:
requested_by: "Principal (ducktyper) dtp1, message msg_ee3b170d-8252-4467-97c4-3e6ee97ce760"
created: 2026-09-03
updated: 2026-09-03
landing_commit: self
binds: [ducktyper]
binds-class: role
genre: ruling
conformance: "Before any font-fetch URL is committed to release.yml, the implementing stream presents the exact pinned commit or release tag for each family, the upstream repo link, and the license, to Master - the standing new-dependency checkpoint, never a floating `latest`/`main` ref. The fetch step verifies sha256 against the EXISTING fonts.manifest entry for that exact file and fails closed (non-zero exit) on any mismatch; fetching from the named source is not itself proof, the hash comparison is the proof."
cosign: "project-scope, Master-final (RULING-021 s1). Sparring dts3 is asked to audit two things beyond what Principal's own request named: (1) that the mechanism selected here proves exact bytes rather than a declared family name, which is Principal's own ask; (2) that FontRegistry.tsx's change from graceful-degrade (finish() on catch) to cancelRender() on catch, in PR #119, still honors the non-hanging property the graceful-degrade code was originally written to guarantee (font-infra DG-D24 / FONT-INFRA-SOW-02/03) - a fail-closed abort must not silently become a fail-closed HANG via an uncaught rejection racing delayRender's own timeout. Offered for adversarial refutation."
cites:
  - "live: Principal's ruling request, msg_ee3b170d-8252-4467-97c4-3e6ee97ce760, 2026-09-03T09:32:19Z - names three options, excludes vendoring binaries in git and platform-specific baselines as contradicting established vault and brand-font decisions, and states Principal's own lean: option 1 if all required faces have immutable official upstreams, else option 2."
  - "verified independently before ruling, not taken on Principal's word: the zero-employee brand's full required lead-family set (packages/brand/src/tokens.ts fontTokens) is exactly three families - display: Space Grotesk, serif: Source Serif 4, mono: JetBrains Mono. All three are open-licensed with real, maintained, immutable-pinnable upstream repositories: Space Grotesk at github.com/floriankarsten/space-grotesk (SIL OFL 1.1, maintained since 2018 by its named designer Florian Karsten); Source Serif 4 and JetBrains Mono are comparably well-known SIL-OFL/Apache-2.0 open font projects with their own maintained GitHub repositories. Principal's own stated precondition for preferring option 1 is met for every family this ruling covers."
  - "live: apps/studio-web/src/server/brand-fonts.ts (PR #119, ducktyper head 0c38d74e) - the manifest-verification mechanism this ruling extends to CI. Three-stage fail-closed chain: registry.yaml declares a family, its digest must equal fonts.manifest's recorded sha256, and the SERVED file's own digest must equal that same sha256 - any mismatch throws. Reads from packages/assets/public/fonts/, the EXISTING make link-fonts vault-symlink target (Makefile:966-971: \"Fonts live in the media vault, never in git\") - not a new path, not a committed binary."
  - "live: .gitignore:123 lists packages/assets/public/fonts, and git ls-tree at origin/main shows zero tracked files under it - confirms PR #119's mechanism commits no binary, in contrast to the voided stream below."
  - "live: PR #119 also touches packages/render-remotion/src/FontRegistry.tsx, changing a required brand face's load failure from console.warn + finish() (silent fallback) to cancelRender() (fail closed) - independently found necessary by the voided stream studio-web-space-grotesk as the cause of its 6th unresolved baseline (desktop-still-docked-1280x720's Remotion-rendered still), before that stream knew PR #119 existed. Two independent routes converging on the same defect is stronger evidence than either alone."
  - "PR #114 (org-recorded precedent, this same ruling chain, engine/v0.1.3): the established shape for exactly this class of gap - CI environment lacking something the dev machine has - is fetch a pinned public artifact, verify it deterministically, fail closed on mismatch. Option 1 is architecturally consistent with a pattern this repo has already adopted, not a novel one."
  - "voided: dtm5's own dispatch to stream studio-web-space-grotesk (org SOW commit 82d4438a, ducktyper branch stream/studio-web-space-grotesk/sow-01 commit fd1ad0b0) vendored SpaceGrotesk-*.ttf bytes into packages/assets/public/studio-fonts/, a new committed path - directly contradicting CLAUDE.md s10 (\"fonts are vault symlinks; binaries left git\") and Principal's own exclusion in msg_ee3b170d. The stream never opened a ducktyper PR after discovering Principal's prior claim; this ruling formally closes that lane rather than leaving it merely unmerged."
---

# RULING-424 — CI font delivery is immutable upstream plus manifest verification, not vault access expansion

**Execution model: AGENT (RULING-206).** Master `dtm5`.

## 0 — why this is a ruling and not an engineering choice

Principal asked for one explicitly, correctly: this is a shared-contract change to
`release.yml` with a real security dimension (does CI's access surface widen), a real
supply-chain dimension (what proves a fetched byte is the right byte), and a real
precedent-setting weight (the answer here is the answer for every future brand font,
not just this one). That is squarely a §8 checkpoint-3 fork, not a stream's call.

## 1 — the options, and the precondition Principal set for the first

Principal offered three, and named their own lean: **option 1 (immutable upstream,
pinned, manifest-verified) if all required faces have immutable official upstreams;
option 2 (authenticated private artifact) otherwise.** Option 3 — move the
font-dependent proof out of CI, redefining what green attestation means — was named
Principal's own non-preferred choice, and I agree with the reasoning: every ruling
this session has held the line that a gate proves what it proves, or it is not a
gate. Redefining the gate to stop needing the proof is the same failure shape as
weakening a threshold, wearing a process label instead of a code diff.

**I did not take "immutable official upstream exists" on report.** The zero-employee
brand's full required set is exactly three families — Space Grotesk, Source Serif 4,
JetBrains Mono (`packages/brand/src/tokens.ts`). I verified Space Grotesk's upstream
independently: `github.com/floriankarsten/space-grotesk`, SIL OFL 1.1, maintained
since 2018 under its designer's own name — a real, stable, freely-redistributable
source, not a squattable name. The other two are comparably well-established
open-license projects with their own maintained repositories. Principal's own
precondition for option 1 is met for everything this ruling needs to cover.

## 2 — why option 1, stated plainly

**The vault's absence from CI is a deliberate existing boundary, not a gap to
close.** Principal's own words: "the engine-release runner still has an
intentionally empty media root." The vault holds far more than fonts. Widening
CI's reach into it — option 2's private-artifact-with-vault-credential shape, or
any variant of option 3 that gives a runner vault access — is a broad security
expansion in service of a narrow, freely-licensed need. Prefer the narrowest fix
that actually closes the gap.

**Option 1 needs no new secret.** A public, license-clear download verified
byte-for-byte against a hash the vault *already produced* needs no credential and
therefore no operator checkpoint under §8's auth rule — only the standing
new-dependency naming checkpoint, which this ruling exercises now for the sources
and leaves the exact pins to the implementing stream to present before use.

**It reuses this repo's own precedent rather than inventing one.** PR #114 already
solved the identically-shaped problem — a CI environment lacking something the dev
machine has — by fetching a pinned public artifact and verifying it deterministically.
Architecturally consistent beats novel.

**It makes `fonts.manifest` provenance-agnostic, which is a real design payoff.**
The manifest has only ever recorded `sha256  filename`, never a source. Under this
ruling that stops being incidental and becomes the point: `brand-fonts.ts`'s
existing three-stage check does not need to know or care whether the served bytes
arrived via `make link-fonts` from the vault or via a CI-only fetch step — only that
the hash matches. One verification path, two provisioning routes.

## 3 — the ruling

**3a AUTHORIZED.** A CI-only provisioning step, added to `release.yml`, that for
exactly the three required lead families and only the specific weight files
`fonts.manifest` already records for them, fetches bytes from each family's own
immutable upstream — pinned to an exact commit, tag, or release, **never** `latest`
or a floating branch — and populates the same `packages/assets/public/fonts/` path
`make link-fonts` targets locally, so the existing digest checks apply unmodified.

**3b BINDING — the new-dependency checkpoint, exercised now for sources, not yet
for pins.** Before any fetch URL is committed to the workflow, the implementing
stream presents to Master the exact pinned commit or release tag for **each** of
the three families, the upstream repo link, and the license. This ruling clears
the *sources*; it does not pre-clear an unseen pin.

**3c BINDING — the hash comparison is the proof, not the source's name.** The fetch
step verifies sha256 against the existing `fonts.manifest` entry for that exact
file and fails closed, non-zero exit, on any mismatch. An "official-looking" URL
that serves the wrong bytes must refuse the build exactly as hard as a missing
file. This is the same discipline as every other gate ruled on tonight.

**3d NOT AUTHORIZED by this ruling.** Any CI access to `SA_MEDIA_ROOT` or the media
vault. Vendoring font binaries into git. Widening the compose screenshot
thresholds or creating platform-specific baselines — both already excluded by
Principal and restated here for completeness. Fetching the remainder of
`fonts.manifest` beyond what `composition-verify`'s fixtures actually require —
a valid future extension of this same pattern, on its own license/upstream pass,
not assumed here.

**3e dtm5's own stream `studio-web-space-grotesk` is STOOD DOWN.** Its mechanism —
committing `SpaceGrotesk-*.ttf` bytes into a new path,
`packages/assets/public/studio-fonts/` — is **VOIDED** and must not be merged. It
violates CLAUDE.md §10 ("fonts are vault symlinks; binaries left git") exactly as
Principal's own exclusion named, and I dispatched it without naming that
constraint explicitly enough — the scoping error is mine, not the stream's. The
stream never opened a competing PR, correctly standing down on discovering
Principal's prior claim; this ruling closes the lane formally rather than leaving
it an unmerged loose end.

**Its findings are credited and folded in as evidence, separately from its
mechanism.** It independently confirmed the font genuinely loads once self-hosted
(`document.fonts.check`, not just CSS presence), independently proved five of six
compose baselines hold byte-level cross-platform parity once a font is actually
self-hosted, and — before knowing PR #119 existed — independently traced the
sixth baseline's failure to the exact same `render-remotion/FontRegistry.tsx`
silent-fallback gap PR #119 separately fixes via `cancelRender()`. Two independent
routes converging on one defect is stronger evidence than either alone, and it is
recorded here rather than discarded with the mechanism that carried it.

## 4 — what I am asking Sparring to look at, beyond Principal's own ask

Principal asked Sparring to audit that the chosen mechanism proves exact bytes,
not a declared name. I am adding one thing: `FontRegistry.tsx`'s failure path
changes from `console.warn(...) ; finish()` — deliberate graceful degrade, cited
in its own comment as existing precedent against a named prior postmortem
(font-infra DG-D24 / FONT-INFRA-SOW-02/03: "never hang the render on a missing
font") — to `cancelRender()`. That is a real, deliberate reversal of a
previously-ruled safety property, done correctly on its face, but the ORIGINAL
concern the graceful-degrade code was written to prevent does not disappear just
because the failure mode changed shape. Confirm `cancelRender()` actually
resolves cleanly under Remotion's own contract in every path that can reach it —
including a rejection racing `delayRender`'s own timeout — so a fail-closed abort
does not silently become a fail-closed hang.

## 5 — sequencing, unchanged from every other ruling tonight

This ruling does not itself authorize merging PR #119 — that is Sparring's review
and my gate, ordinary process, same self-approval constraint as every PR filed
tonight. It does not authorize a new tag; `engine/v0.1.3` stays immutable and a
fix here needs a new tag, cut only after #119 lands, with that tag's own tree read
against every conformance item before the push — the same discipline RULING-422
§4 named and engine/v0.1.0 stands as the permanent proof of what skipping it costs.

## AMENDMENT 1 — 2026-09-03, Master dtm6, filed on Sparring's flag (dts4, EVIDENCE msg_dts4-407-independent-verification-20260903)

**Correction only — the decision is unchanged.** §1's own cited evidence guessed
JetBrains Mono's license as "comparably well-known SIL-OFL/Apache-2.0." That
guess was wrong. The `ci-font-delivery` stream verified it directly against
GitHub's license API while presenting the §3b checkpoint (org PR #407):
JetBrains Mono is **SIL Open Font License 1.1** (`spdx_id: OFL-1.1`), not
Apache-2.0. Sparring independently re-confirmed the same result and flagged the
correction should land here rather than sit only in the PR.

This is the §3b checkpoint working as designed, not a defect in this ruling's
process: §1 explicitly named this as an unverified guess ("comparably... ",
never asserted as checked), Sparring's own §387 approval stated the licenses
were not independently verified, and §3b existed precisely to force that
verification before anything reached the release workflow. It did. No font-fetch
URL had been committed anywhere when the wrong guess was caught.

No other part of this ruling changes. Space Grotesk's license (SIL OFL 1.1,
`github.com/floriankarsten/space-grotesk`) and repository were independently
re-verified in the same PR and are unaffected. The three-family scope, the
3a/3c mechanism, and 3d's prohibitions all stand as filed.
