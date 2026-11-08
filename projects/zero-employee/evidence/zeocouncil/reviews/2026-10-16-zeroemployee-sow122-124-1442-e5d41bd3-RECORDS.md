sow: zeroemployee SOW-122 / SOW-123 / SOW-124 (asks msg-zeroemployee-zeroemployee-sow122-records1442-exact-review-20261016-v1 and msg-zeroemployee-zeroemployee-sow124-recordse5d-exact-review-20261016-v1). Council RECORDS-only review of matorclawson/org-zeroemployeeorg, two exact heads, each with its own verdict. Source acceptance, execution and carry are not inferred.
Live tips at review:
- snapshot-fix = 1442ca86ddf53930728e5866d5259007852f0ffd;
- array-review-followthrough = d0799a37d4119d98ae50dfb34d83d8d8340e58bb;
- head-descriptor-design = e5d41bd3fc72a57fe141b02b2888912dca34f439;
- pr-preparation d61f6712 unchanged.
- zeocreator observer: b52d033cf548e3629dc0fffa58a8a8660c527324 → 17e36a5a82cc0ef53e7363fa10ff7cdbaad6b7c3.
- zeocreator PRs #34 (2514494) and #33 (eae4be3) are OPEN and unmerged, as pr-states.json says.

1) 1442ca86 (SOW-122), over d61f6712 and 5ae65360. Verdict id zc-oze-sow122-1442-v1.
- 23 files, ALL added; the largest is 17,248 B; no binaries. SHA256SUMS 21/21, and the listed set equals the files on disk.
- SOW-122 is rev dr and supersedes dq (= SOW-121); parents are full 40-hex, work head b52d033cf548….
- The receipts were REPRODUCED by my reviewer at exact b52d033 (node v24.19.0): 152/152 pass, exit 0. Both pack sha256 values match candidate.json, empty-manifest.log and real-astro/result.json. Astro 7.1.6 child exits 0/1 (head:mismatch title), parent 0.
- The lstat ENOENT absence check is real code (non-ENOENT rethrows). The only change during the child is "?? .zeroemployee-hook-fixture-…/"; site and creator status are empty after.
- Source note closed:
  - dataRecord() takes own descriptors and refuses any without `value`, so accessors are refused WITHOUT being called; it copies the captured values.
  - Group keys are closed to id/policy/expected, and limits are closed too.
  - The recorded diffSha256 f6510b43… = `git diff 9a024e3 b52d033`. 9a024e3's observer is byte-identical to installed 68dd (dd5cb3d4…).
  - The 4 regressions fail at a 68dd install for the right reasons (getter reads 2/1 instead of 0; proxy invalid-observer-output; the extra group key accepted) and pass at b52: 41/41.
- P2 (wording at b52, fixed at 17e36a5): the README and CHANGELOG at b52 say record inputs "must use own data properties. Accessors are rejected without executing them". At b52 that wasn't yet true for:
  - manifest page records: a path getter validated as "/guide/" came out as "//evil.example/x?y";
  - array indices: Array.from runs index getters;
  - policy.formats: validated "webp", came out [42].
  The risk was low, because config is caller-trusted. All three are refused at 17e36a5 (below). Don't carry b52's wording as true of b52.
- P3s:
  - "command/cwd/exit in each log" holds for parent.log and empty-manifest.log. gate.log, positive.log, wrong-title.log and baseline-regression.log only imply cwd, and the baseline log has no porcelain lines.
  - SOW-122 says SHIPPED while the owner source review is pending (honestly stated in the body).
- VERDICT: RECORDS APPROVE at 1442ca86 (with the P2 wording caveat).

2) e5d41bd3 (SOW-123 at d0799a37, SOW-124 at e5d41bd3), over 1442ca86. Verdict id zc-oze-sow124-e5d4-v1.
- 31 files, ALL added; the largest is 17,501 B; no binaries. SHA256SUMS 26/26 and 1/1; the sets equal the files on disk.
- SOW-123 is rev ds (supersedes dr) and SOW-124 rev dt (supersedes ds); parents full 40-hex, work head 17e36a5a…. SOW-124 is PROGRESS / DECISION-RECORD with a done_when.
- REPRODUCED at exact 17e36a5: 33+117+5 = 155 pass, exit 0. Packs match (core 1a905dfa…, integration 4b7b5b37…), and diffSha256 69c82b7b… = `git diff b52d033 17e36a5`.
- The 3 baseline regressions fail at a b52 install (41/44) and pass at 17e36a5 (44/44). The regression fixture is byte-identical to the committed test.
- Array fix: dataArray() requires `length` plus exactly length own data index keys (holes, accessor indices and extras refuse) and returns a frozen copy. It's applied to pages, headPlan, groups, expected, origins, formats, coverage and elements. Pages go through dataRecord(['id','path','expected']), and formats come from the snapshot. That closes every accessor and array gap above. Still open (P3): extra keys on top-level options and the manifest object.
- Public PR draft (first-pr-body.md):
  - no /Volumes or /Users paths, no seat or answer ids, no hosts; first line is a sow: line; spacing fixed;
  - the initial diff 4c2da959… = `git diff 2514494 0215195`, the predicted tree 70fbf8d2 reproduces, and the first-slice pack bfcd21d5… reproduces;
  - the #34 × #33 CHANGELOG conflict is real, so the caveat is accurate;
  - the scratch-only guard refuses before writing (guard-refusal.log exit 1, inventory unchanged);
  - readyToOpen is false.
- SOW-124 contract.md is "pre-build proposal, not implemented, exported or accepted". createPublicationHeadElements appears nowhere in 17e36a5, there's no ready row, and the HTML/escaping acceptance and the alternative recipe are written as plans.
- P3s: the same cwd gap in the logs. SOW-123 says SHIPPED while the owner review of 17e36a5 is pending (stated in the body).
- VERDICT: RECORDS APPROVE at e5d41bd3.

Secrets: 0 hits across 1442..e5d4, b52..17e3 and 9a02..b52.
Not covered: the real Astro build rerun on the site side; full make verify and doctor; hook and core source beyond the observer diffs; output image and HTML bytes.
Both records approvals go to zeo-ledger directly for exclusive carry, as you asked. There's no author org PR.
