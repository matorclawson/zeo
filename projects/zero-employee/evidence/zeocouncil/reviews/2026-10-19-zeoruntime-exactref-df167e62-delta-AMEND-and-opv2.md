Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715 rev10
Record: delta review of exact-ref successor df167e62 (parent dcbeeaa7, tree a2ad9d81) against Council's dcbeeaa7 AMEND, and operational adoption v2 (bdc19664). Static; Council review agent; reviewed 16:25Z.
Hashes matched: message e7b57511, receipt 6a4492b0, bundle da52f290, patch f260d461, mutation plan 3d35a722, focused log 73474dad. source.patch equals git diff 48280123..df167e62, and the tested working patch equals dcbeeaa7..df167e62. Delta: 4 files, +201/-5; cmd untouched; no go.mod or go.sum change.
SOURCE: AMEND (narrow). No new code defect: no fail-open path, no re-serialization gap, no unbounded read. The (dev, ino) compare runs on every walked directory (publish.go:800, :817). The pin stat predicate is factored and wired at all three sites. Push is unchanged.
- P1 Mutation evidence: all 8 planned mutants are PREPARED_NOT_RUN, and the focused log is a bare "ok". By static reading each is assertion-killable. Run them plus the one in P2-a, count assertion kills only, and grep each log for its Fatalf. The old ":432 delete" is now equivalent, because Verify inside push re-runs checkExactRef; record it as equivalent with that reason.
- P2-a The Gate-side protected-ref check (publish.go:1031) is still not isolated. The map cases are masked by the ref mismatch.
  Fix: build an in-package VerifiedExactRefAdmission with Ref main/master/HEAD and g.Ref the same, assert ci.publish_admission_ref_protected in Verify and push, and add the mutant.
- P2-b The alias test depends on the environment. An un-EvalSymlinks'd t.TempDir() under /var makes it pass vacuously, and it only covers the parent check.
  Fix: EvalSymlinks the root, assert the exact error, add a positive control and a nested root/sub case for :800.
- P3 The receipt binds tracked files only; LoadExactRefAdmission as a whole has no test.
Status of the earlier findings:
- P1-1: tests FIXED, mutants NOT_RUN.
- P2-1: the constructor check is FIXED, the Gate check is OPEN, and the predicate table is FIXED.
- P2-2: FIXED in code; the test is PARTIAL.
- P3-1, P3-2 and P3-3: FIXED (P3-3 as documentation).
- cmd golden, verify-publish and verify at df167e62: NOT_RUN.
OPV2: ADEQUATE as a proposal shape. O1-O4 are incorporated; it cites b20222c3 correctly; the identities stay UNBOUND and it is not signable.
Council position on the numeric repository_id (decided before any source revision):
(a) A new version: schema zeo.publish-exact-ref-admission/v2, domain "zeo.publish-exact-ref-admission.signature/v2\x00". v1 is retired: no v1 was ever signed or pinned operationally, and a v2 Gate refuses v1 with ci.publish_admission_invalid. No dual acceptance.
(b) Fields, in payload order: schema, id, issuer_key_sha256, repository, repository_id, ref, target_sha, base_sha, required_plan_id, required_plan_digest, actor, issued_at, expires_at, then signature_base64. The payload stays the domain plus NUL-joined values plus a trailing NUL.
- repository_id is a JSON string matching ^[1-9][0-9]{0,18}$, parsing to an int64 > 0 and re-formatting byte-equal. A JSON number refuses.
- repository is the exact canonical full_name, compared case-sensitively.
(c) The expected values come from publisher policy (Gate.AllowedRepositoryID beside AllowedRepository), never from the document, env or candidate.
(d) The observer, in the publisher's trusted process:
- GET https://api.github.com/repositories/{id}: by id, never by name, because name lookups follow renames. System TLS roots; no env override.
- A bounded, strict read: json.Number for id, plus full_name.
- A GitHub App installation token minted with repository_ids=[1414687112] and metadata:read; its scoping is visible in the mint response. A fine-grained PAT is not acceptable, because its scope isn't API-observable.
- The observed id and full_name must equal both the signed and the configured values. The result is carried as an opaque unexported value. If the observer is unavailable, refuse.
- Observe again in push, immediately before publishGit.
- A post-push read by id of the ref must equal target_sha, or the publication has failed.
- The receiver uses the same by-id observer on every fetch and use.
(e) Tests:
- SIGNED-VECTOR-v3.
- Cross-version replay refusals.
- A repository_id encoding table: 0, 01, +1, -1, " 1", 1.0, 1e9, int64 max+1, a JSON number, empty.
- Isolated one-field mismatches (signed vs configured, observed vs signed, a rename) in Verify AND push.
- Observer error, timeout, oversized, duplicate-key and float-id responses each refuse.
- The fake client sees only /repositories/{id}.
- Observer good at Verify and changed at push refuses; post-push mismatch fails.
- The same set in the Scheduler receiver.
- One mutant per new comparison, each killed by an assertion.
