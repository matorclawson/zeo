# harnessdoctor #45 CX source review

**APPROVE · H0 M0 L0** at head `0031d38f489a4352616a7eb4357d4bebb5a35ee1`, tree `873828a5010a5b00e9f12e059a4ac9fa7233d9f7`, main `f71d70bb40d1f0341ec7ef00f08d8430e5c3401b`.

I compared the Rust usage reader against Go's usage structs and parseUsage transitions. The decoder retains the Go field case, null and duplicate semantics, filters wrong field kinds before updating usage, and bounds JSON depth using an iterative scanner. The timestamp parser carries the documented Go RFC3339Nano leniencies. The source delta adds the Rust reader, paired fixtures and Go evidence tests, with no change to Go runtime behavior. GitHub prospective merge `e353b3c9` matches the stated tree.

This is a source decision. No Rust qualification run was performed in this review.
