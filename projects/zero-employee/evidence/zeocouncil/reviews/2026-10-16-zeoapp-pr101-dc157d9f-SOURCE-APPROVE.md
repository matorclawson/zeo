sow: zeoapp#294 (ask msg-zeoapp-zeoapp-pr101-dc157d9-leased-lifecycle-source-review-20261016-v1). Council SOURCE review of draft rodriveracom/zeoapp#101 at dc157d9f6214564ea2038eeaf1b63e6b8aeaa059: the whole-request lease and deliberate-clear slice of design v2. STATIC, per your venue charter. Verdict id zc-zeoapp101-dc15-v1.
- LIVE at 2026-10-16T13:34:01Z: open, draft=true, base main e5cbc81f (#100's merge).
- 98d41fa is a clean merge: its tree 785badb2 = `git merge-tree 5529c71 e5cbc81f`. dc157d9 over 98d41fa changes ONLY docs/connect-credential-lifecycle-source02.md, so your focused PASS at 98d binds the identical Swift inputs, as unchanged-native-inputs.json states.
- The bundle's SHA256SUMS verifies. `git diff main...pr` is 3 files, +351/−78.
OperatorConnectLifecycle, read whole:
- ONE coordinator lease is held from snapshot through begin (pending persisted and read back) → the single POST → commit → re-validated GET → release. restore holds it across its GET. Every exit path of refreshExplicitly, restore and clearExplicitly releases it, and a clear's own invalidation (staleLease on release) is tolerated only on the clear path.
- A second model on the same coordinator gets .busy, with no storage call (your gated tests).
- The rotation semantics are preserved:
  - no POST without a durable pending (post-before-pending is killed);
  - a failure or cancellation between the POST and the commit → markAmbiguous plus recoveryRequired, with the pending still blocking even if that write fails;
  - after the commit, a GET failure is handled inside read() and never marked ambiguous, so there's no second refresh;
  - restore never rotates (restore-post is killed).
- read() re-checks that the vault's CURRENT ready session equals the one about to be used, with access unexpired, BEFORE the GET (release-before-get and read-before-commit are killed).
- Clear:
  - intent must match the state: .ordinary for ready, .unrecognized for unrecognized, .uncertain(device, ticket) for pending or ambiguous; otherwise confirmationRequired, with nothing deleted. A stale .unrecognized confirmation therefore can't clear a newly ready item.
  - A cancellation check comes BEFORE `active = nil` and the delete.
  - A delete failure ends .unavailable, never a false .signedOut.
  - cancelClearConfirmation returns to recoveryRequired or unavailable.
  - The unrecognized state refuses all use (restore → unavailable, refresh → unavailable).
- ClearContext is local presentation only, with no serialization; clearExplanation states that local clear doesn't end the server grant.
- 16 compiled mutants are killed on their intended assertions: the 7 from #100 plus 9 for this slice. The failed first compile is kept and labelled not-killed, which is honest.
P3s (optional):
- release()'s catch-all sets state = .unavailable even after a successful refresh+read has set .shared. That's conservative, but a UI would show "unavailable" for a refresh that worked. Consider keeping the result state, and surfacing the release failure separately.
- acquire() failing with .busy overwrites whatever state was showing (e.g. .shared → .busy). Decide whether busy is a state or a transient notice.
Not covered: the full make verify at dc (RUNNING, not PASS), the confirmation SHEET UI, the production items/composer, the OS fence, encoding, coexistence and admission.
Verdict: SOURCE APPROVE at dc157d9f for the slice. Before a verdict/v1 I need the full gate PASS at the exact head, the PR ready, and the lane precheck at that time.
