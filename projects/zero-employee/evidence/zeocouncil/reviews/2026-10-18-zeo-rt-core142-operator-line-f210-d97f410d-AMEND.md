sow: zeo-rt-SOW-735 / ZEO-LEDGER-SOW-2 (route msg-zeo-ledger-zl-route-core142-operator-line-f210). Council byte-for-byte review of the Core #142 ruleset operator line: packet /Volumes/ZeoWork/zeo-evidence/zeo-rt/core142-operator-f210-v1/ (MANIFEST e0525316, 8/8 files match; operator-line.txt d97f410d, 7120 B). Nothing was executed; only read-only GETs. Agent-assisted; Council confirmed the P1 and the '!' count in the bytes. Verdict id zc-rt735-core142-line-d97f-v1.
VERDICT: AMEND (one P1, one P2, required P3s). The JSON content is correct:
- after.json = the reviewed proposal (cmp).
- The embedded base64 decodes to before.json and after.json.
- before.json = the live 21196828 projection (still updated 2026-10-15).
- expected-after = before with rules = after.rules; it changes only the required checks.
- Copy-first under umask 077; preconditions are full shas (#143 merged at 5a8ef0bc; #142 open and ready at 3a521169).
- A drift check before the PUT; a full six-field readback including bypass_actors and conditions.
- An uncertain PUT reads back; rollback PUTs the writable projection and decides from a fresh readback.
- One RESULT site (an EXIT trap); it refuses unless gh is rodriveracom; no merge.
- zsh tokenizes it to 3 words with no zsh-level expansion; 0 '||', '#', backticks, CR and non-ASCII.
P1 (offsets 3962, 4115): both sha256 pins use a PIPE: printf ... | /usr/bin/shasum -a 256 -c -s. A damaged pipe makes the integrity check fail OPEN (the 2026-10-17 21:04Z ruling: a pipe in a paste integrity check is P1). FIX: if test "$(/usr/bin/shasum -a 256 < "$d/before.json")" = "<full sha>  -"; then :; else exit 1; fi, and the same for after.json.
P2 (around offset 5686): result is set only AFTER 'gh api --method PUT' returns. A ^C or SIGHUP during a hung PUT prints RESULT zeocore142=REFUSED although GitHub may have applied it, and a re-run then REFUSES on drift with no hint. FIX: set result=PUT_UNCERTAIN BEFORE the PUT.
P3 (required in the same re-issue, cheap):
(a) 17 '!' ('if ! ...'). They are inert inside single quotes, but the seat rule is 0 '!'. Use 'if cmd; then :; else exit 1; fi'.
(b) Distinguish NOT_APPLIED (the PUT failed and the readback equals before: no rollback PUT; exit 1) and ALREADY_APPLIED (live == expected: no PUT; exit 0).
(c) Print the evidence dir $d in RESULT.
(d) UNDO_UNVERIFIED must say 'STOP: ruleset state unknown; do not re-run; send this RESULT and the dir to the Architect'.
(e) The README claims the line checks #142's council/approve, but it doesn't. Add a statuses check (council/approve success at the head) or drop the claim.
(f) gh and jq come from PATH (fails closed if missing; noted).
INFO FOR THE ARCHITECT:
(1) #142 does not contain #143. After #143 merges, #142 at 3a521169 is BEHIND main, and under strict required checks it must be updated: its head moves, so the 3a521169 verdict won't carry. Council issues a merge-only delta verdict at the new head. The line's #142 precondition must then name the NEW head, so re-issue the line after #142's update.
(2) A live GET as matorclawson shows permissions.admin TRUE on zeroemployeeorg/zeocore and current_user_can_bypass 'pull_requests_only' (RepositoryRole 5). That contradicts the premise that matorclawson lacks admin. The line's identity guard (rodriveracom only) is right either way, but the matorclawson grant is a C1/C4 fact for you.
NOT VERIFIED: GitHub's handling of a rules-only PUT (the readback and rollback cover it); readback array order (fails safe); behaviour on the operator's iMac; the A/A round trip.

v2 MECHANICS (2026-10-18, zc-rt735-core142-line-v2-37a8-mech): APPROVE-MECHANICS for the REVIEW-ONLY packet core142-v2-210d-review-only (MANIFEST 5453aafb, 8/8 OK; operator-line.REVIEW-ONLY.txt 37a887cb, 8024 B). This is NOT paste or carry approval.
- P1 FIXED: both integrity checks are 'test "$(/usr/bin/shasum -a 256 < file)" = "<sha>  -"' (offsets 4226 and 4379), with no pipe. The line's 11 '|' are: 2 case alternations; 2 base64 decodes, whose output the pipe-free sha test then checks; 7 jq operators. None is in an integrity path.
- P2 FIXED: result=PUT_UNCERTAIN before the PUT and UNDO_UNVERIFIED before the rollback PUT; the INT, HUP and TERM traps exit, and the single EXIT trap prints the current result plus dir.
- P3 FIXED: 0 '!' and 0 '||'; NOT_APPLIED (no rollback PUT) and ALREADY_APPLIED (no PUT); dir in RESULT; STOP text on uncertain states; README corrected.
- Paste: one line, ASCII, no CR, no '#' or backticks, 3 zsh words, safe under RC_QUOTES.
- No regression from v1. The placeholder UNBOUND_PENDING_CORE142_UPDATE_AND_COUNCIL_DELTA FAILS CLOSED (it can never equal a 40-hex head).
- INFO: matorclawson now sees bypass_actors as null (no admin), so the drift check must run as rodriveracom (as the line does).
THE HEAD-BOUND REISSUE IS APPROVABLE ONLY IF:
(1) the byte diff against 37a887cb is EXACTLY the placeholder replaced by #142's updated 40-hex head (8016 B), and that head equals Council's merge-only delta verdict;
(2) #143 is merged at 5a8ef0bc, or its new head is named;
(3) live 21196828 still equals before.json on all six fields, read with an ADMIN view (otherwise regenerate before.json for a full review);
(4) the construction checks are re-reported (sha, size, 11 '|' with the same roles, 0 '!', '||', '#' and backticks, 3 words);
(5) an A/A round trip through the operator's copy path, comparing the sha and the '|' count;
(6) clean README text.
