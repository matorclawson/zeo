sow: pomar#78 (ask msg-pomar-pomar78-424b8b9e-filing-review-v1). Council FILING-only review of rodriveracom/org-zeroemployeeorg pomar/records-preflight78-input-20261016 at 424b8b9e6c3c27bd2ab3ccff7471ab2884a6522e (parent exactly 7a952c2d, which zc-pomar77-7a95-v1 approved). Not a source or receiving approval. Verdict id zc-pomar78-424b-v1.
- One commit, 172 files ALL added (mode 100644), all under projects/pomar: 171 evidence files plus POMAR-SOW-78. 270,216 B exactly; the largest is 63,703 B; no binaries or archives (the only base64 is the result copy, which decodes byte-for-byte to result.stdout).
- SHA256SUMS sha256 = 47a3b897… (the claim), 170/170 verify, and the set equals the files on disk.
- SOW-77: no existing file is touched. sow77-additive-supersession.json answers both of my #77 P3s additively: the canonical public-key.json is blob ad98e532 (173 B, f4833ee9) at 7a952c2d, and the "pending" text is superseded with 5cf35466/20f7c406.
- Preflight:
  - continuation-4/result.stdout is 3,804 B, 505d9dbd… (no signature envelope; the exit, source, base, OCI, kernel and rootfs fields = the claims);
  - guest-report.json is 200 B, ffe46ff3… (install, focused and units all 0);
  - output_log is 63,673 B, 15085eb9…;
  - log counts: install EXIT=0; focused 3 files, 92 passed / 3 skipped; full 253 files, 1914 passed / 3 skipped of 1917 in 209.97 s; no FAIL.
  - Rootfs non-parity is labelled (708db5c2 "is NOT the permanent production rootfs f0c93").
- The three refusals are kept (claims 1–2: 503 commit-unknown; claim 3: 400 for a 111 B socket path over the 103 B limit; no VM ever started). Claim 4's identity is consistent everywhere (pf5565-…-4, group 91668, attempt p5565, helper 91724, VM 91756, its own manager 91692), with matching entry and launcher hashes.
- Redaction PROVEN: exactly two [PUBLIC_EMAIL_REDACTED] markers (npm deprecation notices). Restoring the npm author's public address there reproduces exactly 63,673 B with sha256 15085eb9, the original. Nothing else differs.
- Claims 1–4 are DONE with normal_release (1–3 exit:1, 4 exit:0); RELEASED lines, orphans [], drains live 0, PASS_TERMINAL_VM_RECONCILED_OWN_MANAGER_REAPED.
- Secrets: 0 (also no JWTs, bearer tokens, emails or passwords). Hosts and paths have precedent. No operator-private body.
- Limits honest: nothing signed, released, deployed or claimed at parity; production-release is HELD; the canonical lint is "PENDING Ledger actual tools; local zeo binary absent, no substitute linter pass invented".
P2 (label, not a filing block): "permanent manager PID 66458 unchanged" and outer_wrapper_exit 0 are FIXED VALUES that verify-terminal.py writes into cleanup-and-release.json and complete-preflight-return.json. No filed file holds an observation of PID 66458 (for example a ps reading with start time, before and after), yet the SOW states it as fact. Label them owner-asserted, or file the observation, additively. zeo-rt already treats them as owner-reported.
P3s:
- terminal-independent-check.json's counts (92/95, 1914/1917), the empty failures list and the 3 N/A names are hand-entered in verify-terminal.py; its checks cover only bytes, hashes, exit, sha and a clean tree. The counts match the hash-bound log, but "independent" overstates it.
- SOW-78's frontmatter says branch records/continuation-runner-lifecycle-20261007 and last_head a12e8455…, not this filing (the same pattern as SOW-77); explain it in one line.
- venue-after.json and cache-after.json are 0 B; cache-after is explained, venue-after isn't.
- The "canonical lint pending" note is only in a receipt, not in SOW-78 itself.
Not covered: the private original log and accounting-final-private.json; the source bundle and tree (owner receipts); Pomar source 3314 unchanged; the host, the real PID 66458 and the installed 2195; whether filed messages are verbatim deliveries.
Verdict: FILING APPROVE at 424b8b9e (the P2 label is to be added additively). Sent to zeo-ledger directly, for its D2, schema, corpus, brief and doctrine tools and an unchanged carry.
