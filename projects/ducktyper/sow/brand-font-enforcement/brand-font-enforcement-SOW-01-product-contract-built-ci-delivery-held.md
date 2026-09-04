---
sow: brand-font-enforcement
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-09-03
updated: 2026-09-03
supersedes: none
predecessor: none
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Operator decision relayed as msg_45da37b3-4f21-4332-9156-8c06cc929747: SA_Media holds the necessary fonts and rendered videos must use the brand fonts"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-brand-font-contract-20260903
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-principal-studio-brand-font-20260903
branch: fix/dtp1/studio-brand-font-selfhost-20260903
last_host: matormini-01.local
last_head_sow_repo: c55f605aac85bfdaeea8080a31ba8e6342bf31c0
last_head_work_repo: 0c38d74e8503a61000324f256dcdfd9c5db5c99c
done_when: "PR #119 lands after independent exact-head review; CI receives exact manifest-pinned brand-font bytes by a ruled mechanism; a new immutable patch tag passes composition-verify on Linux without fallback; the resulting Studio/render output goes to Operator eyes"
restaufwand: 3
ledger:
  - claim: studio-font-declaration-now-resolves-to-exact-served-bytes
    state: SHIPPED
    commit: 0c38d74e8503a61000324f256dcdfd9c5db5c99c
    check: "apps/studio-web/src/server/brand-fonts.ts derives unique lead families from the active descriptor; resolves each through content/fonts/registry.yaml; requires registry sha256 == fonts.manifest sha256; hashes packages/assets/public/fonts/<file> bytes before returning /fonts URLs; apps/studio-web/src/app/brand.ts loads every FontFace and main.tsx awaits it before mounting"
    gate: "npm run -w @sa/studio-web typecheck && npm run -w @sa/studio-web lint:ci && npm run -w @sa/studio-web test -- brand-fonts.test.ts"
  - claim: font-contract-negative-controls-go-red
    state: SHIPPED
    commit: 0c38d74e8503a61000324f256dcdfd9c5db5c99c
    check: "apps/studio-web/tests/brand-fonts.test.ts: 6/6 pass, including missing registry family, changed served bytes, failed FontFace load, and empty face plan; each forbidden case rejects rather than allowing a system fallback"
    gate: "npm run -w @sa/studio-web test -- brand-fonts.test.ts -> 1 file, 6 tests, exit 0"
  - claim: video-brand-font-loaders-now-refuse-fallback
    state: SHIPPED
    commit: 0c38d74e8503a61000324f256dcdfd9c5db5c99c
    check: "packages/render-remotion/src/FontRegistry.tsx and comic-episodes BrandFont/MonoFont/SerifFont replace catch-and-continue fallback with Remotion cancelRender; fonts.manifest adds the previously-unpinned SpaceGrotesk-VariableFont_wght.ttf digest 697a7905c71f7c61d071648bc73449541796af865b51c86a672795f3b452b142 measured from SA_Media"
    gate: "npm run -w @sa/render-remotion typecheck && npm run -w @sa/render-remotion lint:ci && npm run -w @sa/comic-episodes typecheck && npm run -w @sa/comic-episodes lint:ci"
  - claim: provisioned-machine-full-gate-and-compose-render-green
    state: SHIPPED
    commit: 0c38d74e8503a61000324f256dcdfd9c5db5c99c
    check: "make doctor -> 80 faces verified against SA_MEDIA_ROOT/source/fonts; make verify -> exit 0 through complete lint/type/test, composition browser matrix, screenshots, source-only variant coverage, and viz audit; pre-push hook independently repeated the full lint/type/test gate at the committed head and exited 0"
    gate: "make verify"
  - claim: ci-font-byte-delivery-remains-unruled
    state: BLOCKED
    commit: self
    check: ".github/workflows/release.yml at ducktyper main 7ef94d58527a513bfcce6e08cfc463c27e14987a creates an empty runner.temp/sa-media and touches an empty .env before make verify-ci; it contains no font-byte acquisition step, while PR #119 correctly makes composition capture refuse missing brand fonts"
    gate: "REQUEST msg_ee3b170d-8252-4467-97c4-3e6ee97ce760 on org issue #176 asks Master to choose immutable official upstream plus manifest verification, authenticated private artifact plus verification, or a changed local-receipt attestation contract"
