Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev9

# zeofetch #19 at 1e1d1094 (integrated arXiv collector): APPROVE with one binding condition before live use

Written 2026-10-21T12:31:39Z. Head 1e1d1094171591a6c220f07d1c71b7858f6a73ac (tree c5caa137, checked), OPEN, not draft, base a6b8f1d6 (PR 18 merge); 9 files, +1077/-11; lane precheck RESULT PASS; repo_id 1423654259.
Evidence:
- packet arxiv-collector-1e1d109-20261021: SHA256SUMS 13 of 13 OK;
- make-verify.log: VERIFY_EXIT=0, "Validated working bytes equal clean committed HEAD 1e1d1094... tree c5caa137", 175 "KILLED by assertion". This is the owner's run, not reproduced.
Method: a static read of the full delta by a Council agent; nothing executed. The Council itself confirmed the withdrawal residue: unlink sites enumerated in arxiv_pages.py and raw.py, withdraw() at arxiv_pages.py:693-727, and the doc lines.
CLAIMS: all 10 CONFIRMED in effect, with these qualifications.
- (1) The alias check covers identical roots, not nesting through case or symlink aliases, and its test mocks samefile (P3-4).
- (2) The kill reaches the child only (P3-1).
- (4) PaceHeld loses its type over the wire (P3-2).
- (8) uid, home, policy_url, extra keys and future time have no test.
- 10a-c are met: separated conservative receipts, deduplicated freeze purge, documented owner recovery.
The "-" pass (11 lines): no guard lost.
- The removed silent re-anchor of a missing head is intended. Prototype roots now need owner recovery, as documented.
- The removed resumable-after-clock-fault behaviour now holds permanently, as documented.
P2 -> CONDITION (sidecar, post_deploy): withdrawal leaves the literal provider ID in derived records:
- FrozenRun frozen.json message_ids;
- entries provider_message_id;
- events provider_message_id;
- the page index entries[].base_id.
The page index predates PR 19. The FrozenRun records are new for arXiv here, inheriting deletion-recovery-v1.md:37-38 ("full privacy deletion/cascade is not implemented"). Doc :85 declares the area open. This does not block the merge, because collection is synthetic only, but it blocks live collection until it is resolved under the Architect's PURGE ruling. Whether the original RAW tombstone inputs may keep the ID is the Architect's policy call (zeofetch asked it separately).
P3s (follow-ups, not binding):
- (1) The worker runs without a new session, without killpg and with the inherited env; the post-kill communicate() has no bound. Use start_new_session, killpg, a bounded reap, and a minimal env with -E -s.
- (2) Transient busy codes (single-flight-busy, cooldown-not-due, cache-busy, raw-busy) become a permanent root-wide integrity hold. Use a non-terminal busy outcome, or document it.
- (3) Roots accept relative, empty and ~ paths, despite "absolute" in the doc. Require absolute.
- (4) Compare (st_dev, st_ino) of each root against the ancestors of the others, with a real alias test.
- (5) mutation_check counts any FAIL in the -k selection; require "FAIL: <name>".
- Guards without a mutant: _operational fields, url equality, the refusal-shape parse, the worker input cap and key set, recover_retained retained-without-attempt, the retain_raw disagreements, freeze "if affected".
Verdict: APPROVE at 1e1d1094171591a6c220f07d1c71b7858f6a73ac, with the sidecar condition above.

ADDENDUM 12:38Z: policy boundary RULED by the Architect (ans_f56b7465fb72ccfb, as relayed by zeofetch ans_988efe8c07431dcd, not read by the Council): the original authoritative RAW tombstone inputs stay byte-for-byte unchanged, provider ID included; every affected derived artifact is purged to five-field receipts. The condition text stands as written. The successor branch zeofetch/arxiv-derived-purge carries the fix; no approval transfers to it.

ADDENDUM 2026-10-21T23:12:48Z: condition withdrawal-derived-id-residue-resolved-before-live SATISFIED by #20 merge 67869c222a039d272a7052bf3a421273cd2bc5a8; sidecar 2026-10-21-zeofetch-19-1e1d1094-conditions-v1-SATISFIED.json (the original sidecar stays as written).
