# Host rebuild plan

Draft, 20 November 2026. No host installation or service change has run.
Authority: the operator's 19 November disaster-recovery direction and its
23:30/00:08 corrections. Plan target: 20 November 18:00Z.

The deliverable is one reviewed entry point restoring host configuration from
released, pinned definitions. A missing drive or lost login session must not
require rediscovering services from a maintainer's working tree. This document
is the plan, not an implemented installer or a rehearsed recovery claim.

## Inputs and retained owners

- Runtime owns the canonical committed chart and seat lifecycle commands.
  Consume its adopted versioned schema; do not create another chart or seat
  launcher. Runtime and its seat contributor own `seat up/down` and `org up/down`.
- Component owners supply release versions, executable digests, service entry
  points, account requirements, state locations, health probes and recovery
  contracts. Record absent contracts as blockers, never executable guesses.
- Rescue owns drive recovery and restore drills. The operator's correction
  requires code and evidence definitions in Git remotes; Storage Box is for
  SA_Media, not an invented additional whole-drive snapshot scheme.
- Distribution maintains the host release manifest and composition. The merger
  cuts/promotes release bytes; the installer consumes them without rebuilding.
- Credential owners restore credentials privately through their adopted route.
  Host manifests carry references and public trust pins, never secret values.

## Host manifest and transaction

The proposed host manifest binds an exact schema/version, host OS/architecture,
release artifacts and hashes, committed chart revision, service definitions,
accounts, state schema/restore references, current and previous manifest, and
bounded health checks. The current repository has no implemented host-manifest
schema or executor. Derive it from the adopted component contracts before code.

The future single command must perform these phases in order:

1. Read-only plan: verify manifest provenance, supported host, artifact closure,
   prerequisites, current accounts/labels/state and restore references. Refuse
   unrecognized ownership, conflicting state or missing required artifacts.
2. Stage: obtain released bytes, verify digests and prepare immutable files with
   the specified permissions. Do not execute source checkouts or compile on
   the restored Mac. Re-entry must recognize an already completed exact stage.
3. Apply the reviewed bounded privileged portion: install only owned service
   definitions and account bindings. Keep credential contents out of outputs.
   Do not rewrite another component's account or service without its contract.
4. Start and probe services in declared dependency order, with no builder
   session or interactive screen login required for background services.
   Appropriate launchd system/user domains must be owner-qualified; merely
   copying a LaunchAgent is insufficient. Do not silently choose a GUI domain
   or assume a private key is usable before login.
5. Publish the active release manifest only after every required service probe
   succeeds. Emit durable per-phase receipts, actual host identities and
   bounded diagnostics, distinguishing failed, complete and unknown outcomes.
6. Recover failures with only proven compatible previous service/configuration
   preimages. Never overwrite accepted application writes with an old database.
   Unknown execution state requires reconciliation rather than a blind retry.

An unavailable service remains unavailable in the report. A successful plan,
file placement, process existence or development doctor cannot establish a
successful host restore.

## Accounts, names and migration

Our own deployed instance uses `ac.zeo.*`; open-source community defaults use
`org.zeroemployee.*`. The operator specifically identified the old merger,
operator and keycheck labels. The reviewed migration must stage the exact new
labels, confirm their declared health checks, then retire only those exact old
labels. It must not unload the old labels before replacement health is known.
The service owner must resolve any exclusivity conflict before authoring an
executable transaction; running two mutating services is not a migration plan.

Use the committed account contracts for one user per seat and one user per
hosted app. Rescue prepares account creation; the relevant owners qualify
service access and Runtime integrates seats. No numeric UID assignment or
credential copying is invented by this plan.

## Acceptance and drill

First qualify the exact implementation on its admitted venue and supported OS.
Linux compilation/tests remain on production-03/04 through zeoconnect. Mac host
service acceptance requires the operator's reviewed, exact script and venue;
Linux source tests do not prove launchd or login-independent macOS behavior.

For the initial timed drill: restore configuration from remote Git/released
artifacts, restart the host, verify required background services before any
screen login, bring one declared seat online, prove mail send/receive, perform
an owned application health/readback probe, then stop/restart that seat through
Runtime's lifecycle. Record each duration and full result. A missing required
probe fails the drill. Establish the monthly rehearsal from those owner routes;
this plan does not install a timer or change launchd.

## What remains before implementation

Current chart/adopted schema and Runtime lifecycle release; full host service
inventory with startup domains and login/key dependencies; qualified release
artifacts; component health/restore contracts; current machine account and
service preimages; reader-cleared migration transaction and operator venue.
Mailbox connectivity is currently unavailable, so owner handoff and existing
job state cannot yet be reconciled. No implemented-command or usable-date claim
is justified until these inputs and the end-to-end drill are returned.
