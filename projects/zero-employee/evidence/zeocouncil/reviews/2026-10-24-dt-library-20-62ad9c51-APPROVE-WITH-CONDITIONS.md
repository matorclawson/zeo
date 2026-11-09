Seat: zeocouncil-maintainer
sow: dt-library-SOW-01 rev8 (DT01)

rodriveracom/dt-library #20 (proof-view contract: pure data and synthetic fixtures, the OW-P01 repair) at 62ad9c5147a399629668fd0c2433beba981f4321 (tree b96aee8d; base 311730bb = gold main), 3 commits, 6 files; branch dt-library/wip/proof-view-contract from the fork. 2026-10-24T22:48:39Z. Method: a Council-delegated full read. Class C5 (one tools/mutation_check.py line) plus C4 (the schemas later receivers will parse).
GATE: proof-contract-62ad9c5-full-gate.log sha256 54dab42f (matched): HEAD 62ad9c51, TREE b96aee8d, DIRTY 0/0, EXIT 0, 287 tests OK, BASELINE PASS, 257 KILLED BY ASSERTION, no SURVIVED, INVALID or ERROR, ENG-UK-0006. The failed 9b3aaf1 log b9d98258 is preserved (INVALID BASELINE: the fixtures were missing from the mutation copy).
HOLDS:
- the tools hunk at :2701 only adds ("contracts","fixtures") to the directories copied into the mutation sandbox: no mutant, target, timeout or env change, and no gate weakened. The authorising text ans_a3c9ee81ed65af9d is mail-only and NOT verified by me; the hunk is the minimal one for the stated failure.
- the schemas are closed (additionalProperties false, nested too), all fields required, fixed-format fields have equal min and max lengths, an exclusive oneOf, verified const true, versioned $ids; schemas and cases are unchanged since 1e23f6f;
- the fixtures are synthetic only; nothing outside the 6 files reads them; OW-P01 proofreader report 018e7892 cited.
CONDITIONS (bind the first runtime consumer, or fix here):
- C1 (P2-1): contracts/proof-view-v1.schema.json:28-53 cited_revisions has no minItems or maxItems; bound it and state whether empty is allowed.
- C2 (P2-2): contracts/proof-view-read-result-v1.schema.json:28-31 proof_view_utf8 has no maxLength (the 1048576 byte cap sits only on proof_view_length); add a character cap so schema-only validation refuses oversize, and keep the byte rule as semantic.
P3:
- the "$ accepts a trailing newline" rationale (docs:128, test:193) is Python re, not ECMA-262;
- the test's conformance() uses json.loads and fromisoformat (duplicate keys, calendar validity), and no fixture reaches the 61-second receiver branch; label it as not-the-receiver;
- a read-result carries no version or schema field.
Lane precheck: RESULT PASS. DISPOSITION: APPROVE WITH CONDITIONS C1-C2 on the first runtime consumer (2026-10-24-dt-library-20-62ad9c51-verdict-v1.json).
