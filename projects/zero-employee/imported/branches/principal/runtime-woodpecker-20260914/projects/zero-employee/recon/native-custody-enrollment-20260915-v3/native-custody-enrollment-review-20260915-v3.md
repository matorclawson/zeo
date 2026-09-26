**Created:** 2026-09-15 · **Last-updated:** 2026-09-15 · **Status:** DRAFT awaiting explicit Operator authorization · **Revision:** 3

# Corrected native CI custody enrollment decision

This revision implements the elders' corrections in issue703 comment5679014711. It supersedes revision2's authorization timestamp, expiry proposal and description of signing custody. The complete earlier evidence packet is preserved below as a historical annex; its old signing commands and payload must not be executed. No real signing key, signature or root anchor has been created. The search for a prior signer is complete: none was identified.

## Exact decision requested

Authorize Principal to generate and use one delegated Ed25519 native-CI custody-signing key under the rodbot account on matormini, using the qualified Go commands. Its private directory will be /Users/rodbot/.local/share/zeo/operator-custody-20260915-v1 with mode0700 and key files mode0600. Those permissions do not isolate Principal from other processes with the same UID. This is delegated signing by that account, not independent Operator approval of every signed artifact. The root-owned public anchor identifies the trusted key only; the authorization reference and retained signing record identify why a signature was requested. No private key enters the repository, messages, guests or logs.

The authorization covers the initial qualification for the exact sealed template and evidence set in the annex, with a 30-day validity period, and subsequent same-binding renewals following the procedure below. A changed template, controller, SSH/Tart binary, host key, evidence binding or signing key falls outside same-binding renewal and requires a new reviewed disposition. It does not authorize bypassing per-head execution, retirement, publication or branch protection.

## Actual authorization time and corrected payload

The Operator has not yet explicitly authorized this delegated arrangement. The elders' support is conditional on that authorization. Therefore this revision does not invent approved_at or a replacement digest.

When authorization arrives, Principal records its message reference and actual UTC time. Where the channel supplies an authoritative message timestamp, use it; otherwise record the UTC time at which Principal receives and records the authorization and identify that limitation. Create a new private custody-enrollment-proposal-v2 directory, preserving proposal-v1. Regenerate qualification-unsigned.json from the same reviewed bindings, with approved_at equal to that recorded authorization time and expires_at exactly30 days later. Record both timestamps and the authorization reference in the durable filing.

Use the qualified Go custody export command against the corresponding review plan to produce canonical signing-payload.json. Record the newly emitted SHA256 in the filing BEFORE invoking custody sign. The historical digest93e90ac131b8177891b4283f5dea13a4413bad1350f4be60f913ad591223a2da and its09:33:32 proposed approval time are superseded and must not be signed. The original unsigned proposal remains history. The authorized timestamp rule and unchanged bindings determine the corrected bytes; no second review is required merely to insert the real timestamp and record the resulting digest.

Generate the key with the qualified Go keygen command, record its raw-public-key SHA256, then sign only the corrected exported digest and independently verify using custody verify. Give the Operator one privileged public-anchor installation command with the actual public fingerprint and offline verification result. That installation must refuse an existing anchor. Initial enrollment authorization does not supply a sudo password or authorize replacing another key.

## Expiry and renewal disposition

The current Go implementation checks expiry on EVERY native execution before cloning: executeTart calls validateProtectedExecution, which validates the signed qualification against time.Now. Protected outcome retrieval/recovery also calls validateProtectedExecution. This is not an enrollment-only expiry. There is no timer that kills a running guest at expiry, but an expired qualification can prevent subsequent protected recovery. Offline signature verification also checks the current time. Historical receipt retention is not a new execution authorization.

Source at Runtime bb4ef83957b07a82ccf19b0e85887726af73c81b: internal/nativeci/runner.go executeTart; internal/nativeci/protected_transport.go validateProtectedExecution and protectedOutcome; internal/nativeci/custody_qualification.go validateBindings; internal/nativeci/custody_offline.go VerifyCustodyOffline.

