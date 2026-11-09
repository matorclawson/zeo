Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715

rodriveracom/org-zeroemployeeorg #1177 at dca20f7943993431f2cdbc0efd5e301f1c3b39fe, read 2026-10-24T07:54:08Z: 0 behind, 1 ahead; ONE added file projects/zero-employee/sow/zeo-rt/zeo-rt-SOW-715-wip-backup-four-path-hook-source-20261024.md (rev 28, supersedes 27), 198086 B, sha256 7ac7fca1aa99d1e09a56e4f5065faaeca76900c94eae9b15d32c52523f23433e, recomputed by me and EQUAL. lane-precheck PASS.
METHOD: a Council-delegated read-only agent read the rev 28 section (lines 1103-1145) in full and both YAMLs, byte-compared the bodies, scanned for secrets and hashed the cited evidence file; I re-hashed the file and read lines 1135-1143 myself.
CHAIN: rev 27 on main (rootlock3, 186612 B of prose) is an exact byte prefix of rev 28's prose (cmp). No revision is missing between 27 and 28.
SCOPE: four zeoruntime paths, Root sole writer: EXISTING .githooks/pre-push (a closed WIP-only exception), EXISTING the publisher-route migration doc, NEW docs/operations/wip-backup-branch-policy.md, NEW tests/wip-backup-pre-push.sh (synthetic fixtures). Not granted: publish.go or receipt changes, dependency, hookconfig, install, credential, new remote or real push, --no-verify or hooksPath bypass, force push or delete, and the Pomar foreign hook. Evidence WIP-BACKUP-RULING-EXACT-HOOK-SCOPE-AND-CONSUMER-20261024.json 5411 B sha256 675885c0… EQUAL. 0 secret hits (the 'sk-' matches are inside words).
NOTE FOR THE SOURCE REVIEW (binding on the Council's later review, not on this carry): a merged .githooks/pre-push becomes ACTIVE at checkout in every clone with core.hooksPath=.githooks (the record itself shows Pomar's clone uses it), with no install step. So merging the hook is a live change for those clones, and the source PR is reviewed as such: the non-WIP path must stay byte-for-byte the existing guard (make verify), and the WIP exception must refuse every case listed at line 1139.
P3: 'per-clone supported adoption' (1143) vs 'no install' (1121): adoption needs its own authority. The Architect ruling is relayed through Root's packet (the issuer's own lookup failed), as the record states. next_three_acts in the YAML is carried over from rev 27.
Governance (zeo doctor) not run by the Council.
AUTHOR: zeo-ledger d787af4e (carrier) / zeo-rt (SOW). REVIEWER: a37e1942.
VERDICT: APPROVE (add-only records carry). verdict/v1 sha256 681057cd80de0bd752e27a6c5a65d0fa636c298b43cb9f1801d83c07dc90d5dd.

SUPERSEDED 2026-10-24T13:04:19Z: the exact-own-fork WIP destination note here is superseded by the Architect decision ans_647a2c18bcee56a6 (any matorclawson/* fork, seat-name allowlist), confirmed directly to the Council in ans_e51327609848a251; see 2026-10-24-org-1183-1184-1185-RECORDS-APPROVE.md. The other notes stand.
