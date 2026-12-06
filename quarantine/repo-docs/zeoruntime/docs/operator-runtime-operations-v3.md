# Operating review corrections

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Continues [the operating runbook at its recorded source](https://github.com/rodriveracom/zero-employee/blob/a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8/docs/operator-runtime-operations-v2.md). These
corrections came from the restored Master's independent review of the running
implementation and the restored Sparring's actual approval attempt.

A project with verified live consoles remains attachable when an adjacent
observation fails. `CONSOLES_DEGRADED` exposes unavailable workspace bindings,
relay errors or unavailable CI observations at the top level. It does not trigger
provisioning. Correctly bound dirty workspaces are normal during editing.
`console_runtime_release_sha` and `serving_runtime_release_sha` identify the
retained provider/tool generation and the current daemon; `runtime_upgrade_available`
reports a difference. Upgrade a console through explicit retirement and rotation.

The relay heartbeat is the last verified process observation. Polling a faulted
or retired seat cannot advance it. A zero timestamp means no verified process
observation is recorded; it must not be interpreted as a model turn or acceptance.

An unreadable active delivery policy refuses policy inventory selection. Explicit
revocation and expiry exclude a policy; a corrupt revoked body cannot reactivate
it or hide a different active policy. Publishing a CI receipt requires exactly one
matching repository/workspace policy. Multiple matches hold with
`ci.publisher_ambiguous`; repair the configuration before retrying publication.

Managed Claude consoles compile their host-installed review/propose grants into
scoped `--allowedTools` rules for the corresponding `gh` commands. These rules
express existing delegated authority to the provider harness. The guarded executable
continues to enforce identity, assigned workspaces, committed bodies and exact
review heads. No blanket Bash permission or automatic merge permission is added;
provider deny/ask rules remain effective. Other providers retain their explicit
arguments. Existing consoles need an explicit generation rotation to use this
new launch behavior. See [Claude permission rules](https://code.claude.com/docs/en/permissions).

The runtime can enroll a scoped read/operate device and serve project operations
through its framed gateway. Connecting the native client still requires its SSH
public key to be bound to the fixed runtime root and enrolled device in a forced
command. A local gateway proof does not establish remote SSH enrollment or native
rendering. Declare no operator availability windows until they are supplied.

Navigation updated 2026-09-11: use [the Go operations guide](operator-runtime-operations-v7.md)
for current installation and cutover preparation. The observations above remain
the dated September 9 record; the predecessor link names immutable source
history and does not claim a completed archive transfer.
