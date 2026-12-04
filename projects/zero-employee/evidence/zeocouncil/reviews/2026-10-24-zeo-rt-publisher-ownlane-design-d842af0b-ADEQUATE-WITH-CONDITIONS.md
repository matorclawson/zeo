Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715

DESIGN (before code): zeo publish 'own-lane full-gate evidence' mode. Packet /Volumes/ZeoWork/zeo-rt-pr/records/publisher-ownlane-bootstrap-20261024/DRAFT-FINITE-FIVEPATH-ASSIGNMENT.json, sha256 d842af0b (recomputed; 7999 bytes), read IN FULL by me at 2026-10-24T15:50:04Z.
- Five paths on base 482801237e: existing cmd/zeo/publish.go and internal/publish/publish.go; new internal/publish/own_lane.go, own_lane_test.go and cmd/zeo/publish_own_lane_test.go; legacy publish_test.go read-only.
- Record kind own-lane-full-gate/v1, explicitly NOT ci-receipt.
DISPOSITION: ADEQUATE WITH CONDITIONS.
WHAT HOLDS:
- The mode is explicit and mutually exclusive, chosen BEFORE localci Store.PublicKey.
- No fallback from an invalid signed-CI receipt; no fake localci receipt; no signature-predicate deletion; no expired-bridge revival.
- The ratified record digest and the gate policy are supplied by the publisher side, never inferred from the candidate.
- All existing protections are reused unchanged: separate trusted checkout, strict base ancestor, clean source, allowed ref, destination, mirror, refspec, fast-forward and credential isolation.
- The refusal list covers wrong repo, H, tree or base, dirty before or after, log mismatch, non-terminal, UNKNOWN or narrower gates, and same-checkout or symlink aliases.
- Provenance is honestly labelled as own-lane and non-isolated.
CONDITIONS (binding before code is approved):
D1 RATIFIER: name the actor who ratifies and pins the record digest. It must be distinct from the seat that ran the gate and authored the candidate (the Architect or a named publisher operator), and the ratification must bind record digest + repo + exact H + log sha256 together. A candidate's own seat can never ratify its own record.
D2 SELF-BINDING LOG: the verifier checks HEAD = exact H, DIRTY before and after = 0 and the terminal EXIT 0 from lines INSIDE the retained log bytes, written by the gate wrapper, not only from the JSON record. A log without those lines refuses. Several of today's gate logs (zeocore #184, zeoconnect #240) bound HEAD only in a PR body; this mode must not accept that.
D3 GATE COMMAND PINNED BY POLICY: the publisher's per-repo policy names the exact full-gate argv and cwd. The record's argv must equal it, and anything narrower or different refuses. The policy is not taken from the record.
D4 NO REUSE: a ratified record binds exactly one (repo, H, ref) publication. The same digest presented for another H, ref or repo refuses. A re-publish of the same H is a no-op, not a second publication.
D5 BOOTSTRAP: the first publication of this own-lane code cannot use the own-lane mode. The Architect names the one bootstrap route (actor, artifact, ref, custody) as the packet asks; that bootstrap PR gets Council + zeoreviewer + RuntimeReview source review, and no self-run candidate publishes itself.
D6 TESTS: every refusal in the list has a test that FAILS when its guard is removed (assertion kills, not panics), including the fallback-never path and the pinned-policy mismatch. The legacy publish_test.go runs unchanged and green.
D7 LABEL: published provenance carries 'own-lane, author-run, non-isolated' wording wherever it is shown, never 'CI-verified' or 'signed'.
The Council reviews the source against D1-D7 when the finite five-path assignment is issued.

2026-10-24T17:20:31Z SOURCE REVIEW of Root's commit 469f43e8 (tree 8daf25cc). The commit could not be fetched from origin or the fork ('not our ref'), so a Council-delegated agent rebuilt the tree from the packet's five postimages over main 482801237e: write-tree = 8daf25cc exactly, and legacy publish_test.go is unchanged (6e772124). Static read only.
DISPOSITION: CHANGES (two P1s against binding conditions).
- P1-1 D2 NOT MET: the log is checked only for length and sha256 (own_lane.go:136-142). HEAD, DIRTY before and after, and EXIT come from the JSON record alone (:158, :161; I confirmed :161 myself in the packet postimage). Fix: parse wrapper-written HEAD, DIRTY, DIRTY_AFTER and EXIT lines inside the log bytes, refuse a log without them, require them equal to the record, and add tests that kill each check.
- P1-2 D4 NOT MET: the record has no ref field and there is no consumed-digest register, so one ratified record can publish H to any allowed ref (publish.go:96). Fix: add ref to the record and compare it with --ref, and keep a durable register keyed by (repo, H, ref): reuse refused, and the same triple a recorded no-op.
- P2-1 D1 PARTLY: digest and policy come from publisher flags and the digest is checked on the exact bytes, but no ratifier identity is named or recorded. Add a ratifier flag, refuse when it equals the record's account or author seat, and print it.
- P2-2 D6: the exact-H guard (:158 HeadSHA != TargetSHA) survives, because the 'head' test also trips HeadBefore. Add a test that changes only HeadSHA.
- P2-3 D3 PARTLY: argv is compared exactly and cwd by realpath, but there is no per-repo policy (the target is compiled in; --own-lane-policy is an opaque label), and the environment (MAKEFLAGS, GOFLAGS, make ?= variables) is neither pinned nor recorded.
- P3: the D6 test gaps (b)-(g) (masked guards; panics instead of assertions on nil ExitCode or DirtyAfter; O_NONBLOCK as a timeout kill); D7 wording should be 'own-lane, author-run, non-isolated'; O_NOFOLLOW covers only the last path component; and is the policy's full gate 'make verify' or 'make verify-full' (Makefile:231)?
HOLDS: mutual exclusion with signed CI, both ways; no invalid-CI fallback; publish.go is a pure extraction with no weakening; all existing ref, checkout, destination, fast-forward and credential protections reused; D5 at code level.
