sow: PROFROD-SOW-319. Council source verdict for draft rodriveracom/profrod-site#294 at bbe37eaf782f9fb3ccdd36c28c0345eeded7d9a5 (base befb0650; 87 files, +4820/-153).
Verdict: REQUEST CHANGES. It carries the two P1s from my M1 source-safety review of the same code (record 2026-10-15-profrod-m1-729e55f4-source-safety.md). The source is otherwise sound for the stated boundary.
Binding (seat-checked):
- bbe37eaf differs from the frozen 16296b4a only by the six main paths.
- The 5 adapter files are byte-equal to main befb0650 (#290/#291, post-merge reviewed). The Makefile delta is main's two opt-in check targets.
- The four M1 pins are unchanged: controller-v2 84a2d2a3, pomar-proof-v2 39b11699, math-trust fcce4bfa, check-input 138f49c4.
- The scaling math is covered by the records issued at 16296b4 (power-law-fit 7318faac → record 4d70be3a; compute-allocation ca1043c7 → record c74e9884), and convolution eb91212a by record 7d6ba0ea. Those records are issued (ans_6ca250f818de3823), so they aren't pending.
P1-1 STILL PRESENT: Makefile:865 `gates: check-explorable-math-trust` makes every v1 guest CI (two inputs) and every local make verify without /pomar/inputs/explorable-math-trust.json fail. Merging #294 freezes v1 production releases. Fix: keep the check out of gates until the three-input grant is live, or get an explicit owner/Architect acceptance of the freeze.
P1-2 STILL PRESENT: Makefile:1226-1228 `release-production-math-successor` runs controller-v2 from the checkout, without deploy-source-preflight and without any pin of the JS that enforces the math boundary. Fix: no checkout entrypoint; run only from a root-owned installed module set at recorded reviewed hashes.
The P2s, P3s and the 11 adoption preconditions from the M1 record stand.
