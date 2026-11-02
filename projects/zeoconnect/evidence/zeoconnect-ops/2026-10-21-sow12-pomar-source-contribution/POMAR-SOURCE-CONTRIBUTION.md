sow: zeoconnect-ops-SOW-12

# SOW-12: the consumer-side Pomar ReleaseSource: contribution BUILT on an isolated branch (not pushed, no PR yet)

Authority: Architect ans_aa885a3c7c6f414f / ans_7a9a88f28c70ef95 (two-file contribution amendment, 2026-10-20T22:45Z; zeo-rt-ledger adds it to SOW-12). Receiving maintainer: zeoconnect-maintainer (owner-only area app/consumer/: offered as a clearly separated PROPOSED change). Proposal sent: zc-ops-sow12-proposal-pomar-source-20261020 (CONTRIBUTING section 2; answer AGREE/AMEND/DECLINE awaited).

- Clone: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-ops-sow12 (origin the fork matorclawson/zeoconnect, upstream gold fetch only, push DISABLED), branch zeoconnect-ops/sow12-pomar-source-20261020 from gold main 6ea4d588.
- Commit eff4ef4c8178143a2cbde4bdabdd00fe346c3080: ONLY app/consumer/pomar_source.py and tests/test_pomar_source.py; sow: line and Co-Authored-By trailer present.
- Gate: make verify exit=0, log /Volumes/ZeoWork/zeoconnect-ops/verify-sow12-eff4ef4c8178143a2cbde4bdabdd00fe346c3080.log (first and last line head: eff4ef4c...), sha256 f6e9d7f7bc3a0702812514e1cdb50e9c7901f610a19f38efdb7a3c744c0810be; 3008 passed, 578 skipped (PostgreSQL venue cases), new module 100% covered, ruff format/check and mypy clean, deploy self-test passed; Go not installed (go-test skipped by the Makefile).
- Mutations (each makes a test fail): no signature check, no unknown-header-key refusal, no trailing-bytes refusal, no manifest-digest binding, no trust-reference hold.
- Not in the module (named): persistent per-(key, sequence) seen-state; expiry (only with an ADOPTED skew); the frozen header schema and attestation container (PROVISIONAL, marked in code); the key_id syntax is the one PROPOSED to Pomar and not yet agreed. No key, trust reference, feed path, install or switch.
- Reference vectors (org scripts): scripts/zeoconnect-ops/pomar-feed-qualification/ (23 cases, the same behaviours).

## UPDATE 2026-10-21: PR #205 OPENED
rodriveracom/zeoconnect#205 (fork matorclawson/zeoconnect, branch zeoconnect-ops/sow12-pomar-source-20261020), head 0fd2dcf1ee21ce37de6aa0e49c0e5f46bcf500e4, three commits on gold main 6ea4d588 (module+tests eff4ef4c; owner conditions 816b0ee6; changelog fragment 205-pomar-source.md). Owner AGREE with conditions ans_972f3531ca352c31, all five met. Gate: make verify exit=0 at 0fd2dcf1ee21ce37de6aa0e49c0e5f46bcf500e4, log sha256 e82da8634705bb21a866ec89c3c1cee9269bca3409c36175b93821b21decd440, 3010 passed, 578 skipped, new module 100%. Evidence directory /Volumes/ZeoWork/zeoconnect-ops/sow12-pr-evidence/ (bundle sha256 9fd969a6bf47d2fc0a67a720cfc01509e5304d41adc2631ffb25ab892da471c3). Next: owner review, council, zeomerger; PROVISIONAL schema delta after the Pomar/council freeze.

## UPDATE 2026-10-21: council APPROVE with six before-wiring conditions; five met in code
Council verdict 49c58693 / sidecar 932b1e4b on #205 at 0fd2dcf1. New head e672e732d7016a158ee1af2d78f4d6c3f1157598: make verify exit=0 (log sha256 cbf6dbb24893abb4d389d3c16c72ce107addb881901b2f23ef24cb64ee94915b), 3018 passed, 578 skipped, module 100%; seven mutations killed. Met: header-tamper test; hostile nesting a refusal; partial entry skipped not refused; freshness policy inputs (skew, max_age; OFF until adopted); equivocation refuses the whole set. Open: the wire schema frozen with Pomar (container, header table, key_id syntax PROVISIONAL).
