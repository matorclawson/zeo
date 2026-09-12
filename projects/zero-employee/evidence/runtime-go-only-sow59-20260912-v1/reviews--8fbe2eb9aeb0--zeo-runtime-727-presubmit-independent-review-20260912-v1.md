**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

Independent source review completed at 20:44 UTC. The v3 supervisor has a concrete deadline-arbitration defect requiring correction before use. The packet is deliberately incomplete, with unresolved actual artifact pins and empty script/readback arrays; this review does not admit execution. No signing, credential access, helper invocation, executable-mode promotion, package creation, candidate build or test occurred during review.

## Exact scope read

All bytes of the following files were read, including the complete supervisor implementation and preparation limits:

| File | Bytes | SHA256 |
| --- | ---: | --- |
| `/tmp/zeo-runtime-package-presubmit-supervisor-template-20260912-v3.rb` | 16684 | `7f2b8deb976161a6b8d04596e737a2d4afca6a6dc808da7925aaa713213a6701` |
| `/tmp/zeo-runtime-727-package-presubmit-template-20260912-v2.json` | 7991 | `957a11a7ad4a46361266a7b99e80635a6c4f676821be47c801e100fe4801ec1c` |
| `/tmp/zeo-runtime-727-package-presubmit-stage-20260912-v1.sh` | 3206 | `34d4463eca531a405da495c05d3b0c0d8f4576724952f1148f65c33d00c3872c` |
| `/tmp/zeo-runtime-727-presubmit-supervisor-preparation-20260912-v1.md` | 3145 | `1e2a4a799e905cd57945cbbf81035cfc8704d8708ab07a9ec75c5d6961df7fd1` |
| `/tmp/zeo-runtime-727-darwin-package-input-preparation-20260912-v1.md` | 2468 | `4123a7a58565c7600cde190e6f97622b75857a14bc0a9c52ed12171f139454f8` |

The complete committed `scripts/package-zeo-runtime-v2.sh` and `scripts/sign-zeo-binary-v5.sh` were read through Git at source `727ac7cb32e70bfea4220a7c90a38fa6f324ae2c`. An independent inert byte comparison confirms the prepared stage is exactly the package producer prefix before `NOTARY_AUTH=`, followed only by its disclosed stop comment and package-path print. Full producer SHA256 is `08482be5772729cf2beda18b8416917fe0f5b1c1ff24cb2c717bb8a14651a77e`. No source file was executed for this comparison.

## F1 — completed child can bypass an expired deadline

In `run_exact`, after both capture pipes close, the loop calls `monitor_internal_logs`, then `Process.waitpid2(pid, Process::WNOHANG)`. When `found` is non-nil, it stores the status, marks the leader reaped, and breaks. The deadline is tested only when no completed status was returned. A child that has completed while the observer resumes after the deadline can therefore yield exit zero and no error. This contradicts the advertised fail-closed native-phase budget even though the initial and pipe-drain deadline checks are present.

Required correction: observe deadline exhaustion before accepting completion and again after obtaining a completion result. If a result was reaped, preserve that fact before any refusal so cleanup never signals a reaped PID. An already expired deadline with an already completed zero-exit child is a necessary negative discriminator; a within-deadline zero-exit child is the positive control. This is a source finding, not a claim that the affected signing attempt actually ran. Tooling and Principal received the finding before any admission.

## Reviewed bounds and retained limitations

The template rejects unresolved admission sentinels before input reads. A final exact packet hash is the authority for its argv, environment, paths and expected tool identities; this runner is not a general untrusted-plan admission parser. The final packet must be independently read after all 23 receiving-member bindings, result/index pins, manifest/helper hashes, two scripts, source-pins record, and 27 native readback commands exist. Current nulls and empty arrays remain a real prerequisite.

Inputs use regular-file, ownership, mode, digest and descriptor/path identity checks. The new output root refuses reuse and is private. Child environment is explicitly cleared; fixed native tool paths are hash-bound before and after the native phase. Only the qualified release helper is promoted from 0600 to 0500 among received binaries. The stage executes the copied package/signing scripts and selected helper subcommands; the nine runtime payload commands are signed and copied, not launched. The result's `candidate_executed:false` must be understood with that explicit helper-execution distinction.

The native deadline covers the one package stage and 27 subsequent checks collectively. Trusted input/output hashing and fsync are outside this clock, as disclosed. Captured stdout and stderr each retain at most 2 MiB and overflow refuses the operation. Redirected internal logs are polled against 2 MiB; the hard per-child regular-file ceiling is 128 MiB, so polling is not represented as a strict peak bound. Cleanup targets only the process group created by this supervisor while its leader is unreaped, allows two seconds after TERM before KILL and a further bounded drain, and reports failure to reap rather than inventing successful cleanup. Final corrected deadline arbitration still needs review.

The source-free signer legitimately records Git provenance as `unknown`; adjacent exact script/source pins and the fresh manifest must bind source727. Original signing retains Developer ID Application certificate extraction, Apple's chain policy verification, exact application leaf fingerprint, hardened runtime, timestamp, identifier and designated-requirement checks. The supervisor additionally compares each of nine records to native display and requirement readbacks, the exact source, input and signed hashes, namespace, team and expected leaf. It requires all staged bytes to equal the signed copies, exactly nine names plus the relative `sow-lint -> zeo` alias, private OUT0700 and all four payload directory modes0755.

The package stage retains Developer ID Installer signature and leaf checks and expected path-list validation. Those do not prove decoded package file contents, BOM ownership or permissions. The supervisor correctly leaves `decoded_payload_verified`, `notarized` and `installed` false. A separately bounded decoder/BOM receiving stage and later notarization/receiving evidence remain required. This report does not claim a complete offline release guide, stable release, G20, installation, activation, Swift DMG qualification or render acceptance.

Custody relies on private ownership, trusted OS tools and cooperating processes. Held descriptors and repeated checks do not establish arbitrary hostile same-UID/root race isolation; that actor can also alter executable memory and trust material. This is the previously stated Principal trust boundary, not a new atomic-integrity claim.

## Disposition

F1 requires a new immutable supervisor revision. Actual source727 receipt bindings and final packet remain pending in this reviewed template. Apart from F1, no additional concrete source blocker was established in the fully read bounded template. Principal admission and actual execution/receiving remain separate from this source review.
