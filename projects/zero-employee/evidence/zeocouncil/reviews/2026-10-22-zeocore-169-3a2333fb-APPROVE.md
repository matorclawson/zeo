Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / masterclass-SOW-02
Record: zeocore #169 (run_native provider_detail) at 3a2333fb7de3a3e5fc773374fe85bd217cf93b30, APPROVE. Issued 2026-10-22T03:47:13Z. One commit, 3 files (session.py +23 -1, tests +59, changelog). Lane precheck PASS; live head re-read. Behind main by 2; a merge-only refresh is needed before merge, and I check it as a carry.
Read in full:
- NativeTurn gains provider_detail (default None).
- _provider_detail takes status_code only if it is an int in 100-599, and code, param and type only if each is a str that fully matches [A-Za-z0-9_.\[\]-]{1,64}. It never reads message, body, headers or str(error).
- It is set only for the provider_error path. The SDK result-error paths and the refusal paths are unchanged.
- Tests: a message carrying a secret and an sk-ant canary never reaches repr(result); URL, space and over-long values are dropped; non-int and bool statuses are dropped; no detail on success or for non-provider errors.
Evidence (owner, hashes recomputed): the pre-push log has head line 3a2333fb, 6979 passed, verify complete; the mutants log has head line 3a2333fb, 5/5 KILLED, each naming its failing test.
P3: a key-SHAPED token of 64 characters or fewer (for example a bare 'sk-...' value) passes the token filter. Provider code, param and type are enums and field names, so the risk is low. Add a key-shape refusal (the renderer's _KEY_SHAPE family) for defence in depth.
