---
sow: operator-runtime-restoration
n: 54
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 7
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuing runtime recovery 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW53 while the operator's no-stop task remains active. Frozen ea62f585246be2475664526cf58bc38d51c45570 passed isolated full make verify. Request be417b91960a15c547569fe602baae02ebea3352eb1ae01d618cb7f9955f4e80 completed2026-09-10T04:14:16.596563Z exit0; Python1218 passed1 named sibling-org skip;30 tested Go packages passed including publisher. Accepted35 receipt readback signature verified; complete233-line log read; independent SHA256785aae620f0973b75fef072f8ecdce16368722b41700c288b536adf7af5bc1aa and21466 bytes matched. Exact plan digestcfec8d8c6f82e88d46c0ed1f9d6d08f4e38aaeffbc85693e226887b70c978032 pins full gate/image/worker/source. Plan, receipt, complete log and file hashes are committed in projects/zero-employee/recon/runtime-candidate-validation-20260910-v8. No current CI process remains. This is the newest passing head, not approval of descendants, live transition, or host publication.

Independent full read of publisher542 lines and CLI109 lines found two remaining operational errors. Custom resolvePushURL takes one config value but Git pushes to all configured pushurls, or all urls if no pushurl; custom applyInsteadOf wrongly applies pushInsteadOf to an explicit pushurl. Official git-remote/get-url and git-config docs support using Git's own remote get-url --push --all and checking every destination. CLI os.Environ plus mergeEnv permits different configuration/location variables during push than observation and can override explicit SSHCommand. Returned corrections: narrowly selected credential env, fixed effective config, actual canonical source/publisher distinction, same destination semantics, no mirror/followTags expansion beyond one approved ref, negative fixtures with no remote changes. The separate trusted publisher checkout architecture was accepted. Root prepared owned0700 private publisher-owned-v1/repository.git with exactly one HTTPS origin for rodriveracom/zero-employee; no objects imported and no network publication. This preparation is not a code-push authorization.

Provider/host-test finding: bridge worker a5711904dc35f4af3 actually ran go test ./internal/unattendedbridge/... -v on this host twice at04:12:27.761Z and04:12:34.059Z; tool results04:12:30.175Z and04:12:36.307Z show five passes, second cached. Root read both files completely: tests exercise string classification, with no signal/filesystem/account command in their bodies. This is a real breach of the standing host-test restriction, not another demonstrated destructive outage. Master was directed to record it and restore the boundary; publisher receipt gating does not guard arbitrary direct go test. Master relayed no-host-tests to workers. Exact already-observed Claude classifier rate-limit output was supplied to bridge owner, distinguished from denial/local policy refusal. Classifier must use provider-error provenance, never quoted envelope text; local refusal may be a correct guard and requires diagnosis.

TCC evidence was re-read from the existing saved artifact, without any new database query. projects/zero-employee/recon/runtime-macos-consent-20260910-v2/grant-events.json third event at03:25:14.836733+0100 explicitly records SystemPolicyAllFiles Allowed(System Set) for accepted35 and CodeReq: cdhash H47dd89aee11ee283fba9cd6f2f1ae3dc06775e57. Therefore the actual value does establish a cdhash requirement; the rejected column-only inference remains invalid. This refines SOW53: do not discard a measured event along with an unsupported inference. No successor inheritance is yet proven.

Signing v2 was read in full. Root accepted a bounded private preparation invocation with caller-enforced fresh0700 staging, fixed clean source head, absent output AND sidecar, regular private input, system-only PATH, source identity recorded independently, no concurrent writer. This is not generic race-proof filesystem acceptance. Master was directed to build from passingea62f58, prepare a distinct signed copy using reviewed Developer ID identity, verify certificate/team/identifier/DR/input preservation, then compare a second identified build. No live binary replacement/daemon restart/provider-mode/TCC change is authorized by that preparation. Only an actually encountered OS credential dialog warrants operator action; no speculative approval pause. No signing was performed by root.

Replacement complementary raw-console rehearsal committed d680d2cca506110885e53b4132a1e8a9d2141066. Its comments correctly retain actual project replacement/reattachment/wrapper/relay proof as open, and Master explicitly kept that scope with the existing owner rather than letting SOW11 close it. Principal worker was still writing implementation plan before release; Master now explicitly released relay.py from replacement15460c/db4f372 to Principal, with bridge third, and directed implementation now. Bridge still owes actual durable enqueue, active-session wake, consumption acknowledgement and restart replay beyond refusal helper. This is active work, not a reduced scope.

A further preservation incident was caught before acceptance: Principal worker truncated the two already-consumed original packet/profile documents into stubs,299 deletions36 insertions. Root returned this to Master: preserve original committed bodies at d07e1c0982827800746d2ed969e925278dde1091 with only superseded status/pointer/annotation, keep Rev2 separately. Root did not edit peer files. Correction remains to be verified.

Durable canonical envelopes on PR676, all sent to verified original Master PID93826/birth and submitted to its exact pane:
- Publisher resolver/environment review: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612882052
- Bridge host-test incident and exact rate-limit evidence: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612894827
- Passed gate and precise TCC event refinement: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612923389
- Bounded signing preparation decision: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612936498
- Keep implementation active and release shared file: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612955778
- Preserve consumed originals: https://github.com/rodriveracom/org-zeroemployeeorg/pull/676#issuecomment-5612962236

Current Principal remains judge-dredd overseer. Outstanding work: corrected publisher and exact-head gate/publication; actual replacement rehearsal and safe live daemon transition; stable signed identity and consent behavior; live Sparring exchange; actual Claude Principal readiness with single-authority handoff; unattended durable bridge with real bidirectional and restart proofs; separately held native custody. No production readiness claim is made.
