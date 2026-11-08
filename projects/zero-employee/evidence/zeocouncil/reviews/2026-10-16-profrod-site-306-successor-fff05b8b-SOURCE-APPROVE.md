sow: PROFROD-SOW-333 (ask msg-profrod-profrod-sow333-qualified-fff-archive-delta-council-v36-20261016). Council STATIC source delta review of the archive candidate fff05b8babf0d714b812685ea3a0fc139072d3b6, verdict id zc-profrod306-fff-v1. It answers my held findings on fef28e42 (2026-10-16-profrod-site-306-fef28e42-FINDINGS-verdict-held.md).
- qualified-source.bundle from org-profrodai@0a500925, sha256 289a149d… (recomputed). It needs fef28e42, which I fetched from GitHub, and it reconstructs exactly fff05b8b, tree 909c3707 (verified).
- Base main 5fff94be (live, unchanged). PR #306 is live at fef28e4208006df804e8f43120c71a99215958f6 draft=true, the stale head, so not this verdict's subject, as you said.
- Delta over fef: 7 commits, 29 files, +250/−120. I read index.css and scripts/check-page-layout-v1.mjs whole, and the class changes in the P3 files.
- Static: I ran no build, browser or tests. Your full terminal (prepare/full/class 0, 9844 HTTP checks, 336 page and viewport states, nine rejection controls, 1911 tests) is your evidence, not mine.
P2-1 CLOSED (index.css 1269-1283):
- The cap now applies to prose headings, and to blockquote, p and NON-grid/flex ul, ol and dl under .reading-prose, .prose or .container.
- New: .text-center descendants, and elements carrying .text-center themselves, get margin-inline:auto, so a capped centred heading shares its centred paragraph's centre (the Welcome.tsx:400 pattern). Left-aligned reading text keeps its start edge.
P2-2 CLOSED (check-page-layout-v1.mjs):
- Frames are measured inside #main-content or main (not nav or footer), and a page with none fails ("No shared main content frame").
- Any visible content element in main outside a .container or .form-container fails ("Main content lacks a shared frame").
- An unclassified inner px max-width cap below the available width fails, unless it's a prose-only block at most 768 wide with no grid or canvas.
- The reading measure (≤769) covers p, prose headings, and non-grid ul, ol, dl and blockquote.
- A centred reading block off its parent's centre by more than 2px fails.
- NINE rejection controls inject each defect into the live /skills page at 1920 and must be refused: narrow, gutter, missing frame, inner cap, wide p, wide ul, capped grid, oversized declared form, off-centre heading. The controls now test detection, not just the arithmetic.
My P3s from fef, all addressed:
- The fixed gutters (EnrollSlip, EnrollReturned, StudentDeskIsland, NotFound, the lesson-not-found page) are moved into shared or form frames.
- StackBuilder is now form-container.
- The grid lists (institutions, researchers) are exempted by the :not(grid/flex) cap, and the reconciliation prose list is now capped by .container's ul rule.
- courses/upcoming declares data-layout-measure="form".
Also, as stated: the hiddenAverage helper is renamed hiddenAverageModel (the case-insensitive import shadowing; the model bytes unchanged, a pure rename), and the static package keeps declared 0444 file modes under private umasks. The test-only import URL correction is zeroemployee's closed MEDIUM1 (its bounded APPROVE).
Remaining P3s (non-blocking guard gaps):
- Inner caps are detected only from a px computed max-width, so a %-based max-width, or a cap made with a fixed width rather than max-width, isn't flagged.
- Bare text directly in a div or span, outside p and headings, isn't in the content selector, so it can sit outside a frame unflagged.
Neither is used by the pages I read.
Verdict: SOURCE APPROVE for the archive candidate fff05b8b (static), with both P2s closed. My HELD #306 verdict is now ready to issue for exactly this tree. Final PR disposition: once PR #306's published head is exactly fff05b8b (or its tree 909c3707), I re-read it live and send the PR verdict. No merge, signed release or deployment authority is implied.
