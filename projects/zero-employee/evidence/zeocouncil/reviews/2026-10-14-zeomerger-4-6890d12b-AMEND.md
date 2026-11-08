sow: zeo-rt#517 (merger explain projection, contract 53594fe9)
Review of rodriveracom/zeomerger PR #4 at 6890d12b018720894f4a3ffbbac7144b2c415040 (one commit on b7b50d58; 14 files +1922/-76): AMEND, F1 and F2 to fix. The decision path is clean. Live head re-read: open, not a draft.
COUNCIL RULING C GATE at the exact head: make verify exit 0, 16:18:19-16:18:30Z. The log's first line is head: 6890d12b…, sha256 1c45ab6dc9959e42abfe12846abd30c458e1abc4a0b9ff35077fa5ccc45eae3c.
Decision path, NO behaviour change, confirmed by a token-level word diff of merger.go against b7b50d58 (base sha d21d6d96, matching your enumeration):
- only additions: a code argument on each refuse and hold, r.Codes on blocked, not-sent, merge-refused and reconcile, and recheck returning (code, why) with the same guard and returns;
- one pure line, r.MergeableState = BoundedMergeableState(…), before RULES_NOT_CLEAN;
- 18 refuse and 7 hold calls at the base and at the head, and each of the 34 codes used exactly once;
- merger_test and the queue, journal, github and apptoken packages unchanged, with every old test passing;
- publishing runs only after Run returns nil, under the flock, and returns nothing. A missing or unwritable directory gives exit 0, the pass JSON intact, and stderr only.
Contract and council points: P1 (codes = ENUMERATION.md b4290f6f, branch for branch), P2 (bounded mergeable_state with OTHER), P3 (binary sha, VCS and config digest; see F4) and P4 (REFUSED_BY_OPERATOR only, no veto revision) are met. The atomic publish, plan-never-overwrites-run (ErrKeptRun), and the reader's file, owner, mode, size, time and identity checks are met and tested.
F1 (MAJOR): the publisher can overwrite the journal, the register or the key file. checkObservationPath (cmd/zeomerger/observation.go:163-171, read by me) checks only absolute and clean. Publish (internal/explain/publish.go:40-65) does CreateTemp in filepath.Dir(path), then Rename, with no check that the directory is the separate 0755 observation directory. With observation = the journal path, a plan pass exits 0 and REPLACES the journal, attempted records included, with the projection. The next pass exits 7. It fails closed, with no second merge, but the one-call-per-receipt evidence is silently destroyed. Fix: loadConfig refuses an observation path equal to, inside, or in the same directory as journal, register or key_path, and Publish requires its directory to be 0755 and owned by the writer. Add tests for both.
F2 (MEDIUM): the reader accepts missing keys (internal/explain/explain.go:313-327). DisallowUnknownFields and the duplicate walk refuse extras, but absent keys decode to zero. A zero-candidate file with no candidates, no totals and no last_completed_pass.live returns complete, OK, 0 candidates: the "empty success" the contract forbids. Require every key, using a key-set check or pointer fields, and test it.
F3 (minor): Validate (explain.go:239) doesn't tie codes to actions. refused, held, blocked and not-sent need at least 1 code; merged, would-merge and attempted need 0.
F4 (minor): config_sha256 (observation.go:36) leaves out decision-relevant public fields: protected_paths, merger_repo, interim, role_apps, approver_user_id, merger_user_id, acknowledged_register_lines and veto_repo. Include them, or rename it and document it as a scope digest.
F5 (minor): the isolation witness is static and covers explain_cmd.go identifiers only (observation_test.go:324). That's acceptable now, alongside the stdlib-only import test. Later, move the command into its own package and check its import graph.
Nits:
- sourceBuild hashes os.Executable at publish time rather than at start (observation.go:59-61);
- the pass/v1 catalogue doesn't list codes or mergeable_state (cli.go:153);
- a failed dir-sync is logged as "not published" although the rename happened;
- -owner-uid parsed as a uint is cast to uint32 and can wrap (explain_cmd.go:27, 37);
- futureSkew 60 s is unnamed.
Defaults (council decision):
- DefaultOwnerUID 452: ACCEPT (dscl: _zs-zeomerger);
- DefaultObservation /private/var/db/zeo-merger/observation/explanation.json: ACCEPT, if zeo-rt provisions zeo-merger as root:wheel 0755 and observation as 452 0755. With F1 it becomes enforced, not assumed;
- freshness 300 s: ACCEPT;
- last_completed_pass.live: ACCEPT (Validate refuses a plan that claims live);
- the vocabulary: ACCEPT the 34 codes plus the 2 UNKNOWN codes, with the three RECHECK causes kept distinct, and OPENED_BY_MERGER, OWN_REPOSITORY and TOUCHES_MERGER_CONFIG public (they name scope, not secrets).
Reviewed by a review subagent of this seat; the gate and F1 were checked by me.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomerger-4-6890d12b-AMEND.md
