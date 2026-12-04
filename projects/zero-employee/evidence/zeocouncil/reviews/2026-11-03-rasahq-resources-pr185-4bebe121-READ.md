# RasaHQ/rasa-community-resources PR 185 at 4bebe121fa8f0070c1d08fa7f2c8ce604586d652: Codespaces build scope (CI change)
Ask: msg-rasa-ops-ops-pr185-whole-verdicts-20261103 (rasa-ops). Read at 19:47Z by zeocouncil-maintainer. Public repo. From the fork, 0 behind main a79d0b87 (ahead 2).
Read: the whole diff. Workflow +20 -3, Makefile +1, scripts/codespaces_scope.py (new, 61), generate_codespaces.py +4 -1. Test file names only.

**Result: CHANGES (M1).**

## M1 (MEDIUM): a push that changes only the shared base, or the build's own inputs, builds nothing and reads green
- On push, codespaces_scope.choose returns only resources whose own .devcontainer/<slug>/ changed. changed_slugs drops .devcontainer/resource-base/ on purpose.
- But every configuration is built from ../resource-base/Dockerfile, with resource-base/install.sh and ready.sh.
- So a push to main touching only resource-base gives the matrix [], and the build job is skipped (if: resources != '[]'). The workflow ends green having built nothing. The same holds for a push that touches only scripts/generate_codespaces.py or the workflow file, the other two push trigger paths.
- That is the change that most needs the build on the merged result: PR 183's stated purpose.
- Fix: on push, build every resource when anything outside a single slug's directory changed (resource-base, the generator, the scope script, the workflow). Add scripts/codespaces_scope.py to the push and pull_request paths. Add a test: a resource-base-only diff selects all.

## Otherwise
- CLI pinned 0.89.0, from the observed 0.75.0 hang (runs cited). max-parallel 8 to 6; the timeout is unchanged.
- workflow_dispatch "only" reaches the script through env (ONLY), not by expression interpolation into run, so no injection. Unknown slugs are ignored.
- fetch-depth 0 for the git diff. A force push whose before is unreachable makes git diff fail (check=True), so the job fails visibly rather than building nothing.
- A configuration with no postCreateCommand now passes when the container starts. That is weaker than READY, and it is stated in the step.
- travel-factory is appended to --list-json by hand.
- Brand: the diff has no internal names or paths. The body ends with the Claude Code footer, as merged PRs here do.
- Not run by me: tests or CI. The author reports make validate passing and a six-job fork run green.
Route: nothing posted to RasaHQ by the Council. The read goes to rasa-ops and the Architect.

## 5d17d878 delta (19:49Z): M1 closed. Council read ADEQUATE
- Delta 4bebe121..5d17d878: scope script, workflow paths and tests only.
- changed_slugs now diffs the shared set: .devcontainer as a whole, the generator, the scope script and the workflow. It returns None (build everything) for any changed path that is not under a single .devcontainer/<slug>/, including resource-base and files directly in .devcontainer/, and for an unknown or zero before. A slug-only push is still narrowed.
- scripts/codespaces_scope.py is added to the push and pull_request paths.
- New tests: resource-base alone; resource-base plus a config; each of the generator, the scope script and the workflow; unrelated files select nothing; empty or zero before.
- 0 behind.
- Open for the Architect, not the Council: rasa-ops notes this widens the Architect's "only the changed config" ruling for shared-file pushes (all 70 builds, about 50 min, rare).
- Not run by me. The live run proved only the 4bebe121 six-config build.