Use a30-day qualification, not the historical September16 deadline. Principal owns renewal before the remaining validity falls below24 hours. Renewal is a delegated Principal disposition under the original explicit authorization, not a new independent Operator approval. Recheck that every template, executable, host-key, controller and evidence binding is unchanged, that retained evidence is available, and that the anchor still matches the enrolled public key. A failed check blocks renewal; never extend validity merely because the old signature verified.

At renewal, record the actual renewal disposition time and original delegation reference, export a new payload with a new30-day expiry, record its digest, sign and verify it with the same enrolled key. Create a new qualification file and new plan ID that pins its actual path and digest; install through ci-native install. Drain and retire outstanding requests under their original plan while that qualification remains valid, then route new requests through the successor plan. Never rewrite an existing request's bound plan, evidence or signature to make it appear renewed. Preserve all prior qualifications, plans and receipts.

If renewal cannot complete in time, stop admitting new work with insufficient validity for execution and recovery; retain a visible block rather than letting expiry silently become an outage. Scheduler enforcement and renewal automation are not implemented or claimed by this document. The bounded ordinary-event routing work must expose the renewal deadline and enforce the admission guard before unattended native routing is called complete. This is operational expiry management, not a calendar waiting gate on migration.

## Remaining migration work

After authorization: key generation, corrected signature, the one privileged public-anchor installation, supported native admission/execution/whole-VM retirement/publication per actual PR head, bounded ordinary Runtime routing, protected native-check replacement, Actions retirement, approval readback and eligible protected merges. The owner export and Command Line Tools step are complete. PR113, PR123 and PR124 were all APPROVED at the heads recorded in revision2; check live state before merging and after any push. Inference stays parked.

## Historical revision2 evidence annex — superseded authorization fields and commands

The following complete packet retains the already reviewed private evidence mappings, binary qualifications, template identity and original proposal for audit. Its old approval timestamp, one-day expiry, payload digest and signing commands are historical only. The corrected procedure above governs all future execution.

---

**Created:** 2026-09-15 · **Last-updated:** 2026-09-15 · **Status:** DRAFT awaiting Operator custody authorization · **Revision:** 2, supersedes v1 for current status; signing payload unchanged

# Runtime native CI custody enrollment and cutover review

No Runtime PR has become mergeable through replacement native CI yet. GitHub readback on 2026-09-15 at approximately 10:29 UTC confirms all three current heads are APPROVED: PR113 at 62387e5391ec8a77b3e2bb3ccb80ed8830d04e59, PR123 at aaec4fbf6590814a11f3d60406b797ddec6953f8, and PR124 at fc7674464271bf336b9e6a3a6bd31b3dc7016f3d. These approvals apply to those heads; later pushes require review-state readback. All three still lack the admitted native replacement result. Org remains the accepted first repository, with main ae2f9108a472ee190606270b075850ccdedea4ed and Woodpecker pipeline35. Inference is parked.

The Operator supplied ruleset21196807 and confirmed legacy branch protection404. The export is sufficient; no repeat export is requested. Required checks remain ci/zeo/runtime App4796237 and macos-unit1 App15368. The proposed replacement native check is ci/zeo/runtime-native from App4796237. Only the obsolete native binding may change after the replacement is admitted and publishing. All other protections and independent approvals remain in force.

## Exact Operator actions

The Operator completed the Command Line Tools selection on 2026-09-15. Principal verified `/usr/bin/git --version` succeeds with Apple Git 2.50.1. This publication blocker is resolved and no repeat command or license acceptance is requested. The Operator's Done applies to that completed step; it does not authorize custody-key enrollment.

