**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Installed Go cutover readiness v1

The next deployment work is concrete: receive and admit the existing bootstrap
companion for a bounded preview, select the signed runtime artifact, install its
immutable pin, then adopt the two user launchers under a consumer barrier and
restart the selected MCP consumer. The reporting command and Principal worktree
hook already use qualified Go implementations. They need no repeat migration.
Archive export can continue in the existing Linux venue. Actual native writer
recovery, Swift observation and separately received release acceptance remain
distinct obligations; this document does not claim installed completion.

This is a review packet, not an execution admission. Source is product
`d5adcc94700640625c76eabd2563d76a1f631e1b`, with org SOW21 and SOW31–36 read
through SOW36 at org `f81d2aa0488d77c052da52125c6990a262591cbb`. Authority is the
Operator's directive, accepted proposal revision 2 in PR689/elders issue688,
and those Principal admissions. Doctrine: CLAUDE.md Rev18. No candidate,
credential, signing, service, network or installation action ran in this review.

## Decided state and available artifacts

The [acceptance ledger rev2](go-only-acceptance-evidence-20260912-rev2.md)
remains the G01–G21 map, but its unresolved archive-access and Principal-hook
rows are superseded by SOW32–36. The
[installed preimages](go-only-installed-consumer-preimages-20260912-v1.md)
identify actual consumers; inactive files are not additional consumers to adopt.

| Artifact | Exact identity | Present authority and useful next act |
| --- | --- | --- |
| Private reporting controller | `controller-fb92ed06-v1/zeo-controller`, SHA256 `9217788a82ccc919eca098e20981fbef9b917b499a0a15e040c32fe5f7c78f0f`, source `fb92ed06b3a97c4c62053cb646e14a6251652ad9` | SOW21 admits four exact reporting forms in the Principal org worktree. Continue reporting without Python; no alias, MCP or install authority follows from this. |
| New CI controller | `controller-e971f373-receiving-v1/zeo-controller`, SHA256 `71783c124585861bc950c9f2f69a6f06d81a263e8925c48391720ce0df7177a9`, source `e971f3737bdc1d39bd014021f5bbde05dc270011` | SOW35–36 admit two named receipt observations and one completed legacy-job retirement with replay. Additional exact terminal jobs can be prepared for Principal admission; this is not a general replacement for the reporting controller. |
| Received Darwin arm64 runtime archive | `distribution-artifacts-8b9363f-v1/dist/zeo_0.13.0-distribution-qualification-20260912_darwin_arm64.tar.gz`, SHA256 `c0f2fe1417e4cfdf7cd597c89e5ac1aea7cc4aa1c43d99977c8eac728138afc2` | Actual distribution request `9512c4f5e20088a21f303cc9a08909bdd1b71670ed4d6381b854983a66225c65` passed. This archive is qualification data, not an admitted executable or signed release. |
| Bootstrap inside that archive | `zeo-bootstrap`, SHA256 `cfa262b6795184f529c11b430ba23c0f3ef9c0b7d20deec8227bab67bf2f5099` | Exact source `8b9363f6231857e5f34a93dc0a038364e2ec2692`; `cmd/zeo-bootstrap` and `internal/bootstraptools` have no diff to this review source. Receive as data, independently check member/metadata/digest, then obtain a bounded existing-policy execution admission. No new VM or key is needed merely to prepare this admission. |
| Runtime inside that archive | `zeo`, SHA256 `b3bf816bbdce502fb921032f027c776123e536d0dbfb81593b362348e39b982e` | Same 8b source; suitable identified input for read-only preview, not the final signed runtime pin. Later integrated runtime changes cannot inherit its qualification. |
| Offline approval signer | Qualified Darwin artifact SHA256 `88d9064375cbce92eae2c93486863952f62ea15780ca640454e307a26f4ef049`, source `3a7922f81a4811319acd22108e040fc77bfaba95` | SOW36 request `7976be540482cc3cc73939171474c9a0567e831476882014ea3406ff43378bc3` passed. Artifact remains guest data: receive/read back and admit exact signing form before host use. No key belongs in the candidate guest. |

Paths in the table are relative to
`/Users/rodbot/.local/share/zeo/go-only-migration-20260911` (the evidence root).
The two installed controller digests and archive digest above were independently
recomputed during this review. Companion/runtime digests were read from the
received archive manifest; this review did not re-extract or execute them.
Unchanged bootstrap source is a useful scope reduction for review, not a claim
that every later runtime change or dependency has been requalified.

