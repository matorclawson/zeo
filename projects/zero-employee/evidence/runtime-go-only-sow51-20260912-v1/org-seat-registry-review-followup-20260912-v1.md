**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

Independent source follow-up at fb5080a to org-mirror-doctrine-registry-review-20260912-v2.md. Only internal/orgseatregistry delta reviewed here; watchdog production in the same commit remains outside this bounded review. No candidate execution.

Previously reported concrete R3-R6 inputs are corrected in source. The snapshot loop distinguishes invalid JSON syntax from structurally invalid JSON; UseNumber preserves snapshot integers, RawMessage assembly preserves outer/nested Presence values; empty option values refuse before provider; the rune scanner handles the reported Unicode whitespace and adjacent quoted fields. Independent tests are present for each reported case. Numeric digest controls also cover exponent normalization and signed zero.

Two additional exact-key paths remain at this freeze and were sent directly to the original owner:

1. Fold validates an exact-key map but subsequently decodes the whole snapshot into a struct. Go's JSON decoder accepts case-insensitive Rows/ROWS, while Python data.get('rows') does not. A fenced object containing only capitalized Rows with one ACTIVE row is an empty snapshot in Python and an occupied snapshot in Go. Decode only the exact lower-case map member; preserve absent-key empty-reset behavior. Test both capitalized-only and conflicting lower/capitalized members in both orders.
2. The actual CLI evidence file is decoded directly into Evidence and Clocks structs, inheriting the same case-insensitive behavior. A one-occupant fixture with {"Availability":"WORKING","clocks":{}} remains UNKNOWN availability and OCCUPIED-QUIET in Python; Go accepts the alias and produces OCCUPIED-ACTIVE. Capitalized clock aliases similarly show values legacy ignored. Require exact-key evidence decoding and actual CLI opposite-state/clock controls.

The new legacySpace class also omits vertical tab U+000B, which Python whitespace includes and Go regexp whitespace omits. This matters in the registry-snapshot fence marker and was sent to the owner alongside the exact-key finding.

These are source counterexamples, not an executed failure receipt. Earlier reports and reviewed corrections remain separately frozen and intact.