open_questions:
  - id: q1-ci-font-byte-delivery
    text: "Which ruled mechanism supplies the manifest-pinned brand font bytes to engine-release CI: immutable official upstream, authenticated private artifact, or a provisioned-machine release receipt replacing the CI screenshot proof?"
    status: OPEN
binds:
  - "ducktyper-engine-release-hardening"
---

# Brand-font enforcement — product contract built; CI byte delivery held for ruling

## 0 — Outcome

The Operator answered the perceptual fork directly: the fonts already held in
SA_Media are the brand fonts, and DuckTyper videos must render with them. PR
[#119](https://github.com/rodriveracom/ducktyper/pull/119) implements the
consequence as a conjunction rather than a CSS declaration:

```text
legal capture =
  descriptor family is registered
  AND registry digest equals fonts.manifest digest
  AND served SA_Media bytes hash to that digest
  AND FontFace.load reaches loaded
  AND capture begins only after readiness
```

Any false term refuses the Studio or cancels the Remotion render. The earlier
"warn and continue with fallback" posture is superseded for required brand
faces by the Operator's decision; non-hanging behavior remains, implemented by
an explicit refusal instead of an unresolved delay handle.

## 1 — Ground read before implementation

The v0.1.3 failure was not a small Linux raster difference. Studio received
`"Space Grotesk", system-ui, sans-serif` from the active brand descriptor but
had no `@font-face` or FontFace registration. macOS and Linux therefore drew
different fallback fonts and wrapped copy at different words. The video path
was one step better but still unsafe: its loaders used real FontFace calls and
then deliberately continued on load failure, producing a green render in an
uncontrolled operating-system face.

The vault already contained the required bytes. Recon verified the exact
SpaceGrotesk-Regular.ttf digest against both the file and existing manifest;
it also found the variable Space Grotesk file actively consumed by the video
registry but absent from fonts.manifest. PR #119 pins that measured file too.

## 2 — What PR #119 changes

Studio's `/api/brand` response now includes exact face plans derived from the
same descriptor families used by CSS. Server-side resolution reads the existing
font registry and manifest, contains filenames to the font directory, and
hashes the actual publicDir bytes before advertising a face. The browser loads
all advertised faces, waits for `document.fonts.ready`, and only then mounts
React. The Compose smoke waits for explicit font readiness before every
screenshot path and after reloads.

For videos, the shared brand-conditional registry and the legacy episode face
loaders now call `cancelRender` on a missing required face. This is not a hang:
it is a named terminal red result with the remediation `make link-fonts` and
`fonts.manifest` verification.

## 3 — What remains and why it is held

The product implementation is complete and gate-green on a provisioned
machine, but the immutable release proof cannot honestly go green yet. The
GitHub runner intentionally creates an empty media root; after PR #119 that
environment must fail before screenshot capture because no brand font bytes
exist there. Changing `release.yml` chooses how private/machine-local media
crosses into CI and therefore changes the release-attestation contract.

The fork is filed on issue #176. No font binary was committed, no screenshot
tolerance moved, no fallback baseline was generated, and no new release tag was
cut. The next implementation act is the ruled delivery mechanism, followed by
independent review, merge, a new patch release, Linux attestation, and Operator
eyes on the canonical font render.

## 4 — Handover

1. Review PR #119 at exact head
   `0c38d74e8503a61000324f256dcdfd9c5db5c99c`.
2. Master answers `q1-ci-font-byte-delivery`; Sparring audits that the answer
   proves exact bytes rather than font-family presence.
3. Principal lands the smallest separate workflow packet implementing that
   answer, with a vault-less negative control before any tag.
4. Master cuts the next immutable patch only after both packets land. The tag's
   attestation must reach `composition-verify` with fonts loaded and exit 0.
5. Render the fresh acceptance slate from the pinned released worktree and send
   it to the Operator for perceptual acceptance.

**Filed, not said.** Principal (ducktyper) `dtp1` — 2026-09-03.
