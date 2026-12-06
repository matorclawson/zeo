# Fixed first public RSS worker

This source is not installed or qualified. It implements Runtime's side of the
agreed `run_public(config_path, expected_config_sha256, plan, deadline_epoch)`
entry. It is a one-shot worker, not a daemon, scheduler or independent authority.

An adopted Runtime original controller dispatches `zeo-public-rss-worker` with
private, independently pinned `--config` and `--request` files and their
`--config-sha256` / `--request-sha256` values. Request data cannot choose a Python
program, module, argv, provider, inventory or production path. Only the first
MachineLearning/new feed is enabled, for profrod.ai/reference. The frozen query
context is 251 UTF-8 bytes including exactly one trailing LF; its digest is 3483ae20849a3502a67e9916ac8c10236df2fdf110b9977054f9cfbb9b6f9133.

The worker config schema is `runtime.public-rss-worker/v1`: package_root,
entry, native_closure, adoption, source_binding and journal_root. Artifacts are
existing canonical path/SHA256 pairs. Config, adoption, native manifest and the
existing thirteen-field Source binding are private owner files. Missing files
refuse before any Python import, process, reservation or RAW initialization.
The installed owner's adoption record is separate from the producer's self
checks: it binds the exact package, source manifest, owner executable, native closure,
Source binding and actual qualification/review references. Runtime's receiving
owner must issue that record from genuine exact-head evidence; this program
cannot manufacture qualification, installation or inventory completeness.

The complete Source Python manifest is re-read, including undeclared-path and
symlink refusal. Native/other package files must belong to the independently
qualified native closure. Bytecode is refused and Python writes no bytecode.
The existing RAW root's identity/format and the exact issuer policy are checked.
The current adopted provider inventory must exist, remain unexpired and bind
this exact writer; an empty process list is never used to create it. The worker
does not initialize a new RAW root, change a spent attempt or clear UNKNOWN.

Production execution additionally requires a non-root worker and a versioned,
root-controlled installation of the entry, both source namespaces and every
native-closure artifact (including interpreter/stdlib). Every artifact and
ancestor must be root-owned, without group/world write permission, and the
worker's real/effective UID must match and have no write access, including ACL
grants. Canonical paths cannot contain symlinks. Same-UID private or read-only
files beneath a writable parent refuse before an original starts. The trusted
installer must never replace a version in place; updates install a new version
and independently bind new private config/adoption pins. This closes the
ordinary worker-UID checked-path/exec replacement window; it does not defend
against the trusted root installer changing its own protected installation.

The request schema is `runtime.public-rss-request/v1`: operation, original_t0,
original_deadline and the existing typed Zeofetch plan. First T0/E are immutable,
at most sixty seconds apart; no deadline is renewed after hashing or import.
An exclusive fsynced operation journal is committed before dispatch. A complete
stdin permit is sent only after the child PID record is synced. An existing
operation is inspect-only. No automatic retry or fresh operation is minted.
Plan timestamps have bounded text and the complete permit is capped at16KiB.
Permit delivery runs alongside cancellation and child reaping; a no-reader or
failed pipe leaves the original UNKNOWN, closes the pipe and kills/reaps the
child rather than waiting for a synchronous write past the deadline.

The pinned Source-owned executable receives only `--runtime-public-job-v1
--deadline-epoch ORIGINAL_E` and a bounded stdin permit with schema
`zeofetch.runtime-public-job/v1`, package_root, config_path, config_sha256, plan
and deadline_epoch. That owner executable must bind the existing fixed run_public
API, wait for the complete permit before acquisition, isolate its package imports
and enforce original E independently of parent liveness. Runtime does not embed
or dispatch an interpreter. No concrete Source executable or adoption is claimed
by this new protocol; those are explicit receiving prerequisites. The minimal
environment contains no provider credentials. Go also stops/reaps the child
before E with a small receipt reserve. Output is bounded; uncertainty is retained.

The child deliberately inherits the original Runtime controller's process group.
The caller MUST independently drain that whole group and retain its original
terminal before consuming work, including descendants or a failed Go worker.
This worker's `child_reaped` flag is not a whole-group drain receipt. There is
no production controller/admission installation provided by this source.

A valid producer return is private retained data and its digest. The result is
`producer_returned_unaccepted_requires_group_drain`, always admission_granted
false. Actual SourceState/currentguard/EvidenceReader, six-group rights and
inventory, truthful atom/rss2 identity, DT current Subject/original/admission
and installation remain separate owned obligations. The permitted DT owner
configuration must inject RedditRSSPolicyBinding into both existing receiving
ports after exact installed-package verification. Nothing here invents final22
fields, bypasses a provider refusal, or grants use/retention/content rights.

Native and whole-source qualification, review and trusted publication are still
required by AGENTS.md. Fixtures use synthetic private roots and no provider IO.
Do not import or execute a candidate package on the custody host to test this.

The distribution policy is an owner-built, separately qualified one-shot for
`darwin/arm64`. It is excluded from `darwinNames`, the general installer,
services and default release payloads. Every versioned deployment requires its
own exact native qualification on the receiving target, including the actual
interpreter and native closure. ENG source qualification does not qualify the
Mini deployment or imply another GOOS/GOARCH is supported. Root-controlled
installation and private owner configuration/adoption remain separate actions.
