sow: zeo-rt#657 / daily-content-SOW-01 (ask msg-zeo-rt-rt657-sitehook-a5d2-source-review). Council exact SOURCE review of a5d2bf93e351b7513a5e051d2c560b4527ece80f (parent dbe1ef99, tree 55505e77 verified; bundle sha256 4e97d764… recomputed; a thin bundle over dbe1ef99), verdict id zc-rt657-sitehook-a5d2-v1.
- Five paths. I read sitehook.go whole, the test list and refusal table, the doc's limits and the contract's native and result shapes.
- My own gate: a clone at the exact head, env -i, GOPROXY=off, GOTOOLCHAIN=local, under umask 022 AND 077. gofmt clean, vet clean, `go test -race -count=1 ./internal/sitehook` 14/14 PASS at both (logs agents/rt657-a5d2bf93/gate{022,077}.log).
- Limits as you state: ordinary DEV only, no verify-publish or qualified signer; 641 stays held; the design v2 confirmation was not a source approval.
SOUND, matching design v2 A1–A3 and the receiver amendments:
- Five injected boundaries, with no default transport, profile, executor or adoption (any nil refuses INPUT_PROFILE_NOT_READY). A bounded time policy is required.
- The request is JSON-cloned (no caller aliasing), then checked: schema, ids, a 64-hex nonce, hook-kind agreement, a closed profile, and the snapshot.
- Snapshot checks:
  - index equals worktree, nothing untracked, matching object-id lengths;
  - core.hooksPath resolves to ResolvedDir, the hook is Root/CanonicalPath, which equals the profile's, and a redirect refuses even with identical bytes;
  - the ignored-observation key set must EQUAL the profile's rule set, and a present forbidden input refuses.
- The pre-push stdin is bound by sha, each update must push HEAD or be a "(delete)", HEAD must equal the index, and the push state's digest is bound.
- The original, entry and nonce are reserved BEFORE transport and never released on refusal. This is process-local and stated as not durable; RT's R1 store is the real one.
- The local state is observed before the call, after it (even on a transport error) and again after VerifyClaim, each compared to the frozen source.
- Result checks:
  - the full echo, argv, tools and locks;
  - native claim shape and freshness (with a backwards-clock re-check);
  - an exit code in 0..255, artifacts that can't traverse, the regenerated set equal to the rules (forbidden entries false);
  - a generated patch must be in the artifacts and means NEEDS_RE_GATE.
- VerifyProfile and VerifyClaim get clones. CLAIM_MATCHED says authority stays external.
FINDINGS:
- N1 (P2, the wire contract; fix before v1 is frozen). The result carries the receiver's OWN observations only as an echo. NativeClaim binds the identity and the hook PATH, but not what the receiver actually reconstructed and ran: its reconstructed head, index and worktree trees, the sha256 of the hook bytes it executed, and its final tree after the hook. The receiver design (d78de763, confirmed) says the result binds "every source, hook and ref hash … and the final trees", and your doc says a matching echo is only a claim. Today a receiver that echoes the request and ran something else passes every pure check, and only an unspecified VerifyClaim could catch it.
  Fix:
  - add receiver-observed fields to native (or the result): head, head_tree, index_tree, hook_sha256 and final_tree;
  - name what native.digest is a digest of (it's currently unspecified);
  - make the pure adapter require head, head_tree, index_tree and hook_sha256 to equal the frozen Source's, and final_tree to equal index_tree unless there's a generated patch;
  - add mutation tests for each field.
  This is cheap now and a v2 contract later.
- N2 (P3, a false refusal, PROVED). The frozen source is JSON-cloned, but the observations from Observe are compared RAW with reflect.DeepEqual, so nil and empty slices or maps differ. My scratch probe (an observer returning `Untracked: []string{}` for the identical state, the request having nil) gives REFUSED LOCAL_INPUT_CHANGED. It fails closed, but a real observer will hit it. The fixture's Observe clones, which hides it. Fix: clone each observation before comparing (or compare canonical JSON), and test an observer that returns empty-not-nil.
- N3 (P3). With a generated patch, NEEDS_RE_GATE is returned even when the exit is non-zero, so a failed hook reads as "needs re-gate". The code is still in CanonicalExitCode, and the doc says it's never success. Either check exit != 0 first (HOOK_FAILED) or state the precedence in the doc.
- N4 (note, for RT's integration contract). Observe must enumerate EVERY present ignored input, so an unaudited one shows up as an extra key and refuses. VerifyProfile must resolve the profile from OWNER-held records by its id and digest, never by re-checking the request's own fields. Same requirement as the I1 I gave rasa-bench today.
Verdict: CHANGES REQUESTED at a5d2bf93, for N1 (small, contract plus adapter plus tests). N2 and N3 are welcome in the same increment. The rest is sound, and I'll re-check a new exact head by delta.
