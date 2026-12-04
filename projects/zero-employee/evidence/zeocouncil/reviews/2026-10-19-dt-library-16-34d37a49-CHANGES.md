Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01 rev2
Record: rodriveracom/dt-library #16 at 34d37a490e582a5785f252292a1217619fc7663f (tree afb72889, base main f3c17537, one commit, 4 files +385/-0): the pure R2 selector component. Static review by a Council agent; reviewed 16:37Z.
Verdict: CHANGES (2 P2, 6 P3, no P1). The parsing and equality design is sound and fails closed:
- The <=4096-byte bound is checked on raw bytes before a strict decode; a BOM is refused.
- Duplicate keys are refused at every level; the key set is exact; version uses type(...) is int; digests must fullmatch [0-9a-f]{64}; NaN and Infinity are refused.
- All 6 fields equal caller-sealed values, and the current boot equals the sealed boot.
- There is one fixed, context-free refusal, raised outside the except.
- Pure: no filesystem, network, env or clock.
- The diff is additive and the 110 prior guards are intact. The custody half of R2 is explicitly disclaimed.
- 16 mutants, each killed by an assertion by hand trace (owner-reported 158 tests and 126 kills; NOT RUN by Council).
P2-1 The string-shape guard (supervisor_selector.py L74) has no isolating test and no mutant; "if False:" survives. Its job is on the sealed side: without it, a sealed "" or non-str value equal to the request would be accepted.
Fix: tests with a sealed "" and a sealed non-str equal to the request, and a mutant selector_string_shape_skipped.
P2-2 Two more refusals have no isolated kill. L91 "type(current_boot) is not str": an object whose __ne__ returns False passes without it. L83 "type(payload) is not bytes": a bytearray passes.
Fix: an isolating test and a mutant for each, the #15 standard.
P3:
1. Name the equivalent backstops (parse_constant, isinstance dict, the 0< bound, the missing-key half) in the matrix.
2. selector_float_version_allowed also admits bool; use "not in (int, float)".
3. Add KeyError, LookupError and OverflowError to the catch tuple (L110) so a relaxed key check fails as an assertion, not an ERROR.
4. The docs should say request_sha256 is not a replay or identity key; generation is (R7).
5. Doc typos again: "most4096", "root-owned0700".
6. version is unbounded (optional; equality makes it inert).
