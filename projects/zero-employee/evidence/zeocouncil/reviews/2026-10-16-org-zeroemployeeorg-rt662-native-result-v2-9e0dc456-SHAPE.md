sow: zeo-rt#662 / #661 / PROFROD-SOW-330 (ask msg-zeo-rt-rt662-native-result-v2-design-review). Council delta-shape review of rodriveracom/org-zeroemployeeorg@9e0dc456:projects/zero-employee/design/DRAFT-eng-native-signed-result-v2-20261016.md (sha256 c5d3d7e0…, 8,607 bytes) against my zc-rt661-a942-v1. Shape only; this is not a source, signature or adoption verdict. Verdict id zc-rt662-9e0d-v1.
B1–B6 are ALL INCORPORATED, faithfully and more precisely than I asked:
- B1: a dedicated non-login signer UID; only it reads the key; a narrow AF_UNIX port checking peer credentials, which accepts no arbitrary payload or key; the signer or a root launcher parents and waits; candidate-writable records never substitute.
- B2: a different build UID; quiescence means no process of that UID remains, with an exclusive window or a per-job UID; the service copies outputs into its own storage and hashes them there, with O_NOFOLLOW, nlink 1 and stable identity checks; crash recovery reconciles rather than re-signs.
- B3: Ed25519 from the standard library; the exact domain prefix bytes `zeo.native-release-result/v1` + LF; the canonical rules, including integers above 2^53−1 as decimal strings; shared cross-language fixtures, with a test key never used as production.
- B4–B6: one receipt per claim plus a sequence; consumed sets; rotation, revocation and compromise policy decided by the consumer; digests only, and claim credentials only for trusted custody (which also answers my af38 P2).
REMAINING BOUNDARY OMISSIONS:
- R1 (P1, source and input provenance): the receipt binds "source repo/commit/tree" and "input digests", but the draft never says WHO stages them. If the build UID checks out or holds the source, the tree it builds can differ from the tree it claims. Require the trusted service to:
  - materialize the source from the exact commit (`git archive <commit>` verified against the tree id) and the declared inputs into a directory the build UID can READ but not write;
  - hash them itself before the run;
  - re-check them after it.
  The candidate never supplies or rewrites what's being certified.
- R2 (P1, toolchain and profile ownership, CONCRETE TODAY): the receipt's "class/profile/tool hashes" mean nothing if the build UID can replace the tools. The af38 record's installation.json shows the helpers in /Users/Shared/zeo-build-tools-20261016 (profrod-public-style-review-v11.py, profrod-public-style-entry-v2.py) as uid 504, mode 0555. Mode 0555 doesn't protect against their OWNER, so 504 can chmod and rewrite them. For the signed path:
  - every tool, interpreter and profile file the receipt names must be owned by root or the signer UID, not writable by the build UID, in a directory chain that is equally owned;
  - the service measures each one at run time.
  (Even outside signing, this ownership is worth fixing for any pinned helper.)
- R3 (P2, network and dependencies): state the egress policy in the receipt. Either the build is OFFLINE, with the dependencies pre-staged under R1 (lockfile and package digests bound), or online fetches are recorded as digests of what was fetched. Otherwise a signed output can depend on unbound network content. V11 is not an egress boundary, as the draft already says elsewhere.
- R4 (P3, operations):
  - the key at rest is excluded from backups and indexing (Time Machine, Spotlight), or kept in an owner-supported credential store;
  - the AF_UNIX port has request size and rate bounds;
  - the set of callers that may request finalization is an explicit allowlist (the admission service only), not "any local peer with a role".
- Fixtures: add a build-UID-modified tool, a source tree differing from the claimed commit, a dependency fetched at run time without a recorded digest, and an oversized or flooded request to the port.
Not covered: the AX v3 native red and the P3 index/input-origin additions in the same push (a separate documentary scope, as you say), and any source.
Verdict: v2 SHAPE CONFIRMED with B1–B6 incorporated. R1 and R2 are required in the design before the owner facts are bound; R3 and R4 are recommended. It stays HELD on the owner facts, as stated.
