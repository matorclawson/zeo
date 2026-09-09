# Accepted console increment — follow-up review packet

The two external reviews accept the console increment at 296e92a. Both reviews are
included below, with the repeated first-review text in the second comment retained
as received. Full provider restoration and production cutover remain unaccepted.

This new follow-up addresses M-A, M-B(a/b/c), L-A and N-A from the second review.
It does not reinterpret acceptance of the previous revision as review of new code.
The complete current source, exact follow-up patch and actual evidence are embedded
in this single file. No repository access is needed to inspect these bytes.

| Finding | Change | Evidence and limit |
| --- | --- | --- |
| M-A push assignment | Reject every push ref except assigned branch, its full name or HEAD; execute an explicit fully qualified source:destination for that assignment. Fetch stays separate. | Real disposable bare repository test verifies main unchanged, assigned branch pushed, same-name tag not pushed, and foreign upstream ignored. Actual generated wrappers refuse main/tag/other-branch pushes before transport. No hosted Git write is claimed. |
| M-B(a) safe retry | Retry only explicit pre-redemption budget/local-query refusals using the delivered nonce, while exact CHILD_STARTED intent, process, nonce hash and expiry remain valid. | Behavioral retry tests cover refusal then success, and no retry for transport ambiguity, identity change, consumed/stale state or deadline expiry. No second challenge is fetched. Persistent slowness still exhausts the child deadline and requires open reservation-release work. |
| M-B(b) repeated scans | CaptureWorkspace uses the same two bracketed status reads and omits the redundant initial clean-status scan. | A counting real-Git fixture requires exactly two reads and still refuses dirty capture. Between-observation equality remains enforced. |
| M-B(c) measured budget | Canary records VerifyLocal elapsed duration on 512 tracked files. | Actual logs include duration and explicit uncontrolled-cache label. This is a sample, not proof the 8-second budget fits production repositories. |
| L-A individual evidence | Probe emits measured booleans per regression; parent asserts each key/value and logs observed results. | Canary logs report ten separately checked outcomes, including the new push and kernel-cwd checks. |
| N-A inherited PWD | Entry point uses kernel cwd rather than os.Getwd's PWD preference. | Actual wrapper succeeds with PWD set to a same-inode symlink alias; normal subdirectory and nested-repository tests remain. |
| N-B evidence revision | Current canary asserts its expected runtime SHA and logs binary/tmux hashes; exact-head CI snapshot is included. | Full local gate covers the precommit source tree; no compiled canary is attributed by tree equality alone. |

The changes are local to the accepted increment. Explicit release/reassignment of
reservations, the full external crash and lost-ack matrix, actual coding-provider
startup/authentication, HTTPS/netrc and SSH transport, hosted attribution/signing,
command/workspace parity and bridge transfer/rollback remain open SOW-01 work.
No production actor, daemon, credential store or hosted repository was changed by
the tests. The canary uses compiled disposable probes, not real coding providers.

Review the actual retry classifier and the final push argv as well as the tests.
In particular, distinguish an acknowledged pre-redemption refusal from an ambiguous
transport outcome. Independent acceptance of this new follow-up is not claimed.