The selected Principal org `.githooks/pre-push` already invokes the qualified
private Go helper: SOW32 records adoption commit
`13726226393c34efabaf832700fb82e5404c703d` and an actual authorized push through
that hook. Its helper SHA256 is
`67c32c2f9910e30f28ecaf328efbcd251c7747aebd649a623d5af877293e662c`.
Org main and runtime main retain their separately recorded hook preimages;
their normal reviewed source update remains work, without repeating or
generalizing the Principal-only admission. Direct product pushes remain refused.

## Installation and launcher packet

The executable seam is `cmd/zeo-bootstrap/main.go` and `launchers.go`, backed by
`internal/bootstraptools/install.go` and `launchers.go`. The
[launcher implementation review](go-only-launcher-adoption-implementation-20260911-v1.md)
defines its custody and forward-recovery contract.

Before issuing the commands below, bind this finite parameter record in a new
private admission/evidence file. Unbound parameters mean PREPARED, not runnable:

| Parameter | Binding |
| --- | --- |
| `BOOTSTRAP` | Absolute received, independently checked and narrowly admitted bootstrap executable; the exact cfa262b6 artifact above is an available candidate for this tooling role. |
| `ARTIFACT`, `ARTIFACT_SHA`, `REVISION`, `VERSION` | Absolute final runtime file, its digest **after signing**, exact clean source and manifest version. For a preview of the existing 8b qualification artifact use its actual b3bf816b digest and `0.13.0-distribution-qualification-20260912`, and retain the preview-only label. |
| `PIN_ROOT` | Proposed fresh owned source-free `/Users/rodbot/.local/lib/zeo-go-only-20260912-v1`; recheck absence/canonical parent custody before creation. |
| `JOURNAL` | Proposed fresh `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/launcher-adoption-20260912-v1`; parent exists with private custody, journal must not be pre-created. |
| `PLAN_FILE`, `PLAN_SHA` | Proposed new private file `launcher-plan-20260912-v1.json` in the evidence root, outside `JOURNAL`; exact canonical stdout from plan, independently reviewed full SHA256. Create exclusively, preserving any failed artifact under another name. |
| `BARRIER_REFERENCE` | Actual dated consumer-owner record: no new CLI/MCP launches while replacing the pair, relevant current MCP children stopped, and barrier held through recovery/readback. A flag or an invented reference does not create this barrier. |

Run these forms only through the admitted executable with the reviewed clean
environment, owned paths and retained stdout/stderr/status. They are sequential;
review each result before the next form. The installer default is read-only:

```sh
"${BOOTSTRAP}" install-binary \
  --root "${PIN_ROOT}" --artifact "${ARTIFACT}" \
  --sha256 "${ARTIFACT_SHA}" --revision "${REVISION}" \
  --version "${VERSION}" --team-id 4CY8NU24K8
```

Require `WOULD-INSTALL` with the exact pin paths. Preview validates path, digest
and clean Go command identity; it deliberately does not execute codesign or
Gatekeeper. Thus a preview can proceed after bounded bootstrap admission
without first provisioning the native qualification VM. It does not certify
signature validity, release readiness or host execution of the runtime.

After the qualified signed artifact and receiving admission are ready, the
same form with `--apply` performs signature/TeamID/Gatekeeper checks and installs
the immutable pin. On Darwin the implementation runs `/usr/bin/codesign` and
`/usr/sbin/spctl`; `--team-id` is not a signing operation. Actual signing changes
may change the artifact digest, so regenerate the preview/binding after signing.
Require `PINNED`, exact manifest, binary and alias bytes/metadata. Do not add
`--activate`: the user launchers below select the immutable pin directly, so a
second mutable `current` selector is unnecessary for this packet.

Fresh read-only checks in this review still found the following exact symlinks:
`/Users/rodbot/.local/bin/zeo` →
`/Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo` and `sow-lint` →
`/Users/rodbot/.local/share/uv/tools/zero-employee/bin/sow-lint`.
Their inodes remain 107173613 and 107173612; bin directory inode933816, owner
rodbot/staff, mode0755. The launcher planner captures complete fresh identities,
so these observations never substitute for invocation-time checks.

Once the verified pin exists, capture the exact stdout of:

```sh
"${BOOTSTRAP}" launchers plan \
  --bin-dir /Users/rodbot/.local/bin --directory "${JOURNAL}" \
  --pin-root "${PIN_ROOT}" --pin-sha256 "${ARTIFACT_SHA}" \
  --revision "${REVISION}" --version "${VERSION}" \
  --expected-zeo-target /Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo \
  --expected-sow-lint-target /Users/rodbot/.local/share/uv/tools/zero-employee/bin/sow-lint \
  --quiescence-reference "${BARRIER_REFERENCE}"
```

