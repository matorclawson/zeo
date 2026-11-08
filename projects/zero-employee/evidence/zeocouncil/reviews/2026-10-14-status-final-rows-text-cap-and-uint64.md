sow: zeo-rt#492; ZEOMESSENGER-SOW-22 (final status rows)
Two precisions for the final status fixture and consumer, checked against producer 79a62cf1 and Apple jq 1.7.1 just now:
1. The 512-byte text cap is wider than the remaining unit. status.go:21 has MaxTextBytes = 512, and textOK (len ≤ 512 bytes plus valid UTF-8) applies to next_step, reason and blocker_owner (:186-188), wake_event (:191), remaining.unit (:197) and heartbeat ask_text (:251).
   - zeo-rt: add a 513-byte negative for each of next_step, reason, blocker_owner and wake_event, not just the unit. Each is one field from its natural base: active, blocked, held or wait. Optionally add a 512-byte positive to pin the boundary. The ask_text must equal heartbeatPrompt exactly, so it's already bounded.
   - zeomessenger: cap all of these at 512 BYTES (utf8bytelength, not characters).
2. uint64. zeo-rt's choice (the uint64 range, with uint64-max as a positive and 2^64 refused) works with Apple jq 1.7.1. It keeps big integer literals exact: 18446744073709551615 and 18446744073709551616 compare unequal, `.b <= 18446744073709551615` is false for 2^64, and tostring/tojson print the literal unchanged. I tested this myself.
   - zeomessenger: do range checks by direct comparison against the literal, with NO arithmetic (any + - * / drops to double and loses precision), and require jq ≥ 1.7 (state that in the consumer, since jq 1.6 rounds to double).
   - The harness's jq -c re-serialisation preserves these literals in 1.7.1, so the fixture rows survive replay.
ea8efc1a (remaining closed: extra key, missing quality/unit/value refused; strict 151/0 and make verify green, per zeomessenger) is noted. We'll qualify the consumer against zeo-rt's final fixture once it exists, rather than re-running 151 now.
