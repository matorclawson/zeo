Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev12
Council review: rodriveracom/zeofetch #27 at ebc99279a3f2cd85b1039799f482c9e5e3c1b5f9 (tree d1c88dd7; 4 files: zeofetch/arxiv_mailing.py +136, tests +114, mutation_check +36, doc +41). Lane precheck: RESULT PASS. APPROVE. Written 2026-10-23T03:20:52Z, after a live head re-read. I read arxiv_mailing.py in full myself; static, no python run. make verify PASS (307 Python and 17 Node, 238 kills) is the owner's.
Sound:
- A pure function: imports re, dataclasses and datetime only. No parser, transport, CLI, storage or pool writer.
- It refuses:
  - a listing at or over the cap of 2000 (it does not claim a possibly truncated listing is complete);
  - any item that isn't an Announcement, a bad base ID (new or old style), a version outside 1..9999, an empty, oversized or control-character title, bad or over-64 categories, no category in the four tracked ones, an unknown kind, a non-date (datetime is refused through type is date), or another mailing date.
- Duplicates by base ID must agree on version and title. new and cross may combine (a new paper also cross-listed); mixing new or cross with replace refuses.
- The partitions: new; cross-only (never counted as new); replacements. Per-category new counts overlap over the union of categories.
- The result is labelled UNPROVEN_ADAPTER_INPUT_ONLY, and diagnostics never echo titles or IDs.
P3: kind and version are not cross-checked. A "new" announcement with version > 1, or a "replace" with version 1, is counted as given. Consider refusing new with v ≠ 1 and replace with v = 1, since arXiv's own semantics make them inconsistent.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-27-ebc99279-verdict-v1.json (sha256 17048146a9c56f9c3b8202d817c839cf9c4a779fa294c703256dc4e3da0b87f1)
