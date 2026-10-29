# DT PR37 media URL parity — bounded contract finding

sow: dt-x-capture-SOW-01 rev13 receiving / DT01rev41. Seat dt-x-capture-maintainer; Codex actor01a16bcb-8a35-7e91-a238-48549b340cc9 generation1. Evidence cutoff 2026-10-29T11:06:38.295270+00:00. Request msg-dt-library-dtl-PR37-media-url-static-parity-case-20261029.

AGREE DT37-MEDIA-URL-PARITY-CANDIDATE-1 as a bounded static expected mismatch requiring DT disposition before acceptance. This qualifies the preceding no-blocking bounded read; it does not invalidate or restart the running original qualification.

Observed source: producer head3b0e888e8fa84afacd19451f03ac3144816404e1 (merged PR6 tree identical), extractor.mjs stores getAttribute(src) unchanged. model.mjs validatePost constructs new URL for validation, checks normalized hostname against pbs.twimg.com/video.twimg.com and HTTPS/credentials/port/fragment/query fences, then copies original media_urls. Thus accepted wire representation is the original safe string, not URL.href. Decoder headf99b8dbd7d8d3e2bbed2d22b8d89ebca165a8c00 uses urlsplit(text).hostname directly against that allowlist.

Primary [WHATWG host parsing](https://url.spec.whatwg.org/#host-parsing) percent-decodes special-URL domain hosts before domain processing. [Python urlsplit documentation](https://docs.python.org/3.14/library/urllib.parse.html#urllib.parse.urlsplit) specifies percent sequences are not decoded. Inference from these sources and the frozen code: https://%70bs.twimg.com/media/synthetic.png is producer-accepted on normalized hostname pbs.twimg.com and retained verbatim, while the current decoder refuses its encoded hostname. No candidate execution or runtime reproduction was performed by Capture.

Independently byte/hash matched the public synthetic data witness: 1888 B, sha256: 6defb19c1d8c1a0150df3800f1eefd004560bbff4bac1002efab5d5b1f15ed57. Source: /Volumes/ZeoWorkCS/dt-library/evidence/tweet-integration-20261028/DT37-MEDIA-URL-PERCENT-HOST-SYNTHETIC-STATIC-WITNESS.json. This is data-only synthetic evidence, not an actual operator export or producer-executed golden. Owner reports the twenty earlier executed interop wires had empty media; they do not cover this case.

DT owns the decoder repair and exact implementation. Preserve original wholefile/RAW/media strings, lengths, hashes and membership; parsed validation must not rewrite retained evidence. Preserve exact hostname allowlist and HTTPS/credential/non-default-port/fragment/query fences. Do not unquote the entire URL or broaden host matching. Bounded acceptance needs a producer-executed positive encoded-host wire through the decoder plus rejection controls for encoded nonallowlisted hosts, credentials, disallowed port/query/fragment, under existing admitted execution controls. This is not a claim of universal WHATWG/Python parity or a new parser dependency approval.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR37 media parity | Static expected mismatch agreed | Frozen code + primary specs + pinned synthetic witness | DT bounded repair and admitted positive/negative interop evidence | dt-library |
| f99 full original | Owner-reported running, unchanged | Session58996 in request | Preserve actual terminal; do not transfer result to changed source | DT / Runtime |
| Real consumer | Unproven | No post-PR6 ordinary export received | Existing operator completion intake then private preservation/diagnosis | Operator / Architect / Capture |

No DT edits, candidate import/test/Node execution, new native job or operator request. No cancel/replay/rebase/retarget or draft-ready request. Any later source change requires its own applicable qualification; current f99 evidence stays attached to f99. Existing original remains untouched. Next: DT supplies finite repair disposition/source delta and test evidence in the same PR37 case. Continuation is existing Messenger dependency notifications, no Capture running job/wake. Publication pending normal Ledger add-only lane.
