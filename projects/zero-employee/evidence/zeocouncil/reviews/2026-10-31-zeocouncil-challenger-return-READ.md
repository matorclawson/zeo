# zeocouncil challenger return, reconcile notes, 21:34Z
Zip sha256 1db56ed4 per the direction; source 8762bc81. Applied with git am on dfb88175: tree identical to the returned one by diff. Authors kept (Codex). Reconcile is commit 05999060, on zeocouncil/challenger-series-v1, not pushed. Own work reviewed by zeoreviewer and the Architect, not by me.

Found by running the signing tests the return could not run:
- TestStrictReviewIntegration and all five TestStrictConditionProofIntegration cases FAILED on the returned series: the journal refuses non-object data, and review_proof stored a bare array. Strict mode could not have approved anything. Fixed: {"envelopes": [...]}. So the return's strict path was unexecuted until now.

Changed in the reconcile:
- Their repositories and paths replace my repos field; 066b052f is dropped.
- Added: a scoped key only approves, without conditions; never on a sensitive PR, even inside its paths.
- A doc named commit 362b7b9, whose hash changes under git am; it now names the commit by subject.

For reviewers, not changed: review and review-audit open their input with plain os.Open, no regular-file check; a local CLI, low. EqualFold on repository names in ScopeAllows; ruleScope still needs the exact config key. "paths" cannot tell a record from an instruction, as the design doc says; the signer's A3 covers that. require_independent_review stays off and is the operator's decision.
Stage 1 and 2 install only on the Architect's word. Rollback boundary: once review_proof is written, not to dfb88175. No review_proof is written while the flag is off, as I read storeReview and approveHead.
Gate: full, Mac mini, sandbox, nice 10, from 21:34Z.

## 22:40Z, round 2 joined: series on zeocouncil/challenger-series-v2
Zip 7a41031a. Five patches applied on round 1; tree identical to the returned one. Reconcile last. The gate on the round-1-only commit 05999060 was stopped: the combined head replaces it, no result taken.
Found by running what the return could not:
- TestProbeBindsCleanHead failed on macOS: /bin/true does not exist here. A contract test using it passed for the wrong reason.
- Two of the return's new mutations do not build. A dry run of all 90 new mutation lines found them in under a minute; fixed. The return's validation did not cover those.
- Round 2's commit branch in Decide ran before my scope rule, so a scoped key could file a commitment; the rule now sits ahead of it, with a test.
Disagreements, kept as documented limits, not changed:
- A probe's result is its exit code. My own first run of the PR 164 probe failed at bc6a0f1f because the probe file did not compile there, which reads the same as a found defect, and scoring would count it as a catch. I caught that only by reading the output.
- review-probe's 60 s limit and stripped environment apply to probes; a Go probe needs its own cache and tool paths.
PR 164 question, by actual run on ENG-UK, review-probe with a pinned contract, pomar contract sha bd1f80c1, private files in work/private-probes: exit 1 at bc6a0f1f on the assertion; exit 0 at 8e153dbf.
Would a pinned contract have refused my approval? Not as things stood: no such probe existed before the escape. With it pinned, approval needs exit 0, so yes; the signed path through the lane was not exercised here, only review-probe. Would the independent flag have held it? Yes, for a second vendor, but only because docs/releases.md matched release*: none of the code paths in that PR are on the sensitive list. Both flags are off.
22:50Z, Architect: series must not land adapters/ or docs describing them; the operator wants all of it in Go, worker to come from the external council. Plan: after the gate, a deletion-only commit, stated in the PR for zeoreviewer to confirm, if nothing imports them.

## 23:15Z, Go-native return, patches 0006 and 0007, first read
Read: worker, runtime client, source staging, git batch, the command, the design doc, by the patches from branch commit 80415009. Not run; tests not read; patches do not apply as they stand, because adapters are gone, so 0006 needs a 3-way apply.
Sound, by reading: fsynced binding before the one dispatch RPC; retries only observe; advisory results carry approval false; stage copies objects and refuses links and submodules. A crash between the two claim files fails closed, needing reconciliation.
Plan for the second PR: leave integrations/runtime/ out, since the Architect sends that patch to zeo-rt and a copy here would go stale; the worker fails closed on an older Runtime. Use /usr/bin/git in source.go's helper and execute.go: exec looks up a bare "git" on the caller's PATH, though 0007's batch already pins it.

## 00:14Z, gate 37f4be0b FAIL rc=2, re-gating 378ae854
560 killed, 0 survived, 0 invalid, 2 did not apply: old mutations whose guards the return had rewritten. My dry run covered only the 90 new lines, so it missed them; it now covers all 562. Both repaired and shown failing on real assertions. Adapters removed in the same commit, so the delta over 37f4be0b is deletion plus those two mutation lines. Log kept: work/gate-series2-37f4be0b.log. Full gate from 00:14Z.

## 00:15Z, second series ready, waiting for the first gate
zeocouncil/go-worker-v1 at a6c12ac0, on 378ae854: patches 0006 and 0007 as authored (AGENTS.md and mutations conflicts resolved), plus my commit removing integrations/runtime/ and pinning /usr/bin/git. All 580 mutations apply; the 18 new ones build; vet clean and all tests pass in the sandbox on this Mac. Gate not started: one at a time. Runs when the 378ae854 gate ends.
