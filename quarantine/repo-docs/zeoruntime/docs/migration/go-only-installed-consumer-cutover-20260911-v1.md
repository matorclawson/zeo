**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# G12 and G13 installed consumer cutover and offline recovery packet

The installed user commands still invoke Python. Replacing the daemon alone
does not replace these consumers. This packet orders the remaining work and
identifies concrete prerequisites; it grants no authority and executes no
transition. Source inspected at integration
`6aa34c0452a2b362ab6d4b4c1f10b68e8c10b17c`, with runtime-go-only SOW12, SOW16
and SOW20 as the current decision context. Installed observations on 2026-09-11
used only directory listings, link targets, ownership/mode/size and `file` type
classification. No config values, credentials, installed program bodies,
process environments, launchd commands or candidate programs were read/run.

## Installed inventory and honest limits

All paths below are absolute or relative to the stated prefix. Metadata proves
an installed entry exists; it does not prove the entry is the current consumer
selected by PATH, a client, Git or launchd.

| Consumer | Observed installed entry | Required disposition |
| --- | --- | --- |
| User CLI | `/Users/rodbot/.local/bin/zeo` is a symlink to `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo`. | Replace the exact reviewed link with the accepted source-free Go pin after caller qualification. |
| Compatibility command | `/Users/rodbot/.local/bin/sow-lint` is a symlink to `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/sow-lint`. | Both command names must resolve to the same accepted Go executable; preserve compatibility argv and exit behavior. |
| Actual interpreter closure | `file` identifies both target launchers as scripts with interpreter `/Users/rodbot/.local/share/uv/tools/zero-employee/bin/python3`. That link resolves through `python` to `/Users/rodbot/.local/share/uv/python/cpython-3.12-macos-aarch64-none/bin/python3.12`. | These are verified Python launcher dependencies, not inferred from a directory name. Remove this runtime's installed environment only after every retained caller has moved and recovery custody is accepted. Do not delete shared uv/Python tools needed by unrelated software. |
| Operating native binaries | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo` and `zeo-12d48b31` are regular mode0700 Mach-O arm64 files, respectively 21,490,898 and 22,161,360 bytes. Several other versioned binaries exist. | Native file type does not identify current daemon, source or dependency behavior. Bind exact current executable through trusted launchd/process observation before preparing a plan. Preserve prior pins. |
| Operating service | `/Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist` exists, mode0600, 2,079 bytes; `.pre-12d48b31-backup` also exists. | Read only safe command/label/root fields in the next authorized observation; never treat the backup name as proof that it matches the running service. |
| Canary and legacy services | The same LaunchAgents directory contains `org.zeroemployee.zeo.canary.plist`, `org.zeroemployee.zeo.canary2.plist`, and `org.zeroemployee.zeo.plist`, all mode0600. | Inventory each separately. Do not stop or repoint a service merely because its filename resembles a canary. Running state, executable, runtime root and owner remain unobserved here. |
| Bridge watcher | `/Users/rodbot/.local/lib/zeo/bridgewatch-pins` exists but contained no entries. No `org.zeroemployee.zeo.bridgewatch.plist` appeared in the standard LaunchAgents inventory. | Source v5 cites old `3aad8d32/python/zeo-verified` and `go/zeo-bridgewatch` paths, but those pins are not installed at the inspected root. Do not report this historical source template as a live Python bridge. Actual launchd registration and alternative installation locations still need bounded observation. |
| Codex MCP | `/Users/rodbot/.codex/config.toml` exists, mode0600, 1,337 bytes. User and org-root `.mcp.json` paths were absent. | Contents were deliberately not read. Exact configured command, argv and effective client layer remain unknown. The source template uses `command = "zeo"`, `args = ["mcp-server"]`; that is a caller contract, not evidence of the installed config. |
| Claude/provider hooks | `/Users/rodbot/.claude/settings.json` exists, mode0644, 4,878 bytes. Org has `.claude/settings.json`, `settings.local.json` and `.claude/hooks/check-trunk-guard.sh`. | Enumerate only command/path selectors and precedence through a bounded redacting reader in the next packet. Preserve unrelated client settings and secrets; replacing a whole settings file is not authorized by this inventory. |
| Org Git hook | `/Users/rodbot/code/zeroemployeeorg/org/.githooks/pre-push` exists. | Observe effective Git hook configuration, common Git directory and installed hook command paths per repository/worktree before replacing anything. A checked-in hook does not establish installation. |

The scan is bounded to these roots. It does not establish absence of other shell
aliases, MCP clients, repositories, launchd domains or Python installations.
The rollout owner must extend the finite caller inventory from actual configured
selectors, recording only executable paths/argv shape and redacted provenance.
Do not print arbitrary JSON/TOML/plist environment dictionaries or shell files.

## Existing implementation and missing installation wiring

`cmd/zeo-bootstrap/main.go` exposes `install-binary`. Its
`internal/bootstraptools/install.go` implementation verifies the supplied digest,
Go command/source/clean-build metadata, and on Darwin requires the explicit team,
codesign verification and Gatekeeper assessment. It creates
`<private-root>/pins/<SHA>/bin/zeo`, a relative `sow-lint -> zeo`, and a manifest.
Optional `--activate --apply` changes only that root's owned `current` link.
It neither migrates `~/.local/bin` nor updates MCP/settings/hooks/plists.
The development Makefile is not a production installer and may build candidate
code; do not invoke it on the operator host to accomplish this cutover.

The current gap is a reviewed adoption operation for the two existing uv links
and each installed config selector. There is no atomic multi-consumer transaction
in the supplied-binary installer. The implementation owner should prepare an
explicit preimage manifest, exact replacement bytes/link targets, exclusive
backups, interruption journal and refusal on changed preimages. Stop new consumer
launches during this short switch rather than expose a half-migrated pair to new
sessions. Existing processes must have explicit owner-approved drain/restart
disposition; a changed symlink does not replace a running MCP process.

`internal/sessiontools/hooks.go:HookTemplate` resolves `zeo` from PATH, then
`$HOME/.local/bin/zeo`. Thus newly generated hooks can still reach the old Python
launcher until actual caller environments select Go. `hooks install CORPUS`
writes six `tools/hooks` files, updates `.gitignore`, and installs Git pre-commit
and commit-msg files. It is not a read-only preview and may replace existing
regular hooks. `equip --force` likewise replaces generated config. Generate and
compare in an isolated replica first; preserve/combine required existing checks
and verify the effective installed hook path before any live installation.

The daemon engine in `internal/runtimecutover` operates one approved launchd
label/plist/binary and accepted runtime state. It does not migrate user commands,
MCP or provider hooks, and cannot be assumed to own the separate bridge watcher.
`bridge-install` / `bridge-uninstall` are separate `zeo-bootstrap` operations;
they do not consume the daemon Ed25519 approval. Bridge installation verifies
one pinned Go binary for watcher and `--zeo-bin`, refuses an existing service or
plist, and proves registered executable identity. Its state is
`REGISTERED_IDENTITY_CONFIRMED`, not an end-to-end successful delivery receipt.
Do not stretch a daemon signature into bridge or config-edit authority.

## Concrete trust and venue prerequisites

The required Darwin trust anchor
`/Library/Application Support/ZEO/cutover-operator.ed25519.pub` was absent.
The Linux alternative `/etc/zeo/cutover-operator.ed25519.pub` was also absent
on this host. The Darwin CLI reads only the fixed Darwin path. A signed plan
cannot introduce its own trust key. An already approved public anchor can be
provisioned through bounded Principal administration, root-owned with all
ancestors root-owned and not group/world writable. Its absent destination does
not establish missing private-key custody and does not by itself require another
user request. This worker did not search for private keys or create/enroll any key.

A bounded public-reference search covered committed `docs/migration`, runtime
release/operations docs, the cutover README, runtime-go-only/native-worker/
runtime-master-delivery SOWs and related RULING43x documents. These specify the
fixed destination and expected key format; no concrete independently approved
operator public-key fingerprint, bytes or source path was located in that scope.
This is a public-identity provenance gap, not proof that no established key
exists. Principal should locate the authoritative public enrollment record and
bind that exact identity before provisioning. CI receipt-signing keys, per-clone
SSH authentication keys and Developer ID certificates have different authority
and cannot be substituted merely because their existing records are available.
Only if no approved identity can be established does the identity decision need
the established authority channel; no automatic self-enrollment is proposed.

The approval schema is `zeo.runtime-cutover-approval/v1`. It binds canonical plan
SHA-256, runtime root, authority reference, nonce, issue/expiry times and explicit
actions `apply`, `restore-old`, `resume-candidate`, signed by Ed25519. The CLI
requires the receipt's independently recorded SHA-256 and validates it before
effects. Recovery additionally requires the current inspected event hash.
SOW16 admits its private controller only for named `ci local` operations; that
admission explicitly excludes daemon activation, product installation and PATH
aliases. It supplies neither this signature nor broader cutover clearance.

Native destructive qualification must occur in the approved disposable macOS
guest, under its actual non-admin build identity and Aqua launchd domain, after
the protected transport/custody proof closes. Required tools include actual
launchctl, codesign, plutil, process census, tmux/socket, and the received pinned
Go tool and runtime binaries. No host directory shares, forge/signing private
keys, alternate controller RPC or candidate access to control authority may be
introduced. Signed artifacts are supplied; the guest does not receive signing
keys. Principal/native-worker owner must reconcile the native packet with the
separate operator-signing channel and prepare approvals bound to that guest's
exact plans. No new VM route or host candidate execution is inferred here.

## Ordered rollout and proof packet

1. **Close final-source behavioral and packaging proof.** Principal binds one
   final source, isolated full gate, MCP compatibility/hook tests and separately
   received Darwin artifacts. Verify binary hashes, clean source metadata,
   signatures and Gatekeeper. SOW20 records active compatibility repairs; old
   receipts cannot qualify changed bytes. Retain all current installations.
2. **Finish the finite installed-selector inventory.** The receiving-host owner
   records shell resolution, actual client MCP executable/args, effective
   provider/Git hooks, launchd label/root/executable and process birth identities.
   Metadata above identifies concrete inputs but does not fill these values.
   Preserve old exact files/link targets and hashes as offline recovery evidence.
3. **Qualify supplied-binary installation in the disposable venue.** Run the
   pinned `zeo-bootstrap install-binary --root PIN_ROOT --artifact ARTIFACT
   --sha256 SHA --revision HEAD --version VERSION --team-id TEAM` preview, then
   the same reviewed argv with `--apply`. Read back receipt, binary and alias.
   Prove same-input replay, mismatch/incomplete-pin refusal and unchanged other
   pins. Do not activate a mutable link until its actual consumers are admitted.
4. **Prepare a real native daemon rehearsal.** Use the actual received standalone
   `zeo-cutover`, outside the candidate runtime and either relay. Build a plan
   with actual guest UID, private runtime/cutover roots, service label, pinned
   original and candidate plists/binaries, candidate destination, full clean
   source and signing identity/team/certificate fingerprint. Include exactly one
   old daemon plus a nonempty surviving fleet, real PID/birth/command/pane
   bindings, and every authoritative accepted-work anchor. The candidate binary
   must be inside the approved runtime root. Do not invent PIDs or mark a live
   SQLite file append-only; use a separately proved consistent export boundary.
5. **Prepare and approve offline.** Run `zeo-cutover daemon prepare --plan PLAN
   --directory CUTOVER`, inspect canonical `plan.json` and its digest. The
   established signing channel issues an approval through `daemon approve`
   using its existing private key, explicit future expiry and allowed actions.
   The key stays in that channel; deliver only the approval and public anchor to
   the venue. Approval must bind the actual prepared plan, not a template.
6. **Exercise native interruption and offline recovery before live use.** Run
   `daemon apply --directory CUTOVER --operator-authority REFERENCE
   --operator-approval RECEIPT --operator-approval-sha256 RECEIPT_SHA` only in the
   admitted venue. Exercise the matrix below using proof-owned processes and
   separately reviewed trusted interruption controls. Preserve logs, journal,
   actual launchd/census results and state. No runtime relay assists recovery.
7. **Perform separate canary and operating transitions.** After native acceptance,
   prepare independent plans from fresh receiving-host observations. An existing
   canary is not automatically disposable. Its owner first assigns a specific
   approved candidate/service/root and non-production work. Prove that accepted
   work completes without duplication before operating rollout. The operating
   transition uses its own signed plan and protected production fleet; do not
   reuse the canary approval or assume service labels share state.
8. **Migrate installed callers under the reviewed adoption packet.** The install
   owner switches the exact user aliases; client owners update only admitted MCP
   selectors and restart their owned client process. Hook owner applies reviewed
   generated hook/config deltas with all existing guards retained. Bridge owner
   handles its independently observed service through its own finite operation
   and authority; reuse the same immutable Go executable for both bridge roles.
9. **Prove real consumer behavior, then retire Python custody.** Invoke the actual
   resolved CLI and sow-lint, received MCP client initialize/list/real read and
   mutation envelopes, actual provider hook missing/tampered/compatible cases,
   Git staged-byte gates, bridge delivery/ack and daemon readiness. Record each
   resolved binary digest and absence of interpreter fallback. Only after every
   caller and recovery obligation is accepted may this runtime's old venv and
   launcher entries move to the separately reviewed archive/retirement custody.
   Archive repository proof and active source removal remain separate gates.

## Native interruption and recovery matrix

The interruption mechanism itself is not implemented by this document: the
native owner must produce the exact proof-owned controller/job boundary and
trusted timeout/stop operation. Do not kill operator or unrelated processes.

| Boundary | Required native observation and allowed recovery |
| --- | --- |
| Before old-writer fencing | Original service/PID/birth and fleet survive; no candidate starts. Inspect current journal; never resume from an assumed phase. |
| Fence intent / uncertain bootout | Fresh fully parsed launchd and process evidence distinguishes old alive, both absent and unknown. Unknown never licenses a second writer. |
| Old stopped, before/after snapshot publication | No writer runs. Verify actual accepted state and published snapshot identity; exercise both sides of publication interruption without blessing a new snapshot over changed custody. |
| Restore-old before candidate bootstrap intent | Require separate `restore-old` approval and independently prove both writers absent before bootstrap. If old is already present, reconcile exact identity without starting another. Fresh later fencing establishes a fresh custody epoch. |
| Candidate bootstrap intent/result, including lost acknowledgement | Assume candidate may have started. `restore-old` must refuse. Independently identify candidate or prove both absent before permitted forward recovery. |
| Candidate readiness/result publication | Exact signed candidate/source, real framed socket receipt, protected fleet births/panes and accepted-work preservation all pass; status alone is insufficient. Replay returns/reconciles durable state without another effect. |

For each stop point, execute `daemon status --directory CUTOVER` with the
standalone tool; inspect its `record` and `event_sha256`. Recovery uses
`daemon recover --directory CUTOVER --operator-authority REFERENCE
--operator-approval RECEIPT --operator-approval-sha256 RECEIPT_SHA
--event CURRENT_EVENT_SHA --action restore-old|resume-candidate` with only the
action actually permitted by that current event and approval. An expired
approval requires a fresh offline signature over the unchanged plan; never edit
the old receipt or trust anchor. Both relay executables remain unavailable to
this recovery path. Restore executable/config custody when allowed; never rewind
runtime state or replay an ambiguous external delivery effect.

Required work cases are independently seeded completed work, pending work and
an externally effected delivery whose completion acknowledgement is lost. Count
actual effects without a test transport silently deduplicating them. Completed
work stays complete, pending work executes once, and ambiguous work remains
explicitly unresolved rather than automatically replayed. Preserve immutable
bytes, allowed append prefixes, relay envelope/attempt fences and unrelated
sentinels across actual process interruption, not just coordinator reconstruction.

## Evidence and ownership

SOW16's full gate at `fb92ed06b3a97c4c62053cb646e14a6251652ad9` passed all
56 tested packages and the Python-free image/artifact checks. Runtimecutover's
filesystem, held-directory, direct-file anchor and injected platform-command
tests are included. Independent cutover review rev6 found its bounded source
correction addressed. These support isolated filesystem/protocol behavior;
they are not actual macOS launchd interruption, signed receiving-host operation
or G12 installed selector proof. SOW20 keeps native custody and installed
cutover open. A Linux CLI/console rehearsal is useful additional evidence but
does not close the matrix above.

| Owner | Concrete remaining responsibility |
| --- | --- |
| Principal | Exact final-source acceptance; finite rollout sequencing; select receiving venue and named canary; commission missing adoption/interruption units; retain signed records and archive dependencies. |
| Native controller/provisioning owner | Protected transport/custody, actual Aqua identity, trusted proof-owned interruption controls, receipt/log custody and real launchd matrix. |
| Runtime cutover owner | Populate and validate actual plan/state inventory; qualify signed source/ready protocol; execute only actions bound by established authority. |
| Bootstrap/installed-consumer owner, to be assigned by Principal | Existing-uv-link adoption operation with preimage/refusal/recovery; supplied pin readback; preserve other installations. The current install-binary command does not implement this adoption. |
| MCP and hook owners | Current compatibility repairs; explicit client selector/config migration; actual received-client and installed enforcement evidence, preserving unrelated settings/checks. |
| Bridge supervisor owner | Determine actual registered service, not historical template presence; migrate same-binary watcher/relay configuration under its separate operational authority; prove real delivery and shutdown. |
| Established operator signing/administrative channel | Supply existing public anchor and exact-plan approvals; retain private keys outside runtime/guest. This packet creates no keys or approvals. |

Verification here is read-only source/metadata inspection and whitespace check.
No installed selector was changed and no live or guest service was queried,
stopped, started, installed or retired.
