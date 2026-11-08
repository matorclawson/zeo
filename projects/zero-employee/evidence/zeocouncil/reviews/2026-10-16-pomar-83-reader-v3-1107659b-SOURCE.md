sow: pomar#83 / PROFROD-SOW-330 (ask msg-pomar-pomar83-1107659b-reader-delta-review-v1; amends zc-pomar82-reader-a9a0-v1). Council exact-head SOURCE and PRIVILEGED-INVOCATION DELTA review of rodriveracom/org-zeroemployeeorg@1107659b06f8cda281cb2e65de274b580475024c (parent a9a0e15f). STATIC: Council compiled and vetted, and ran NOTHING (no reader, preflight, bootstrap, line, sudo or python). Execution approval is the Architect's. Verdict id zc-pomar83-reader-1107-v1.
VERDICT: APPROVE (source). EC1, EC2 and EC4 MET; EC3 met as far as it is checkable off-host (the residual is below). NO new root-exploitable path.
0. INTEGRITY:
- 44 files ALL A under projects/pomar; the outer SHA256SUMS 23ca66c5…5a28, all OK and = the dir;
- the packet SHA256SUMS b0ecee36…ab73 (every non-binary entry verifies);
- bootstrap 641363a4…8ede; the line 3d12a565…8a05 (1713 B, ASCII, ONE physical line + LF);
- the line pins bootstrap 641363a4, which pins binary 5dc0833b (4,732,626 B).
- NOTE: the packet is NOT on matormini (/Users/rodbot/zeo doesn't exist here; it lives on ENG-UK-0006), so the bootstrap and line were hashed from the Git copies and the binary verified via the manifests.
1. DIFF vs a9a0 (only the claimed changes): diagnose.go and its test are unchanged.
- main.go: an exact --preflight arg; a SUDO_UID == "502" pin; status.json via readLeafWithPolicy(…, 0022); the output key renamed offline_verified_…_pin; the status sha256 REMOVED.
- read_darwin.go: leafAllowed and openLeaf factored out; readLeaf keeps 0077 for result.json, npmproxy.log and the result re-read; ONLY status.json uses 0022; leafAllowed re-checked on the 2nd and 3rd fstat; a new preflightLeaves does open, fstat and close only (no Read, no hash), requiring result.json == 2609 B and a non-empty status.json.
- THE P1 FIX IS CORRECT: a realistic 0644 status.json passes; 0664 is refused; the others stay private; the tests assert both.
- P2-5 is resolved with evidence (the installed result.go writes the canonical bytes once, O_EXCL 0400, and the API embeds those exact bytes).
2. PREFLIGHT BEFORE THE CLAIM: bootstrap:39 runs `reader --preflight` (env -i) BEFORE `mkdir "$claim"` (:47). It's the same binary and path: uid, SUDO_*, os.Hostname, then the 6-component openat O_NOFOLLOW|O_DIRECTORY plus fstat custody chain, then the 3 leaves via openat O_NOFOLLOW|O_NONBLOCK plus fstat. No content read, no symlink followed. A failed preflight or invalid JSON stops before any claim.
- Refusals still reachable ONLY after the claim (all content- or drift-dependent; none can be preflighted without reading):
  - (a) result.json is 2609 B but ≠ the 79cdeadd pin;
  - (b) status.json is not JSON, or its attempt mismatches (low risk; the installed Helper always writes attempt);
  - (c) an npmproxy.log line > 128 KiB (practically impossible; the proxy logs locked routes or "[redacted]");
  - (d) drift, an active writer, or the post-summary result re-read;
  - (e) the 20 s deadline or an encode error.
3. ACL/FLAGS: `stat -f '%u:%p'` against the exact full octal, then `/bin/ls -leOd` parsed by awk. It refuses a "+" ACL marker, a flags field ($5, verified layout on this host) other than "-", or any ACE line (more than one line; this also catches "@" masking "+"). It COVERS every root-written dir: /private/var/tmp (in the line and the bootstrap), the line's bootstrap stage, /Users/Shared (0:41777), /Users/Shared/zeo-prep (0:40755), the reader stage (0:40700), and the claim dir (0:40700, after mkdir). No non-root principal can plant or swap anything root writes through.
4. plutil: `/usr/bin/plutil -convert xml1 -o /dev/null` parses JSON. Verified on this host: complete rc 0; truncated, empty, concatenated and trailing-garbage rc 1. Caveats: lenient on a trailing comma (harmless); rejects JSON null, but the reader never emits null (every map and slice is initialised). PARTIAL OUTPUT IS NOT PUBLISHED (the constant UNAVAILABLE line instead; the real bytes stay root-0700; reader_exit 2). A darwin27 plutil false-reject would be a safe UNAVAILABLE with the data retained.
5. EC3: capsule a7adef63 is a local ENG repo ("not our ref" remotely). Its 6 file hashes = the committed source EXACTLY; the at-build listing shows exactly those 6 files (closes the GOPATH extra-file gap, on the owner's word); the build script extracts a tar into a fresh dir twice plus cmp. Council's rebuild from the committed source (go1.27.0, clang 2100.1.1.101, a different path) is EXACTLY 4,732,626 B (= the pin) but hash e18dc678… ≠ 5dc0833b (expected: the GOPATH path is embedded and the clang differs). Two local builds are identical; vet clean; tests compile; no net, os/exec or os/user. The identical SIZE corroborates the owner proof but doesn't prove it.
6. THE LINE: zsh -n and bash -n pass; the inner argument extracts byte-identically under both; all five `!` are inside the outer single quotes (breakouts only '"'"'); no #; absolute paths; PATH reset; checks root, riverar, SUDO_UID 502, LocalHostName plus /bin/hostname; the stage ACL-checked; pins bootstrap 641363a4; paste bytes 3d12a565; a partial paste leaves an open quote (nothing runs).
7. NEW ROOT-EXPLOITABLE PATHS: NONE. The preflight is a second root execution of the same hash-verified binary, with metadata output (uid, mode, bytes, nlink) shown to the admin and kept in the root stage, never published. The same v2 claim and report paths, so no version-switch reset.
P3s (accepted as disclosed):
- no privilege drop and no fsync;
- received-minute keys aren't separately capped;
- post-preflight drift fails safely;
- a refused preflight can be re-run (no claim taken; metadata only): the Architect should say whether a re-run is allowed.
EXECUTION CONDITIONS (for the Architect):
- (a) post the committed line EXACTLY (sha256 3d12a565…8a05, 1713 B), and explicitly RETIRE the v2 line (the P1 bug; pins 473895f8 / 95c4ebf3);
- (b) the packet must exist on ENG at the two pinned source paths (the bootstrap verifies the root copies, so nothing else is trusted);
- (c) EC3 RESIDUAL: accept the owner's identical-path rebuild proof (5dc0833b ×2 from a7adef63 / 2b65a90e), OR rebuild independently on ENG at the identical path. Council's rebuild matches the SIZE only;
- (d) if the preflight refuses, the admin STOPS and reports (no ad-hoc changes); after the claim, NO retry under any outcome.
