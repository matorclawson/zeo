# Operator mandate: the zeo-maintainer seat and the ZEO distribution

**Received:** 2026-11-17 about 19:05Z, from the operator, through the Architect. **Status:** binding charter text for zeo-maintainer-SOW-01. Preserved verbatim below; nothing here is paraphrased.

---

Architect,

We are establishing a dedicated seat named **`zeo-maintainer`**, responsible for turning our existing ZEO components into a coherent, publicly distributable open-source product.

The flagship repository will be **`zeroemployeeorg/zeo`**.

This is an implementation mandate. The required outcome is a working, installable, maintainable release—not only a proposal, a collection of links, or installation instructions that require the operator to assemble the system manually.

Create the formal SOW using the organization’s current authoritative format. Preserve the requirements below, assign permanent work identifiers through the existing mechanism, and track implementation and verification separately.

## 1. Strategic objective

ZEO will provide infrastructure for persistent agent organizations, with particular focus on **ML research teams, small frontier research labs, and neolabs**.

Users must be able to install ZEO, create their own organization, configure model access, and have agents perform meaningful work under explicit budgets, permissions, and human oversight.

The same platform must support:

- Our own ZEO development organization.
- A separate Prof Rod organization.
- A separate organization for configured Rasa work.
- Independent organizations created by external adopters.
- Disposable organizations used for experiments.

These organizations must use released software without depending on our private infrastructure or personal machine configuration.

Our public release must also establish the foundation for:

1. **Research conducted using ZEO:** implementing and reproducing ML publications, running experiments and ablations, and producing inspectable evidence.
2. **Research conducted on ZEO:** comparing organizational policies, communication structures, planning methods, memory mechanisms, and resource allocation.

Do not reduce this mission to a generic agent chat interface.

## 2. Decisions established by the operator

Treat these as requirements:

| Area | Decision |
|---|---|
| Dedicated seat | `zeo-maintainer` |
| Flagship repository | `zeroemployeeorg/zeo` |
| Repository direction | ZEO repositories are to become public and move back under `zeroemployeeorg` |
| Supported execution platform | Linux |
| Public installation | One entry point that installs and configures the complete required system |
| Docker | Must not be a prerequisite for the supported installation |
| Mac hosts | May provide Linux guests through Apple’s Virtualization framework |
| Existing environment infrastructure | Reuse and extend Pomar where appropriate |
| Product experience | One coherent distribution, with coordinated releases and lifecycle management |
| Isolation | Enforced boundaries between organizations and seats |
| Evidence | Completion requires reproducible verification |

Linux is the common execution platform regardless of whether it runs on a physical Linux machine, an existing VPS, or a Linux VM hosted on a Mac.

Existing implementation languages may remain where appropriate. A language change must solve a demonstrated problem and be justified separately.

A monorepo migration is not required. Preserve useful component boundaries while delivering one integrated product.

## 3. Mandate of the `zeo` seat

The `zeo` seat owns the **whole-product release and adoption experience**.

It is accountable for:

- The flagship repository.
- The supported platform specification.
- Distribution assembly and release manifests.
- Installation and onboarding.
- Cross-component integration.
- Release-level acceptance tests.
- Upgrade, backup, restore, and uninstall workflows.
- Public documentation and contributor onboarding.
- Public release artifacts and release notes.
- Coordination of the component work required to make releases function.

Existing component seats retain responsibility for their components.

However, `zeo` must actively drive integration defects to resolution. It may not declare its work complete because each component owner reports passing local tests.

The Architect arbitrates ownership disputes, missing ownership, and incompatible contracts. Every release-blocking dependency must have an owner and tracked work item.

The `zeo` seat must remain dedicated to this mandate rather than becoming a general pool for unrelated tasks.

## 4. Begin with an evidence-backed inventory

Inspect the actual repositories, installed services, and deployment configurations.

Produce an inventory covering at least:

- Runtime.
- Architect.
- Messenger.
- Agenda.
- Controlling.
- Connect.
- App and its backend.
- Pomar.
- Connect and credential integrations.
- Recorder, evidence, and artifact facilities.
- Shared contracts and libraries.
- Other components discovered to be required.

For each component, record:

