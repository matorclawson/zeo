**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Selected installed consumers and finite cutover preimages

This supplies actual selected bindings for the earlier
[installed consumer packet](go-only-installed-consumer-cutover-20260911-v1.md).
It does not supersede that packet's native interruption, signing or recovery
requirements. Launcher adoption code `eb546ef` plus `ee27ab2` has its separate
independent review; this report does not re-audit it. Principal reports the new
full gate running against frozen `72712`; no result is inferred here.

Observations used current command resolution, bounded config selectors, file
metadata/hashes, exact-label launchctl reads and four corresponding process
identities. No candidate executable, hook or service was run or modified.
Credential fields and configuration environment dictionaries were not output;
only selected command/path fields were inspected. Config hashes below identify
complete preimages without reproducing unrelated configuration values.

## Exact user launcher preimages

The current shell selects `/Users/rodbot/.local/bin/zeo` and
`/Users/rodbot/.local/bin/sow-lint`. Both are still symlinks into the installed
uv tool environment. Their target script files have identical SHA-256
`1f2e38daedb9a7dc1160efe6d84bb18efa9817c01f84dc312d4aaad35dd169fa`.
The prior type inspection identified their interpreter as the environment's
`bin/python3`, which resolves to the uv CPython3.12 installation.

| Entry | Device / inode | UID / GID | Type and mode | Exact target |
| --- | --- | --- | --- | --- |
| `/Users/rodbot/.local/bin` | 16777229 / 933816 | 501 / 20 | directory 0755 | — |
| `/Users/rodbot/.local/bin/zeo` | 16777229 / 107173613 | 501 / 20 | symlink 0755 | `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo` |
| `/Users/rodbot/.local/bin/sow-lint` | 16777229 / 107173612 | 501 / 20 | symlink 0755 | `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/sow-lint` |

The accepted launcher tool must generate its own canonical plan from fresh
observations; this table is not a hand-written substitute. If identities differ
at adoption, stop and review the new preimages. Final selectors are one immutable
received Go pin for `zeo` and the relative `sow-lint -> zeo` alias. No old fallback
is retained in either new selector. Existing installed environment bytes remain
recovery/archive evidence until all consumer acceptance is complete.

## MCP and provider selectors

The org-local file `/Users/rodbot/code/zeroemployeeorg/org/.codex/config.toml`
contains `[mcp_servers.zeo]`, `command = "zeo"`, `args = ["mcp-server"]`.
Its SHA-256 is
`b699dd5feb83408b3ad2f32c83f700c2e7221f0512edc5b5168e9301feeb5ef4`;
device16777229/inode37724082, UID501/GID20, mode0644, 375 bytes.
This is an actual installed selector; changing the user launcher changes future
resolution only if that client uses the verified PATH. It does not replace a
running server. The receiving client owner must prove its actual spawned
executable/pin and terminate/restart only that owner's MCP instance under the
quiescence packet. Keeping `command="zeo"` is sufficient only after this actual
resolution proof; otherwise prepare a separate reviewed edit to the immutable
absolute pin, preserving every unrelated config entry.

The user `/Users/rodbot/.codex/config.toml` contains an unrelated `stripe` MCP
section, not a ZEO section. Its SHA-256 is
`c3a71f96d5852e1cc7ca24aab9b69aac62324fbde5b0c56fcf20cc519fd93858`.
Do not modify or recreate that unrelated entry. The runtime checkout has no
`.codex` directory at the inspected path. Root `.mcp.json` files were absent in
the earlier inventory; the current global/org/runtime selected sections of
`~/.claude.json` contain no MCP server entries.

`/Users/rodbot/.claude/settings.json`, org `.claude/settings.json`, and org
`.claude/settings.local.json` have no `hooks` entries in the inspected objects.
The global file SHA-256 is
`d7948263c9080811778e37465887f9efd172df2577c81c7b95cf7bdddd1c3bb2`.
The org trunk-guard script exists but these configuration layers do not select
it. Its SHA-256 is
`106f0c70be1d9f8a0dac3d1383715bc309fbdd49a40a388e5ca51e5ee32869c6`.
Do not report inactive file presence as installed provider enforcement, and do
not add a new provider hook as an incidental launcher migration. Other provider
layers/managed configuration were not enumerated here; positive enforcement
acceptance requires the intended client's actual configuration and invocation.

