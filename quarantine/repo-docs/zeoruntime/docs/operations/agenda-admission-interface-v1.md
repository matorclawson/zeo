# Agenda qualification interface proposal

sow: zeo-rt-SOW-715 rev84

This first source increment implements three of the seven pure contracts allocated
by Runtime's exact16 partition dcef2d99. Agenda is the contributor; Runtime owns
architecture, receiving, trusted execution and integration. Nothing here starts
a process, reads a host file, provisions a template, fetches a tool, authenticates
a caller, signs a receipt or selects capacity. No CLI or service is installed.

`Validate` means deterministic structural consistency of supplied data. It is
not evidence that a descriptor's claims are true. Passing synthetic pins in both
arguments can only prove their consistency, never actual isolation or admission.

## Implemented proposal

- `ValidateProvider(ProviderSpec, ProviderRequirements)` requires a supported
  platform/kind and exact host, immutable source and custody-descriptor joins,
  known nonduplicated capabilities, and every explicitly required capability.
  Missing evidence pins or unavailable capabilities refuse. Requirements must
  come from the owning receiver; matching caller assertions confer no authority.
- `ValidateTemplate(TemplateSpec, ProviderSpec)` joins the provider/source/ABI,
  requires immutable image and manifest digests, disjoint bounded relative mount
  layouts, readonly inputs, writable outputs, no network and a closed unique
  format/focused/full phase list. Flags do not install mounts or a firewall.
- `ValidateToolClosure(ToolClosure, TemplateSpec)` binds the template manifest,
  image and ABI, exact Go1.27.0, both unchanged module-lock digests, and one
  positive-size pinned Go, gofmt, C compiler, linker and SDK input. It refuses
  missing/unknown/duplicate tools, traversal, overflowing byte totals or network
  resolution. It does not resolve or measure any tool or establish offline fit.

Platform variants are descriptor vocabulary, not adopted providers: Darwin arm64
and Linux arm64/amd64. No implicit current-host fallback exists. Image/SDK/tool
contents, protected trust anchors, custody signatures, current principal and
allowed operations still require Runtime's real independently accepted bindings.
Existing nativeci signed actual-evidence verification remains separate. A
lifecycle production actor capsule is not the Agenda qualification worker.

Pure tests use inert fixture hosts, repository pins and SHA strings. Six original
top-level cases were authored before implementation. Two additional case-alias
regressions were authored for Root finding AGENDA84-DARWIN-CASE-ALIAS-1: input/output
duplicates and ancestor aliases and tool-name uniqueness use conservative ASCII
casefolding on unproved filesystem modes, preserving original spelling.
They are NOT_RUN: no formatter, parser, compiler, race or full gate has executed
in this authoring session. The files remain unqualified until actual admitted
source checks. No fixture receipt transfers to a production backend.

## Remaining four contracts

Policy, caller, result and artifact/handoff source files are allocated but not
implemented in this increment. In particular, no positive deadline/resource
policy, one-use trusted caller/FD, complete original-specific result/drain proof
or protected artifact ingress/publisher is created by the three models above.
Those contracts retain Root's received exact16 requirements; later source must
stay in the allocated files and cannot invent an executable fallback.

The new descriptor fields are proposal Go types, not installed machine-output
schemas. Preserve go.mod/go.sum and unrelated files. Documentation of candidate
limits or capability flags cannot grant financial allowance, execution capacity,
operator privileges, credential access or a live schedule.

## Qualification and receiving

Root receives this source proposal and supplies actual execution-route inputs.
Current repository AGENTS takes precedence for ordinary-lane versus optional
isolated-worker rules; rev84 grants text authoring and no candidate execution by
itself. Resolve the actual applicable venue through Runtime, respecting explicit
seat instructions and recorded access refusals. Do not use author-Mac candidate
checks, a borrowed actor, source forwarding around a refusal or disabled hooks
as a substitute.

The installed pre-commit hook requires staged Go to be checked by installed
gofmt. It remains intact; no unqualified commit may bypass it to manufacture a
remote source reference. First return formatter changes, freeze resulting H/tree
and DIRTY0, then changed-package race and unchanged full make verify plus actual
required make verify-publish/RELEASE_BASE. Retain all original logs, terminal EXIT,
HEAD before/after, host and digests. Independent review, Council where required,
normal publication and integration follow; no new PR opens before full green.

Agenda application restore/snapshot source2c7 is separate. A source proposal does
not qualify real backup/restore, sender/node binding, recurrence, live reminders
or the seven-day consumer pilot. Friday19Z installation participation requires
an actual Council-passed install packet byFriday16Z; source readiness alone is
not that packet and cannot silently move the sitting.