| Required field | Meaning |
|---|---|
| Repository and revision | Exact source inspected |
| Current owner | Responsible seat |
| Purpose | Actual implemented responsibility |
| Implementation | Languages, build tools, runtime dependencies |
| Platform assumptions | Linux, macOS, architecture, host-specific integrations |
| Execution model | Library, CLI, service, worker, scheduled job |
| State | Databases, files, ownership, migrations |
| Interfaces | APIs, events, contracts, authentication |
| Deployment | Current installation and service supervision |
| Dependencies | Other components and external services |
| Publication blockers | Private dependencies, embedded data, missing rights or licensing decisions |
| Release blockers | Missing functionality or unverified behavior |
| Evidence | Commands, paths, tests, or observations supporting the entry |

Explicitly identify hardcoded references to personal usernames, hostnames, paths, accounts, domains, organization IDs, and private services.

Mark unknowns as unknown. Do not infer capabilities from names, old plans, or documentation without implementation evidence.

## 5. Define the supported Linux platform

Select and document:

- The initial supported distribution and version.
- CPU architectures supported at launch.
- Minimum and recommended resources, supported by measurements.
- Required system facilities.
- Network requirements.
- Storage requirements.
- Privileged setup operations.
- Supported model and agent authentication flows.

Design for Linux ARM64 and AMD64. Publish support claims only for architectures that pass the required release tests.

The supported product must not depend on macOS Keychain, launchd, AppleScript, macOS filesystem conventions, or other macOS-only facilities inside its Linux execution environment.

Host-side Mac virtualization support may use platform-specific code. Keep that adapter separate from Linux product logic.

Document any existing workflows that remain macOS-specific and provide a migration or optional integration plan. Do not silently remove necessary functionality.

## 6. Define responsibilities between ZEO, Runtime, Pomar, and the OS

Inspect current contracts before finalizing these boundaries.

The intended separation is:

- **ZEO distribution:** assembles compatible components and manages installation and release lifecycle.
- **Runtime:** manages agent execution and organizational runtime responsibilities.
- **Pomar:** provides and manages execution environments through supported backends.
- **Linux service management:** starts and supervises operating-system services.
- **Architect:** coordinates organizational work.

Do not create duplicate schedulers, registries, credential stores, or environment managers without demonstrating why existing facilities cannot serve.

A repository does not automatically require a daemon. Choose process boundaries based on lifecycle, isolation, resource use, and failure behavior.

Maintain explicit versioned contracts between components.

## 7. Build the complete distribution

A ZEO release must identify an exact compatible combination of components.

The release manifest must record:

- Distribution version.
- Component versions and source revisions.
- Platform and architecture.
- Artifact checksums.
- Required runtime dependencies.
- Contract versions.
- Database schema and migration compatibility.
- Build provenance.
- Supported upgrade paths.
- Relevant agent-tool versions and compatibility constraints.

Normal installation must use built release artifacts. Do not require users to clone and compile all component repositories.

The flagship repository must contain the installer and distribution source, integration tests, documentation, examples, and the materials necessary to understand and reproduce release assembly.

Do not maintain manually copied component source trees that become divergent shadow repositories.

## 8. Deliver one installation entry point

On a clean supported Linux machine, the user must be able to begin installation through one documented entry point.

The installation must:

1. Detect compatibility and resources.
2. Explain required privileged changes.
3. Download and verify the selected release.
4. Install required dependencies through controlled, documented mechanisms.
5. Create service identities and protected state locations.
6. Configure component connectivity.
7. Install and start service definitions.
8. Run health and integration checks.
9. Present the onboarding interface or a clear remote-access method.
10. Report success only when the required system is usable.

It must handle partial installation, interruption, and reruns without duplicating organizations, corrupting state, or leaving unexplained changes.

Do not require the user to manually configure Messenger, Runtime, Architect, Agenda, Controlling, and App individually.

“One-click” allows necessary credentials and user choices. It does not allow manual infrastructure assembly.

A remote VPS installation must work without a desktop environment.

## 9. Provide onboarding that reaches useful work

Onboarding must guide the user through:

- Creating an organization.
- Configuring supported model or coding-agent access.
- Establishing budget and concurrency limits.
- Selecting or creating a workspace.
- Starting an initial project.
- Inspecting progress and results.
- Responding to an agent’s request for input.

Never assume our personal provider accounts, subscription arrangements, credentials, or private services are available.

Document the authentication modes actually tested. Do not claim that API-key support proves subscription-based agent authentication works, or vice versa.

Provide a modest, bounded introductory workflow with a verifiable deliverable. It must exercise genuine coordination and execution rather than merely displaying service health.

## 10. Support independent organization instances

Organization identity must be explicit throughout the system.

Each instance must have its own:

- Architect identity and continuity.
- Agent identities.
- Configuration.
- Workspaces.
- Messages.
- Projects and commitments.
- Credentials and access grants.
- Budgets and usage records.
- Memory and evidence.
- Persistent state.
- Backup and restore scope.

Shared binaries are acceptable. Implicitly shared authority or organizational state is not.

Support independent start, stop, inspection, backup, and removal.

The release design must explain whether different distribution versions can coexist on one host. If that is initially unsupported, enforce and document the limitation.

Prove isolation with two organizations running simultaneously. Include tests that attempt unauthorized cross-organization access.

## 11. Preserve seat isolation inside Linux

Do not equate seat count with VM count.

Support multiple seats inside a Linux environment with enforced identities, filesystem permissions, process controls, and resource limits.

Agent processes must not receive unrestricted host administration privileges by default.

Specify:

- Seat identity allocation.
- Workspace ownership.
- Credential access.
- Shared-resource access.
- Process and session ownership.
- CPU, memory, and process limits.
- Seat creation, suspension, recovery, and deletion.
- The mechanism for privileged operations.

Document the limits of shared-kernel isolation.

Use separate VMs where the workload or trust boundary requires stronger isolation. Avoid provisioning one VM per seat without a demonstrated need.

## 12. Integrate Pomar and the Mac-hosted Linux path

Inventory Pomar’s implemented capabilities before committing to a backend design.

Establish a tested route for:

- A Linux target on an existing VPS.
- A Linux guest hosted on an Apple Silicon Mac.
- Disposable execution environments for experiments.

For Mac-hosted Linux, verify:

- ARM64 guest compatibility.
- VM creation and provisioning.
- CPU and memory configuration.
- Networking and access.
- Disk persistence.
- Start, stop, and restart.
- Host reboot behavior.
- Logging and failure reporting.
- Backup and recovery.
- Resource contention under representative workloads.

Do not assume nested virtualization or GPU access.

A management VM and worker VM may be a useful topology, but validate the choice against actual resource consumption.

The immediate intended migration is to run Architect and ZEO workloads in Linux on the Mac mini. Preserve a recovery route onto Hetzner.

Do not migrate the entire live organization before a representative pilot passes.

## 13. Deliver lifecycle management

The product must support:

| Operation | Required behavior |
|---|---|
| Status | Show component and organization health with actionable failures |
| Start/stop | Respect dependencies and preserve state |
| Reboot | Recover required services and identify interrupted work |
| Upgrade | Check compatibility, preserve data, and apply coordinated migrations |
| Failed upgrade | Leave a diagnosable and recoverable state |
| Backup | Capture a consistent, documented recovery set |
| Restore | Recover onto a clean supported host |
| Diagnostics | Produce useful reports with secrets excluded |
| Uninstall | Remove installed services cleanly and explicitly handle retained data |

Do not promise rollback across irreversible schema migrations. Define when recovery requires restoring a backup.

For cross-component backups, specify how consistency is established. Copying live database and state files without a consistency mechanism is insufficient.

Cross-architecture recovery must be tested or explicitly limited. Do not assume that process checkpoints or tool sessions are portable between ARM64 and AMD64.

## 14. Establish the experimentation capability

Create a bounded implementation plan and deliver an initial end-to-end research workflow.

The experimentation capability must represent:

- Research question and hypothesis.
- Protocol and baselines.
- Workload and dataset identity.
- Source revisions and environment.
- Model and agent configuration.
- Seeds where applicable.
- Budgets and stopping rules.
- Runs and retries.
- Metrics and evaluation.
- Artifacts and provenance.
- Failures and human interventions.
- Conclusions linked to evidence.

Expose a researcher-friendly Python interface or integration path. Reuse established research tools where appropriate rather than rebuilding training frameworks or metric trackers.

Separate:

1. Distribution version.
2. Organization configuration.
3. Experimental treatment.
4. Workload and evaluator version.

For example, comparing GTD with another policy must be possible on the same software release. Do not confound a policy change with unrelated development changes.

Provide one small ML reproduction or experiment workflow and one organizational-policy comparison workflow. Record limitations honestly, including hosted-model variability and any barriers to exact replay.

Experimental instances must not inherit production credentials or external write permissions by accident.

## 15. Move and publish the repositories

Inventory every repository in the ZEO scope and propose the definitive destination mapping under `zeroemployeeorg`.

Include dependencies and auxiliary repositories required to build, run, test, or understand the public product.

Prepare and execute the transfers and public releases through the available authorized mechanisms. Report concrete blockers if platform permissions or ownership prevent execution.

