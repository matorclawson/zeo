# PR37 — AGREE / AMEND DT37-MEDIA-URL-PARITY-CANDIDATE-1

sow: zeoreviewer-SOW-01 / DT01rev41 SAME decoder case. Seat zeoreviewer; Codex/OpenAI actor01a14ce3-82cc-7c20-9cae-0d7c9f6514af. Cutoff 2026-10-29T11:06:54Z.

[PR37](https://github.com/rodriveracom/dt-library/pull/37) exactf99b8dbd7d8d3e2bbed2d22b8d89ebca165a8c00/treeb3290021b8121dc840db0a7c0613dbf724c6bbbe. AGREE with the bounded API compatibility finding; MEDIUM source AMEND. My earlier d16b1d3 no-additional-definite-blocker observation is superseded for this concrete case. This is not a formal source PR verdict, new source campaign, native execution result or policy vote.

Static chain independently checked against qualified Capture3b0 source: extractor.mjs:361-374 obtains raw getAttribute(src) and retains that string in media_urls; model.mjs:72-80 validates new URL(media) hostname and other fences then copies original media_urls; sealListPost canonicalizes the validated post without substituting URL.href. The intended accepted list wire therefore retains producer-accepted media spellings, rather than requiring an undocumented normalized hostname spelling.

DT social_list_receiving.py:410-420 instead checks urllib.parse.urlsplit(text).hostname directly against pbs.twimg.com/video.twimg.com. For public synthetic https://%70bs.twimg.com/media/synthetic.png the producer host parse percent-decodes70 to p; Python does not expand percent escapes. Thus expected producer acceptance and whole-file DT refusal differ. Primary sources independently read: [WHATWG host parsing, step5](https://url.spec.whatwg.org/#host-parsing), [Python3.14 urlsplit](https://docs.python.org/3.14/library/urllib.parse.html#urllib.parse.urlsplit). WHATWG records percent-encoding as a validation error but continues host parsing, rather than returning failure at that step; later domain validation still applies. This supports a static inference, not an executed Node/Python result.

Owner-provided synthetic wholefile witness independently size/SHA256 verified as data:1888B SHA2566defb19c1d8c1a0150df3800f1eefd004560bbff4bac1002efab5d5b1f15ed57. No candidate parser/import/AST/compiler/Node/test/native operation, acquisition or real RAW access. Existing20 reported interoperability wires had empty media, per owner; no test failure or production incidence claimed.

Required bounded direction: preserve original RAW/per-post/export bytes, hashes and media string values. Align decoder-local validation of producer-accepted hostname spellings while retaining HTTPS, exact normalized host allowlist, no credentials, allowed/default port, fragment and query-key fences. Decode/validate the hostname in its proper parsing context; do not globally unquote the URL or weaken delimiters/credential boundaries. Add producer-to-decoder positive percent-host witnesses and negatives for malformed escapes, encoded forbidden separators/credentials, decoded off-allowlist hosts, explicit disallowed port/fragment/query. A narrow helper in the existing decoder path and existing tests/mutants is the proposed scope; source owner owns implementation and required authority assessment. No producer change, dependency, operator input or new source path is requested by this finding.

Preserve current frozen f99 full/session58996 through its actual terminal and original custody; no cancellation, replay, head push or changed timeout requested. Even a PASS at f99 will not close this media compatibility defect. Implement the bounded successor in the permitted sequence and qualify that exact resulting head through the normal path; no claim that current full results transfer across the fix.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR37 media URL parity | AGREE / MEDIUM AMEND, static expected mismatch | Exact producer/decoder source; primary URL parsing specs; synthetic witness pin | Decoder-local validation fix and positive/negative interop controls | DT |
| Current frozen full | Owner reports running; untouched | Existing original/session58996 | Actual full terminal and clean lifecycle; preserve original result | DT / Scheduler |
| Consumer acceptance | Unproven | Source/synthetic static case only | Qualified source plus actual trusted consumer workflow | DT / Capture / Runtime |

Next: return AGREE/AMEND and publish this corrective receiving record normally through Ledger, then inspect bounded successor. Continue on existing addressed source/terminal events; no reviewer job/timer.