Review/hash the complete plan, establish the recorded barrier, then:

```sh
"${BOOTSTRAP}" launchers apply \
  --plan "${PLAN_FILE}" --plan-sha256 "${PLAN_SHA}" --consumers-quiesced
```

Expected result is `zeo` → `${PIN_ROOT}/pins/${ARTIFACT_SHA}/bin/zeo` and
`sow-lint` → `zeo`. The two renames are individually atomic, not pair-atomic.
On interruption retain the barrier and journal, observe exact state, and use
the same plan/digest with `launchers recover`. Recovery finishes the reviewed
Go pair forward; it does not silently restore Python. Identity mismatch refuses.
After completion retain receipt and actual resolved executable/hash/ownership
checks, run the qualified version/alias acceptance under the consumer's real
environment, then release the barrier. Keep old targets and their preimages
until the independent recovery/archive obligations are satisfied; this packet
does not remove an unrelated global interpreter or package manager.

## Selected MCP consumer packet

The active org selector is
`/Users/rodbot/code/zeroemployeeorg/org/.codex/config.toml`, SHA256
`b699dd5feb83408b3ad2f32c83f700c2e7221f0512edc5b5168e9301feeb5ef4`,
independently matched during this review. Its recorded selection is:

```toml
[mcp_servers.zeo]
command = "zeo"
args = ["mcp-server"]
```

The Go command accepts exactly `mcp-server` with no flags and speaks newline
JSON-RPC on stdin/stdout. `internal/mcp/server.go` advertises `2024-11-05`;
`cmd/zeo/mcp_acceptance_test.go` is the existing real compiled-client contract.
No Python adapter is needed. Do not change unrelated global MCP entries or
install an inactive Claude hook/absent bridge service.

1. Record the actual owning client/session and child PID/birth/executable before
   the barrier. A PATH change does not replace an already running MCP child.
   Use that client's supported stop/reconnect operation for its own process;
   no global kill or fabricated client-management command is specified here.
2. Prefer keeping this config byte-identical if the actual client's spawn PATH
   resolves the adopted immutable Go pin. If it does not, preserve the exact
   file preimage and review a minimal change of only `command` to the absolute
   `${PIN_ROOT}/pins/${ARTIFACT_SHA}/bin/zeo`; keep `args` unchanged. That concrete
   config edit is a consumer adoption step, not authority to rewrite all config.
3. After launcher completion, reconnect that owner once. Record actual new
   process executable/hash and initialize response, tool list and a read-only
   tool response for the selected corpus. A shell `command -v` result alone
   does not prove the client's resolver or running child identity.
4. Preserve protocol errors distinctly from successful-empty results. A bounded
   `initialize`/`tools/list`/`ping` stdio probe can qualify the artifact before
   client switching, but cannot replace the actual installed-client witness.
   Existing mutation/refusal acceptance stays in its isolated disposable corpus;
   do not send test messages or acknowledgements to the live relay.

Consumer restart is an ownership/availability coordination requirement, not
inherently an Operator-credential or visual-judgment gate. If the available
client offers no agent-accessible reconnect, name that exact remaining human
operation; do not claim that all installation work must wait for it.

## Prerequisites and work allocation

