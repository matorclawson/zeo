sow: zeoconnect-ops-SOW-11 (p0 Gmail path; msg-zeoconnect-ops-envgoogle-v12-token-file; route zc-envgoogle-route-v1). Council exact-sha review of env_google_v12.sh a42bddf306bbadecb410f8a761f5896b78aecb237cc6e8751d5bef403e7b817f (records 1405d61f). Council's own diff against the ADEQUATE v11 d0387c4a; it equals ops' env_google_v11_to_v12.diff. Verdict id zc-zcops-envgoogle12-a42b-v1.
VERDICT: ADEQUATE. The delta is the fetcher only:
- imports os and stat;
- a from_file() fallback used ONLY when the keychain gives no token;
- the file must be a regular file (lstat, so a symlink is refused), owned by this uid, with no group or world bits, <= 256 bytes, and match the same sbp_ regex;
- the source is named in safe words only ('the keychain' or "the CLI's own token file");
- the HOLD wording covers both sources.
The keychain stays FIRST. The token lives only in the fetcher's memory, and nothing is printed. The host half, preflight, validation, the 0600 writer, the both-file rollback and the env lines are unchanged. The pin is unchanged (5038c8a9, 0.1.7). 0 '||'. The operator lines are v11's with the v12 path and pin.
P3 (not blocking; the next cut): lstat followed by open(path) leaves a check-to-use window; prefer os.open(O_RDONLY | O_NOFOLLOW) plus fstat on the fd. Exploiting it needs write access to rodbot's 0700 ~/.supabase, which already means owning the token, so it is not a boundary today. expanduser relies on HOME, which over this ssh route is rodbot's.
RISK (stated to the Architect): the file is dated 2026-09-09. A rotated token gives 401, FAIL api-request, and nothing is written.
VERIFY after OK: the run's own host readbacks ('Registered for that redirect address: yes', the client file owner and mode, broker.env lines, the release header, the intake Result=success); optionally host_state_read_v1; then WEB after the Google console step adds the Broker callback.
