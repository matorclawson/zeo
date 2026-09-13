---
sow: runtime-local-inference
n: 5
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-13"
updated: "2026-09-13"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator
---

**Created:** 2026-09-13 · **Last-updated:** 2026-09-13 · **Status:** FINDING

# Build the pinned native engine in isolation

This advances SOW04 with a bounded Linux arm64 CPU build experiment under the existing local-inference commission. No runtime code changed: PR117 remains d81737d9fbe3dae3c5af11bf28628385ef9b90be with passing focused/full Go qualification and GitHub runtime/macOS checks. Org PR702 also reports zeo SUCCESS at f314e05c. Issue693 readback confirms comment5650101496 and no newer elders ruling at the read time.

The [self-contained revision 4 review packet](../../briefs/ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-4.md) is 975,409 bytes, SHA256 41ea0130068ea98a80176c4aa601b3c71c1c36b8bcb5e7f12804debf20e87bef. Eleven embedded bodies include the complete prior packet, exact build plan and decoded script, trusted verified signed receipt, full log and all five textual artifacts. The manifest verifies each embedded body against its received source bytes. Previous packets remain unchanged.

Request 53a5b86ee2018d74c400b66b34b2551b01e8b06db56503688311f2790110d8da PASSED at 2026-09-13T02:16:04.931814Z under plan digest 010164bb22794b4090bee2fe36e64c1ad7528e01c57d16f10262162268507f90. The 43,936-byte full log digest is 128b2bd8e67d9660bbc74def6d1d45ea3e408d5ba4d7d788b57096f17e9e7f98. This is ci/zeo/engine-build-experiment, not a replacement runtime check. The upstream source commit/tree were fetched and verified inside the guest; they are separate from the runtime source bundle. CMake was installed only inside the ephemeral container, with the complete resulting package inventory retained. No Python interpreter/package was introduced. Compilation and CLI execution ran as nobody without host mounts, Docker socket or credential environment.

The Linux aarch64 binary SHA256 is 80f02f8f8aa15233e21416b5a16cf4323688d32da91bf8725016c7da482b6784. Version/help completed within their 15-second bounds, required CLI controls are present, selected build exclusions were verified, and ldd reported no missing libraries. System library dependencies remain; this is not a fully static binary. Failed optional compiler capability probes and expected upstream warnings are explained in the current finding. Artifact readback initially refused due to nobody-owned restrictive permissions; read-only guest sudo cat then received all five files with hashes matching the signed log, without chmod or execution.

The candidate binary remains in the isolated guest request work/build/native-engine-experiment directory. No host install, model load, HTTP service, Darwin/Metal qualification or actual inference is claimed. The guest has 3,904 MiB total RAM and no swap, below the received 5,027,783,488-byte model file alone; model execution requires a separately bounded suitable venue. Do not resize the running shared guest or silently change the model profile.

The next substantive work remains independent runtime recovery authority bound to durable job/attempt/engine ownership and resource-specific reclamation evidence, shared-consumer accounting, delegation, source ACLs, scheduling and actual actor consumption. The real native receiving/qualification and observation period remain required. Production admission stays closed and all 80 LI / 16 LM remain unpassed at commission level. Runtime stays Go, with the explicitly commissioned external C++ inference engine; app stays Swift. No migration or release hold is waived.
