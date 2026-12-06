# Console action identity — 2026-09-07

Status: IMPLEMENTATION UNDER TEST. Continues operator-console-launch-20260907.md;
full TMUX-ID-A restoration acceptance and legacy cutover remain open.

The runtime installs private per-console git and gh entry points before provider
exec. Each invocation requires an activated live provider ancestor, the recorded
spec/profile and the assigned checkout. Branch and filesystem identities remain
fixed while normal edits and commits may change HEAD and status. Spec v2 pins a
separate digest of repository and worktree remote configuration. Remote mutation
requires explicit replanning; automatic upstream configuration from a normal push
does not change that remote digest. Earlier v1 specs are refused, not upgraded by
inference. Existing providers are never stopped by a failed tool check.

Every invocation reconstructs its environment from the verified profile. Network
Git and gh operations refresh actual API and SSH account observations, then repeat
local checks before executing the pinned tool. HTTPS Git uses the explicitly
selected gh credential helper; a separate real transport test is still required.
The entry point rejects global Git -c/-C/config-env and alternate worktree selectors,
auth overrides, arbitrary aliases, different command-line remotes, force push,
branch/worktree mutation, hook bypass and author override. Fetch/push address the
pinned origin with explicit refs. Commit amend requires reset-author. Git signing
configuration has no approved profile contract yet and refuses when enabled; this
is not a claim of signed commits. Existing project hooks remain enabled.

This is a cooperative action boundary for ordinary tool calls, not a sandbox.
A same-UID process can invoke another executable by absolute path, rewrite its own
files or credentials, or alter shell configuration. The runtime does not claim
those paths are contained or that authenticated tools confer organizational
permission. Seat authority, repository permission and approval remain separate.
Private entry points preserve access to the installed toolchain for normal work;
pinning every development tool is outside this identity increment.

The live fixture now runs a compiled disposable console probe, checks actual Git
author identity and a commit through the entry point, and attempts a command-scope
identity override that must fail. It also checks that activation nonce and inherited
token variables did not reach the provider. Real coding-provider, GitHub transport,
launchd context and the full crash/cutover matrix remain separately required.