## Actual selected Git hook chains

Both main checkouts currently select `core.hooksPath=.githooks`, from their
repository `.git/config`.

| Root and selected file | SHA-256 | Actual retained dependency |
| --- | --- | --- |
| org `.githooks/pre-push` | `887e563bb5a3ba860b2d957f989c541b7cd981f9f21c12a1650a1409e57b11de` | Executes Bash `tools/hooks/pre-push-batch-v3.sh` with original argv. |
| org `tools/hooks/pre-push-batch-v3.sh` | `3aef18704ab3a50606f424b6f04d29883678c1a8dde75b4b13dc88e66c5a6374` | Line13 directly runs `python3 tools/brief-registry/check_brief_numbers.py`; lines15–18 select `zeo` or `uv tool run --from zero-employee zeo`. |
| runtime `.githooks/pre-commit` | `d37ee82e99be48c1f061632430f34802304435fb56b857df255fe3c89ad3d21f` | Requires uv and executes Ruff format/lint. |
| runtime `.githooks/pre-push` | `8166524b01eaa20a9651f386e016d20cb20f3a672d88f25871e011379fe1dd09` | Chooses `uv run python` / `uv run zeo`, or `python3` / `zeo`, while retaining the direct-publication refusal. |

Here org is `/Users/rodbot/code/zeroemployeeorg/org`; runtime is
`/Users/rodbot/code/zeroemployeeorg/zero-employee`. These are current main-checkout
preimages, not the migration candidate. Candidate runtime `.githooks/pre-commit`
uses static index/installed gofmt checks and `.githooks/pre-push` refuses direct
push without executing candidate gates. Their eventual receiving checkout
updates must preserve the signed isolated publisher boundary. Do not copy
candidate files over an active checkout as a shortcut to adoption or bypass
its required review/receipt/publication process.

The active org Python brief check is an additional concrete consumer requiring
replacement. Principal assigned a versioned Go-only companion, initially
inactive, using the existing `zeo-org-governance` behavior rather than duplicating
its brief-collision or range/base-debt semantics. The fixed hook must not select
that companion until the exact helper artifact and actual-range counterexamples
are qualified and its own preimage is reviewed. This is separate from switching
the user's `zeo` links.

## Actual launchd service bindings

Each named query succeeded and reported a running service. Corresponding `ps`
reads independently matched the executable paths. Birth strings are current
observations, never reusable approval tokens; refresh before any transition.

| Label | PID / observed birth | Exact executable and SHA-256 |
| --- | --- | --- |
| `org.zeroemployee.zeo.operating` | 50354 / Thu Sep10 22:11:41 2026 | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99`; `c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48` |
| `org.zeroemployee.zeo` | 89195 / Wed Sep9 23:19:12 2026 | `/Users/rodbot/.local/lib/zeo/zeo-production-496206d8fd4ff905584f83754084ecbbd4609519`; `5544abe8447f46fff17eaeeda06b32868288549b1cf3e61159f0c3ea345a4b2d` |
| `org.zeroemployee.zeo.canary` | 89194 / Wed Sep9 23:19:12 2026 | `/Users/rodbot/.local/lib/zeo/zeo-operational-b9627c4`; `44b469131f0332913522d306078179bbfaab6fa0212d83f2c93de01e0d04d366` |
| `org.zeroemployee.zeo.canary2` | 89193 / Wed Sep9 23:19:12 2026 | `/Users/rodbot/.local/lib/zeo/zeo-operational-4c159106`; `107ab33d02e0462521e30abc22112d87e45d74a317defb7870633dce48a3b4c9` |

Their plists reside in `/Users/rodbot/Library/LaunchAgents/`:

| Plist label suffix | Plist SHA-256 | Selected runtime root |
| --- | --- | --- |
| `.operating` | `8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5` | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909` |
| no suffix | `95927fe8f439129a28e35cd2521b46fe8e4d5086e33065a39a2784c61bec5637` | `/Users/rodbot/Library/Application Support/Zero Employee/orgs/org_local000000000000` |
| `.canary` | `c70a17752be4f320a23779eaa2ea846fbd69c5968bf2ecc9b6816cda56942978` | `/Users/rodbot/Library/Application Support/Zero Employee Canary` |
| `.canary2` | `36222edba677c13f3a97b34b16402a76229fec7960405a030a13f0b84842b7e7` | `/Users/rodbot/Library/Application Support/Zero Employee Canary 2` |

