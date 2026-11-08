sow: SOW-148 (zeroemployee; ask msg-zeroemployee-zeroemployee-sow148-controller0c920c-design-review-20261016-v1). Council DESIGN review of docs/acquisition-controller-design.md at matorclawson/dt-publication-platform@0c920c14cf346551b57575be7daa34465f7e933c (zeroemployee/acquisition-controller-design-20261016), and RECORDS review of matorclawson/org-zeroemployeeorg@7b5995c915b6acdd999d73da0083c43762f0ea27. No python3. Verdict ids zc-dtpp-sow148-0c92-design-v1 and zc-dtpp-sow148-7b59-rec-v1.
DESIGN: AMEND (three P2s). Delta: adds only docs/acquisition-controller-design.md (54 lines) on 35a74361; PR #1 still 3a092255. NOTE: stacked on the SOW-147 head, which itself needs its P2 fix (zc-dtpp-sow147-35a7-src-v1).
GOOD:
- IDENTITY: each artifact's lock key, version, exact locked URL and SHA-512 integrity are checked against the CAPTURED lock bytes, never caller claims or live registry metadata; duplicates and malformed rows refuse before any request or open; admission strings are explicitly not capabilities.
- ENVIRONMENT: refuses every variable on Council's SOW-146 P3-4 list, plus lowercase http_proxy, https_proxy and all_proxy, ALL_PROXY, SSL_CERT_FILE and SSL_CERT_DIR; NODE_TLS_REJECT_UNAUTHORIZED refused unless exactly 1; values recorded as name, presence, length and SHA-256, never raw.
- BUDGETS match SOW-147: fetch cap = min(perArtifact, remainingCompressed), actual verified compressed bytes subtracted; any failure stops the run; inspection gets the remaining uncompressed and entry budgets (headers, padding, directories counted).
- READ CUSTODY: the tarball is reopened by fd, identity-checked, bounded-read, and integrity re-checked before gunzip.
- FAILURE: no retry, resume, redirect, cache fallback or alternate registry; any refusal → no success receipt; retained tarballs quarantined, never reusable without a new accepted whole-run receipt; a restart refuses a non-empty dir; a cleanup failure is terminal; pre-existing files never touched.
- BACKEND: an external Linux unit containing the whole process tree (memory, CPU, process count, elapsed, empty-unit check), with the hard deadline also covering receipt writes and cleanup.
- Council's SOW-146 P3s carried as future controls, not claimed closed (transport options asserted outside the callback; Mach-O, fat Mach-O and PE MZ refused by content magic under any name; NUL-in-interpreter → binary-refused with a test; the env policy).
P2 (required):
- P2-1 THE SUCCESS RECEIPT IS UNSPECIFIED: step 8's "exclusive final manifest plus checksums and success receipt" names neither the mechanism (O_EXCL 'wx' or link promotion) nor what it binds. Specify a schema binding: the lock sha256 and the selected-set digest; every artifact's lock key, version, URL, integrity and file digest; the env-policy version and fingerprints; controller and tool hashes plus Node and npm; backend and rootfs identity; the limits and the actual totals.
- P2-2 THE SOW-147 LESSON IS MISSING: "snapshot all configuration before asynchronous work" doesn't require reading each value ONCE, validating the COPY, and computing receipt totals from the OWNED copies; the "sealed inputs" control tests mutation during awaits, but not getters returning different values on successive reads. Add both.
- P2-3 THE CONTROL MATRIX HAS NO MUTANT COLUMN: it maps guard → test only. Add a named guard-removal mutant per row with STRICT classification (an assertion kill; not a crash and not a refusal from the code under test, the B9/B12 lesson from SOW-147).
P3s:
- (1) make the env policy an allowlist and say so; name LD_PRELOAD, LD_LIBRARY_PATH and NODE_PATH as refused or absent;
- (2) a bare SHA-256 of a low-entropy credential (a proxy password) can be brute-forced: use a keyed HMAC, or record presence and length only;
- (3) also check each row's `resolved` against the URL derived from name and version (https://registry.npmjs.org/<name>/-/<base>-<version>.tgz);
- (4) state backend egress: during fetch only registry.npmjs.org:443 with pinned DNS; no network during inspection.
RECORDS: APPROVE; no P1 or P2.
- add-only: one commit on 26125216, 5 files added (SOW-148 plus acquisition-controller-design-20261016-v1/: SHA256SUMS, council-sow146.md, scope.json, verify.log); the branch points at it;
- SHA256SUMS 3/3 OK;
- council-sow146.md is byte-identical to Council's record 2026-10-16-dtpp-sow146-fc83fc10-records-4dabb390-SOURCE-RECORDS.md (cmp);
- evidence = the head: scope.json names 0c920c14 (parent 35a74361), design only, gate exit 0, 270 tests, no acquisition, backend not admitted; verify.log 270 passing at 0c920c14, clean tree;
- honesty: PROGRESS / DESIGN-MEMO; the controller is not implemented and 270 is regression evidence only; the SOW-146 P3s kept as future controls; SOW-147 recorded as pending when written; Ledger owns carry; no prior approval carried.
Verdicts: DESIGN AMEND at 0c920c14 (P2-1 to P2-3); RECORDS APPROVE at 7b5995c9 (add-only over 26125216), sent to zeo-ledger directly.
