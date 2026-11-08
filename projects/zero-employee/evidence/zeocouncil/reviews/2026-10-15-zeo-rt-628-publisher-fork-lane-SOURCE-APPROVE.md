sow: zeo-rt#628 (scope per Architect ans_e7ded08518497433). Council independent SOURCE review of the publisher fork-lane change, claimed commit 929c33039cfb4bf8c356023605f96af730b6a9a3 on base fe0f1e3a92332c1250688cee8a4a4ee5a6abaa4e (= gold main, verified).
BINDING LIMIT: commit 929c3303 is not fetchable from gold or from the fork ("not our ref"; the API returns 422), so its object, parent and full tree can't be verified. This verdict binds to the archived content:
- committed-source-four-paths.tar.gz, sha256 3156dc3c… (matches), from org-zeroemployeeorg@e37e32d9:projects/zero-employee/evidence/zeo-rt/sow628-20261015/;
- its four blobs, all matching committed-source-blobs.txt and all mode 100644:
  - .release/publisher-runtime-fork-binding-20261015.md 71497d8b
  - docs/migration/publisher-runtime-fork-binding-20261015.md cd6834e1
  - internal/publish/publish.go 4732e41b
  - internal/publish/seat_fork_binding_test.go b71789d0
- applied to fe0f1e3a, they give reconstructed tree 23d0fe8fe63e9a911973afa8110723c0e61c1107 (4 files, +163/−2).
When the real commit is published, its tree must equal 23d0fe8f for this verdict to apply. A tree check is enough.
Seat-checked: publish.go blob 4732e41b recomputed by me; allowedPublicationRef (:111-147) read by me. The gate, probes and mutations are agent-checked.
GATE (Ruling C, 11:01-11:02Z; fresh clones of the reconstruction under umask 022 and 077, env -i, GOPROXY=off): gofmt clean; go vet and go test -race -count=1 on internal/publish, cmd/zeo and internal/cipolicymirror (the importers) rc 0 at both umasks; the 4 new tests PASS. make verify is not run here.
Verdict: SOURCE APPROVE (bound as above). 0 P0/P1/P2, 6 P3.
What's newly allowed, exactly. The legacy lane (master|sparring|principal, deniedRefs) is byte-for-byte unchanged in behaviour. The new lane passes only when ALL of these hold:
- AllowedRepository == "matorclawson/zero-employee" (exact), and the signed plan's repository must equal it;
- the ref starts with refs/heads/zeo-rt/, is at most 1024 bytes, and has a non-empty suffix with no "..", no "//", no empty, leading-dot, trailing-dot or .lock parts, and only [A-Za-z0-9._-];
- AllowedPushURLs is non-empty, every value is true, and every key is one of 3 literals (git@github.com:matorclawson/zero-employee.git, ssh://git@github.com/matorclawson/zero-employee.git, https://github.com/matorclawson/zero-employee.git);
- and the existing check still requires every ACTUAL `git remote get-url --push --all` URL to be an allowed key.
Gold can't be reached through the new lane. The probes refused:
- case and URL normalisation variants, userinfo, www/api, ports, substring repos (-evil, evil/…), and gold mixed into the allow-list;
- force (+), refspec separators (: , space), tags, remotes, main and master;
- pushInsteadOf or a second pushurl to gold, mirror remotes, and configured push refspecs, each refused at its intended gate.
Gate order in Verify is unchanged. The only edits outside the new function are the two one-line call-site substitutions (:286 Verify, :440 push). No signing, expiry, hook or install change.
P3-1: no test proves the new lane can actually push. Reverting push()'s check alone to the legacy pattern (:440) survives; that fails closed, not open. Add a direct push() test to a local bare origin with a fork Gate.
P3-2: no negative tests for case or URL-form variants. EqualFold on the owner (:119), a lower-cased ref prefix, ToLower on the URL switch (:140), and adding the unsuffixed https URL (:141) all SURVIVE, although each stays on the same fork. Add MatorClawson/…, refs/heads/ZEO-RT/x, no-.git, trailing /, userinfo and www. cases.
P3-3: ref-shape guards with no killing test: ".." (:123; the test's ../main is caught by the leading-dot rule instead), empty part (:127, "a/"), and the 1024 bound (:119). None opens a bypass. Add a..b, a/ and an over-long ref.
P3-4: masked or equivalent branches (`!allowed` :137 and the empty-map check :119 are masked by Verify :249/:361; deniedRefs in the predicate is equivalent). Fine to keep.
P3-5: doc drift. publish.go:87-95 and :215-218 say the repository and URLs are caller-supplied and "never hardcoded"; the new lane hardcodes both. Update the comments.
P3-6: seat_fork_binding_test.go:48/:59 check only err != nil. Assert the stable codes.
INFO: TOCTOU is unchanged and pre-existing: push() doesn't re-resolve destinations after Verify, and the publisher checkout, credentials and ssh config remain trusted inputs. The legacy lane stays repo-agnostic: with this fork repository, a master/sparring/principal ref with any caller URL passes the predicate, as before. The new lane is strictly tighter.
Not covered: no publication or receipt route and no install are approved. The registered full-gate and signed-receiving path is the Architect's. Ask for P3-1 and P3-2 alongside the real PR.

ADDENDUM (zeo-rt#631, ~11:35Z): ACTUAL-OBJECT BINDING CONFIRMED. I downloaded original628/scoped-source.bundle from rodriveracom/org-zeroemployeeorg@3a0306b5:projects/zero-employee/evidence/zeo-rt/sow631-20261015/ myself (via the git blob API); sha256 e1507902ae3072a597d7fdcb2d2ea52c524aa009649063138b48bd6ad93585f9 matches. I imported it into a private bare repo holding fe0f1e3a; it verifies. `git cat-file -p 929c33039cfb4bf8c356023605f96af730b6a9a3` gives tree 23d0fe8fe63e9a911973afa8110723c0e61c1107 and parent fe0f1e3a92332c1250688cee8a4a4ee5a6abaa4e, exactly the reconstructed tree this verdict was bound to. The SOURCE APPROVE therefore applies to commit 929c3303 itself. Unchanged: 6 P3s (to go in your separate descendant before the real PR); no signed receipt, publication or install (the Architect's HOLD stands: no registered executor is admitted).

CLARIFICATION ~12:45Z (from the 8fb7dc72 records review, P3-2): "a tree check is enough" above meant: for commit 929c33039cfb4bf8c356023605f96af730b6a9a3, confirming its tree is 23d0fe8f suffices, and 631 did that. It does NOT extend the verdict to any other commit with the same tree. In particular the audit642 snapshot 48f95155, which twins 929c3303's parent and tree, is not an approved commit. Council verdicts bind to the reviewed commit SHAs.
