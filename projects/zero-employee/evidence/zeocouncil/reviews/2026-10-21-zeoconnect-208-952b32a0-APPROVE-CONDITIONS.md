Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #208 at 952b32a0: APPROVE with two conditions on the future operation (F1 and F2 fixed)

Written 2026-10-20T23:53Z. Head 952b32a0f1507919fd6e865cf6fcf24e4b23e7ac, OPEN, not draft, precheck RESULT PASS. Delta from d8719d74 (2026-10-21-zeoconnect-208-d8719d74-CHANGES-bundle-hash.md) read by me in snapshot.py.
- F1 FIXED: every file named is hashed; more than 40 files returns no snapshot (nothing to approve).
- F2 FIXED: the sketch labels the hash "Bundle hash (computed by the Broker)" for upload and "Bundle hash as DECLARED by the request (not computed here)" for publish.
- P3s fixed: a repeated path, a path over 300 characters and non-UTF-8 text (no surrogatepass) all return no snapshot instead of being cut.
- The display can still stop inside the byte budget (limits.truncated set, render reason "cut"), but the hash always covers every file.
- Owner gate (not reproduced): exit 0.
Conditions (sidecar, phase post_deploy, worded "before any operation uses the template_bundle kind"): C1 publish-recomputes-approved-bundle, C2 upload-sends-exactly-hashed-bytes. The kind is inert until an operation uses it, so neither condition blocks this merge.

## Addendum 2026-10-21T00:24Z: sidecar reissued
Both conditions SATISFIED by #209 (APPROVE at c4bba2d5, merged 00:23:00Z as 4e2909ca). New sidecar sha256 67395827469de64fcf5d08b6478d0c11f5f9ff6049939ae8fd80830ab0c93164; the previous one is kept as conditions-v1-superseded-0024.json. #209 carries its own post_deploy condition (the first live draft read-back must match).
