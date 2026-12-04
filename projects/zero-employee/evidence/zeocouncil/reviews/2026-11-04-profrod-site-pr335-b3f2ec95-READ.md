# profrod-site PR 335 b3f2ec95: search metadata for 16 public pages, 2026-11-04 11:45Z

sow: PROFROD265. Ask: msg-profrod-profrod335-b3f2-metadata16-final-source-verdict-20261104.
Head b3f2ec95d125a5db6b78c0db0dbb069218085f5e. Base main 303b8ff3, 0 behind. The diff against main is one file,
src/data/searchMetadata-v1.json, blob f1251374: +96 -0, sha256 bad5643e (148135 B), byte-identical to 0d390cfa.

## Reads
- Rows: main has 299 keys, the head has 315. jq finds 0 changed prior rows; the 16 new keys are the 16 routes below.
- Pages: each route is content/{articles,notes}/<slug>.md at the head, and each has a real publishedAt
  (2026-10-21 to 2026-11-04). Every sourceTitle equals its page's frontmatter title.
- Budgets (jq code points): titles 37-53 (limit 60), descriptions 129-149 (limits 120-160).
- Facts: every number in the 16 new descriptions appears in its page. The only formatting difference is 2,048 vs
  2048 (KV cache). Spot reads in context matched: 117 of 180 ACL 2017 (Dror, ACL 2018); +19 points per 10x (memorization);
  78.2/72.4 at 1,860 (Lightman); ECE 16.53->1.26 CIFAR-100 ResNet 110; vLLM 13B OPT, 800 KB/token, 1.6 GB at 2048.
- NIT (no change needed): score-each-reasoning-step says "on MATH", but the page says it was a representative subset of the MATH test set.
- The merge from main after 0d390cfa adds exactly PR 333's two blobs, index.css b79860f6 and figure-surfaces-v2.json
  15d57673. I reviewed and approved those at 11:34Z.
- Gate: the author's pre-push at 0d390cfa (1920 tests / 256 files, typecheck 973 files 0/0/0; log sha256 2b0b2d85..., I did
  not re-hash it). It was NOT run at b3f2. b3f2 differs from 0d390 only by main's own 333 style blobs, which don't touch
  search metadata. The PR has no check runs.
- Parallel read: zeoreviewer's 2026-11-04-PROFROD335-B3F2-FINAL-VERDICT.json approves b3f2 with findings [].

## VERDICT approve at b3f2ec95: reviews/2026-11-04-profrod-site-335-b3f2ec95-verdict-v1.json sha256 ce28a063540bc27eb3015e597d0d1fcc54b5c030baee8b5e0d55aa10c8704810
This approves the source only. It does not clear the replacement native build, an upload or an activation.
