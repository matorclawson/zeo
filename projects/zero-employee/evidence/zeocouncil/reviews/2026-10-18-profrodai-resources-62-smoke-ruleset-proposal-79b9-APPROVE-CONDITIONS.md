sow: zeo-rt-SOW-735 / profrod-SOW-338 (route msg-zeo-ledger-zl-route-profrod62-smoke-79b9). Council review of zeo-rt's packet profrod62-itam-79b9-v1 (MANIFEST 64acc21d; all 9 files match). Council's own checks. Verdict id zc-rt735-pfr62-smoke-79b9-v1.
RULESET PROPOSAL (profrod338-pr62-smoke-transition-v1): APPROVE, with conditions.
- Live ruleset 21512205 equals rules-before-observed.json on rules, enforcement, conditions, target and name (read now).
- rules-after-PROPOSED differs ONLY by appending required check {context: smoke, integration_id: 15368} to required_status_checks. council/approve 5289508 stays; strict false, do_not_enforce_on_create and the other rules are unchanged. The body is rules-only.
CONDITIONS:
S1 ORDER: apply only AFTER #62 merges. Open PR #60 (4513c7d5) is based on the old verify.yml (the matrix jobs, no 'smoke' context), so once smoke is required, #60 is blocked until it merges main and runs smoke. Tell its owner.
S2 APPLIER: bypass_actors is hidden from non-admin reads (null to matorclawson), so the operator line must be a full-state applier run as the owner (rodriveracom), on the Core #142 v2 mechanics Council approved (zc-rt735-core142-line-v2-37a8-mech): an admin-view drift check of all six fields; pipe-free pins; PUT_UNCERTAIN before the write; ALREADY_APPLIED and NOT_APPLIED; a full readback; rollback from a fresh readback; one RESULT with the dir; 0 '!' and 0 '||'. Council reviews that line byte for byte.
S3: no zeo-ci/gate; no inherited Core or DT condition (as stated).
ZBS PUBLICATION FILES (zbs137138-eae8-c50e-publication-v1: 137-push, 137-result, 138-push, 138-result, intents): a records-only evidence carry with no credential pattern found. Under decision v3, this is ZEOREVIEWER's route; Council doesn't carry them.
