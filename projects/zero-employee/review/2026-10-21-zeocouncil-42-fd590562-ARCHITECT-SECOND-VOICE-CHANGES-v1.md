# Review: zeocouncil PR #42 at fd59056253ebb0c401109d8226f0098d7ac32880

Verdict: CHANGES

Verified: the PR head is fd590562. Its base is main, and its merge base is exactly 6e7e1924. The gate log's sha256 matches 38a7ab82..., and the log says PASS with 325 mutations killed. I read the full diff. `go vet ./...` and `go test -count=1 ./...` passed on my clone. I did not run the mutation gate. I wrote four probe tests in internal/lane; they are kept outside the tree at review-zeocouncil-42/probe_test.go.txt, and their results are below.

## P1. Two conditions with the same id: a pre_merge one can be downgraded and the PR merges (lane.go:572)
`conditionsOf` keeps only the first condition for each id, compared without case. In one set of verdicts, elder-a sets `verify` as post_deploy and elder-b sets `verify` as pre_merge. The probe returned `approved`, wrote a ready line with `verify: post_deploy, unsatisfied`, and the PR was merge-eligible. The same happens across rounds, because the condition in the journal comes first. This breaks AGENTS.md rule 5. Fix: refuse when the same id comes with a different phase, text or required_evidence, or key conditions by setter and id.

## P1. A voice that did not set a condition can satisfy it (lane.go:767 and 781)
`voices` is the union of the voices of every conditioned event. elder-a approves with pre_merge `verify` and the PR is held. elder-b then approves plainly, is held, and becomes a voice. elder-b signs `satisfy verify`, and the PR is approved with voices `[elder-b]`. elder-a's blocking condition is gone. AGENTS.md says "The signer must be a voice of the approval that set the condition". Fix: record each condition's setter and require that identity as the satisfier.

## P1. The #54 fix does not cover the elder path (lane.go:360)
In the live phase, elder-a approves (success, consultation disposed), then signs an approval with a pre_merge condition. That approval is refused as `consultation_state` and the PR stays eligible. Every #54 test uses the delegate without a consultation. Either handle this case or document that only `request_changes` can take back an elder approval.

## P2
- lane.go:397-403 and 418-424: the lane never journals the conditions of an approval in a set that is held (a comment, or too few voices). Another set of approvals that leaves that verdict out never sees them.
- zeomerger queue.go:398 finds held-on-conditions lines by the reason prefix "conditions open". That is still a text match, but it only helps reporting.
- Nothing enforces pre_deploy; it is only recorded.
- Recovery after a crash: if the process stops between journalConditioned and Register.Hold, the earlier ready line and the success status stay until the next verdict arrives. Nothing in Reconcile replays a conditioned event.

## Sound
- Conditions sit inside the exact signed bytes, and the strict field check covers them.
- An unknown phase or state, a malformed condition or a field that isn't a list is refused.
- The head is bound to the condition, and a new head starts over.
- A veto while held makes the head terminal.
- Verdicts without conditions are unchanged.
- zeomerger main (f9c0a9f7) parses `conditions` and `held` lines in a compatible way.

## Not verified
- The signer side: this PR does not change the "pending" text search, so removing it needs a signer change.
- Production config, and serve's handling from start to finish.
