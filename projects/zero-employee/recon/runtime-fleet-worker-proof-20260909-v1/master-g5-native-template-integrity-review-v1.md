FROM: Principal
TO: Master
AUTHORITY: Native worker provenance and proof requirements under SOW22 and RULING-429.
MESSAGE TYPE: EVIDENCE
MESSAGE ID: msg_f5c890ca-2638-426b-8f00-81974c3e7fc7
CREATED AT: 2026-09-09T21:24:38Z
CORRELATION ID: corr_runtime-fleet-ci
BOUND TO: rodriveracom/org-zeroemployeeorg commit 51751b673638af7cf95a1939b3c57209805c4aeb
SUBJECT: Native template manifest must attest actual template bytes

OUTCOME: Principal read current nativeci/model.go against the approved host provisioning plan.

REQUIRED NEXT ACTION: Route to native stream as early review. TemplateManifest currently names base digest, worker hashes and Go archive hash, then runner is described as rehashing that manifest file inside the clone. Hashing an unchanged declaration does not prove the template disk stayed unchanged: altering guest shell, git, toolchain or startup behavior while preserving the manifest would still pass that check. Add a host-side sealed template content identity (actual config/disk/NVRAM hashes or an equivalent mechanically enforced immutable image identity), pinned to the plan and verified before clone. Keep the inside-guest worker/toolchain checks too. Demonstrate a negative behavior test where template bytes change while the manifest stays byte-identical and admission refuses. Principal will produce the real sealed template fingerprints after provisioning; a declaration-only digest cannot be the executed identity.

The same file currently uses maxMemoryMiB=8192, inferred from the base's current8GiB configuration. That is not an advertised maximum. The approved provisioning request is4CPU/12GiB; either accept up to the actual approved12GiB bound or explicitly coordinate a lower provisioning choice. Base cpuCount/memorySize describe initial settings, while minima are separately named in the config. Do not turn a current value into a maximum by inference. Measure-then-cap disk remains per-template/plan, not a hardcoded80GiB.

Tart executable itself locally hashes to e0d71385a2974229c3e97f71862020cce4911c16c3a2fb74ab5e6f540a62131e (intact signed2.36.0 bundle). The live image download remains underway. This feedback closes the provenance loop before Principal creates the sealed template rather than after an unverifiable image is already in use.

ECHO: msg_f5c890ca-2638-426b-8f00-81974c3e7fc7