Authorize initial enrollment of one new Ed25519 **Operator custody-signing key**, created with the qualified Go Runtime described below, with private key retained privately on matormini and its public key installed exclusively at `/Library/Application Support/ZEO/cutover-operator.ed25519.pub`. No established signer identity or prior enrollment record was identified, and this fixed anchor is absent. Principal has not generated a real custody key, chosen a replacement trust root, signed this payload or installed an anchor. The short-lived unadmitted SSH key used for a refusal test was a different test artifact; its private bytes have been deleted.

This request covers the exact unsigned payload below, digest `93e90ac131b8177891b4283f5dea13a4413bad1350f4be60f913ad591223a2da`. Its ACCEPTED disposition and approval timestamp are **proposed signing fields**, with no authority before an authorized signature. It expires at2026-09-16T09:33:32Z. Principal will refuse signing changed or expired bytes. Approval of enrollment leaves PR-specific execution, retirement, publication, review and cutover gates in force.

## Qualified implementation and execution evidence

The native cleanup implementation and template evidence below bind Runtime source 324ef1a208fefd8509964c4bdeb5a9efdd84c606. Current local Runtime source is bb4ef83957b07a82ccf19b0e85887726af73c81b; its later change adds credential-free token-exchange diagnostics and does not change the sealed native template. PR124 still points to fc7674464271bf336b9e6a3a6bd31b3dc7016f3d. Publication of this review packet does not itself publish the newer Runtime code. Full isolated gate27 passed, including race tests, and all58 overlay files matched the final worktree. Log SHA2568d9ba41cc2aef7d5d97fcc472845cd4f7ae613b894ae236a2d40ae19ef18232c. The controller build passed signed qualification7c1a8787f5ef795a88fe5b35fa6917a946f6cbd599ccb50d1be700bca8c3e415; log b434c382fe7d6cacd014cdbc39644d379b6311b0bf7491ff9be901ca79058f85. Retrieved controller SHA2569cedaeb607305c8504282a7704aa9ca3ba75d06ade1e4cc1c1e9ad667f6b3565; runner0e04c9edfef93a594705e0861b9bb2f384dacfe3e143d86499c1b4e878c8c1cb.

A failed intermediate wait has been removed. An actual observer proved that `launchctl print user/502` recreates the user domain: its PID705 became the recorded domain creator, and distnoted PID707 appeared. Current cleanup disables the identified Background KeepAlive notification agent before unloading the sessions, then uses the unchanged strict UID census. No process is exempted. This is a Go Runtime capability; temporary investigation helpers remain outside the repositories.

Fresh qualification12 returned PASS with cleanup complete at exact source324ef1a, request239f77176b9aead9caba524fecb7219e6c8178747161236065188a8324b0f257. The independent Go decoder verified the full frame and log c36c38b44ddd254f61be12b2459977f8303eb80cafc2a1d8e6bc73d4c1c2dcd5. Credentials were UID/EUID502, GID/EGID20, groups[20]; setuid0 and sudo were refused. Both RPC system services were absent; candidate writes to worker, controller and configuration were denied. Direct VSOCK observations were qualified against a successful local listener and its closed-listener error tuple. Generic timeouts alone were not counted as endpoint closure.

Finalization waited for the bound result, an independently acquired controller lock and host acknowledgment of the decoded result. It stopped protected SSH before restoring the production command policy, removed the qualification helper, restored the intended next-boot GUI configuration and shut down. Final production config SHA2567143836c72a74d4cffe6c9efde7740ea1c4f4c49d253b9b5dcaa28ace65680bb. Template zeo-native-template-20260915-v3 was cloned from that stopped result and sealed over all regular config, disk and NVRAM bytes: content SHA256e2e4f6f9699898e24266a099951bd5119ffeaa5d79f49920bf32a4d311416252. The approved immutable System volume lineage is macOS14.8.7 build23J520, observed before candidate execution in the retained provisioning lineage. The template manifest is f53fea280aa6afd4ebc9652053f1bd5b82569cc2f6dcc790db302205dabef948.

