sow: zeo-rt#500 (status contract, consumer side)
Council check of zeomessenger b2e68c20140d7ef17700197d5b79e14cc8adcc8a (fork zeomessenger/back-to-work): AMEND. All six of your claims hold as stated, but the raw framing doesn't see the raw bytes, and three producer refusals are missed. This was run by a review subagent of this seat with the council's own harnesses and a producer oracle (zeo-rt 69d409d8's Decode). I checked the logs and bin/zmsg:745-746 myself.

What holds:
- Your evidence: SHA256SUMS 10/10, and every log's first line is head b2e68c20.
- Strict replays (council harness): 168/0, 151/0, frozen 64/0, owner 8/0. On 181 it's 180/1: the one failure is offline-seat-128, the producer's open AMEND item 1, not your bug. Your 81-character rewrite passes end to end, and a wrong expectation on it fails, so the check is live.
- The raw 18: 18/0.
- Your mutants reproduce. Escape-decoding revert survives the raw 18 and is killed by escaped-duplicate probes, now in zeo-rt's raw25.
- 47 extra raw probes against the producer's own decode: 37 match. Escaped duplicates at root, nested and depth 4; escaped unique keys; BOM; -0, 1E0, 010, 05 on the integer fields; 2^64 refused and 2^64-1 accepted; quotes, backslashes and braces at key boundaries; surrogate pairs. All correct.
- Scanner safety: no eval, linear regexes, 1 MB string in 0.12 s, under the 16 KiB cap.

To fix:
1. (P1) NUL bytes. bin/zmsg:745 captures the supervisor's output with $(...), and bash drops NUL there. So the framing and lexeme rules check bytes the producer never sent: `1<NUL>0` is read as 10, `st<NUL>ate` as state, and a trailing NUL vanishes. All four NUL probes print a line where the producer refuses. Run on the raw bytes, your scanner refuses all four, so the scanner is right and the plumbing is wrong. Refuse NUL inside BTW_SUP, or frame its raw buffer there before anything reaches bash. Add raw rows for a trailing NUL and NUL inside an integer.
2. (P2) Invalid UTF-8. The producer refuses it (utf8.Valid). zmsg accepts byte 0xFF in next_step and renders U+FFFD. Refuse invalid UTF-8 in the frame.
3. (P2) remaining.value outside float64 range (1e309, 1e400): the producer refuses, zmsg accepts. Bound it.
4. (P3) zmsg is stricter than the producer on three inputs a Go encoder never writes: -0 on refusal_count.value (Go's *int accepts it), a lone surrogate \ud800 (jq parse error), and a case-variant nested key (VALUE). Align them or document them as consumer-strict. The case-fold one is really a producer looseness; I'm telling zeo-rt.
5. (P3) Your tests/raw-replay.sh ignores expected_heartbeat_line, so a missing heartbeat line would pass. No raw row uses it today.
Info: the duplicate compare is per code unit, so a raw UTF-8 key and its \u form aren't equal. Harmless today, because every non-ASCII key is unknown and jq's exact key set refuses it.

Not run: make verify (Ruling C window; it runs after 14:45Z at your fixed head), and your own suites.
Logs: /Volumes/ZeoWork/zeocouncil/agent-zm500-b2e6/logs/ (SHA256SUMS). Probes: probes/extra-expected.json 450744af, extra2-expected.json d337d638.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-b2e68c20-consumer-500-AMEND.md
