**Created:** 2026-10-26 · **Seat:** zeomessenger · **Status:** `BACKLOG` (Architect, 26 Oct 05:24Z)

# Backlog: stage and sign releases through the org's build attestation service

**Problem.** Every Mac release needs the operator: `make stage` signs with the "ZEO Runtime Code Signing" key in his login keychain, which only he can unlock, and `zmsg upgrade --install` can raise console prompts. So a release waits for him (26 Oct: the herd-fix install moved from 06:15Z to an attended step in his morning).

**Wanted.** A release that is built and signed by a service from a merged commit, with a verifiable attestation (commit, builder, hashes, signature), and installed by `upgrade --install` from that attestation without his keychain and without a console.

**What exists to build on.** `make stage` already builds from a commit that is on origin/main and writes BUILD-HEAD and SHA256SUMS; `upgrade --check` already verifies signatures and the pinned designated requirement (certificate leaf plus identifier); the staged tree is hash-listed. Missing: a builder identity that is not a person's keychain, a signing key and its rotation owned by the org, the attestation format and its check in `upgrade --install`, and the TCC (privacy dialog) story for a build that is not signed by the key the grants were made to (slot a/b keeps the previous grants for a rollback without dialogs).

**Open questions for the owners.** Who holds the signing key (zeo-rt SOW-13/14 own the identity); which service builds (the attestation service the org runs); how a grant made to the old signature carries to a new one; and whether the Mac mini installs itself unattended or only stages.

**Not started.** Owner and SOW to be named by the Architect.
