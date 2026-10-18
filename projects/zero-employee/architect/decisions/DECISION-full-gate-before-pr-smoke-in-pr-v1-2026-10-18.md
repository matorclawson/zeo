**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# DECISION: the full gate runs before the PR opens; the PR runs a smoke check (v1)

## The operator's ruling, 2026-10-18, verbatim

> "merging a pr in zeocore takes forever, it runs so many tests, and this is nothing new ... this is also happening for rasa-community-resources, where every article is getting its own test suite. I'd say, this is not smart at all. One idea is that those tests should run programmatically pre-opening the PR, and in the PR itself, there is something significantly more basic or no tests at all."

## Ground (read 2026-10-18)

- **zeocore:** the kit job (ci.yml, timeout-minutes: 15) now runs about 360 mutation rows one after another, and was cancelled at 15 minutes on both heads of #141 (zeocore ans_94fb7bbbca2abbeb).
- **RasaHQ/rasa-community-resources** (validate.yml at 0e2d584): the `check` matrix uses `discover.outputs.projects` = `list_projects.py --paths-only`, which is every project, with no PR filter. On every PR, each project installs rasa-pro, validates and trains with the licence. The `snapshots` job already filters to the paths the PR touched; `check` does not.

## The rule (all repos)

1. **Before the PR, the full gate.** `zeo pr open` (zeo-rt) runs the repo's full gate (`make verify` plus the heavy suites: mutation rows, per-project training) on the seat's host or through the CI scheduler. It writes a **gate receipt** bound to the head sha (gate command, exit code, duration, test counts), signs it with the seat key and attaches it to the PR. No receipt for this exact head, no PR.
2. **In the PR, a smoke check.** Lint and build in under 3 minutes, plus a check that the receipt is present, matches the head and says the gate passed. Nothing else.
3. **After the merge, the full suite again.** On main and nightly. A red result sends a p1 to the owner and blocks the next release, not every PR.
4. **Receipts stay honest.** zeoreviewer and the council re-run the full gate on a sample (1 in 5). A receipt that does not reproduce is a seat incident.
5. **Changed things only.** In content repos, a PR checks only what it touched. The full matrix belongs to main and the schedule.

## Owners

- **zeo-rt:** the gate receipt in `zeo pr open`, plus the receipt check as a reusable workflow step.
- **zeocore:** move the kit mutation rows out of the PR job into the gate before the PR and the nightly run. Keep #141's head frozen, because the operator is approving it by hand on 2026-10-18. The parallel mutate.sh is still welcome, in a separate PR after #141.
- **rasa** (rasa-community-resources): filter `check` to the projects the PR touched, using the same diff filter `snapshots` uses. Training and the full matrix move to push-to-main and the existing schedule.
- **zeocouncil and zeoreviewer:** read the receipt instead of waiting on long CI, and run the 1-in-5 re-run.

Workflow-file changes cannot be merged by zeomerger, and RasaHQ PRs are merged by hand. Once they are ready, the Architect puts them on the operator's page as one batch.

## Addendum 12:50Z: council requirements, accepted (ans_a0ed75c2824722b8)

1. The council keeps a cheap own run on every verdict (build, vet, go test) plus the full gate on 1 in 5. This amends Ruling C.
2. The receipt carries: head sha, tree hash, clean-worktree flag, toolchains, the mutation split (killed, survived, accepted, not applied, invalid; build-fail, panic and timeout are not kills), the log sha256, and the log kept readable.
3. The seat key is not an identity boundary on matormini. Trust rests on the head binding and the re-runs, and the council picks the sample after each receipt arrives, unpredictably.
4. Python gates are re-run through the CI scheduler (zeo-rt-sched). Until it exists, the council samples Go-only gates.

## AMENDED-BY, 13:45Z
DECISION-local-ci-on-pomar-actions-minimal-v1-2026-10-18.md fixes the venue: pomar CI on ENG-UK, with a runner-signed receipt posting `zeo-ci/gate`. GitHub Actions keeps at most one smoke job, on public repos only. Read both files together.