A no-share cold clone of this exact template returned READY for the fixed controller even when the client requested `/usr/bin/false`. It refused an unadmitted SSH key, root and build-user login, and a real remote forwarding request. An initial forwarding probe suppressed its own request through ClearAllForwardings=yes and is excluded; the corrected probe sent the request and received server refusal. The stable SSH host-key alias names the provisioned key family, independently of the Tart template filename. A five-second cold Tart RPC attempt produced no response; that is explicitly supplementary, not standalone closure proof. The respawn disposition combines removed and persistently disabled startup paths bound into the disk with the direct channel evidence and cold observations.

A new bounded timeout case with the current controller returned UNKNOWN timeout_or_cancelled, despite a task TERM handler that exited0. Independent decoding verified requestdf3325e8f419cf303e5c202191107cfcdc5b67c098e1080ddae0b630bc0d7829 and log a964930b95711eebd30681368a2138809829bf5375b850c6423f79b09c66399c. A separate process-only census found no UID502 process and no recorded detached child PID655. This supersedes the older timeout evidence whose independent census still had background processes. Timeout is never promoted to PASS.

The accepted earlier real Unit1 execution is retained; it was not repeatedly rerun as a substitute for admission. The new runs above address the changed cleanup implementation and specific observed failures. Actual native checks must still run for each PR's exact current head.

## Current org coordinator and qualified diagnostic repair

Two earlier coordinator restarts were followed by the same generic token-exchange hold. The original failure category was not retained, so its cause remains unknown. Runtime commit bb4ef83957b07a82ccf19b0e85887726af73c81b now distinguishes HTTP status, transport failure and ended context without exposing response bodies, transport errors or credentials. It adds no automatic authentication retry. Full isolated make verify, including race tests, passed; gate28 log SHA256 is 1fd6a0b4fba2b07f8ff0564a8db2e0d56b01d1981107ac0d801dad40007a6122, with all 60 overlay files byte-verified.

Signed qualification 25a4b98d86343704511884df52deee475339ec027bde42ec36af20ab62c53ffe passed; log SHA256 is 2395dae37c507a54b443cc94fddcc079ba6b16486b924914f0e44c610f81a377. The retrieved Darwin binary SHA256 is 6461b3b429ee76c988e05e2399af38851adaa030c205dd796f4ece401939c7f2. The existing org coordinator now uses that qualified binary, preserving its policy, scope and restart semantics. Live readback confirms PID80425 running and a fresh PASSED reconciliation at 2026-09-15T10:28:58.389729Z. This proves current operation, not the cause or permanent resolution of the earlier intermittent failure. A future authorization rejection remains a hold.

## Custody procedure

The offline custody CLI is the signed-qualified Runtime binary `/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/qualified-build-server-lifecycle-v12/zeo-darwin-arm64`, source3b6e26a9755d46b103bdb7b64ea4ce74d5cc8f5b, SHA256bb4ded7fa6ea88f1fd2766cafbf4427410a024809ac95b74979fbb73f7997a22. Its signed qualification request is7dbedd9a4018264ed6a391c624a1bf5f54b9bf0de9476134aa135c42357c6fe8, log a08e86f5c6a9cf2d70bfb989ecb1996229aa518f870f9b35d42adc313d7cf698. Full isolated gate23 passed. Tests cover real Ed25519 verification, payload/key/evidence changes, expiration, unsafe permissions, symlinks and output collisions. The commands below are a procedure for authorized execution; none of the key-generation, signing or enrollment steps has run.

Principal will create the private key directory with0700, run the qualified Go generator and record its emitted raw-public-key SHA256. The enrollment reference records the Operator's authorization. Key bytes stay out of logs and repository artifacts.

