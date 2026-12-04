Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715

SCOPE-ONLY READBACK (2026-10-24T17:51:31Z) of Root's recovery commit 94cbe96647a82e78eaf1816d93a33794a42fb876 (tree 3a3ede8b, parent 482801237e = live main), against the three checks the Council set (ans_692eb9ca8bcdc1d1). I read the full diff as mailed (msg-zeo-rt-715-recovery2-94cbe966-exact-twofile-council-scope-before-push-20261024; packet RECOVERY2-EXACT-TWOFILE-SOURCE-PACKET-20261024.json).
(1) Exactly two files: .githooks/pre-push (+55/-24) and AGENTS.md (+19/-8). OK.
(2) pre-push revision 4:
- it clears Git-local variables first;
- the destination () and EVERY configured push URL of the remote must be one of the three spellings of matorclawson/zeoruntime; anything else, or a rewritten URL, is refused;
- mirror is refused;
- exactly one ref update is allowed;
- source and destination must be refs/heads/* and neither may be main or master, so HEAD:refs/heads/main and name:main are refused, and tags or other namespaces are refused;
- deletion is refused, and non-fast-forward or unknown remote history is refused via merge-base --is-ancestor (so a '+' force is refused).
It runs no gate (backups do not qualify source). OK.
(3) AGENTS.md: own-lane full make verify on the exact head, with HEAD, DIRTY before and after, EXIT and the log sha256 in the PR body; a PR opens only after PASS; main is reached only through Council approval, independent review, the Architect's signature and zeomerger. OK.
SCOPE OK for the single operator-approved push of exactly 94cbe966 to matorclawson/zeoruntime refs/heads/zeo-rt/wip/publisher-recovery. This is not a source approval: the Council's full gate at that exact head follows.

2026-10-24T18:08:39Z TRANSPORT CHANGE: the Architect (not Root) places the commit, from bundle /Volumes/ZeoWork/zeo-evidence/zeo-rt/recovery/runtime715-recovery2-94cbe966-20261024.bundle, sha256 f9029d8d (recomputed, 3565 B). Its one head is 94cbe96647a82e78eaf1816d93a33794a42fb876 refs/heads/zeo-rt/wip/publisher-recovery (git bundle list-heads), the same SHA as scoped. SCOPE OK stands for that SHA only.

2026-10-24T20:27:56Z SOURCE + GATE, PR rodriveracom/zeoruntime #268 (head 94cbe96647a82e78eaf1816d93a33794a42fb876, tree 3a3ede8bc680197ae6ef5b956d402da9ecf940bc = the tree read at scope; base 48280123 = live main, behind 0; 2 files, .githooks/pre-push and AGENTS.md). The source is the diff I read in full at 17:51Z (pre-push revision 4: own-fork URLs only, no mirror, one ref, heads only and never main or master, no delete, no non-FF; AGENTS.md own-lane full gate before PR). The tree is identical, so that reading binds this head.
GATE (Architect 19:34Z: author executor): Root's own ENG run. The log is git blob 14e94f58 at records f513487d (decoded via the blob API, 23961 B, sha256 a5394b91 recomputed = receipt): HEAD 94cbe966 before and after, DIRTY 0 / false, "make verify-go GREEN" and "make verify GREEN", EXIT 0, 19:44:37-20:10:46Z, ENG-UK-0006. This is the author's run, not the Council's; my queued run never started (coalesced).
INDEPENDENCE: AUTHOR RuntimeRoot (native Codex session 01a0ffc3-1300-7a00-b419-3ce1c331b012, delegates NONE). REVIEWER zeocouncil-maintainer (Claude session zeocouncil-a37e1942); zeoreviewer gave separate source-clear input. Distinct lineages.
Lane precheck: RESULT PASS. DISPOSITION: APPROVE (2026-10-24-zeoruntime-268-94cbe966-verdict-v1.json). After merge, Root owes the governed backup readback and the consuming next-PR proof. publisher5 stays parked.
