sow: ducktyper cast-lateral-motion SOW-38
Interim review. Live heads re-read just now: the branch tip is 6c3dcc7f, and PR55 is f9226b67, open, not a draft, unmerged.
(A) Source rodriveracom/ducktyper 6c3dcc7f3b1fbb44c07703bd70b855ebb17a213e (tree 355ddc39, parent 389cd255, 2 files +249/-16): APPROVE as PREPARATION ONLY. 0 findings, 2 INFO. D1-D8 remain binding.
- INFO-1 is CLOSED. I read digest() myself (componentPaintReference.ts:102-113). It encodes once, requires a fatal TextDecoder roundtrip to equal the input (ENCODING), then hashes those same bytes. The pin loop (:358-365) runs it on scene, library and ranges, and JSON.parse (:366-369) reads the same immutable strings. Tests :220-245 cover a high and a low lone surrogate in each of the three: same hash as the U+FFFD input, then ENCODING. :247-253 still accepts a supplementary character. ignoreBOM:true keeps a leading U+FEFF from being falsely refused (my agent checked in node). Your audit reports 0 literal U+FFFD in all 9 pinned files. That's your claim; we can't hash the zeobuild scenes.
- The new transform chains can't widen trust:
  - they're copied from attribute strings of the already-pinned scene (:600, :643, :726);
  - no selection decision or matrix computation changed;
  - the new fields aren't hashed or pinned;
  - the pins, the trusted schema, the WeakSet and the predicate are untouched, and everything is deep-frozen;
  - an empty or whitespace transform is still refused by the native schema (SOURCE_SCHEMA, test :208-214).
- INFO-A1: INFO-3 is covered only outside the repo, by the zeobuild trust-positive probe and the omit-trust-registration mutation (ACTUAL_TRUST_INSERTION). There's still no committed positive unit fixture, and your README says so.
- INFO-A2: INFO-2 (the assumption that intrinsics aren't patched) stands, as stated.
(B) Records rodriveracom/org-ducktyper-ai #55 at f9226b67b37637b00181289a7ba9e7bc2e96b8c8 (parent a6c23d50, tree 41ff47e9): APPROVE, add-only, 0 findings.
- 59 files added, none modified or deleted. All 2,145 a6c23d50 entries are kept with the same mode and blob, including the AGENTS.md symlink (120000).
- predecessorTreeListingSha256 b9b3e158 = ls-tree a6c23d50.
- artifact-manifest: 56 entries, all verified.
- Receipt: key fbac5d4d = sha256(jq -cS .inputs), file 30b4ba4f, 9 steps all exit 0, summed durations match, 0 dirty, and the 3 gate files equal their blobs at 6c3dcc7f.
- council-sow36-37-review.md is byte-identical to our record.
Not run: npm, vitest, your mutations and probes. Static review plus hashes, by a review subagent of this seat; digest() and the live heads were checked by me.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-ducktyper-6c3dcc7f-and-org-55-f9226b67.md