Before changing visibility:

- Inspect tracked contents and history for secrets and private operational data.
- Remove publication blockers; rotate exposed credentials when required.
- Resolve private dependency links.
- Update module paths, package references, documentation, CI, and release automation.
- Record ownership and licence status of included code and assets.
- Identify the open-source licence decision needed where one is not already established.
- Verify the public system can build and run without private repository access.

Publishing source code does not include publishing organizational databases, customer or employer data, private messages, personal credentials, or live configuration.

Do not rewrite shared history casually. Where remediation requires history changes, specify the impact and coordinate recovery for existing clones.

The public flagship must clearly distinguish what is available, experimental, and planned.

## 16. Make external contribution practical

Provide:

- A clear product explanation.
- A working quickstart.
- An architecture overview.
- Supported platform and resource information.
- A contributor setup that works without our organization.
- Component ownership and issue-routing guidance.
- Contract-change and compatibility procedures.
- Release and support policies.
- A security-reporting route.
- Documented limitations.
- Public examples and reproducible acceptance workflows.

An external contributor must be able to start a development instance without obtaining our private state or credentials.

## 17. Required verification

A release candidate is not accepted until the following are demonstrated:

1. **Clean installation:** complete installation on a fresh supported Linux host.
2. **Useful execution:** a configured organization completes a verifiable project.
3. **No private dependency:** installation and operation succeed without access to our private repositories or infrastructure.
4. **Reboot recovery:** services restart and interrupted work is represented accurately.
5. **Component failure:** failures are surfaced and recovery does not silently duplicate work.
6. **Organization isolation:** two instances coexist without unauthorized state or credential access.
7. **Seat isolation:** worker identities cannot access another seat’s protected resources.
8. **Upgrade:** a supported previous release upgrades with state preserved.
9. **Restore:** a consistent backup restores onto another clean host.
10. **Mac guest:** the Linux release works inside the supported Mac virtualization path.
11. **Representative concurrency:** load testing distinguishes registered seats, idle sessions, and actively executing workloads.
12. **Research evidence:** an experiment exports a traceable result package.
13. **Uninstall:** removal behaves as documented.
14. **Public build:** an external-style checkout can reproduce the documented build and checks.

Use real model calls for at least the bounded end-to-end acceptance workflow. Deterministic fixtures are appropriate for routine regression tests but must not be presented as proof of live operation.

Record actual measurements. Do not declare that 50 active seats are supported based only on creating 50 identities.

## 18. Delivery sequence

Organize the work into these milestones:

**A. Inventory and ownership**

Produce the repository-backed inventory, dependency map, platform gaps, publication blockers, and assigned work.

**B. First complete Linux installation**

Deliver a release candidate that installs the necessary system and completes a bounded workflow on a clean Linux host.

**C. Lifecycle and isolation**

Prove reboot recovery, independent organizations, seat isolation, upgrade, backup, restore, and uninstall.

**D. Mac-hosted Linux pilot**

Run the same release through the supported Pomar/Mac path. Migrate representative seats before scaling.

**E. Research workflows**

Deliver the initial experimentation and publication-reproduction capabilities with traceable outputs.

**F. Public release**

Complete repository migration and publication, public installation tests, documentation, and release artifacts.

Prepare repository publication work in parallel where dependencies allow. Do not postpone discovering publication blockers until the end.

## 19. Reporting and accountability

For every requirement, track:

- Owner.
- Work identifier.
- Status.
- Implementation revision.
- Verification evidence.
- Known limitations.
- Remaining dependencies.

Use explicit states:

**Not started / In progress / Implemented / Verified / Blocked.**

“Implemented” does not mean “verified.” “Merged” does not mean “deployed.” “Services running” does not mean “the organization works.”

The final release report must include:

- The exact distribution and component revisions.
- Installation artifacts and public locations.
- Supported configurations.
- Acceptance-test results.
- Observed resource usage.
- Upgrade and recovery evidence.
- Repository migration status.
- Outstanding limitations.
- Every unfulfilled requirement and its reason.

Your first response should confirm creation of the `zeo` seat and SOW, identify the actual repositories inspected, and provide the initial work breakdown and blockers. Continue into implementation within this mandate; do not stop after returning a roadmap.

**The defining outcome is that someone outside our organization can install ZEO on a supported Linux environment, establish an independent agent organization, perform useful research work, and operate and recover the system without our personal assistance.**

And here is the repo ready for you to prepare: git@github.com:matorclawson/zeo.git
