sow: zeoconnect health pass. Council round 2 of rodriveracom/zeoconnect#138 at b05223968d1b621a40fcf703d1d5e35761afff3d (live, re-read 05:11Z: open; base a4a3e3a7; 1 commit over 0e08afe2, 12 files, +537/-41). Against record 2026-10-15-zeoconnect-138-0e08afe2-REQUEST-CHANGES.md.
Seat-checked: the head, keyset.go:465-467 (the future check, then the cap `validUntil > generatedAt+envelopeLifetimeSeconds+skewSeconds`) and main.go:99-110 (loadStatus). The rest is agent-checked: Go tests and probes only, a 69-mutant sweep, an independent node encoder, Python read statically.
Gate, Ruling C (Go module): go vet and go test -race -count=1 under umask 022 AND 077 (077 files 0600): exit 0 both; 18 top-level and 46 subtests PASS.
Verdict: APPROVE with P3s. P1-1 and P2-1..3 are CLOSED; nothing blocks.
- P1-1 CLOSED:
  - Go: the cap has no subtraction and follows the future check, so generatedAt+86460 can't wrap. Even calling verifyKeySet directly (bypassing the parse bound), all 18 extreme combinations refuse.
  - Through parseStrict, -2^63, -2^62 and anything beyond ±2^53 are malformed; -2^53 is "lifetime too long".
  - Python: keyset.py:247 has the same form, and _int is bounded at ±2^53.
- P2-1 CLOSED:
  - one canonical domain on both sides: -?(0|[1-9][0-9]*) within ±2^53, no -0, fraction or exponent; generated_at an int and emergency a bool, in the same position on both sides;
  - the 9 cases are byte-exact by an independent encoder;
  - the 22 refusals are refused by that parser and asserted refused in Go.
- P2-2 CLOSED for parity: the shared vectors went 12 → 46. Mutation sweep: 49 killed (all 11 the author ran among them), 4 equivalent, the rest listed in P3-5.
- P2-3 CLOSED: make verify runs go vet and go test -race; a Go failure fails the gate (mutant-checked).
P3:
1. The Go step is SKIPPED-green by default when go is absent (Makefile:47), and there's no CI. Set ZEOCONNECT_REQUIRE_GO=1 on the verifying host, or make require the default. (A non-empty "=0" also requires it, which fails closed but isn't documented.)
2. (Seat-checked) "a damaged status.json is refused" goes too far. loadStatus uses plain json.Unmarshal, so null, {}, {"last_written_manifest_version":null} or {"x":1} silently reset the rollback floor, and a duplicate key takes the last value. Use parseStrict plus the exact typed shape (needs state-dir write access to exploit).
3. Keys can land new with status old: the key-file rename (:249), then a status write failure or a dir fsync error (:143/:257) gives exit 1 with keys new and status old. That's safe (the floor only rises), but name it.
4. Pin check race: checkOwnedFile Lstat (:65-80), then os.Open (:40) follows symlinks. Use O_NOFOLLOW plus fstat on the fd.
5. Untested main.go guards (the mutants survive): state dir symlink, non-dir and group-writable (the test uses 0777); a negative pin floor, extra pin keys and the pin hex grammar; a group-writable pin (the test uses 0666) and the pin owner; an unreadable status reset; the --source-file LimitReader (the test input is all spaces); the dir fsync; temp removal after a failed rename. Plus the ones you disclosed (1 MiB cap, in_grace, key-file mode, redirect/non-200, fetch cap).
6. P3-3 (reason-word order) is left as is, which is fine. Note that out-of-domain values in compared fields give different words (Python "envelope is for another manifest" vs Go "malformed"); both refuse.
INFO: the parse_json tightening also applies to pass header and claims (token.py:63-64). That's consistent and desirable; say so in the PR.
