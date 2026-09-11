# Shoulder attachment instrument provenance

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

Source runtime: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997. No product source changed in this correction. Native SVG source and three-layer cardboard remain shared.

Final authored candidates: mator-v3 and quackster-v2 under /Users/rodbot/Documents/SA_Media/rigging/cast-shoulder-attachment-20260910-v1. The final portable review is review-v2/index-v2.html.

Historical versions remain for traceability. Quackster-v1 widened the mask too far and captured tail paint. Mator-v1 and v2 retained a connected orange sliver and shaved a cylinder edge. The final versions remove those artifacts; detached-component checks alone were insufficient, so a separate color ownership test was added.

Geometry checks certify source identity, stationary torso, preserved shoulder timing through four seconds, Quackster motion across both timings, and actual resolved movement of both Mator leg chains. Component measurements use alpha >=128 at 1254 source resolution. Mount color probes rasterize at4x in the housing region. None of these instruments claims visual acceptance.

Run builders and verification with the existing product node_modules/tsx/dist/cli.mjs and Node24.19.0. All output directories and archives refuse existing paths. Export each smooth/paper scene through dt rigging-surface --surface=hud. Final Mator production directories use v2; Quackster production directories use v1. Run the full org gate after exports using the existing zeocore .venv313 Python.

| Instrument | SHA256 |
| --- | --- |
| rig-mator-v3.mts | dc3b1ac668786e9f1a6b01f61602492966aadb7735bcf03c7ae09b02e991c01e |
| rig-quackster-v2.mts | be1055b79540bcf42c4e3c521165473ab991ea4c67513d37f508f9cd4cc114a5 |
| components-v1.mts | 2d3f19ceb39979f43d1d840acd874c38603ed53034754bc88672432aff8d8c87 |
| verify-geometry-v2.mts | e5e823061e0cc328a01cbfdb565f2aea26ee7825e5adebc331168f48604dc1b6 |
| verify-mount-paint-v2.mts | 80eb69e14ef64e0eee01a4c77b7e08e3ac412d2afa3e0ba7aab35688b24682a6 |
| package-review-v2.mts | 580692b818a85ae38aab3ee2907a1a7f126a662d2f24979b39bbc0049aaa6889 |
| verify-review-v1.mts | 4f19f8d26998e12c26dac3b35a016e2e200678d44467773ac3a675bcf1c6a131 |
| verify-production-v2.mts | 531e26b9bd5e4b86619b5bd7e4dce9b2fe91e4b11b7efe1cb139141ea4229620 |
| finish-review-v1.mts | 23011f3a185e751da1a8a86e6550885c009e230787eca752ddf6766712eef40d |
| archive-review-v2.py | cfeb92ce1de0e9bf21f8ff3912a7690141de543063b7ddd7419370fd4c2de2c1 |
| update-hub-v1.py | a32333ce320a2fc6c5a8a1d482b00ed7dc4ae1ffae5b5f4d1c62e8bf2abf70e3 |
