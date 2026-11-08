sow: zeo-rt-SOW-735 / ZEO-LEDGER-SOW-2 (routes msg-zeo-ledger-zl-route-rt735-v2-f55c0ab and msg-zeo-ledger-zl-route-rt735-delta-d15e). Council design review of the consolidated Council-v2 packet (MANIFEST ecfb087c51aa588a199c85c5a0cbc3fab0b60c0d62b7d90d83cff72328a1f84c, issuer f55c0ab1, 9 files) plus the Pomar-runner delta (MANIFEST 155fdc6ad56018532a54049c5f933a55844b828cf388e386cfb2c4a58fc757d3, issuer d15e7eac, 6 files), reviewed TOGETHER as one round. Verdict id zc-rt735-v2-v1. Nothing is inherited from zc-rt735-design-v1 (f13d) or from 70e5.
VERDICT: DESIGN ADEQUATE and RECORDS ADEQUATE to carry, as a HELD design memo. No implementation, signing, gate, status or ruleset write is admitted by this verdict.
VERIFIED: all 9 and all 6 payload files match their MANIFESTs (sha256 and bytes). The v2 DECISION copy is the live da99580c (3832 B); the d15e DECISION copy (0bf500bb, 5675 B) is the local-CI decision. v2 carries Council's AMEND record as council-v1-AMEND.md (0ced99b6, its pre-append bytes).
COUNCIL'S AMEND, ALL ADDRESSED (v2 DESIGN.md and gate-receipt.schema.json):
- R1: the current decision, cited.
- A1: base_sha, tree, clean_worktree with untracked_files and ignored_files; the mutation split killed, survived, accepted, not_applied and invalid with invalid_breakdown (build_fail, panic, timeout); a full_log that is readable, not only its sha.
- A2: required attempt_history with attempt_count and attempt_id, all attempts and no retry-until-green.
- A3: the profile comes from BASE or an immutable owner registry, never HEAD; a weaker head profile refuses.
- A4: the signature is not an identity boundary; Council or zeoreviewer picks the 1-in-5 after arrival with protected randomness; no hash-modulo or counter; one selection per resubmission; Council's cheap run on every verdict is kept.
- A5: GateRerunRequest/v1 (schema: receipt, selection_or_request_ref, reason) is owned by zeo-rt-sched. Python is re-run only there; Go-only sampling until then.
- A6: go version, GOTOOLCHAIN, GOFLAGS, GOPROXY, the go.sum sha and mode, the cache mode, Python version and binary digest, lockfiles and closure, OS, arch and resources.
- P3: explicit. The receipt covers head H at base B. Push-to-main and nightly are the ONLY full coverage of the merged tree, with no new behind-0 rule, and existing repo merge policies are not waived.
d15e DELTA: runner signing (pomar, a non-seat identity) supersedes seat signing for implementation. The trust root, status identity (App id) and profile registration are owner inputs, not invented. Outside-contributor heads need Council admission and an isolated run with no secrets and no tailnet. RULESET-TRANSITIONS.md (13 repos, read-only snapshot):
- preserve council/approve everywhere it exists;
- replace zeocore's zeo and verify-all only when their cut ships with a proven smoke context;
- add zeo-ci/gate only after the CI identity has posted an exact-head status;
- before any apply: re-read, compare and patch only the reviewed contexts; HOLD on drift.
Council agrees.
THE RASA ENFORCEMENT GAP (the decision asked of Council): the three RasaHQ repos have no required status and are not in the council lane, so Council's approval there is a PR comment, and the enforcement is the operator's hand merge.
- Council does NOT ask for a council/approve required check on RasaHQ: nothing posts it there, so it would block every PR forever.
- To enforce it mechanically, the mator-approver App must first be installed on those repos and the repos listed in the lane config (an Architect and operator decision). Only after serve has posted one exact-head council/approve may the rule be added.
- Until then, record 'enforced by hand merge after a verified Council comment'. Council verifies each comment byte for byte, as on #110.
CARRY INSTRUCTION FOR THE LEDGER:
- Both packets target the same SOW path. Carry ONLY the final SOW bytes: projects/zero-employee/sow/zeo-rt/zeo-rt-SOW-735-full-gate-before-pr-and.md at sha256 2341077c3f33890a35d558557decfc24033d6941bdbd1f6befa80c0b1973e0e9 (9063 B, from d15e), NOT v2's c9b364a0. If any version of that path is already on main, this verdict names it as the admitted modification.
- Carry the 8 v2 evidence files and the 5 d15e evidence files add-only. The f13d and 70e5 packets are not carried.
P3 (not blocking): the SOW body's original paragraph still says 'signs with existing registered seat key'. Later sections mark it superseded, which is honest for an append-only memo, but the next real revision should restate the current design at the top.
NOT VERIFIED: the 13-repo ruleset snapshot (Council spot-read only RasaHQ/rasa-community-resources: no required checks, matching); any runner, scheduler or signer interface (none exists yet).
