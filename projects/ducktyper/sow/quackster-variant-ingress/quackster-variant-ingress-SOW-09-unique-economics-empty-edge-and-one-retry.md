---
sow: quackster-variant-ingress
n: 9
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 8
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 0
done_when: 'batch-manifest.json -> 37 provenance paths, 36 unique source hashes, exactly 72 successful calls / 720 credits, 36 genuine final SVG results, duplicate provenance reuse, and a full SA_Media/tmp review sheet; any second source-10 failure or later provider/gate failure stops nonzero'
restaufwand: 27
abweichung: SCOPE-CHANGED
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: 68efeb350a3f86f8f0dd57d17c207169bfff866d
last_head_work_repo: dcaa31aa53a936f4f243983b47d08d3907913c4c
issue_first: true
ledger:
  - claim: unique-hash-provider-economics-and-duplicate-reuse
    state: SHIPPED
    commit: ducktyper@5a4db858
    gate: cast-art-pipeline lint typecheck and full test suite plus live source inventory
    check: '37 PNG paths -> 36 unique SHA-256 hashes -> 72 successful-call ceiling / 720 credits / $0.72; npm typecheck, 52 tests, strict lint PASS'
  - claim: exact-empty-rhombus-disposition
    state: SHIPPED
    commit: ducktyper@dcaa31aa
    gate: present removed versus absent byte-identical behavioral tests
    check: 'npm run typecheck -w @sa/cast-art-pipeline && npm test -w @sa/cast-art-pipeline && npm run lint:ci -w @sa/cast-art-pipeline -> 53 tests PASS; source 8 raw/final byte identity and post-detector false'
---

# SOW-09: Unique-hash economics, exact-empty edge, and one source-10 retry

## Corrected batch economics

The live source set contains 37 PNG paths but 36 unique source-content SHA-256 hashes.
Master changed the batch cardinality from path-based provider calls to unique-hash calls.
The correct total is therefore 36 unique results times two paid endpoints: exactly 72
successful calls, 720 credits, and $0.72. The duplicate `wcxs8m` pair must share one
content-addressed result while retaining two distinct source-path provenance records.
No opaque source name is a semantic role and the live registry remains unchanged.

Source 1's accepted proof consumed two successful calls. The resumed batch completed
paths 1-9, all unique, for 18 successful calls / 180 credits / $0.18. Source 8 had an
exactly empty lower-right target set. Per Master's decision, its raw genuine SVG became
the final SVG with no mask or mutation; the two files are byte-identical, have the same
SHA, contain 2,021 paths and no embedded raster, and the final detector is false.
Present-target and absent-unchanged paths are behavioral tests at DuckTyper commit
`dcaa31aa`; any material lower-right magenta component outside the exact geometry is
still ambiguous and fails.

## Source-10 provider failure and bounded retry decision

Source 10 is `Gemini_Generated_Image_c2woujc2woujc2wo.png`, SHA-256
`f8136d0d2be4fc1da6d9a95c87922e65858819fe9e0f5831515e0a9bdc7102e2`.
Its measured WebP is 736,342 bytes, SHA-256
`c05a24c00aa14290e96a7bf73db858c6e4c92a17d72031b36d4be212e786c8be`,
maximum decoded channel difference 21 and mean absolute difference 0.69648.

The first `removeBackground` request returned HTTP 500 after the natural wait, provider
error id `968aa3c2-bc92-4b8b-b985-27a6d150ce1e`. No response credits were returned and
local evidence cannot prove whether the failed request was billed. The batch stopped;
no source-11 request occurred.

Master authorizes RETRY exactly once for this exact source hash after the completed
natural pause. If the retry fails, the entire batch halts. If it succeeds and all gates
pass, the batch resumes later unique hashes with zero automatic retries. The confirmed
successful-call ceiling remains 72 / $0.72. Worst-case account exposure including the
possibly billed failed request is 73 calls / $0.73. The original error id and uncertain
billing remain in this chain even if the retry succeeds; success does not erase the
deviation.

## Current evidence and resume boundary

- Batch manifest:
  `/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/batch-manifest.json`.
- Source-10 WebP checkpoint:
  `/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/items/f8136d0d2be4fc1d-d1aa2e7c/source-provider.webp`.
- Source-8 absent-target diagnostic:
  `/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/items/02a050a08db42023-67aab285/source-webp-cleaned-raw-review.png`.

At this filing the isolated DuckTyper worktree contains nine untracked final SVG
candidates and no staged files. They are not registry mappings and remain uncommitted
until the full batch manifest and contact-sheet gates can close together.

All decisions, ruling-requests, and findings from this session are filed in the SOW
chain: yes.