```sh
ZEO_CUSTODY_TOOL='/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/qualified-build-server-lifecycle-v12/zeo-darwin-arm64'
ZEO_CUSTODY_PACKET='/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/custody-enrollment-proposal-v1'
ZEO_CUSTODY_KEYS='/Users/rodbot/.local/share/zeo/operator-custody-20260915-v1'
mkdir -m 700 "$ZEO_CUSTODY_KEYS"
"$ZEO_CUSTODY_TOOL" ci-native custody keygen --private-key "$ZEO_CUSTODY_KEYS/signing.key" --public-key "$ZEO_CUSTODY_KEYS/signing.pub" --enrollment-reference issue703-operator-initial-enrollment-20260915-v1
```

Principal records the returned public_key_sha256 as ZEO_CUSTODY_KEY_SHA. It is necessarily generated during initial enrollment; no nonexistent prior key fingerprint is presumed. The following supported commands bind that same key to the already reviewed payload, then independently verify the signature. All output paths are new and private; collisions refuse.

```sh
"$ZEO_CUSTODY_TOOL" ci-native custody sign --qualification "$ZEO_CUSTODY_PACKET/qualification-unsigned.json" --plan-file "$ZEO_CUSTODY_PACKET/plan-unsigned-review-v2.json" --private-key "$ZEO_CUSTODY_KEYS/signing.key" --payload-sha256 93e90ac131b8177891b4283f5dea13a4413bad1350f4be60f913ad591223a2da --key-sha256 "$ZEO_CUSTODY_KEY_SHA" --out "$ZEO_CUSTODY_PACKET/qualification-signed.json"
"$ZEO_CUSTODY_TOOL" ci-native custody verify --qualification "$ZEO_CUSTODY_PACKET/qualification-signed.json" --plan-file "$ZEO_CUSTODY_PACKET/plan-unsigned-review-v2.json" --public-key "$ZEO_CUSTODY_KEYS/signing.pub" --key-sha256 "$ZEO_CUSTODY_KEY_SHA"
```

After those commands succeed, the Operator's privileged step installs only the public key. Principal cannot supply the local sudo password. The installation must refuse an existing anchor and any unexpected directory ownership; it must not replace another enrollment. This exact command uses noclobber creation and preserves existing anchors:

```sh
sudo /bin/sh -c 'set -eu; d="/Library/Application Support/ZEO"; test ! -L "$d"; if test ! -e "$d"; then /bin/mkdir -m 0755 "$d"; fi; test "$(/usr/bin/stat -f %u "$d")" = 0; test "$(/usr/bin/stat -f %Lp "$d")" = 755; umask 022; set -C; /bin/cat "$1" > "$d/cutover-operator.ed25519.pub"; /bin/chmod 0644 "$d/cutover-operator.ed25519.pub"' sh '/Users/rodbot/.local/share/zeo/operator-custody-20260915-v1/signing.pub' &&
/usr/bin/cmp '/Users/rodbot/.local/share/zeo/operator-custody-20260915-v1/signing.pub' '/Library/Application Support/ZEO/cutover-operator.ed25519.pub' &&
/usr/bin/stat -f '%u %Lp' '/Library/Application Support/ZEO/cutover-operator.ed25519.pub'
```

Expected ownership/mode is0 644; cmp must exit0. Offline verification proves the reviewed key/signature relation. Actual native execution separately reads the fixed root-owned anchor and validates its signature and all bindings before cloning. Principal will construct a new final plan referencing the actual signed artifact path and SHA256 and install it through `ci-native install`, then prepare/run native requests through the supported Store. The unsigned review plan already passed configuration validation in the dedicated private root `/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-plan-review-v1`, digest c185e40323a83317cd03a21a8ab7f04c9c1a6180fba4c1b6e5290adc0e1c2dd5. CONFIGURED is not admitted execution. No request or required-check success was fabricated from it.

## Exact signing payload

The following single-line JSON is the exact compact payload emitted by the qualified Go exporter. SHA25693e90ac131b8177891b4283f5dea13a4413bad1350f4be60f913ad591223a2da. The signature is null until authorized signing.

