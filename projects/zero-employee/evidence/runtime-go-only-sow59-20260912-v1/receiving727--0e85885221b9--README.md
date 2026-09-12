<!-- Documentation revision: 2026-09-12-GO-4 · Doctrine: CLAUDE.md Rev 18
     Last-reviewed: 2026-09-12 · Links distribution Rev 4 and separate packaged
     Linux CI policy tooling; runtime and protected guest contracts remain. -->

<div align="center">

# zero-employee

**A command-line toolkit for keeping AI-agent software work organized, reviewable, and recoverable.**

`zero-employee` installs the `zeo` command. It helps a team of humans and AI
agents turn raw ideas into tracked work, keep decisions in durable files, lint
those files, and see what needs attention next.

[![CI](https://github.com/zeroemployeeorg/zero-employee/actions/workflows/ci.yml/badge.svg)](https://github.com/zeroemployeeorg/zero-employee/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

[Start here](docs/getting-started.md) • [Tutorial](docs/tutorial.md) • [Meeting-to-department runtime](docs/meeting-to-department-runtime.md) • [Meeting-derived document changes](docs/meeting-document-change.md) • [APP-V0 GitHub delivery](docs/github-app-delivery.md) • [CI usage receipts](docs/ci-usage.md) • [Mental model](docs/mental-model.md) • [Contributing](CONTRIBUTING.md)

</div>

---

## Product repository map

This product monorepo contains two governed projects:

- **zeo-runtime** — one Go implementation for runtime authority, governance,
  repository checks, bootstrap, and deployment tools.
- **zeo-app** — the pure SwiftUI native macOS application under `app/`. It is currently
  `PLANNED` for product integration; a frontend-only voice-to-quote POC is buildable under
  `app/ZEOPlayground/` without claiming runtime authority.

Source protocol contracts remain owned by zeo-runtime and are consumed by zeo-app.
Repository-shared CI, root gates, manifests, and later packaging require explicit
cross-project coordination. The projection-only manifests live in `projects/`; they
describe topology but never grant a seat, lease, packet, or effect authority.

Run `make verify-projects` for topology validation, `make verify-runtime` for the active
runtime, and `make verify` for the complete set of currently active project gates.

## Who this is for

Use `zero-employee` if you are experimenting with AI agents that create code,
docs, designs, or reviews, and you need a better answer to:

- What work exists?
- Who or what is blocked?
- Which decisions were made?
- Which files prove the work is done?
- Can a new person or agent resume without reading a giant chat transcript?

You only need basic command-line familiarity to start. The first workflow is
local: install a qualified binary bundle, scaffold a tiny example corpus, capture
one idea, and ask `zeo` what to do next.

## What `zeo` gives you

- **A corpus**: a normal git repository that stores your work records.
- **Intake files**: quick notes for raw ideas before you know the exact work.
- **SOWs**: “Statements of Work” with machine-checked status, scope, and done criteria.
- **Rulings**: durable decisions that answer design or governance questions.
- **Boards and triage**: generated views that show what needs attention.
- **Hooks and scaffolding**: optional guardrails for teams using agents, Codex,
  Claude Code, Cursor, Gemini, or plain git.
- **Session tooling**: branch/worktree/session cleanup for multi-agent work.
- **Meeting runtime kernel**: private transcript artifacts, source-grounded action proposals,
  exact capability authorization, ambiguity-safe receipts, and confirmed-only WorkPacket release.
- **CI usage receipts**: provider-neutral, append-only daily evidence for required, shadow,
  canary, superseded, rehearsal, release, and continuous-operation executions.

The important idea: chat is temporary; the corpus is the durable record.

## Install

The runtime is distributed as Go binaries. The Swift application has its own
native build and signing process. Running the runtime does not require a language
interpreter or a source checkout; individual integrations still require their
named tools, such as Git, tmux, or the selected agent executable.

**Release qualification is pending.** The tracked **Versioned Go artifacts**
workflow produces qualification bundles for Linux and macOS on amd64 and arm64.
It does not publish a public download or authorize a production installation.
Use the exact artifact and source revision supplied by the qualified release
process; do not substitute an older package-index installation.

Each general runtime bundle includes `zeo`, `zeo-bootstrap`, `zeo-cutover`,
`zeo-repo-check`, `zeo-app-support`, `zeo-release-support`, `zeo-archive-audit`,
`zeo-org-governance`, and the platform's CI helper. `sow-lint` is a symlink to the
same `zeo` binary. A manifest binds every executable and its build metadata to
one clean source commit. The privileged native controller ships in a separate
protected guest bundle and is excluded from the runtime installer.

[Distribution Rev 5](docs/runtime-release-distribution-2026-09-12-REV-5.md)
documents the current macOS package producer and explicit directory permissions,
alongside the separate Linux CI policy bundles and their receiving checks.
Each archive includes its distribution guide as `DISTRIBUTION.md`.

Follow [Getting started](docs/getting-started.md) for the verified Linux bundle
layout, or [Releasing](docs/releasing.md) for macOS signing, notarization, and
receiving-machine requirements. After an approved installation:

```bash
zeo --version --json
zeo --help
```

The version output reports the release version, Go implementation, source SHA,
and whether the build identity is available and clean. If the wrong binary is
selected, inspect `command -v zeo` and correct the selected installation on PATH.

Use [Go runtime operations](docs/operator-runtime-operations-v7.md) for current
worker bootstrap, bridge service preparation and CI cutover review. CI provider
mutation, native deployment and archive transfer require their own qualification;
the [retirement plan](docs/migration/go-only-retirement-plan-20260911-v1.md) is a
proposal, not evidence that the archive is complete.

## 10-minute first run

This creates a disposable practice corpus in `/tmp`, captures one idea, and
shows the basic dashboard.

```bash
mkdir -p /tmp/zeo-demo
cd /tmp/zeo-demo
git init
git branch -m main
zeo init
git add .gitignore CLAUDE.md claude-md governance intake
git commit -m "initialize zeo corpus"
zeo intake "add a health-check endpoint to the demo service"
zeo
zeo triage
```

What just happened:

1. `zeo init` created the minimum files that make this directory a ZEO corpus.
2. `zeo intake ...` saved your idea as a small Markdown file under `intake/`.
3. `zeo` printed the orientation dashboard.
4. `zeo triage` showed whether anything needs a decision, a successor, or cleanup.

Next: follow the full [Getting started guide](docs/getting-started.md).

## The beginner path

Read these in order:

1. [Getting started](docs/getting-started.md) — copy/paste setup and first useful commands.
2. [Mental model and glossary](docs/mental-model.md) — corpus, SOW, ruling, stream, seat, session.
3. [Tutorial](docs/tutorial.md) — convert one raw idea into a grounded SOW.
4. [Codex swap guide](docs/codex-swap.md) — if you want Codex Master/Sparring/Stream seats.
5. [Contributing](CONTRIBUTING.md) — if you want to change `zero-employee` itself.

## Common commands

| Command | Use it when you want to... |
| --- | --- |
| `zeo` | See where you are and what the tool thinks you should do next. |
| `zeo init` | Turn the current git repo into a ZEO corpus. |
| `zeo intake "..."` | Capture a raw idea without writing YAML. |
| `zeo new` | Start an intake, SOW, or project from a guided menu. |
| `zeo work` | List governed work that can be continued. |
| `zeo next` | Ask for the highest-priority next action. |
| `zeo triage` | Show the operator worklist: blocked items, open questions, handoffs. |
| `zeo board` | Regenerate local `STATE.md` from corpus files. |
| `zeo sow new ...` | Create a schema-valid Statement of Work. |
| `zeo doctor PATH` | Explain what is wrong with one SOW or changed files. |
| `zeo hooks install` | Install the corpus hooks generated by the current runtime. |
| `zeo help --all` | Show the full command reference for the installed version. |

## Minimal workflow

For a solo developer:

```bash
zeo intake "describe the problem in plain English"
zeo intake mission intake/CREATED-FILE.md
# investigate the real repo, then follow docs/tutorial.md to propose and promote
zeo triage
```

For an agent-assisted team:

```bash
zeo orient --json
git checkout -b master/demo-20260824
zeo session start --id master-demo-20260824 --master master-demo-1 --branch master/demo-20260824
zeo session status --id master-demo-20260824
```

To launch live Codex seats, use the guarded launcher so each session starts with
the right relay address and GitHub identity instead of inheriting the wrong
shell:

```bash
zeo seat launch master --instance master-zeroemployee-1 --exec codex
zeo seat launch sparring --instance sparring-zeroemployee-1 --exec codex
```

The first workflow is the one to learn first. The second is for teams already
running multiple agent seats and branches.

## Automatic GitHub delivery

APP-V0 is the least-privilege GitHub App path for publishing ZEO's exact-head
checks and merging an already-authorized pull request. It is not a reviewer and
does not create authority. The private key stays in macOS Keychain, and a
failed or unknown predicate refuses the merge.

Start with the readable checklist:

```bash
make app-v0-help
```

Then follow [Run APP-V0 GitHub delivery safely](docs/github-app-delivery.md).
The guide separates what works today from `APP-LIVE0`, the remaining daemon
wiring that will discover candidates and generate delivery transactions
without Operator relay. Do not hand-author a delivery transaction and do not
enable the App-owned required checks before the sacrificial canary is
independently certified.

## Repository layout after `zeo init`

```text
my-org/
├── claude-md/CLAUDE.md       # corpus marker and imported doctrine entrypoint
├── governance/GOVERNANCE.md  # tool-neutral governance starter
├── intake/                   # raw ideas live here first
├── projects/                 # SOWs grouped by project and stream
├── ruling/                   # durable decisions
└── .zeo/                     # local runtime state, ignored by git
```

Generated board files such as `STATE.md` and `stream-index.md` are local views.
They are intentionally ignored by git.

## Developing the runtime

Use the Go toolchain pinned in `go.mod`. The app uses Swift and its qualified
macOS SDK. Clone the repository and prepare the locked modules and tracked hooks:

```bash
git clone https://github.com/zeroemployeeorg/zero-employee.git
cd zero-employee
make setup
```

`make verify` runs the project registry, Go formatting and static analysis,
race-enabled tests, release-fragment validation, host-safety source inspection,
and the complete retired-language source/artifact scan. Run candidate builds and
behavioral gates only in an approved isolated worker. Repository hooks perform
static index checks and refuse direct pushes; the trusted publisher requires
proof bound to the exact committed SHA. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Documentation

- [Getting started](docs/getting-started.md)
- [Mental model and glossary](docs/mental-model.md)
- [Tutorial](docs/tutorial.md)
- [Seat identities](docs/seats.md)
- [Codex swap guide](docs/codex-swap.md)
- [APP-V0 GitHub delivery](docs/github-app-delivery.md)
- [Release process](docs/releasing.md)
- [Non-goals](docs/non-goals/README.md)
- [Changelog](CHANGELOG.md)

## License

MIT. See [LICENSE](LICENSE).
