---
sow: agent-provisioning-bundles
n: 1
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: ESCALATION
created: '2026-08-25'
updated: '2026-08-25'
genre: sow
done_when: 'Sparring rules on the provisioning-bundle design, and the successor implementation SOW can cite a decided boundary for passing .env and other runtime files to governed agents without leaking secrets or silently inventing local state.'
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: operator:Rod
---

# SOW-01: Governed agent provisioning bundles for env and runtime files

## Problem

DuckTyper exposed a product gap while proving the capability-census repair in a fresh
worktree. `make verify` required a repo-local `.env` file, and the immediate workaround was a
manual local symlink from the canonical DuckTyper `.env` into the integration worktree.

That workaround is operationally unsafe as a general model:

- it is invisible to a successor unless reported in chat;
- it does not scale to multiple files such as `.env`, provider config, media-root pointers,
  SSH/GitHub profile state, fixture files or tool-specific runtime directories;
- it forces junior users to know which hidden files to copy before launching an agent;
- it risks committing or echoing secret-bearing files if agents improvise; and
- it sits outside `zeo seat launch`, relay identity, session registry and close/GC semantics.

Zero Employee already owns seat identity, relay registration and guarded launch. It now needs
a governed provisioning surface for the local runtime files an agent needs in order to execute
the authorized work.

## Desired invariant

Launching a Master, Sparring or Worker never depends on undocumented local hand-copying of
`.env` or other runtime files. The launch/session record states exactly which provisioned
inputs were made available, how they were made available, what redaction policy protects
them, how they are excluded from git, and how they are cleaned up.

Provisioning must be explicit, auditable and fail-closed:

- no missing required provisioning input silently degrades into a half-seated agent;
- no agent is allowed to invent credential/profile/account bindings;
- no secret-bearing file is serialized into relay messages, SOWs, receipts or logs;
- no provisioned file is committed to git;
- no cleanup step deletes the canonical source file; and
- successor resume can reconstruct the runtime file setup without reading chat.

## Approach

This SOW holds for Sparring ruling on the design memo:

`projects/zero-employee/design/agent-provisioning-bundles-DESIGN-01-runtime-file-provisioning.md`

The current Master recommendation is Approach B from that design: add a first-class
`ProvisioningBundle` owned by Zero Employee and referenced by session/seat launch. The bundle
should describe local-only materialization of operator-owned inputs through safe modes such as
symlink, copy, mount/reference or environment-variable injection, with per-entry requiredness,
gitignore verification, digest/path recording where safe, redaction probes, and teardown.

This is not a request to store secrets in the org corpus or to make Zero Employee a secrets
manager. It is a request to make the handoff of already-authorized local runtime inputs explicit
and mechanically safe.

## Done when

Sparring signs, modifies or rejects the design boundary. If signed, a successor can file the
implementation SOW against `zeroemployeeorg/zero-employee` with executable acceptance tests for
guarded launch, provisioning failure, redaction, git exclusion, resume visibility and teardown.