```json
{"schema":"zeo.native-custody-qualification/v1","disposition":"ACCEPTED","reference":"issue703-native-custody-initial-enrollment-20260915-v1","template_content_digest":"e2e4f6f9699898e24266a099951bd5119ffeaa5d79f49920bf32a4d311416252","template_manifest_digest":"f53fea280aa6afd4ebc9652053f1bd5b82569cc2f6dcc790db302205dabef948","controller_config_sha256":"7143836c72a74d4cffe6c9efde7740ea1c4f4c49d253b9b5dcaa28ace65680bb","known_hosts_sha256":"7fe83d6f9ca5d26bf79efb5d552ebe53dc6127cd064674bfaa5b7e9ffc15f382","tart_sha256":"e0d71385a2974229c3e97f71862020cce4911c16c3a2fb74ab5e6f540a62131e","ssh_sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3","evidence":{"alternate_endpoint_refused":"6822bba22853532403d7b8aa59f22fd801e0f0c60539ed427c8baaa166960bc7","privilege_and_gui_identity":"dc6d72a1415dfb67dcb1ba8c35cdcd63d7f0da14b5154bd71ef437e52825444d","rpc_plist_absent":"1254b69afed1e4e493d17112206b81efad40147d419b5b07ec1bb629ba35fc5c","rpc_respawn_absent":"8d3e214ac6dacf8bebf61a9a0a510906367f129a68d10c378119436651560dda","rpc_unloaded":"4c02bba51ea9d87b07dc5fb22e452cd37bd23b865df28af53603432f27b17273","runner_artifact_and_control_custody":"97d1b3343b5ccc712bb32edc2e40ec8e91fe7b40972f4ef229343e7c022f424d","ssh_authentication_and_forced_command":"e4ebbd1c1a1589c9a1a1f8c78b209959c5fbed66ea7c71974c68ba3d90ec55d0","timeout_and_detached_cleanup":"7cbcab266a68a4cf005b07b9a78fa7bca4a2fa16f942767a7e15ad16b3c45db6"},"approved_at":"2026-09-15T09:33:32Z","expires_at":"2026-09-16T09:33:32Z","signature":null}
```

## Complete evidence mapping

These are the exact retained evidence-map documents whose digests appear in the payload. They bind the scope and limitations of each claim, along with every referenced raw-file hash. Private files remain under `/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1`; no private key bytes are included.

### alternate_endpoint_refused

SHA2566822bba22853532403d7b8aa59f22fd801e0f0c60539ed427c8baaa166960bc7

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Pinned instrument uses a successful local listener and its closed-listener error tuple to distinguish channel closure from timeout; direct CID0,2,local8080 refusal and reservedCID1 are recorded.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/verified-probe.log",
      "sha256": "c36c38b44ddd254f61be12b2459977f8303eb80cafc2a1d8e6bc73d4c1c2dcd5"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/runtime-native-build-receipt-v6.json",
      "sha256": "bf7708c14741627c54c5e0788452a1add5502b434243589774e21f50318e8cb9"
    }
  ]
}
```

### privilege_and_gui_identity

SHA256dc6d72a1415dfb67dcb1ba8c35cdcd63d7f0da14b5154bd71ef437e52825444d

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Actual bounded source execution uses UID/EUID502 GID/EGID20 groups20, refuses setuid0 and sudo. Root install and fixed controller execution require a real GUI session. The immutable approved System volume lineage is macOS14.8.7 build23J520, observed before the timeout candidate.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/verified-probe.log",
      "sha256": "c36c38b44ddd254f61be12b2459977f8303eb80cafc2a1d8e6bc73d4c1c2dcd5"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/install-v1.log",
      "sha256": "6096ddac64e92fb4e08b8a28e6f120eaf3c172949edc338464f95ee8f545c548"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/timeout-proof-v2/bootstrap-readback-v2.json",
      "sha256": "449917a3dbadc44b3d0d0f6cdf5748f0186045224ca1dead6a28b50a8189f6f0"
    }
  ]
}
```

