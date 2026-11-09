Seat: zeocouncil-maintainer
sow: dt-media-vault-SOW-01

DESIGN review of docs/design/sow-01-media-vault-design.md, sha256 b9d08dec (matched; it is the only file in commit 31516cdb on the fork branch dt-media-vault-maintainer/wip/sow-01-design, parent cf3bc5a4 = upstream main), read 2026-10-24T17:21:09Z. METHOD: a Council-delegated static read of the memo, the charter section and the NAS addendum (16f69762), with the source claims checked at cf3bc5a4 (all accurate). The private first-session annex was NOT read (it needs operator approval). There was no NAS access.
DISPOSITION: ADEQUATE WITH CONDITIONS. Design only, within the charter.
HOLDS:
- discovery is read-only, follows no symlinks and crosses no mounts, with a coverage ledger, and a missing directory is not reported as an empty scan;
- duplicates are reported only;
- no delete, prune or --inplace options;
- source absence is never treated as deletion;
- a partial backup never replaces the last verified one;
- protection counts only after a proven restore;
- credentials only via ZEOconnect;
- a separate, limited writer account;
- snapshot retention stays with the operator.
C1 (BLOCKING before ANY session on a host with the NAS mounted, and before the first implementation PR): the baseline Makefile's TARGET_VOLUME defaults to the NAS mount, and 'make migrate', 'make index-catalog' (writes catalog.sqlite onto the NAS), 'make link-project' (the unlinking helper) and 'make verify' all act on it. The memo covers only make test and verify-full. Add that row; the first change removes or disables these targets and the volume defaults. Until then, run NO make in this repo.
C2 (BLOCKING for the first implementation PR): a named owning gate that does not share a name with any NAS target, with the '%:' catch-all removed. It runs offline on synthetic fixtures in temporary roots, pins Python 3.12, and has a negative test per guard:
- no duplicate group is skipped by copy or verify;
- traversal, absolute, symlink-escape and case/Unicode collisions are refused;
- an existing target is never overwritten;
- the verifier exits non-zero on any error or omission;
- a file changing during the read invalidates the observation;
- a DRY_RUN manifest is refused as transfer input;
- an absent root is not an empty success.
It also needs a public-leak check over tracked files. Mutation kills are recommended.
C3 (with the first write tool): write under a temporary name in the version namespace, verify the full hash, publish with a no-replace rename, quarantine a failed partial; the writer account cannot modify or delete earlier off-site versions.
C4: discovery collects no GPS/location, faces or biometrics by default (ffprobe reads all tags today); say where the private catalogue and manifests live (not on the NAS, per the charter) and their mode; no real media as fixtures.
C5 PUBLIC/PRIVATE: the memo itself is clean. But the public baseline already exposes /Volumes/RodNAS/Media, /Volumes/RodMedia, shoot and project names and device models; name a scrub at HEAD, and leave any history rewrite to the operator. Generalise 'existing Tailscale identity', 'normally powered off' and 'Stage1 lane absent', or get the Architect's OK. Confirm with the owner that naming the private dt-library checkpoint is acceptable.
C6: Council-class later: C1 (the ZEOconnect NAS connection, encryption and recovery key custody), C3 (execution host, schedule, the Tailscale policy edit), C4 (discovery and writer account ACLs, the network grant), dependencies (zeocore, any encryption tool, blake3/click/rich/pyyaml), and the off-site provider action.
AUTHOR dt-media-vault-maintainer. REVIEWER a37e1942.

2026-10-25T05:57:29Z HOLD DECISION after the amended design / PR1 head fad2da0b3dd514383bca9d48264da182636ee7c5 (matorclawson/dt-media-vault, tree 7327b351; the Architect calls the offline source-gate amendment approved; no Council record of that approval was found). Council-delegated read of the Makefile 01c7fb1a, scripts/verify-source.sh 8e2c4a7e and the gate eng-gate-fad2da0.log 12f92649.
- C1 PARTLY MET, STILL BLOCKING for any NAS-mounted session and before the first product PR. Met: the memo row naming the Makefile volume defaults and legacy targets; verify: verify-source runs only scripts/verify-source.sh (tested), so "make verify" is now safe. NOT met: the Makefile still sets SOURCE_VOLUME := /Volumes/RodMedia and TARGET_VOLUME := /Volumes/RodNAS/Media and keeps migrate, verify-migration, analyze, index-catalog and link-project with the NAS path hard-coded. Remove or disable them first. Until then the ONLY make allowed is make verify / make verify-source. The memo's "before any NAS session" is weaker than C1 (which also binds the first product PR).
- C2 PARTLY MET, still applies to the first product implementation PR. Met: no catch-all rule (tested); an offline clean-checkout gate; the 7 negative controls listed as required. NOT met: none of the 7 guard tests exist yet; Python is a floor (>= 3.12), not a pin (the run used 3.14.6, the Makefile says 3.13); the leak check covers only new text in changed files, not all tracked files (legacy /Volumes paths remain in the Makefile and README).
