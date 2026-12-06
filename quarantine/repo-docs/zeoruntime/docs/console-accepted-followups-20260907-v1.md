# Follow-ups to the accepted console increment

Created: 2026-09-07. Status: FINDING. Continues console-review-corrections-20260907-v1.md.
Both external reviewers accepted the increment at 296e92a, while full SOW-01
restoration remains unaccepted. These follow-ups precede any real-seat push.

Pushes are limited to the assigned branch, its fully qualified branch name or HEAD.
The execution argument is normalized to refs/heads/assigned:refs/heads/assigned.
Other branches and tags refuse before credential checks or transport. Explicit
source/destination names prevent HEAD upstream settings and same-name tags from
changing the intended target. Fetch retains its separately validated read scope.

The activation child retries explicit non-consuming budget/local-query refusals
using the same delivered nonce, only while the recorded intent, child identity,
nonce hash, CHILD_STARTED state and expiry remain unchanged and live. It never
re-requests a challenge and never retries ambiguous transport/receipt failures,
identity drift or already consumed activation. Retry stops at the existing child
deadline. Coordinator local timeout classification occurs strictly before Redeem.
Persistent slowness can still exhaust the deadline: this does not implement safe
reservation release or full lost-receipt recovery, which remain open SOW-01 gates.

CaptureWorkspace now performs exactly two bracketed status walks, retaining dirty
and between-observation drift refusal. The canary measures VerifyLocal with 512
tracked fixture files, reporting measured duration and uncontrolled cache state;
this does not prove the fixed budget fits every production checkout. Each wrapper
regression is emitted by the probe and independently asserted before logging.
Kernel cwd ignores a same-inode symlink PWD supplied by a provider shell.

No real provider startup, authentication retry, hosted Git write or production
cutover is performed by these follow-ups. Tests use disposable local repositories
and isolated tmux probes; local bare-repository pushes do not claim hosted transport.
