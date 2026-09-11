# Mator wrist join evidence

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

Source runtime: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997. Final source: mator-wrist-join-20260911-v1/mator-v3. Original master, all transforms and motion definitions, and all assets except the two forearm/two hand layers are exact.

The forearm ownership probe measures four independent source regions across the palm and thumb caps at8x resolution; before paint is nonzero and final paint is zero. It also compares all384 resolved smooth/paper poses. The canonical SVG and shared cardboard are unchanged. Quackster files and videos are retained byte-for-byte from the preceding shoulder review; production verification compares those retained videos against the retained native scenes without claiming they were rerendered.

The initial wrist candidate retained a stroke cap protruding beyond the cuff and a slightly proud hand backing edge. The final rig shortens the contour stroke into the existing outer outline and insets the concealed backing side. Historical v1 remains for traceability.

Run builders and verification using the product node_modules/tsx/dist/cli.mjs with the existing Node24.19.0. Native smooth/paper scenes go through dt rigging-surface --surface=hud into fresh directories. The existing browser verifier gates the live DOM against the native resolver; the delivered four-pane wrist movie is made from fully decoded production outputs. Final material appearance remains for operator review.

Final refinement adds the missing upper thumb-contour continuation beneath the cuff. The extreme wrist pose in the first decoded comparison exposed a small black-outline break after the horizontal strip was removed; the v3 native crop closes that break without changing any motion. Final review directory: review-v2. New Mator production directories use v2; retained Quackster production directories remain v1 in the prior media root.

| Instrument | SHA256 |
| --- | --- |
| rig-mator-v3.mts | 44d0dfe2889869f918130be50a2380f3248a9ea5f4c272e5dc8feb297b4d71b3 |
| verify-ownership-v1.mts | 12fa1b80a1539da82ea6cf3a402a703e7f520fdb34d0e35253696d3bb8e0a510 |
| package-review-v2.mts | dbe9287253d19ebf7ea712f00f22ce5baf8d9015978f785171afc4e4f28b8323 |
| verify-review-v1.mts | a3b9d7ad9d5ee7a71330f4dff17ba23387617d7c04a7583004d1e9425ff7f460 |
| verify-production-v2.mts | a38b254ab618c127cc40b6a0c097ebf9fc7790b0e30cc25ddef7fdc7b1cabc82 |
| finish-review-v1.mts | ebca84071ac1f6dd6510f44a955f3b54c6fd72fc8ee46eb7b5a531f43b41e684 |
| archive-review-v2.py | 16e1177fc94dc8d8b816fb96b4fcbb4ead1e2979512bcec7352a7f5e9698a320 |
| update-hub-v2.py | b72c211ce9b4e62246181b91f9d92fdd06a5ae8658fcc61313933e47ae00099a |