The operating plist additionally includes the user launcher directory and
legacy Python-related directories in its selected PATH. A changed user link
does not update the service's environment or replace its own executable. The
reviewed replacement plist must enumerate only required platform dependency
selectors; do not copy the current broad inherited PATH into a new deployment.

`launchctl print gui/501/org.zeroemployee.zeo.bridgewatch` returned113 with the
specific service-not-found result. Combined with the absent standard plist and
empty inspected pin root, no bridgewatch deployment is selected in this domain.
That is not a claim about other users/domains or alternate installations. There
is no service to stop or replace on the observed bridge path. A future bridge
activation remains separately owned and requires its reviewed same-Go-binary
watcher/relay configuration and real delivery proof.

## Finite adoption order and remaining gaps

1. Principal finishes the exact-source full gate and receives the final Go
   runtime/bootstrap/governance artifacts. Record immutable artifact paths,
   complete hashes, clean source and Darwin signing/Gatekeeper evidence. No final
   target hash is fabricated in this packet. The earlier CI-only controller
   admission does not authorize installation or daemon operations.
2. Qualify the versioned org companion against actual pushed-range counterexamples
   in an isolated org clone and the exact received helper. Preserve brief ID
   collision rejection, base-debt handling, changed SOW/ruling batching and exit
   semantics. Keep the active fixed hook on v3 until that proof and replacement
   preimage are admitted. The runtime main checkout adopts its candidate hooks
   through its separately qualified source publication/update path.
3. Establish the explicit consumer barrier for a short user-launcher switch.
   The receiving owner accounts for new CLI invocations, authoring sessions,
   selected Git-hook launches and the org's MCP server. Existing authoring still
   uses these commands; do not claim quiescence while this work continues. Keep
   operating/canary services running unless their separate signed transition
   explicitly owns their interruption. Account for their child CLI usage before
   choosing the user-link barrier.
4. Under that barrier, use the admitted bootstrap `launchers plan` with the exact
   old targets above and the received source-free pin. A concrete proposed
   journal location is
   `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/launcher-adoption-20260912-v1`;
   it must be absent with an owned canonical parent at plan time. Review fresh
   directory/link identities against this packet and hash the canonical plan.
   Apply with the same plan/hash and explicit consumers-quiesced acknowledgement.
   Keep the barrier until the durable receipt and both exact new selectors pass.
5. On interruption, retain the plan, original target evidence, staged links and
   intent. Invoke `launchers recover` with that same reviewed plan/hash while
   the barrier remains active. It finishes forward only. Any foreign identity,
   changed pin or conflicting journal is a refusal requiring inspection, not
   license to restore Python or overwrite unknown files. Pair replacement is
   intentionally not advertised as atomic; each individual replacement is atomic.
6. Restart only the receiving owner's MCP instance and prove actual
   `zeo mcp-server` executable resolution, initialization and the qualified public
   tool envelopes. Prove CLI/sow-lint version/source agreement, actual selected
   hook invocation and missing/tampered enforcement controls before releasing
   that consumer barrier. Preserve unrelated Stripe/client settings unchanged.
7. Keep daemon migration on its separate native qualification and signed-plan
   route. Four real running services require fresh protected process/state
   inventories; none is disposable solely because its label says canary. The
   fixed trust-anchor destination was absent in the prior bounded metadata
   audit, and no approved public identity was located in its searched records.
   Principal can provision an already approved public anchor once provenance is
   established; this does not imply a missing private key or automatic request
   for new Operator permission. Actual launchd interruption and independent
   offline recovery remain unproved by filesystem/unit success.
8. Only after every selected consumer and recovery/archive dependency is accepted
   may the runtime's old uv environment and launchers enter the approved archived
   custody. No global Python/uv installation or unrelated application is selected
   for removal. Source retirement and archived-repository custody remain separate.

The remaining implementation gap identified here is the inactive Go-only org
pre-push companion and its qualified receiving adoption. Launcher wiring itself
is implemented and independently reviewed; final artifact admission, actual
barrier/client proof, native custody/interruption and signed service plans are
execution/qualification work. No automatic MCP edit or unselected provider hook
installation is needed merely to change the two user launchers. The exact
MCP child executable and live hook outcomes still require actual receiving proof.
