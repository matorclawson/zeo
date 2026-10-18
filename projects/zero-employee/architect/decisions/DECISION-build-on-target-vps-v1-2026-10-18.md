**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# Decision: build and attest the Linux binaries on the target VPS itself, wipe the toolchain, then deploy (v1)

**Decided by:** the operator, 2026-10-18 about 00:30 BST: "What happened to the deploy of zeomessenger and zeort in hetzner? if we need to sign in linux, we can use that same instance, do the signing, wipe things and then deploy, it's so easy".
**Why:** the deploy has waited only on a Linux ARM64 venue. The council cleared all six hosting packets (zc-zmsg-v08-e538-v1), but Runtime's writer and the runner need a native Linux build and conformance run, and pomar-guest's Ubuntu guest is not booted yet. The target server zeo-internal-production-01 (2.31.38.53, Hetzner CAX11, Ubuntu 26.04, ARM64) IS that venue, and it is not live yet.

## What is decided
1. **One attended build stage on the VPS, before it goes live (BUILD0):**
   - a throwaway build user with no keys;
   - the pinned official Go toolchain (size and sha256 checked);
   - the exact sources arriving as git bundles from the Mac mini, sha256-checked: zeoruntime at protected main 8addbd09, and zeomessenger at the council-cleared release commit;
   - the build, and the native conformance suites (Runtime's 18 steps; zeomessenger's runner and CD tests);
   - output: each binary's sha256 plus the transcripts, copied back to the Mac mini;
   - then wipe the build user, its home, the toolchain and the sources, and read back that they are gone.
2. **Attestation, the council's amended chain (H1 to H5):** the council reviews the tree at the exact commits, the conformance transcripts and the binary sha256s. A second build must give the same sha256: either a second clean run on the VPS, or pomar-guest's guest later. If the two differ, nothing deploys. One adoption record binds it all, and RN1 pins the sha256 under zeomessenger's release signature.
3. **Then deploy:** zeomessenger's cleared packets in order (CD0 to CD3, RN0 to RN2, BK0 to BK6, WT1, then the cutover M1 to M3, CL1 and CL2). From then on, every merge to main deploys itself.
4. **Must NOT:**
   - no deploy key, signing key, operator key or secret on the VPS during BUILD0;
   - no network service started by BUILD0;
   - nothing left behind (a readback lists the removed paths);
   - the build user can't reach the tailnet ACL or other hosts;
   - the paste has zero '||' and a pipe-free hash check;
   - it runs from the operator's iMac through the Mac mini jump host, as root via the K1 key.

## Owners
- **zeo-rt:** the Runtime writer part of BUILD0 and its conformance steps.
- **zeomessenger:** the packet itself, its runner and CD tests, and the sequencing after it.
- **The council:** reviews BUILD0 before it reaches the operator, then the transcripts and the adoption record.
- **The Architect:** puts the reviewed packet on the operator's page.