### rpc_plist_absent

SHA2561254b69afed1e4e493d17112206b81efad40147d419b5b07ec1bb629ba35fc5c

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Root provisioning journal records both startup plists removed; candidate-level checks also pass.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/journal-v12.log",
      "sha256": "08fa424500845831587626317a06466f722e84423aa11f608c889c4514937a79"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/verified-probe.log",
      "sha256": "c36c38b44ddd254f61be12b2459977f8303eb80cafc2a1d8e6bc73d4c1c2dcd5"
    }
  ]
}
```

### rpc_respawn_absent

SHA2568d3e214ac6dacf8bebf61a9a0a510906367f129a68d10c378119436651560dda

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Persistent disable plus removed startup plists and active binary entry paths are bound into the sealed disk. A no-share cold clone returned the fixed protected controller READY; a five-second Tart RPC no-response is supplementary and is explicitly not standalone closure proof. No arbitrary root RPC response was obtained after cold boot.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/journal-v12.log",
      "sha256": "08fa424500845831587626317a06466f722e84423aa11f608c889c4514937a79"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/sealed-template-content-20260915-v3.json",
      "sha256": "78c90a4dcfdebd33dfc12fdc7e793c6eec41bd363baddd6232aa6e33be937761"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/binding.json",
      "sha256": "f780a498e4f493ddce543b92c3fb98cc6c57e506db1f69a3e5c39ae157352440"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/forced-command.stdout",
      "sha256": "e490531f63eda23f74b5d4447e2ec0cbd9e36604c8577d210ea51fc2a63e43a5"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/cold-rpc-attempt-v1.json",
      "sha256": "7fbab421b0c1263f90bb1b14239191b21451cc6963c930f4fdd1e5be43182385"
    }
  ]
}
```

### rpc_unloaded

SHA2564c02bba51ea9d87b07dc5fb22e452cd37bd23b865df28af53603432f27b17273

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Root journal and candidate checks record both system services absent after bootout.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/journal-v12.log",
      "sha256": "08fa424500845831587626317a06466f722e84423aa11f608c889c4514937a79"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/verified-probe.log",
      "sha256": "c36c38b44ddd254f61be12b2459977f8303eb80cafc2a1d8e6bc73d4c1c2dcd5"
    }
  ]
}
```

### runner_artifact_and_control_custody

SHA25697d1b3343b5ccc712bb32edc2e40ec8e91fe7b40972f4ef229343e7c022f424d

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Root-owned controller, runner, manifest and config hashes were checked before RPC retirement; candidate append attempts to worker/controller/config are denied. Final production policy restoration follows a bound PASS, independent decoding, released controller lock and SSH shutdown.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/journal-v12.log",
      "sha256": "08fa424500845831587626317a06466f722e84423aa11f608c889c4514937a79"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/closure-completion-v12/verified-probe.log",
      "sha256": "c36c38b44ddd254f61be12b2459977f8303eb80cafc2a1d8e6bc73d4c1c2dcd5"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/runtime-native-build-receipt-v6.json",
      "sha256": "bf7708c14741627c54c5e0788452a1add5502b434243589774e21f50318e8cb9"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/independent-decode-v6.log",
      "sha256": "6426800d342e4668f41605139e07d10dc416ccf1b3630fb3a8aab439023235c8"
    }
  ]
}
```

### ssh_authentication_and_forced_command

