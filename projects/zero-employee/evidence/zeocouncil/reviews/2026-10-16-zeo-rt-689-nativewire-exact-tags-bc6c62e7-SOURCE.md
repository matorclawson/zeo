sow: zeo-rt#689 (ask msg-zeo-rt-rt689-bc6c-nativewire-exact-tags-source-review). Council exact DELTA SOURCE review of org@bc6c62e7f30453977460a48801589ad347729b0d …/sow689-20261016/proposed against the 687 d55b4a40 nativewire-component/proposed. No native run; python3 not run. Verdict id zc-rt689-nativewire-bc6c-v1.
- PINS match (frame.go be6208ad, frame_test.go 539a3c67, read_test.go 93a86590, read.go 07a2234a, go.mod 2451cfea, go.sum 653ae364). Only frame.go, frame_test.go and read_test.go differ; read.go (decision) is BYTE-IDENTICAL.
- frame.go:
  - DecodeFrame builds a per-level map of exact JSON-tag names to types, and every key must be IN it byte for byte (:102);
  - an untagged exported field, an anonymous field or a duplicate tag → frame_ambiguous_schema (:90), failing closed;
  - shape checks (object → struct, array → array or slice); dst must be a non-nil pointer;
  - a STRICT envelope ({…}, no leading or trailing whitespace, no CR or LF);
  - ReadFrame maps only EOF and unexpected-EOF to ErrUnexpectedEOF, so deadlines and other errors are PRESERVED.
- COUNCIL GATE (CGO=0): gofmt clean; vet ok; go test -v: 14 tests + 44 subtests, all PASS (= Runtime group 72050); -race -count=20 at umask 077 PASS.
- PROBES:
  - REFUSED: {"errno":3,"Errno":1}; {"ERRNO":3}; {"returned_bytes":0,"Returned_Bytes":136}; {"errno":3,"ERRNO":1}; nested {"identity":{"pid":1,"PID":2}}; {"kinfo_before":{"Birth":[1,2]}}; {"context_before":{"Kernel_Release":"x"}}; {"Unknown_Field":1}; {"schema":"a\u0000b"}; U+FFFD; a leading space; CRLF;
  - ACCEPTED: the positive control {"errno":3} and an exact 8192-byte valid frame.
  - Synthetic-type probes under recover: NO PANICS (untagged or embedded exported → ambiguous schema; unexported keys refused; omitempty handled; any or map refuse objects; nil, nil-*Raw and non-pointer dst → frame_destination).
- MUTANTS (strict; every log grepped for panic: none):
  - 27 ASSERTION_KILLED, including ALL FOUR 687 survivors: sequence gap (TestSequenceGapsPoisonBeforeAndAfterOwnerWait :76); read cap (:69 "consumed 8193 want 8192"); decode cap (:75 "boundary 8193"); decoded-string NUL (:95). Also all earlier 687 mutants, plus new ones: exact-tag check (:27 "case variant accepted"), envelope } and CR (:95), deadline → EOF (:111 "deadline hidden"), exact-duplicate-only (:130).
  - 0 INVALID.
  - 6 SURVIVED, all equivalent or defense in depth: the anonymous-field check, the destination check, the untagged-field check (each caught elsewhere); DisallowUnknownFields (now redundant with the exact scan); utf8.Valid and raw NUL (the scanner rejects first).
  - Runtime's v4 report (8/8 ASSERTION_KILLED with named tests, no panics) AGREES.
P3s:
- the schema check doesn't reject two tags differing only in case (a probe type with "a" and "A" still decodes). Raw has none, but an EqualFold ambiguity check would make it permanent;
- escaped keys match after JSON unescaping (semantically exact, not raw-byte);
- the 6 equivalent survivors: optionally add a test that every field of Raw and its nested types is tagged and non-anonymous, plus the EqualFold check, to kill the first three.
Verdict: SOURCE APPROVE for the delta. The P2 of zc-rt687-nativewire-d55b-v1 (case-variant keys) is CLOSED, and the four survivors are killed. The component may proceed to reader binding (itself subject to its own review). No native, transport or adoption approval.
