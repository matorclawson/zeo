sow: zeoconnect health pass (closes the #136 P3-1 carry). Council review of rodriveracom/zeoconnect#138 at 0e08afe2fd193a4f5427c7e2c4cadde900f2a38a (base main a4a3e3a7; 39 files A, +4354, including tests/test_healthpass_sow555.py, which the message didn't list).
Seat-checked: the P1-1 lines. The rest is agent-checked: a review agent, static plus Go tests only, no Python, and probes/mutants kept local and unpushed.
Ran (Ruling C, Go module): deploy/matormini/healthkeysync with go.mod `go 1.22` and NO requires (stdlib only). go vet and go test -race -count=1 under umask 022 AND 077 (checkout created under 077): exit 0 both times, 25/25 PASS. The tests touch only t.TempDir() and fixtures, with no network.
Verdict: REQUEST CHANGES. 1 P1, 3 P2, 8 P3. The rest is careful, and the canonical-JSON pin is correct inside its domain.
P1-1 (seat-checked) — Go reopens #136 P2-3. keyset.go:429 `if validUntil-generatedAt > envelopeLifetimeSeconds+skewSeconds` is int64, and asInt (:216-226) admits any int64.
- With generated_at = -9223372036854775808 (or near it), the subtraction wraps negative and the cap passes, while valid_until sits years ahead.
- Python (unbounded ints, keyset.py:244) refuses "envelope lifetime too long".
- The agent's probe, with a key valid now: control (now−10, now+10y) refused; (MinInt64, now+10y) ACCEPTED, still accepted at now+9y.
- One envelope from an online signing key freezes the Go verifier for years, which is the attack P2-3 closed. The shared "envelope valid for years" vector passes in Go and hides it.
- Fix: after the future check (:426), `validUntil > generatedAt+envelopeLifetimeSeconds+skewSeconds` (no overflow, since generatedAt ≤ now+skew). Better still, refuse times outside a sane range on both sides. Add a shared vectors-0.json case with generated_at = −2^63. (:432 `validUntil+graceSeconds` wraps too near MaxInt64, but fails closed.)
P2-1: the canonical domain isn't enforced.
- Go writes json.Number text verbatim, while Python re-renders: -0 → 0, 1e5 → 100000.0, 1.10 → 1.1, 1E400 → ValueError.
- Neither side type-checks manifest.generated_at (int) or emergency (bool).
- So a root-signed manifest can sign bytes the two languages compute differently; only the root holder can produce one, and it fails closed in Go.
- "Byte-exact across languages" holds only inside the pinned domain: refuse numbers outside -?(0|[1-9][0-9]*) and -0 in Go, type-check both fields on both sides, and add refusal cases to canonical-json-0.json.
P2-2: these Go mutants SURVIVE the tests (local sweep):
- kid grammar, alg, signer-valid-now (whole), not_before, not_after;
- future, the skew and grace off-by-ones, lifetime >=, the skew dropped from the cap;
- closed shapes at each level, duplicate kid, x length 32, empty keys, floats in asInt;
- the manifest_sha256 binding (only the version half is caught);
- THE b64url ALPHABET REGEX: Go's RawURLEncoding.Strict still skips \r and \n, so "AA\nAA" decodes without it, while Python refuses. This one is load-bearing;
- the 1 MiB cap, in_grace, a symlinked or group-writable state dir, key-file mode;
- the pin floor, extra and hex pin keys, redirect refusal, non-200 refusal.
Fix: put malformed, signer-not-valid, future and boundary cases into the shared vectors-0.json (12 cases now, none negative), so both languages are pinned at once.
P2-3: the Go side is in no gate (README "Not part of make verify"; no workflows; Makefile runs no Go). The 114 Ed25519 re-verification and the canonical pin run only by hand, though the fixture's about-text promises a failing test. Add a make verify step, or name it a council-run step.
P3:
1. Lone surrogates: Go maps "\ud800" to U+FFFD (so {"\ud800":1,"�":2} is a duplicate in Go and distinct in Python), and Python's canonical_json raises UnicodeEncodeError uncaught in verify_document (a gap in main). Refuse unpaired surrogates on both sides.
2. not_after:null means "no expiry" in Python but is malformed in Go, and integers above int64 are accepted by Python but refused by Go. Both fail closed in Go; align them.
3. Refusal reason order differs (a non-string envelope_kid; a test-kid with non-string x). The words differ, the outcome doesn't.
4. readPin (main.go:35-56) doesn't check the pin file's owner, mode or symlink, though the pin is the trust anchor.
5. An unreadable or malformed status.json silently resets the rollback floor to the pin floor. A failed status write after keys.json leaves keys new and status old (exit 1).
6. atomicWrite: no directory fsync, and a temp file left behind if the rename fails.
7. Duplicate flags take the last value; --source-file is read unbounded (/dev/zero means OOM); --now is accepted in production; the fetch error detail is dropped; there's no lock between overlapping runs.
8. test_healthpass_sow555.py:167 repeats :164 and exercises no app code; its canonical-pin test uses json.loads, not parse_json.
Verified OK:
- the effects: HTTPS only, no redirects, 20 s timeout, 1 MiB, no exec;
- writes only keys.json and status.json via CreateTemp, fsync, chmod, rename;
- on any refusal only status.json changes and keys.json is untouched (mutant-confirmed);
- exit codes 0/2/20/1;
- parseStrict refuses duplicates, NaN, bad UTF-8, a BOM and depth over 10000;
- canonical-json-0.json 9/9 recomputed by an independent node encoder (U+2028/9, DEL, \b, \f, astral, \/, 9007199254740993);
- Ed25519: 114 cases asserted one by one, with count 114 and 11 accepted pinned;
- the sow555 SHA256SUMS: 30/30;
- the parity table: every Python refusal has a Go counterpart (P1-1 is the broken one).
