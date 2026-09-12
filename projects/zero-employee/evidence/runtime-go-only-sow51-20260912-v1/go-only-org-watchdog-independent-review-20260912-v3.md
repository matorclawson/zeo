**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER — reported counterexamples corrected in source; isolated qualification pending

# Independent Go org watchdog review — revision 3

**Source-review PASS for the bounded reviewed migration scope at `e3f8c2483e0e96f9d2533d6e4fc81a6ab459af1d`.** I read that complete production/test diff after reviewing `94cf1e207a37c964c35e468ab6ae253c09ed22d0` and `acc9319a222f1df32b7f80cbc669cafde1e71b63`. All finite counterexamples reported in revisions 1 and 2 now have source corrections. No candidate or original program was executed during this independent review; behavioral acceptance remains the isolated venue's job.

Preserved earlier reviews:

| Record | SHA-256 |
| --- | --- |
| /tmp/go-only-org-watchdog-independent-review-20260912-v1.md | c0425529ce9f6538dd27580a8796e7be1b9ba898d51c0d32e0f69a10fd55217b |
| /tmp/go-only-org-watchdog-independent-review-20260912-v2.md | 1d2130f3d197bb3dfaa44a95bfbdf5b95df141953dfa2a337141c3a61487b7e9 |

The corrected boundary requires exact original constructor keys, rejects missing required object state and null tuple inputs, and retains the original optional defaults. Explicit epoch zero and absent clocks remain valid. Empty final contact evidence is passed to the timestamp parser and fails instead of becoming an accepted absence; empty heartbeat still falls back to contact. Minute precision and the specifically reviewed space-plus-offset timestamps now reach the same timer arithmetic.

The decoder now distinguishes the original two forms of input use. Nested constructor fields remain exact and reject unknown keys. Sweep top-level and model-candidate dictionaries select only their exact known keys and ignore unrelated metadata. A model output with an exact AVAILABLE state, a conflicting capitalized alias and metadata retains AVAILABLE; a capitalized alias alone remains invalid. This closes the temporary compatibility tightening identified in revision 2.

New tests exercise the public CLI's missing-field, null, alias and empty-clock refusals with exit 1 and empty stdout, paired with explicit-default and timestamp positive controls. They also exercise valid exact model state alongside ignored metadata. The tests themselves were read, not run here. This source review is not an exhaustive proof that every exotic timestamp accepted by the original language's fromisoformat has an identical Go parse; the reported normal observation forms and frozen fixtures are the finite reviewed set.

The core, busy-state, persisted probe identity and rotation dataflow findings from revision 1 still apply. All 13 retained fixture files matched their original bytes. No new scheduler, launchd observation, provider cleanup backend or live model implementation was required or inferred. Receipt-SLA, persistence, delivery and installed-supervisor limitations remain explicitly inherited model boundaries.

Root's remaining qualification should use the exact integrated source and retained full logs: run the watchdog package tests and 35-case selftest in the approved isolated venue, including the new CLI negative/positive controls and rotation cancellation/absence checks; then exercise the built command's dry-run and refusal routing and the integrated gate. No later commit, actual hosted execution, service installation or overall runtime completion is admitted by this source-review verdict.
