**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Frozen isolated org pre-push qualification packet

This adds a concrete execution packet to REVIEW-v1.md. The selected companion
and instrument remain unchanged at org commit
`77267d76a5adcd283adfb26bb6057b5022a4ab40`. No live hook, installer pin, service,
MCP binding, candidate process or remote repository was changed. Execution is
pending Principal admission through the existing trusted local-CI controller.

## Exact local artifacts

| Artifact | SHA-256 |
| --- | --- |
| `/tmp/zeo-org-prepush-source-20260912-v1.tar.gz` | `c4050f758fa992b3c26aa965f76ff1a793d1e03779434e021ee44aa991332fb6` |
| `/tmp/zeo-org-prepush-isolated-20260912-v1.sh` | `6d321d2d5b0e8d39a18da413ccc12f476a6e36fa30c688a0fd7c8c9ca1452633` |
| `/tmp/zeo-org-prepush-qualification-20260912-v1.json` | `17407d826124d7feaaa79bf18058217aa48ca2f11ddf169b57f89ffd07a1b5a6` |

The compressed archive was produced with `git archive` from the exact committed
companion and includes only these regular files and their parent directories:

- `tools/hooks/pre-push-batch-v5.sh`
- `tools/stream-instruments/org-go-only-pre-push-v1/qualify-v1.sh`
- `tools/stream-instruments/org-go-only-pre-push-v1/REVIEW-v1.md`

The JSON contains the literal base64 payload for both archive and inner script;
execution does not reread a mutable host script. Ten commands are present, with
maximum command length6063 bytes, below the8192-byte/20-command plan contract.
No command contains a `${...}` interpolation token or embedded newline. The
inner script is decoded, digest checked and invoked only inside the worker.
Local preparation ran Bash syntax inspection, Git whitespace/status inspection
and static JSON/command-length checks; it did not execute candidate code.

## Frozen product and venue

The plan selects the clean product worktree
`/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v3`
at `8b9363f6231857e5f34a93dc0a038364e2ec2692`. Its beginning and ending checks
require exact HEAD and clean status. It uses existing image
`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`,
profile `zeoci`, and `.local/bin/woodpecker-cli` SHA-256
`576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6`.
The fixed Colima path is
`/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima`, SHA-256
`55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf`.
Timeout is1800 seconds. Controller install/prepare/run and request identity
remain Principal-owned; the packet creates no new executor or host authority.

As in the accepted image qualification route, the outer worker prepares a
dedicated temporary directory and changes only the mounted source checkout's
ownership to `nobody`; all build and candidate execution then run as that UID.
The inner script requires Linux/container evidence, a nonroot UID, no `/Users`,
no standard Docker socket, no forge/agent/Docker credentials in the selected
environment, and no observed host-shared mount types. These are additional
observations within the existing trusted controller's confinement contract,
not a claim that candidate self-observation alone establishes isolation.

The inner script builds the actual existing `cmd/zeo-org-governance` using
Go1.27.0 linux/arm64, `GOTOOLCHAIN=local`, `CGO_ENABLED=0`, `-trimpath` and
`-buildvcs=true`. It records build metadata and refuses a different source
revision or a modified VCS stamp. Only existing locked dependencies are used.
It verifies the source archive hash and its entire expected path list before
extraction. It checks retired interpreter/tool commands are absent.

The resulting helper is passed to the unchanged fifteen-case instrument, which
invokes the actual v5 wrapper and actual Go helper in private fixture homes.
The result directory is
`build/org-prepush-qualification-20260912-v1`. It preserves binary, source,
metadata, mount evidence, exact pre-push inputs, Git fixtures, every full case
log and exit status. Both positive cases and expected refusals must match the
frozen semantics; candidate-added debt cannot create a new exemption. Complete
case logs are printed even if the instrument fails. Success requires exit0,
exactly fifteen PASS lines, the instrument's exact completion line and clean
product status. The final marker is `ORG_GO_PREPUSH_15_CASES_PASSED`.

This establishes functional composition of a newly built Linux artifact when
executed successfully. The instrument's historical wording “received-helper”
means the artifact supplied to its fixture API; it is not proof of independently
received Darwin installation, platform signatures, active Git hook invocation
or real publication. The plan does not retire its job or supply a guessed
guest-helper pin. If Principal elects subsequent cleanup, a new admitted plan
revision must carry the actually installed guest-helper path and digest before
the job is created. Existing durable local-CI retirement rules remain binding.

## Real org range is a separate exact proof

Read-only local Git observations identify integration base
`70c7cfe25b157c0a6e0d45eb88ca25c85d3a4706` and org companion candidate
`77267d76a5adcd283adfb26bb6057b5022a4ab40`. The former is the locally recorded
`origin/main` and their merge base, not a fresh network claim about remote state.
This range has40 added paths, including the current migration SOW chain and
inactive companions. The base debt blob is
`01b59d1f5b0a82d17b9be085a509ca4e392c374d`; base brief-registry blob is
`a901073a08bd51d70143cadb624c22c4755c4a98`.

A changed-files-only archive cannot prove this range: the helper reads the base
commit's debt, checks original commit ancestry, scans the whole brief registry
and grades current files; the wrapper also requires the full clean HEAD tree.
The packet transfers only the three reviewed source files above. No other org
tree/history or secret-bearing configuration was read into its payload.

A separate proof requires Principal admission of a bounded original-object
closure containing the exact two endpoint trees and intervening commit ancestry,
with the base made a shallow boundary and no unrelated history. The entire
endpoint trees still need content-custody review; retaining Git identity does
not itself authorize transfer. The existing trusted controller must verify that
admitted archive, create an owned isolated clean checkout without candidate
hooks/configuration, and invoke the same helper and wrapper with the exact
local/remote OIDs. It must retain complete findings, including genuine current
debt failures, rather than substitute fixtures or weaken valid status rules.
No credential is required to prepare such local objects, but content-custody
and an admitted venue remain prerequisites. This packet makes no actual-range
or installed-consumer completion claim.
