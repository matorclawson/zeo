---
name: Beginner Documentation Overhaul
overview: Rebuild the v0.7 learning experience around an offline-first, tested path from installation to a first real agent, then organize the existing chapters, examples, API surface, and operator material into a coherent MkDocs site. Fix small CLI/documentation defects that currently prevent the written onboarding from being truthful and runnable.
todos:
  - id: landing-quickstart
    content: Rewrite README/docs landing pages and deliver a tested offline-first quickstart
    status: completed
  - id: tutorials-examples
    content: Create progressive tutorials, how-to guides, concepts, and a complete examples index
    status: completed
  - id: reference-truth
    content: Reorganize MkDocs, generate API reference, and reconcile all v0.7 documentation claims
    status: completed
  - id: community-docs
    content: Add contribution and security guidance for new learners and contributors
    status: completed
  - id: ci-publishing
    content: Add docs/onboarding CI gates, GitHub Pages publishing, and run deterministic verification
    status: completed
isProject: false
---

# Beginner-ready v0.7 documentation

## 1. Establish one truthful entry point
- Rewrite [`README.md`](README.md) into a concise project landing page: value proposition, alpha warning, supported Python/version requirements, 5-minute path, minimal real-agent example, key concepts, learning tracks, examples, docs/contribution links, and current limitations.
- Remove stale counts and historical release narration from the main path; link release history instead.
- Refresh [`docs/index.md`](docs/index.md) as the docs portal with explicit “build an agent,” “learn the internals,” and “operate a fleet” tracks.

## 2. Make first success offline-first and reproducible
- Replace [`docs/quickstart.md`](docs/quickstart.md) with a step-by-step path covering environment creation, installation, offline verification, one deterministic example, optional provider setup, a first `run_task` agent with a typed ZeoCore capability, and session inspection.
- Fix `sovereign-agent doctor --skip-llm` in [`src/sovereign_agent/cli/__init__.py`](src/sovereign_agent/cli/__init__.py) so offline verification does not fail merely because an API key is absent; update CLI tests accordingly.
- Add a small beginner example under [`examples/`](examples/) only if the existing research-assistant flow cannot serve as a clean first exercise; ensure the chosen path is exercised by the existing example integration suite.

## 3. Build a progressive tutorial curriculum
- Add a tutorial landing page and focused guides under [`docs/tutorials/`](docs/tutorials/): first agent, authoring typed capabilities, understanding/inspecting session artifacts, deterministic testing, structured rules and human approval, and moving from local execution to deployment.
- Derive runnable code from [`examples/research_assistant/`](examples/research_assistant/), [`examples/pub_booking/`](examples/pub_booking/), [`examples/hitl_deposit/`](examples/hitl_deposit/), and [`tests/integration/test_end_to_end.py`](tests/integration/test_end_to_end.py) rather than inventing disconnected snippets.
- Keep advanced fleet operations as a separate operator learning track rooted in [`docs/v0.7-operator.md`](docs/v0.7-operator.md), so beginners are not forced through Docker/Podman/SSH concepts.

## 4. Make examples and concepts discoverable
- Add [`examples/README.md`](examples/README.md) with all nine scenarios, prerequisites, offline/real status, what each teaches, commands, expected outputs, and recommended order.
- Add task-oriented how-to pages for configuration/providers, CLI and session management, debugging traces, approvals/resume, worker isolation, and common errors.
- Add concise concept pages that explain sessions, tickets/manifests, loop vs structured halves, capabilities vs runtime commands, and dataflow integrity, linking to [`docs/architecture.md`](docs/architecture.md) for depth.

## 5. Turn the docs tree into a maintainable reference site
- Reorganize [`mkdocs.yml`](mkdocs.yml) around Get Started, Tutorials, How-to Guides, Concepts, API Reference, Operations, and Project; include all missing v0.7 unit pages and clearly label historical/versioned material.
- Upgrade [`docs/api_reference.md`](docs/api_reference.md) to cover the full v0.7 surface, including `FleetCoordinator`, `PodmanWorker`, `SshWorker`, and `SecretBroker`; add generated docstring reference pages with `mkdocstrings` while retaining [`docs/API.md`](docs/API.md) as the semver contract.
- Add documentation and changelog URLs in [`pyproject.toml`](pyproject.toml), plus the documentation-generation dependencies needed by the MkDocs build.

## 6. Remove contradictions and set expectations
- Audit all current user-facing pages against v0.7 source and [`docs/public-api-v0.7.txt`](docs/public-api-v0.7.txt): fix Docker/fleet status, version references, example/test counts, channel visibility, and implemented-vs-skeleton features.
- Add supersession notices to historical docs whose old claims are no longer true, and update [`docs/deployment.md`](docs/deployment.md), [`lessons/README.md`](lessons/README.md), `.env.example`, and relevant source comments.
- Add [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`SECURITY.md`](SECURITY.md) with beginner-friendly setup, verification, docs authoring, PR expectations, supported versions, and responsible disclosure.

## 7. Gate and publish the experience
- Add docs build and onboarding smoke checks to [`.github/workflows/ci.yml`](.github/workflows/ci.yml), including strict MkDocs validation and the commands/examples promised by the quickstart.
- Add a GitHub Pages workflow for the configured Material site and ensure the published URL is linked from project metadata.
- Verify with focused CLI/docs/example tests, `make docs-strict`, and the repository’s deterministic verification suite; do not require credentials or paid LLM calls.