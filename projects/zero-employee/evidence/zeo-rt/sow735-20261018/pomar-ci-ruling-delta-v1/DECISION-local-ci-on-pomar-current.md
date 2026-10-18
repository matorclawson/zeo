**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# DECISION: CI runs locally on ENG-UK in pomar; GitHub Actions does the minimum, on public repos only (v1)

This amends DECISION-full-gate-before-pr-smoke-in-pr-v1-2026-10-18. Its rule stands: the full gate runs before the PR, and the PR gets a smoke check. This decision fixes WHERE the gate runs (pomar on ENG-UK, not the seat's host and not GitHub) and starts by cutting GitHub Actions now.

## The operator's ruling, 2026-10-18, verbatim

> "regarding PR and CI, that's also why we have eng-uk and with the new 4tb drive, that is supposed to be the CI machine. Remember that we are using github actions only on public repos, but we should test the minimum, our goal is to close the PR, if it has made it that far in the process, the PR should be mergeable, if it already has an approval by the council, etc. Thus, we should start by removing all that complex CI in google actions and instead having our own local CI pipeline, that as we have discussed many times, it is powered by pomar"

## Ground (gh, read 2026-10-18 about 13:10Z)

**Our active repos that have workflows:**
- **Public:**
  - zeroemployeeorg/zeocore: ci, docs, publish, release-on-merge, zeo;
  - zeroemployeeorg/zeocreator: ci, docs, publish;
  - zeroemployeeorg/dt-ffmpeg: ci, publish, zeo;
  - zeroemployeeorg/dt-video: verify;
  - profrodai/profrodai-resources: trusted-provenance, verify;
  - profrodai/sovereign-agent-resources: validate, zeo;
  - profrodai/sovereign-agent: ci, publish, zeo;
  - RasaHQ/rasa-community-resources: validate, rasa-compatibility, rasa-release.
- **Internal:**
  - RasaHQ/rasa-community: publication, rasa-compatibility, rasa-release;
  - RasaHQ/rasa-community-benchmarks: verify.
- **Private:**
  - rodriveracom/zeoarchitect: gate;
  - rodriveracom/org-ducktyper-ai: zeo;
  - rodriveracom/dt-animationstudio-assets: verify.

Every other private repo already has none. The upstream forks under rodriveracom (hermes-agent, coder and the rest) are not ours to run and are out of scope.

## The rule

1. **The gate is pomar CI on ENG-UK.**
   - zeo-rt-sched places each job by capacity (ci-parallel-no-single-queue) into an isolated pomar environment. Workspaces and caches live on ZeoWork02 (4 TB).
   - It runs the repo's full gate at the exact head.
   - It keeps the log, and writes the gate receipt from DECISION-full-gate-before-pr v1, with the council's fields.
   - It posts ONE commit status, `zeo-ci/gate`, from a CI identity that is not a seat.
   - The runner signs the receipt, which answers the council's point that the seat key is not an identity boundary.
   - Heavy suites (mutation rows, per-project training, the full matrix) run there: before the PR, on main and nightly.
2. **GitHub Actions does the minimum, on public repos only.**
   - At most ONE PR job, under 3 minutes and with no secrets: format, lint and build smoke.
   - publish, release and docs workflows stay as they are. They are delivery, not PR CI, and PyPI trusted publishing needs Actions.
   - Internal and private repos keep no PR CI in Actions at all.
3. **The council's approval plus a green gate makes a PR mergeable.**
   - The required checks become: `zeo-ci/gate` (once it exists), the smoke job (public repos only), and the council approval.
   - No heavy job is required. A PR that reached the council approved is closed by zeomerger, not held by CI.
4. **Until pomar CI posts `zeo-ci/gate`:** the gate is the seat's full local `make verify` before the PR, with its summary in the PR body, plus the council's own run at the head (Ruling C, as amended). Cutting Actions does not wait for pomar CI; the operator said start now.
5. **Must-NOT: outside contributors' code.** RasaHQ public repos take community PRs from forks. pomar never runs fork code with any secret or tailnet reach. A community PR's heavy check runs only after the council admits it, in a pomar environment with no secrets and no network beyond package registries.
6. **Rulesets move with the workflows.** If a ruleset still requires a removed job, every PR blocks forever. Each workflow cut ships together with zeo-rt's required-check update for that repo.

## Owners

- **pomar:** the CI runner: `pomar ci run <repo> <sha> <profile>`, the isolation, the ZeoWork02 layout, the signed receipt, and the `zeo-ci/gate` status through a CI identity.
- **zeo-rt-sched:** placement and admission, by capacity, never a single queue.
- **zeo-rt:** SOW-735 adopts pomar CI as the receipt source (`zeo pr open` asks the scheduler, waits for the receipt, then opens), plus the ruleset required-check updates.
- **Repo seats cut their PR workflows:** zeocore (zeocore), zeocreator (zeocreator), ducktyper (dt-ffmpeg, dt-video, org-ducktyper-ai, dt-animationstudio-assets), profrod (profrodai-resources, sovereign-agent, sovereign-agent-resources), rasa (rasa-community, rasa-community-benchmarks, rasa-community-resources), zeoarchitect (zeoarchitect). Each opens ONE PR that removes its PR CI, leaving at most one smoke job on public repos.
- **The council:** reviews the cut PRs as one class (a workflow-only delta), and keeps Ruling C as amended until `zeo-ci/gate` exists.
- **The operator:** the workflow PRs need his hand merge (zeomerger cannot merge workflow files), and the Architect hands them over as ONE batch.

## Effect on PRs already in flight

- RasaHQ/rasa-community-resources #110 (touched-only) goes further: amend it so the PR runs `make validate STRICT=1` only, and the per-project check and training move to main, the schedule and later pomar CI.
- zeocore #141 is untouched. The operator is approving it by hand.
