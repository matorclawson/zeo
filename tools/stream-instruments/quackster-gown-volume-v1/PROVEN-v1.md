# Quackster upper gown evidence

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

Source runtime: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997. Final source is quackster-gown-volume-20260911-v1/quackster-v5, review-v3. This is an authored native SVG torso-volume change, not a runtime change or raster replacement. Both complete sleeve/hand assets, tail, feet, staff, material and motion are exact. Mator is the operator-approved mator-wrist-join-20260911-v1/mator-v3, retained with both original movies.

The bounded local mapping expands the torso sides below the shoulder. Source rows575/650/725 grow43/95/81pixels in width. All384 resolved poses preserve every part matrix and socket. The native master face crop and both hand crops match the prior raster exactly. Both arm assets also match structurally. Each sleeve, torso and tail has one opaque connected component. The map is sampled on a2pixel grid with minimum Jacobian0.1057.

Versions1–4 are experiments. V1 also deformed sleeve fabric. V2/3 used rectangular original-artwork preservation regions; V3 passed numerical checks but a decoded production closeup exposed a faint horizontal boundary at source y950. V4 removed the lower torso boundary but the upper boundary was still visible. Final V5 removes the rectangular transition entirely and retains the two complete original arms. The face is fixed by the deformation bounds and exact crop check. Collar geometry has zero displacement outside the mapped region, but no stronger collar byte-identity claim is made. The full production-size Chromium inspection is now a distinct pre-export instrument.

Earlier verification attempts include strict pixel identity failures, then duplicate IDs and a stale digest in the unchanged-artwork control. No runtime validation was bypassed. Those control experiments are historical; final verify-garment-v6.mts directly asserts exact face/hand crops and exact sleeve assets. Final rig has no control/compositing patches.

Run MTS files with the product node_modules/tsx/dist/cli.mjs and existing Node24.19.0. Final production outputs are hud-quackster-smooth-v3 and hud-quackster-paper-v3. The browser gate covers live DOM parity; the production gate checks the real exports; finish-review-v2 creates the before/after comparison from decoded movies and checks Mator identity, controls, links and mobile layout. Source and movie archives are hash-verified after publication. Perceptual acceptance remains with the operator.

| Instrument | SHA256 |
| --- | --- |
| garment-warp-v2.mts | d9fa63c0d580c71cd47fe84d86b2a3f0d209a19bd4272500278e52f07c5e4be2 |
| rig-quackster-v5.mts | dfa0db33433d23bd325b40e5b12a8112e6e0503ffe6f81460b658d33eba89524 |
| verify-garment-v6.mts | ff23e8058c9b2df6a98c352c218fa7ae23b26885e5fc5ad4137723df3e2f4596 |
| inspect-browser-v1.mts | ad8cde79e27e92f2fc577a2085c5d9347f503765fe5c5fd99791b26e994b5da5 |
| package-review-v3.mts | 677d21838605defce07c93896555965fa21b8fa60a7cae37465d37ffb420bd58 |
| verify-review-v1.mts | 27249eb2a427267ced9f51337ebc28a51155059a642a4a5be5774d7fa46c5546 |
| verify-production-v3.mts | affbd44a8b60d049c817610e4a29afce33aff0daedb1e950847a24bbc420e171 |
| finish-review-v2.mts | fd12b648da913c254af45e8cd6ccea2c36f1cdcd419376a5712d45c00123111b |
| archive-review-v2.py | eb7969f07b523e868847ec34c0363001e501f9076490cdf73955416c740aa7fb |
| update-hub-v2.py | 8b9a6fb66bd8e8acbb0f776818ed1c3a3bf1dfd99b7960354099345e7f0a4401 |
