**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE

# Independent fresh remote archive receiving review v1

Verdict: PASS for the commissioned fresh remote receiving and resealed-state checks. This is a data review after the Principal performed the separately authorized append/reseal. This reviewer performed no remote mutation, checkout, archived-code execution, product build, or installation.

## Exact scope and evidence

Target: `profrod-principal/zero-employee-python-archive`, repository ID `1366839070`.
Approved PLAN manifest SHA256: `bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9`.
Original accepted manifest SHA256: `838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152`.

Evidence root: `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/org-support-remote-independent-20260912-v1`.
Fresh receiving repository: `repository.git` beneath that root.
Final data-review receipt: `acceptance-v1.json`, SHA256 `ec76a0adae31ac651c9cb5e26be747b090c7e2b45e6e5721ec2b85a6c3eaa542`.
This reviewer-authored receipt is not a cryptographically signed controller execution receipt. It records the result and hashes all retained command/status/API/ref/raw-review evidence.

## Fresh receiving method

Created an exclusive private directory and an empty bare SHA1 repository with an empty Git template. Fetched the exact twelve expected refs directly over HTTPS from the target repository, without local object reuse, a local copy, configured remotes, force updates, wildcard refs, tags, recursive submodules, FETCH_HEAD writing, or automatic maintenance. Remote refs were independently advertised and compared before and after receiving.

Used the already established principal credential route through the pinned installed Git and gh binaries. The environment was explicitly reconstructed with GH_CONFIG_DIR pointing to the established principal configuration, interactive prompting disabled, global/system Git configuration disabled, replace objects and lazy fetching disabled, and hooks disabled. No credential file contents, token values, keychain entries, or authentication-probe output were read or printed. Retained invocations record environment variable names only.

Installed binary digests checked before receiving:

- Git `/opt/homebrew/bin/git`: `5f0351f649aa1321345229d5256fc8043517778b134a3b4571ecdc3818f124b2`.
- gh `/opt/homebrew/bin/gh`: `35738aea857d9d50963b49920321d1e5b175d4658b4689c1eead2d1d13a29efb`.

## Complete raw object and closure findings

Read every fresh packed object body using installed Git cat-file, then independently recomputed its Git SHA1 from the typed object header and body, and its raw-body SHA256 using Ruby standard-library digest operations. Every OID, type, byte length, and SHA256 matches the approved PLAN.

- 7,497 objects; 71,481,420 raw body bytes.
- 3,707 blobs, 3,011 trees, 779 commits.
- Every one of the old 7,404 objects and eleven old ref bindings is preserved exactly.
- Stored object set equals the independently traversed reachable closure and the PLAN object set; no extra or unreachable object was received.
- Tree entries and commit edges were parsed independently, with referenced object existence/type and duplicate tree-name checks.
- The only added ref is `refs/heads/python-appendix-20260912-org-active-support-v1` at `be3903be7a3c9319e0210144140f9e82beb82a45`.
- That commit has zero parents, with tree `dcde5346bca3e5e7dd28fcb165b45de2725b85a2`.
- Its tree contains exactly 83 paths: the 81 admitted original paths plus README.md and ORG-SUPPORT-PROVENANCE.json. Its closed graph contains 98 objects, sharing five old objects and adding 93.
- Strict full fsck without reflogs returned exit 0 with empty stdout and stderr.

Detailed exact refs, filesystem inventory, digests and findings: `raw-review-v1.json`, SHA256 `81c54343841fef6a36f078a22114f751a2d48155589e6f7e3d1811a2ee928ea8`. Its intermediate status intentionally says pending final settings readback; the later acceptance receipt closes that remaining check.

## Local repository custody

The fresh repository contains only HEAD, the minimal Git init core configuration, twelve loose ref files, and one pack/index/reverse-index triple. HEAD points to `refs/heads/archive-info`. All repository nodes are owned by the reviewing UID with no group/other permission; regular metadata/ref files are 0600 and packed files 0400. Directories are private. No symlink, special node, hooks, alternates, shallow boundary, graft, replacement ref, unexpected configuration, or extra file/directory was found. The local core.ignorecase and core.precomposeunicode values are Git init filesystem metadata; no credential or remote configuration was installed in this repository.

## Actual remote state before and after

Read-only GitHub repository metadata, Actions permissions, and remote ref advertisements were captured before fetching, after fetching, and again after the complete raw review. All three observations confirmed exact repository identity, private=true, archived=true, default_branch=archive-info, Actions enabled=false, and exactly the same twelve expected ref bindings.

Final observation completed at 2026-09-12T16:31:52Z. Final response hashes:

- `final-repository.stdout`: `931020c5fae664d4f94cf2420f07ccaddd8363b615bdb0fda281f73a070b7405`.
- `final-actions.stdout`: `32700f5e09febdcc97d40b65c42a1c4b981b4b96af6eb1b8e87c932aba0a71ca`.
- `final-advertised.stdout`: `ba484cd273af2c98abc63ba3736ac8e604a37008ac4f02a38d26229f5af3d31e`.

This is an observed remote state at those times, not a promise that another administrator cannot change it later. The scope concerns the advertised archive refs and their received closure; it does not assert access to provider-internal hidden storage.

## Preserved instrument correction

After the successful final remote reads, local receipt composition encountered Ruby 2.6 lacking Array.filter_map. The successful API/ref evidence remained intact. A new data-only composition script used map.compact, revalidated the existing captured evidence and hashes, and wrote the final receipt. No remote read or fetch was repeated for this correction, and no candidate or archive content changed. `receipt-composition-correction-v1.json` retains this failure and disposition.

## Retained review instruments

These are private migration review instruments, not product implementation or active runtime dependencies:

- `/tmp/zeo-org-support-remote-readonly-fetch-20260912-v1.rb`: `fbbf8fdec25c10639858c33bfa12c8083392baaef8f669dc0f111a9961fa7d73`.
- `/tmp/zeo-org-support-remote-raw-review-20260912-v1.rb`: `6fa247bbe857e400f0baa6b0cb2000cf4297385ecb90f6b3fdc61b39d4c79e1f`.
- `/tmp/zeo-org-support-remote-final-readback-20260912-v1.rb`: `dffda147cff1b131b2b47efedbd0ced54831a25eb5ae4c8dacd8dee13ec7f7af`.
- `/tmp/zeo-org-support-remote-acceptance-compose-20260912-v1.rb`: `d1a216337882ab1b77b7210378673cd2907d5a97243d9c147d83f3113803d0b8`.

No remaining receiving blocker was found within this commissioned scope. This verdict does not authorize any additional archive mutation, source retirement, or product publication.
