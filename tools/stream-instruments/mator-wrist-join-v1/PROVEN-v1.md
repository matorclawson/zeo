# Mator wrist join evidence

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

Source runtime: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997. Final source: mator-wrist-join-20260911-v1/mator-v2. Original master, all transforms and motion definitions, and all assets except the two forearm/two hand layers are exact.

The forearm ownership probe measures four independent source regions across the palm and thumb caps at8x resolution; before paint is nonzero and final paint is zero. It also compares all384 resolved smooth/paper poses. The canonical SVG and shared cardboard are unchanged. Quackster files and videos are retained byte-for-byte from the preceding shoulder review; production verification compares those retained videos against the retained native scenes without claiming they were rerendered.

The initial wrist candidate retained a stroke cap protruding beyond the cuff and a slightly proud hand backing edge. The final rig shortens the contour stroke into the existing outer outline and insets the concealed backing side. Historical v1 remains for traceability.

Run builders and verification using the product node_modules/tsx/dist/cli.mjs with the existing Node24.19.0. Native smooth/paper scenes go through dt rigging-surface --surface=hud into fresh directories. The existing browser verifier gates the live DOM against the native resolver; the delivered four-pane wrist movie is made from fully decoded production outputs. Final material appearance remains for operator review.

| Instrument | SHA256 |
| --- | --- |
| rig-mator-v2.mts | 4bec45f56503cc5cf6453214ecbbae2df3e8f647b547ae7e71fd1866862d93c3 |
| verify-ownership-v1.mts | 12fa1b80a1539da82ea6cf3a402a703e7f520fdb34d0e35253696d3bb8e0a510 |
| package-review-v1.mts | e8ec0772f66921cb606024906fba98c2ac8ea640469ee4eac31d0367c9e37380 |
| verify-review-v1.mts | a3b9d7ad9d5ee7a71330f4dff17ba23387617d7c04a7583004d1e9425ff7f460 |
| verify-production-v1.mts | 8e962817a9e95db735051fb2af1dcbe1be38d66c6d2bcda9423b43944cf29f66 |
| finish-review-v1.mts | ebca84071ac1f6dd6510f44a955f3b54c6fd72fc8ee46eb7b5a531f43b41e684 |
| archive-review-v1.py | e9e3f4826ce7eb9925394cbbb54e75d8d3afe1a675ab476e33f856c6dde14859 |
| update-hub-v1.py | c6ecb4d787b166f743c24e48f5444422692020dfbe2f3732b85e7822d132fc72 |
