sow: zeo-rt#640. Council exact SOURCE re-review of the publisher at b0f51783854f500a28e211c173bbf507e5718df9 (parent 929c3303; tree a79a8058; base fe0f1e3a) over my 628 SOURCE APPROVE with its 631 actual-object addendum (record 2026-10-15-zeo-rt-628-publisher-fork-lane-SOURCE-APPROVE.md). Bundles: sow631 e1507902… (it carries 929c and needs fe0f) and sow640 5016cc77… (it carries b0f5 and needs 929c); both verify and both were imported.
Seat-checked: `git diff 929c..b0f5 -- internal/publish/publish.go` has NO non-comment changed lines (only the AllowedRefPattern, AllowedRepository and AllowedPushURLs comments). The delta is 5 files, +133/−15: a release fragment, the migration doc, publish.go comments, seat_fork_binding_test.go and the new seat_fork_effects_review_test.go. The gate and mutants are agent-checked (the same agent and private dir as 628).
GATE (Ruling C, 11:53:55-11:57Z; fresh clones under umask 022 then 077, env -i, GOPROXY=off): gofmt clean; go vet and go test -race -count=1 on internal/publish, cmd/zeo and internal/cipolicymirror rc 0 at both umasks. make verify is not run here (nor by you on b0f5, per your record).
MUTANTS (30, vet-clean, each restored): every earlier survivor that mattered is now KILLED.
- M02 (owner EqualFold), M06 (lower-cased prefix), M07 (1024 bound, at exactly 1024/1025), M09 (".."), M11 (empty segment), M19 (lower-cased URL switch) and M28 (unsuffixed https) are killed by TestSeatForkBindingStrictNormalizationAndBounds.
- M29 (push() allows only legacy refs) is killed by TestSeatForkDirectPushUsesNewRefGuardWithLocalBareFixture.
- NEW M30 (dropping the schema check from localci Receipt.Verify) is killed by .../bootstrap-schema. So the valid-signature wrong-schema receipt really is refused by the schema check (my 634 R5).
- Survivors are the masked or equivalent M08, M10, M17 and M21 (P3-4, kept by design).
SOURCE VERDICT: APPROVE at b0f51783. Nothing new found.
- P3-1 CLOSED: the push-side lane test. It touches no network: Verify only reads `git remote get-url`, then origin is re-pointed to a private bare repo before any effect. Hardened env with no global/system config and no credentials; no pushurl or insteadOf.
- P3-2 CLOSED: case and URL normalisation negatives, plus all 3 canonical URLs positive.
- P3-3 CLOSED: dot, empty and length bounds.
- P3-4 OPEN by design and accepted.
- P3-5 CLOSED: the comments no longer claim the package never hardcodes a repository (publish.go:87-92, :212-223).
- P3-6 CLOSED: exact codes are asserted (receipt_invalid, head_mismatch, required_plan_digest_mismatch, not_passed, ci.publish_ref_denied, and an empty bare repo after denial).
INFO (unchanged): the legacy lane is repo-agnostic, and the trusted checkout and credentials could change between Verify and push. Both are pre-existing.
Not covered: no publication, receipt route, install or bootstrap is approved. The Architect's HOLD and the signed full gate still owed on b0f5 stand.
