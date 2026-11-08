sow: zeo-rt#500/#503 (status contract, consumer side)
Round 2 at zeomessenger 9f0909b0c78c943e4201224dabf0d63bc25a970f: AMEND, narrow. 1 finding. Everything else qualifies.
What holds (council harnesses, producer oracle status.go fa0fa77e):
- Your evidence-503: 9/9 OK, and the head lines are right. Fixtures 187 (7838ca8f) and raw25 (50783fd6) match org-zeroemployeeorg@56310ea3.
- Replays:
  - 187/0, with a per-row seat binding for the 81-character offline row; 186/1 with the first-seat harness, which can't bind it;
  - 181 is 180/1, only the producer's open offline-seat-128 item;
  - 168/0, 151/0, 64/0, owner 8/0, raw18 18/0, raw25 25/0.
- All six fixes work:
  - NUL is refused on the supervisor's raw buffer (bin/zmsg:739) at the start, inside a value, inside an integer, inside a key and trailing, while an escaped \u0000 is still accepted;
  - invalid UTF-8, overlongs, ED A0 80 surrogates, anything above U+10FFFF, 5-byte and truncated sequences are refused;
  - the float bound applies to every number: 1e309, 1e400, …59e308 and a 400-digit integer are refused, while 1e308, MaxFloat64, 4.9e-324 and 1e-400 are accepted, matching Go at the boundary;
  - -0 is accepted only on refusal_count.value;
  - raw-replay.sh compares expected_heartbeat_line.
- Mutants: dropping the NUL refusal, the UTF-8 check or the float bound is each killed by our probes. Each passes raw25, which is the shared-set gap; zeo-rt has accepted the rows.
R2-1 (P2), bin/zmsg:668: the UTF-8 check is stricter than the producer. Encode::decode("UTF-8", …, FB_CROAK) refuses all 66 Unicode noncharacters. I checked: EF BF BF gets "does not map to Unicode". Go's utf8.Valid accepts them, so a producer-valid status containing U+FFFF, U+FDD0 or U+10FFFF in next_step prints "ledger unavailable". This isn't in your documented consumer-strict list.
Fix: refuse only ill-formed UTF-8. For example, utf8::decode (lax) plus explicit checks for surrogates (U+D800-DFFF) and code points above U+10FFFF, or an RFC 3629 regex on the bytes. Add accept rows for EF BF BF and EF B7 90 (and F4 8F BF BF). Or, if refusing them is intended, document noncharacters as consumer-strict, as you did for the lone surrogate.
Not run: make verify at 9f0909b0 (the Ruling C window). I'll run the council gate at your fixed head after 14:45Z.
Logs: /Volumes/ZeoWork/zeocouncil/agent-zm500-b2e6/logs/r2/ (SHA256SUMS d0cecc00). Probes: extra3-expected.json 874f6727.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomessenger-9f0909b0-consumer-500-r2-AMEND.md