| Remaining outcome | Can progress now | Actual prerequisite for completion |
| --- | --- | --- |
| Reporting and selected Principal org hook | Already Go under SOW21/SOW32; use the admitted forms. | No new native/key/eyes gate. Other worktrees require their own reviewed normal adoption, not blanket admission. |
| Receipt observations and terminal-job retirement | Prepare exact request/evidence/helper tuples using retained receipts; one legacy job already retired. | Additional jobs need their own finite controller admission under the established policy. Never edit original plans or infer broad cleanup authority. |
| Pin preview, launcher/MCP preparation | Existing archive and unchanged bootstrap code give a concrete receiving/preview candidate; current selectors and arguments are known. | Admit exact bootstrap form, final qualified artifact and private path custody. Preview and planning need no Ed25519 key, native VM, OAuth or visual judgment. |
| Darwin pin installation and selected launcher/MCP adoption | Prepare exact commands and consumer barrier above. | Qualified signed runtime, actual Developer ID/TeamID and Gatekeeper success, executable receiving admission, then real consumer resolution/readback. Existing code requires these; this review creates no extra signing policy. |
| Archive G17/G21 | SOW36 admits conditional isolated export after exact manifest review; destination `profrod-principal/zero-employee-python-archive` exists privately with Actions disabled. | Export binding `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252`; independent filtered-object/fixture/provenance verification, approved transfer, independent remote comparison and archived-state readback. No native VM or new archive-owner login is presently established as necessary. |
| Active Python retirement and final source gate | Continue resolved invariant/caller ledger and final-source preparation in isolated venues. | Verified independent archive plus replacement acceptance; gate the actual final source and publish through the trusted route. A clean simulation is not main deletion. |
| Draft workflow publication | Exact approved source/receipt/ref packet already exists. | Actual captured remote refusal was missing OAuth workflow scope. Refresh the existing credential through its owner before retry; repo read/push permission alone does not supply that scope. No blind retry. |
| CI provider cutover | Owner's H1 signed-generation/transport implementation and qualification can continue in Linux. | Installed backend/provider guarantee and actual caller integration remain unproved in SOW36. OAuth refresh does not establish conditional writes. Preserve fail-closed public mutation until the signed-preimage contract is met. |
| Actual native interrupted writer recovery G11/G13 | Corrected private harness and offline signer have concrete source/qualification packets; prepare exact target plan and surviving-state observations. | Admitted native custody/capacity, established operator public-anchor provenance and existing key's actual offline signature, signed candidate, then real interruption with both relays unavailable and no lost accepted work/duplicate effects. Source tests are not this native witness. |
| Swift/native package acceptance G04/G16 | Mechanical build/test inputs and hosted/native routes are prepared. | An admitted native venue and toolchain for actual Swift/launchd/package operations; signing/notarization where specified. Operator eyes are required for actual rendered windows/layout, not Go planning or metadata inspection. |
| Separately received release G20 | Preserve existing four-platform archives and actual clean Linux foreground-daemon results. | Intended separately received versioned release, required native signatures and actual install/service/CLI/MCP/upgrade/interruption observations. Same-worker packaging or a renamed directory does not become a separate recipient. |
| Predecessor issue684/PR686 staffing acceptance | Keep its named owner and actual scenario evidence. | Original 69 SA, 13 MX, 16 scenarios and five real operating days remain distinct; elapsed calendar time or migration tests cannot supply them. |

The measured native-capacity decision in SOW34 remains concrete: 40 integer GiB
free minus a 30GiB floor and 8GiB reserve yields a 2GiB cap, insufficient for the
existing 60,000,000,000-byte VM template. Remeasure the complete rule before
starting that template. This is not a blocker for the already admitted Linux
worker, inert receiving or preview preparation, and not authority to trim
unrelated files or silently choose an unqualified native venue.

The observed Developer ID public fingerprint is
`18518F308DBD22D522C9E89E627278C81D5BC754`, team `4CY8NU24K8`. Public identity
enumeration proves neither private-key accessibility nor completed signing.
Likewise the cutover Ed25519 identity is separate: establish provenance of the
existing approved public key for `/Library/Application Support/ZEO/cutover-operator.ed25519.pub`
(Linux `/etc/zeo/cutover-operator.ed25519.pub`) and use its existing signing key.
A missing installed public anchor does not by itself mean the Operator must
mint a new key. CI receipt keys, SSH keys and the Developer ID certificate are
not substitutes. No secret values or private key paths were inspected here.

## Protected daemon boundary and next receipt

Do not use launcher adoption as a daemon rollout. The operating, production,
canary and canary2 launchd jobs in the installed-preimages packet are protected
live consumers. Refresh each exact PID/birth/plist/executable/root tuple before
any separately admitted transition. A canary name grants no disposability.
The elders' real interruption/recovery witness precedes the live writer switch.

The new `daemon approve-offline-v1` can sign a transported canonical plan for
another UID and nonexistent signer-local target paths while binding the exact
remote directory, whole plan digest, authority, actions and expiry. The prepared
invocation must supply `--plan`, `--plan-sha256`, `--directory`,
`--operator-authority`, `--operator-private-key`, `--approval-output`,
`--approval-expires` and only the required repeated `--allow-action` values.
Use the existing key outside the guest, transport only the signed public
approval, and retain normal Engine live UID/path/trust validation. The 8b
distribution's older cutover companion cannot be assumed to contain this verb.

The next reviewable deployment receipt should therefore identify one chosen
bootstrap file/form and runtime artifact, its preview result, and the actual
consumer barrier plan. Native/CI/archive owners can continue their independent
work without waiting for that receipt. This review performed source comparisons,
read-only path/hash checks and documentation preparation only; it did not
repeat qualified tests or upgrade any proposed step to a PASS.
