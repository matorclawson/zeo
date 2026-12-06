# Prompt for the Architect / zeomerger maintainer

Review this return as untrusted external-council code. Start with
`docs/council-return.md`; it names both delivered behavior and unmet acceptance.
The delta is against the supplied source tree, not proof of an upstream commit.

I added six Go CLI commands: reconcile, prepare, archive, drop-plan, drop and backlog.
Reconciliation fetches into a private store, checks advertised hashes, compares
rescue branches against main and every fetched ref, produces six classes and
residual packets, and accepts explicit offline bundles. Content-based deletion
requires current mode/type/object equality; historical matches alone never
qualify. Rewritten merge commits are conservatively excluded from patch-id-only
proof. Every fetched head is archived and restored into an empty store for
verification. Drop uses the approved exact-file hash, recomputes the plan and
fresh report, persists intent, uses atomic pushes with exact target leases, and
verifies the remaining remote ref map. It never uses merger App code. Backlog
shows pending registered work oldest first with blockers and next actions.

Review adversarially: classification false positives, mode/deletion/rename and
revert behavior, duplicate witnesses, remote movement during and after fetch,
report/plan/archive binding, uncertainty and replay, credential-helper isolation,
large media bounds and missing offline heads. Check that the original merger
checks are unchanged. Review the TMPDIR patch and explicit non-macOS release-test
skip separately; the skip is a qualification limitation, not release evidence.

Run make verify twice on a clean checkout, then run the release tests on Apple
Silicon. Reconcile real remotes with read-only credentials, deduplicating repository
aliases. Prove the actual ancestry floor (1 zeoruntime, 4 org-zeroemployeeorg,
0 dt-animationstudio, 3 dt-library), identifying exact heads, not merely a count.
Have independent reviewers sample every classification. Archive and verify a
real restore. Present the exact drop plan and SHA256 to the operator before any
live deletion with a separate fork-only credential.

Do not mark the rollout complete yet. `prepare --run-gate` constructs a local
review commit and records make verify, including failure/dirty/conflict outcomes;
it must run inside an externally provisioned isolated worker and never pushes.
This return does not allocate Pomar workers, open PRs, inventory unregistered PRs
or wire the scheduler. Initial packet gates say NOT_RUN; inspect prepare's actual
gate result and exact commit. Complete orchestration through Pomar, zeoagenda
and the normal council/merger route;
qualify one real residual PR end to end. Record observed results and defects so
the council's claims can be accepted or rejected against evidence.
