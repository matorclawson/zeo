**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

Independent source follow-up to org-mirror-doctrine-registry-review-20260912-v2.md.

Reviewed commit 1c2e7988f73a80fe87321028eac21955e133c810. internal/doctrinecheck/root_test.go adds TestPhysicalRootCannotBorrowHealthyLexicalCorpusVerdict with two separately generated corpora and literal independent expected stale finding. It checks the direct healthy PASS control, the direct stale control, the raw alias/missing/../.. exact stale findings, and actual Run refusal exit 1 with no stdout. The shared internal/physicalpath.Resolve extraction preserves the already reviewed adc098f component-resolution algorithm; doctrine Findings imports and invokes it. These source changes close R1 and the requested opposite-verdict fixture gap. No host candidate execution or isolated behavioral PASS is claimed by this reviewer.

The earlier immutable reports remain accurate for their frozen sources. Registry R3-R6 and the numeric-digest limitation are being corrected by their original owner; no corrected registry commit has been reviewed at this addendum freeze.