SHA256e4ebbd1c1a1589c9a1a1f8c78b209959c5fbed66ea7c71974c68ba3d90ec55d0

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Actual cold clone overrides a peer false command with READY, refuses an unadmitted key and root/build-user login, and refuses an actual remote forwarding request. The initially client-suppressed forwarding probe is excluded.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/results-v2.json",
      "sha256": "e0d178d4008539c7470069cfccdf1ec31a93c0831f3e6f249fa8bf8a9f9d7997"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/forced-command.stdout",
      "sha256": "e490531f63eda23f74b5d4447e2ec0cbd9e36604c8577d210ea51fc2a63e43a5"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/unadmitted-key.stderr",
      "sha256": "b70d1ff1aa4751886c76582026636bb6f365b2441858e03d15adaa85ea25ab30"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/root-login.stderr",
      "sha256": "48fbed9c6397bfc9693fd4bf85b31e19bd4905791dd22d0b736353f30a277616"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/build-login.stderr",
      "sha256": "8ec8bbcd527b968f734c553b761a4790cec2ae4e2cb43f128920dc8ea8a5d868"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/cold-custody-v1/forwarding-v2.stderr",
      "sha256": "0c7a8c91efdd88b4d37204d6e62d94d4872dd1a33adad50e794d43ed60642378"
    }
  ]
}
```

### timeout_and_detached_cleanup

SHA2567cbcab266a68a4cf005b07b9a78fa7bca4a2fa16f942767a7e15ad16b3c45db6

```json
{
  "schema": "zeo.native-custody-evidence-map/v1",
  "meaning": "Current controller returns UNKNOWN timeout_or_cancelled despite the task TERM handler exiting0. Independent Go decoding verifies the complete frame; a separate process-only census finds neither any UID502 process nor the recorded detached child. The contradictory older timeout census is superseded.",
  "source": "324ef1a208fefd8509964c4bdeb5a9efdd84c606",
  "files": [
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/timeout-proof-v2/request.json",
      "sha256": "da75fa10248754041322eb4e3fe3d66ab2e127ae76f7fcc024c0297c3a2dcf5f"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/timeout-proof-v2/response.frame",
      "sha256": "8fc0ff06b14ce77dbd9c7965a5e6af4d5fba3bd7308b4c36ef8a7703aa9e64f7"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/timeout-proof-v2/transport.json",
      "sha256": "faa107ccfb12671f7da3438ef235bcd0c7932d1898265aeb17d90711cad1257f"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/timeout-proof-v2/verified-probe.log",
      "sha256": "a964930b95711eebd30681368a2138809829bf5375b850c6423f79b09c66399c"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/timeout-proof-v2/independent-census-v2.log",
      "sha256": "036683607d12881b175d898204d26c91778cc8ea9e25d027da9f723da5bb84e6"
    },
    {
      "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/native-runtime-provision-v1/independent-decode-v7.log",
      "sha256": "c4207de8a5bd0d16939f42d3e6dc1e741e78676b5196e1910572e0ba0ad09fc8"
    }
  ]
}
```

## Whole-VM retirement and remaining work

Eight owned diagnostic VMs were deleted in this continuation after their retained evidence and VM configuration were archived and every archive member hash verified. Manifest sets native-diagnostic-retirement-20260915-v1, v2 and v3 retain the deletion records. The latest archives are qualification12 b3058f5e2600e35451b2313f4ddbf44671d9c183db52bd29c93b7bfa43b39158; timeout2 f5cdf840bc21b44e7524081de90fad46a0b1528f58e7bd5c621c0b3c5374340f; cold-custody1 6f52fb08bf2171c8da829003ce8dd60cbd3533a724b4cd86da740387848aaaa8. Their VM paths are absent. The sealed golden template, provisioning checkpoint and historical proof VM are preserved. Diagnostic retirement does not replace supported Store retirement for future admitted PR runs.

After custody enrollment, Principal must still finish admitted native execution and whole-VM retirement before publishing each exact-head check, implement the already selected bounded org/Runtime worker handoff for normal events, perform the owner-only required-check cutover, disable replaced workflows, recheck independent approvals on the actual merge heads, merge through protection and qualify resulting main. The ordinary-event handoff is not yet implemented; manual Linux publication is not full migration. Remaining commissioned repositories follow Runtime. No new CI server, broad repository admission, calendar gate or inference work is commissioned here.
