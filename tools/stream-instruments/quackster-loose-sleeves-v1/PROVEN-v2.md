# Quackster loose sleeve evidence

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

Runtime: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997. Final source: quackster-loose-sleeves-20260911-v1/quackster-v2. Review: review-v1. The operator rejected the preceding ballooned torso; it is not the baseline here. The source torso asset is restored exactly from cast-shoulder-attachment-20260910-v1/quackster-v2. Mator remains the approved SOW111 source and both original movies.

Only sleeve underarms deform. The maximum point displacement is16 horizontally toward the torso and54 downward; shoulder and hand/grip points remain fixed. Source sleeve thickness changes180to236 and206to260 at the two selected underarm columns. The torso raster is byte-identical at full source resolution and its four sampled widths remain286/313/350/425. All384 existing pose/socket samples match. Original master, collar, face drawing, feet, tail, staff and cardboard are retained. The female design uses a separate eye-accent part; character-design.json carries female and she/her by operator direction. It does not change body shape.

The v1 study used80px of sleeve droop; v2 reduces it to54 and adds subtle outer eyelashes. The source hand masks differ by19and14antialiased channels, total channel deltas64and17, without displaced hand points. One2px arm-r source fragment is fully covered by the torso throughout motion; verify-hidden-edge-v2.mts samples its expanded bounds over both192-frame timings. Its v1 probe incorrectly subtracted the pivot twice; v2 uses the runtime frame, which already includes the drawing transform. No hidden-fragment result is inferred from a component count alone.

Use the existing production-size Chromium inspector from quackster-gown-volume-v1 before exporting. Final production outputs use hud-quackster-smooth-v1 and hud-quackster-paper-v1. Browser and production gates cover both characters and timings. The comparison uses the original straight-torso version on the left and the new sleeves on the right. A separate original/new face crop makes the eye styling reviewable. Full-gate, archive, remote download and stable-hub receipts are retained with the stream evidence. Operator eyes supply perceptual acceptance.

| Instrument | SHA256 |
| --- | --- |
| sleeve-warp-v2.mts | 82c1c20ec5911c532dcb198528bcd2fa99978002baa5092ced67a504f90320d3 |
| rig-quackster-v2.mts | f716fb687be0c635af2da37a71fa2364b12d9acc8cabacc393b7af81ae82c219 |
| verify-sleeves-v1.mts | fef50bf54206c3a5bf94f2fb7bd2e1f151df09b940167650ba62f0192b1096f3 |
| verify-hidden-edge-v2.mts | 4bd44698fd80e57c98fd0eedc21fef894d3460987265240a0ea2ffdb61923f60 |
| package-review-v2.mts | 607e0b7975e704d8f537d85fc292a3791539fada77622afc979ea172cc75dfa9 |
| verify-review-v1.mts | 27249eb2a427267ced9f51337ebc28a51155059a642a4a5be5774d7fa46c5546 |
| verify-production-v1.mts | 9051cdd16408f358f381e8a7bad242fd0feaec0b281d9f4dad1740a4fc648e1e |
| finish-review-v2.mts | 0ce7d35c9636e9b122ebf3e0593fd9dee1f24f2b4876452a7123d5ae1f31124b |
| archive-review-v1.py | f5fc85214d9f6ee91cb0073cb6619677ba4a6215d08decbaa4a3cb67a38ce873 |
| update-hub-v1.py | b18078ccbdaa03cec2715e3c21161051c1517ed2a363afc4a754ac88d6dd8c06 |

Delivery revision: package-review-v2.mts fixes the pose buttons to read dataset.sleeve. The inherited dataset.gown name made the four-button delivery test time out. verify-delivery-v1.mts rechecks the completed movies and all four corrected controls; the native source and production movies are unchanged.

| Additional instrument | SHA256 |
| --- | --- |
| verify-delivery-v1.mts | 57b07e2068621ad5a762b1b31c1f55c69d256265c304fc05aa1d430baea2d3aa |
