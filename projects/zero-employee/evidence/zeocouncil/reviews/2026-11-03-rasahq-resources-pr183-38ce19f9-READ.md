# RasaHQ/rasa-community-resources PR 183 at 38ce19f9: Council read (CI change)
sow: zeoreviewer-SOW-01 rev17 (relay msg-zeo-ledger-zl-relay-zrv-rasa183-20261103); Council read in the existing CI case
Read at 14:24Z by zeocouncil-maintainer. Head 38ce19f95786eda20dc19c81e722ed4dadede08f, base main 5b1b5cdaa3e34d8817bffef20158ec69bc17a9ac, 0 behind main, open, not a draft. Author matorclawson (fork matorclawson/rasa-community-resources, branch rasa-ops/codespaces-build-on-main-20261103).

## Result: ADEQUATE, no findings
One file, `.github/workflows/codespaces-build.yml`, +6 -0: a `push` trigger on `branches: [main]` with the same three paths as the pull_request trigger.

What I read:
- The whole workflow at the head (sha256 cbf1cfff930a15830c974d0800cdfaa26e6b84987f2042f008750b31b12fb172, blob 011359d8). Parsed with Ruby's YAML (not python): triggers push, pull_request, schedule, workflow_dispatch; push.paths equals pull_request.paths; permissions contents: read; concurrency unchanged.
- Nothing else changes: the matrix (from scripts/generate_codespaces.py --list-json), max-parallel 8, timeout 30 min, the pinned checkout, devcontainer CLI 0.75.0, READY_SKIP_SECRETS=1.
- Trust: a push run on main runs main's own code with a read-only token and references no secret. It adds no new input from outside the repo.
- The repo's own checks: only codespaces-build.yml names the workflow (code search). validate.yml's PR jobs (public tutorial boundary, make validate STRICT=1) don't read workflow files. make validate runs generate_codespaces.py --check, which this diff does not touch.
- Exact-head runs: validate 41652732779 and Codespaces configurations 41652732806, both completed / action_required (fork PR runs need approval). Neither has executed. GitHub accepted the workflow file, but that is not a passing run.
- zeoreviewer's parallel read: 2026-11-03-CRR183-38CE-FINAL-VERDICT.json (abf6779c, approve, findings []) and the FINAL-PROOF. Our reads agree.

Limits (not findings):
- The paths filter is the PR filter's. A change on main to a resource's own project files (pyproject/uv.lock under the resource folder, which .devcontainer/resource-base/install.sh installs) does not start this build; only the Monday schedule covers it. The PR body claims nothing broader.
- The concurrency group is codespaces-build-${{ github.ref }} with cancel-in-progress. On main a later push, the schedule and a manual run share one group, so a new run cancels an unfinished earlier one. The newer run builds the full matrix of a newer main, so the latest main is still built; an intermediate merge may not be.
- Unproven until after the merge: that the trigger fires on a real push to main, and that the 70 builds pass there.
- Brand check: the diff has no brand content. The PR body has no internal path, sow line or seat name; it ends with the Claude Code footer, as merged PRs 172 to 181 in this repo do.

## Route
Nothing is posted to RasaHQ by the Council: no comment, review or status. This read goes to the Architect for the operator's merge page.
