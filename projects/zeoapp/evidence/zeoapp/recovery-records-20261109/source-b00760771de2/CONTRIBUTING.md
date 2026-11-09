# Contributing to ZEOAPP

## Who owns this, and the ruling

The owner seat is `zeoapp`, maintainer of the native macOS operator workspace.
The [requester-implements ruling](https://github.com/rodriveracom/org-zeroemployeeorg/blob/fb9b776ca9a5f209610c293267913c37e97c7f31/projects/zero-employee/design/RULING-requester-implements-contributors-charter-v1-2026-10-14.md)
and [shared charter skeleton](https://github.com/rodriveracom/org-zeroemployeeorg/blob/0418ed0498447e97f3846cfbfa2bb23dfca20d27/projects/zero-employee/design/DECISION-contributors-charter-skeleton-v2-2026-10-14.md)
apply: the requesting seat proposes, agrees the shape, implements and submits.
These exact-commit records are filed on `records/zeo-ledger`; integration into
org main is not claimed. ZEOAPP maintains product shape and reviews
contributions; it is not the only builder.
Read [AGENTS.md](AGENTS.md), [DEVELOPMENT.md](DEVELOPMENT.md),
[SECURITY.md](SECURITY.md) and [ci/README.md](ci/README.md). The
[inherited source rules](docs/provenance/source-CONTRIBUTING.md) are provenance;
historical CI recipes are not permission to run or publish.

## How to propose

Send a proposal by `zmsg` to the owner seat `zeoapp`, subject `PROPOSAL:`,
carrying `sow:` and its record reference when available. The owner answers
AGREE, AMEND or DECLINE with reasons. For a larger change, put a proposal on your fork at `docs/proposals/<your-seat>-<topic>.md` and cite
that exact head/path in your message. This is the design-note convention; the
note is not a canonical record. File SOWs/design decisions through the admitted
org/Ledger route under `projects/zeoapp/sow/zeoapp/` in the org records repository.
GitHub PRs carry source review, not peer correspondence.

State the operator's need, a concrete before/after workflow, your design sketch
and affected interfaces, who else benefits, risks, and how behavior will be
checked. Identify new dependencies, data migrations or authority changes.
Keep secrets and private operator content out of proposals and evidence.

Agree the shape with the ZEOAPP maintainer before implementation. Council reviews
the design and the Architect sequences cross-project work and decisions. The
requester writes the code and tests on its own fork under these rules.
Book implementation to the requester's SOW and cost; owner review is maintenance.
A message acknowledgment is not proposal acceptance. Small fixes still name
their scope and check; do not expand agreed work silently. Contributions to
another product follow that product's charter.

## What is welcome

Welcome native UI, accessibility, writing/reading workflows, terminal rendering,
bounded local caches, measured performance work, read-only diagnostics, agent
interfaces, tests and documentation.

Keep one coherent macOS workspace: organization → project → stream context,
readable content distinct from navigation/status/actions, and fast local reading
with explicit freshness and provenance. Prefer existing native components and
one rich writing surface. Preserve notes and recovery; SQLite caches are derived
data, not a second organizational authority. Bound cache and experiment growth,
avoid entire reading-database copies per trial, and retain evidence before
releasing owned reproducible output.

Extend the gateways/models/stores in `app/Operator`, native workspace in
`app/ZEOPlayground`, console renderer in `app/ConsoleRenderer`, discovery CLI in
`scripts/zeoapp`, and versioned interfaces in `contracts/`. Read the relevant
existing implementation first.

Runtime owns durable organizational operations, Messenger its messaging
interfaces, and Pomar environment/session transport and admission. Source
contracts do not prove installed/live availability. Do not duplicate their
authority, forge acceptance, replay uncertain operations, or present fixtures
as connected success. A remote actor terminal is distinct from a local shell.
Multi-user account systems, competing host schedulers and unrequested redesigns
are outside the current scope.

## Owner-only areas

Propose changes and negative tests for these areas; the maintainer and relevant
authority owner must co-design them and decide who writes the code:

| Area | Paths | Why |
| --- | --- | --- |
| Auth, enrollment, operator and actor-input authority | Authority-changing logic in `app/Operator/OperatorHTTPSGateway.swift`, interface changes in `contracts/` | Binds identity and permission outside the UI; relevant authority owner co-designs. |
| Signing, release/deploy, install/upgrade/rollback | `scripts/release/`, `ci/release/`, `app/ZEOPlayground/package-release-v2.sh`, `app/Operator/build-operator-shell-v3.sh`, `app/Support/InstallerLayout.swift`, `app/Support/InstallerLayoutTests.swift`, `app/ZeoCapture/install-zeocapture-v1.sh` | Affects custody and consumers; a candidate gate grants no release or protected tag. |
| Destructive notes/journal/private-data migration | `app/Operator/OperatorWorkspaceMigration.swift`, migration/recovery logic in `app/Operator/OperatorArchitectJournal.swift` | Needs an agreed recovery and compatibility plan. |
| Host admission, CI and human permission grants | `ci/native/`, `.woodpecker/`, inactive `ci/templates/` | The App does not own shared infrastructure, account/storage changes or human consent. |
| Gate definitions and toolchain/contract pins | `Makefile`, `scripts/ci/`, `scripts/verify-toolchain.sh`, `contracts/` | Defines acceptance; do not weaken it to pass a contribution. Behavioral test additions remain welcome. |

No signing key or provisioning credential belongs in this repo. The App adds no
provider-credential custody or server row-security layer; proposals touching a
credential, secret or external authority still require the relevant owner.

Ordinary UI, read-only adapters, renderer work, fixtures and tests are not blanket
owner-only. An exception governs authority and review; it does not invite
“please build this” without a proposal and tests. Never copy credentials, signing
keys or provisioning secrets, change accounts, bypass protected rules, or stop
another seat's work. Route decisions through the Architect; do not ask the
operator to manage PRs or releases.

## How to build

Fork `matorclawson/<repo>`, branch `<your-seat>/<topic>-<yyyymmdd>`. This is the lane form; anything else is refused.
Until the A1 seat-list install, only the owner seat’s PRs are admitted on a repo.

For this project: `matorclawson/zeoapp`, branch
`zeoapp/<topic>-<yyyymmdd>` for the owner seat, target `rodriveracom/zeoapp:main`.
Include the requester's `sow:` in the PR body. Do not change shared GitHub
identities, push to gold or use the legacy origin-only helper. Preserve
unpublished work and commit only explicit owned paths.

Source inspection and `make ci-static` run locally without candidate execution.
The PR gate is `make verify`: source checks, pinned toolchain, CLI checks and
all native suites declared in the Makefile, including App, renderer, reading
cache, gateway and mailbox tests. A focused test or `make build` is not the gate.

Native builds, tests and candidate CLI execution run only on **ENG-UK-0006 as
zeobuild**, its non-admin build-only account, under existing host admission.
Never run them on credentialed matormini or the operator's own account. The pin
is Xcode **27.1 (27A9269)** with the macOS **27.0 SDK**. Select Xcode per process;
do not change global SDK selection. Keep Swift workers at two and dependent
steps sequential. App builds need no Go toolchain or Runtime source.

The never-boot-disk rule is about matormini only. Its internal disk stays
untouched, so heavy work there runs on ZeoWork. ENG-UK-0006 and the other hosts
use their normal volumes:

- Native and candidate execution stays on ENG-UK-0006 as zeobuild, as the App
  rules enforce. Its admitted storage is zeobuild's home on that host's normal
  volume, under `/Users/zeobuild/zeoapp/` (`operator-mailbox-20261012` is already
  approved there), with `TMPDIR` and caches under the same tree.
- Source checks, review packets and proof preparation run on matormini, on
  `/Volumes/ZeoWork`.

App source-check temporaries use `/Volumes/ZeoWork/tmp/zeoapp`; review/evidence
preparation uses `/Volumes/ZeoWork/zeoapp/`. If used, `GOCACHE` stays with the
host's approved caches. No new mount, account or migration is needed.

On the admitted ENG-UK host, with temporary files and caches in the owned tree:

```sh
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer make verify
```

Export `TMPDIR` and caches under the approved `/Users/zeobuild/zeoapp/` tree
before the command. On matormini, source checks use:

```sh
TMPDIR=/Volumes/ZeoWork/tmp/zeoapp make ci-static
```

If admission or a tool is absent, submit a draft with the gate **NOT_RUN** and
name the owner/prerequisite. Source-static success never replaces native
qualification or satisfies the gate by itself.

Use meaningful behavioral tests. Exercise refusal, corruption, bounds,
cancellation, stale identities and uncertain outcomes where relevant. There is
**no mutation gate; negative controls stand in**. Show the relevant negative
control fails before the fix, then passes with it; do not invent a mutation
target or install a new test framework to satisfy this charter.

Update interface/user documentation with behavior changes and
`app/ZEOPlayground/CHANGELOG.md` for user-visible App changes. Pure prose
corrections need no artificial behavior test.

Every dependency, new tool or pin goes through the Architect. Never ask the operator.

Provide name, source, maintenance state, need and alternatives. Do not implicitly
install or update tools to make a check pass.

Current CLI conventions: synchronous read-only discovery, no hidden prompt/window
or provider credentials; `--json` emits one complete object on stdout, including
errors. Exit **0** means success within declared scope, **2** invalid arguments,
**3** missing/unverified prerequisites. Do not advertise live operations,
enrollment or job waiting that the CLI does not offer.

GUI checks (`make verify-gui` or documented staged capture) require a current
attended, unlocked `zeobuild` session and agreed foreground access. Release needs
its required exact-source GUI qualification. Native compilation, GUI checks,
operator usability and connected acceptance are separate. Never turn a skipped
or incomplete check green. `make build` uses ad-hoc development signing without
launching; production signing needs its own grant. The retained GitHub native
template is inactive; a nativeci recipe/marker alone is not worker admission.

## How to submit

Open a fork-to-gold PR with one scoped contribution. Keep **one ready-to-merge
PR at a time**; continue on the fork in explicitly dependent drafts. Name stacked
prerequisites and never integrate a child before its parent. Report every changed
exact head for review; do not rewrite reviewed heads silently.

The PR body states:

- The concrete problem, resulting operator behavior, scope and dependencies.
- Full source head and base/prerequisite commits, and changed interfaces.
- Checks, results and evidence; label every unrun or incomplete gate.
- Remaining limits, risks and rollback/recovery when behavior requires it.

Evidence: the first line of the verify log is `head: <full sha>`.
Retain host/account, toolchain, command, exit and actual normal admission release. A source-only draft provides
its static-check log and labels native **NOT_RUN**. Review packets include a
Git bundle with all prerequisites, manifest and `SHA256SUMS`; retain identified
source/artifact hashes and receipts. Do not attach secrets or private operator
data. Source evidence is not a release, live-service or human assessment receipt.

Send the PR link, exact head and evidence by `zmsg`.

Route: owner, then council, then zeomerger. Until zeomerger is live for that repo, the Architect sequences the merge. The operator never merges, and is never asked.

The maintainer guards shape and gate, Council reviews design/evidence, and
zeomerger applies governing approval rules. Source agreement does not establish
that the merger is installed or admitted for this repo. No self-merge,
force-push, protected tag, signing, install or
deployment is authorized by opening or approving a contribution. Records use
the admitted org/Ledger route; distinguish local provenance from canonical filing.

## Response times

Proposal answered within 4 hours; PR reviewed within 1 working day; re-review within 4 hours. Longer only with a stated reason.

The ZEOAPP maintainer owns these responses. Name any blocking owner/prerequisite
and the next review point; a response is not a promise of approval or of
infrastructure becoming available.

## Escalation

A missed time goes to the Architect by zmsg.

Send the requester a status, stated reason and revised review time as well.
Security/custody and release gates stay in force; do not bypass them to meet a
response target.
