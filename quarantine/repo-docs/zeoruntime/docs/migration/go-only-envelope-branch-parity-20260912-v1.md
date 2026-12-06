**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER — implementation ready for isolated qualification

# Envelope behavior recovered from the unintegrated branch

Compared original commit `f61fe7b5ba4fceaeb0964e90616ff1d7ebbc4489` with Go
integration `636c06cbd4978b789e3d97eb283ca79322acb2b3`. Its Python envelope fix
was absent from `internal/tooling/envelope.go`: an OUTCOME substring anywhere
passed, blank SUBJECT passed, and the generator emitted an empty OUTCOME.

This Go change restores the source-grounded contract. Strict validation extracts
OUTCOME content through the next field or ECHO boundary, refuses empty content,
refuses the exact generator placeholder, and refuses a present but blank SUBJECT.
The generator emits `(compose the outcome before sending)` and its own internal
validation permits that placeholder only. The public EnvelopeFindings API and
both stdin/file lint paths retain strict validation. No public allowance flag or
Python implementation is added. Existing diagnostic classes and multiline
composition semantics from the original correction are preserved.

New tests exercise blank/whitespace content, placeholder, content in another
field, inline mention, valid inline/multiline composition, blank subject, the
actual CLI draft-to-composed flow, and strict frontmattered file lint. Draft
generation with a blank subject still fails. These tests were authored but not
executed on the host; parent must run the appropriate isolated Go tests and full
gate before integration acceptance. Static gofmt and diff checks are the only
local verification.

The original f61fe7b also changes the seat-poll installed-version banner. That
separate behavior and ordinary corpus multi-path lint are being reviewed in the
branch reconciliation task; this commit claims envelope parity only. Branch
history may be retained as provenance without merging retired Python files.
