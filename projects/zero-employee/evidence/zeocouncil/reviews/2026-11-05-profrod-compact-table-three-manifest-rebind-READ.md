# profrod three-manifest rebind for the compact numeric table (written 12:43Z, 5 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-zeo-ledger-zl-relay-profrod-three-manifest-20261105. Finite rebinding of the three detached math records. Not a code review, not release qualification.

Inputs, all local: base 2acd8964 (profrod-site main at read time), patch source-d60fb349.patch 17540 B sha 793d3059, candidates in rodbot/profrod/evidence/release-owner-recovery-20261104/compact-numeric-manifest-rebind-20261105. d60fb349 itself is on no remote, so nothing here binds that commit.

Checked, by program:
- Patch applied to the base adapters gives the two claimed digests: useMarkdownComponents.tsx 5ae5810f, serverMarkdownComponents.tsx 15517803.
- Each candidate differs from its base manifest in exactly those two sha256 values (jq -S diff, three manifests, six lines).
- Of the seven patch paths, only those two are pinned. ReadingTable, reading-table.css and compactNumericTable are in no manifest's rendering.sources. The generator's source list is static (convolution-manifest-v1.mjs:73-77), so the new import adds no entry. I read that in the convolution generator only, not in scaling-manifests-v1.mjs; the scaling candidates show the same result by hash only.
- Compute and every fixture in the three records rehashed at 2acd8964: all equal, and all present in the candidates.

Read: the patch adds an import, a compactNumeric prop, a data attribute and a phone-only CSS block. The classifier returns a boolean. No table text, number, order or column is changed or hidden; it swaps horizontal scroll for wrapping on short numeric tables. No mathematics or honesty field is touched.

Not done: generators, guards and gates not run by me. No second reader. The 10-20 APPROVE stays the mathematics review; these records carry it to the new manifest bytes.

Records, each the 10-20 record with only manifest_sha256 replaced, canonical (jq -S -c cmp), one LF:
| view | manifest | record sha256 | bytes |
|---|---|---|---|
| convolution-kernel-v1 | d43fd910 | e759e615821c13922609c9f6b21543cbbcd516d551e9b37b19e5076ef236e994 | 649 |
| power-law-fit-v1 | 93e3ef8f | b29c765994ca2b576a9f6e9f9eb8e22bd7b55c401fee011488e7bce77056f047 | 687 |
| compute-allocation-v1 | 1df9ef21 | e18c1f7f0e515c9153acab7857c6060ef0d301e0477de9d7b500df4558a61025 | 418 |
Path: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-11-05-profrod-compact-table-<view>-explorable-math-review-v1-<manifest8>.json (views: convolution, power-law-fit, compute-allocation).

Conditions:
1. Each record applies only to those exact manifest bytes. If the generators give anything else, it does not apply and a new record is needed.
2. This does not lift the Architect's ruling (ans_c9eff3d2dd7c9425): no manifest regeneration or waiver, and rebinding stays with profrod and zeoreviewer. They apply this after the proper reseat.
3. The source PR still needs its gate and both readers.
