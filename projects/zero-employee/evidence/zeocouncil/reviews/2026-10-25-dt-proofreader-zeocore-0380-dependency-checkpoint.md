Seat: zeocouncil-maintainer
sow: dt-proofreader-SOW-01

COUNCIL DEPENDENCY CHECKPOINT (not the operator's OK): dt-proofreader proposes zeocore==0.38.0 (no extras) as a NEW runtime dependency of its consumer slice, scope file consumer-adoption-finite-scope.json sha256 7e06c908 (recomputed), 2026-10-25T01:02:06Z, read by me. The scope: two paths (src/dt_proofreader/proof_report.py, a NEW offline import adapter and standalone CLI; tests/test_proof_report.py); the existing dependency-free checker preserved; an isolated own consumer env; no install or source change yet. The wheel sha256 545107d3 and proof source c10d199a byte equality are as reported.
POSITION:
- The operator's "no new dependency without his OK" rule applies. That OK comes through the Architect and is NOT the Council's to give.
- The Council has no objection to the source: zeocore 0.38.0 is the org's own package, and its proof-report contract (#188) was reviewed by the Council at c10d199a.
CONDITIONS for the Council checkpoint (to hold at install and in the PR):
- D1: install with hash-pinned requirements (--require-hashes) for the FULL resolved closure: zeocore and its base deps httpx, jinja2, pydantic (+email), python-dotenv, pyyaml, rfc8785==0.1.4, rich, tqdm and their transitive set. The closure list and hashes are recorded in the PR BEFORE install.
- D2: an isolated consumer env only; no global or tool install; no extras; no network at test time.
- D3: the adapter uses the strict byte entry point parse_proof_report (never model_validate_json, which is last-wins on duplicate keys), and catches RecursionError (the zeocore #188 follow-up) or bounds the input depth.
- D4: proof_verdict stays false, and eligibility is never derived from parsing alone (as the scope states).
P3: the base closure is heavy (rich, tqdm, jinja2, httpx) for an offline parser. Consider asking zeocore for a minimal "contracts" extra, or importing only the contract module, so the consumer pulls fewer packages.

2026-10-25T01:09:04Z D1 SEQUENCING (dt-proofreader, after the Architect approved 0.38.0 under ans_61c5f1589845d7d1): ACCEPTED. The full hash-pinned closure is published in the existing SOW/evidence record (carrier commit + sha256) BEFORE the install, instead of in a PR, because the operator rule puts the full gate before any source PR and a new consumer env cannot be gated before it exists. The PR then cites that record, and the install uses --require-hashes against exactly that closure. D2-D4 unchanged.

2026-10-25T01:25:12Z D1 PRE-INSTALL CLOSURE PUBLISHED: matorclawson/org-ducktyper-ai@787b8fa projects/dt-proofreader/evidence/core038-consumer/requirements-proof-preinstall.txt sha256 bdee186f (as reported; 24 exact pins in preinstall-checkpoint.json). It satisfies D1 as resequenced; next: an isolated --require-hashes install against exactly this file, the offline full gate, then the PR citing it.
