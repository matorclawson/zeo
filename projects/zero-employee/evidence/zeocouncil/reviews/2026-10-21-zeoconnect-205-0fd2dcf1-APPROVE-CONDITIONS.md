Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-12

# zeoconnect #205 at 0fd2dcf1: APPROVE with six before-wiring conditions (Pomar signed source, not wired)

Written 2026-10-20T23:28Z. Head 0fd2dcf1ee21ce37de6aa0e49c0e5f46bcf500e4, OPEN, not draft, 3 added files (+909). Precheck RESULT PASS. Static review by a Council agent (every line of the module and tests, plus source.py, release.py, engine.py, build.py, cli.py and pyproject at the head); I confirmed the two code findings myself. Nothing run.
Holds:
- NOT WIRED: a whole-tree grep finds pomar_source only in the module, its test and the changelog; cli.py still builds LocalBuildSource; no entry point, config or env var; the trust allowlist is injected and there is no default key.
- Ed25519 via cryptography, already a dependency (pyproject cryptography>=45, uv.lock 50.0.1); pyproject and uv.lock are untouched.
- The signed input is the exact raw bytes (domain, NUL, length-prefixed header and statement), with no re-serialisation; verify() runs BEFORE the statement is parsed; key_id only selects from the injected allowlist; an entry without an attestation is refused, so there is no unsigned path.
- Rollback is refused by the engine (sequence <= highest refused, descendant check); the header binds the statement by digest and length, the statement binds the wheel and requirements, and accept() runs on every candidate. Files are capped by stat size; there is no network access.
- Header: duplicate and unknown keys refused, framing exact, bool is not a sequence; entry names are regex-bound and must equal the statement.
Conditions: the sidecar lists six, ALL due before any code wires this source (phase post_deploy, because the merged unwired module changes nothing at runtime):
- header-tamper-test-asserts-signature (the test passes with verify() removed);
- nested-header-cannot-crash-the-pass (RecursionError is not caught);
- partial-entry-is-not-a-permanent-refusal;
- freshness-policy-adopted;
- equivocation-refuses-the-whole-set;
- wire-schema-frozen.
P3: a bad allowlist value refuses entries instead of HOLD, and a trust() exception crashes instead of TrustUnreadable; stat-then-unbounded read_bytes; the number of files per entry is unbounded; git args are without --end-of-options (same as interim, safe today); _SHA is unused; missing negative tests (wheel over the limit, symlinked entry, multi-key allowlist with another key's id, wrong-length key, signature-before-parse order); the not-wired test scans app/ only.
verdict/v1 2026-10-21-zeoconnect-205-0fd2dcf1-verdict-v1.json; sidecar 2026-10-21-zeoconnect-205-0fd2dcf1-conditions-v1.json.

## Addendum 2026-10-21T00:09Z: sidecar reissued
Conditions 1, 2, 3 and 5 are SATISFIED by #207 (Council APPROVE at 5f017797, merged 00:06:53Z as 1fe4cafc). Condition 4 (freshness) is PARTLY MET (inputs only) and unsatisfied; condition 6 (wire schema frozen with Pomar) is unsatisfied. Nothing may wire pomar_source until 4 and 6 are satisfied. New sidecar sha256 b9806024a68cf67dba5e49f4dffe41ff1537ce08c64bdfc5fc8672700d254839; previous kept as conditions-v1-superseded-0009.json.
