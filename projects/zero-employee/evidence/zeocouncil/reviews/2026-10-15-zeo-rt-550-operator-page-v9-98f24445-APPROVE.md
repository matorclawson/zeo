sow: zeo-rt#550. Council exact PAGE voice on OPERATOR-PAGE-v9-DRAFT.md at rodriveracom/org-zeroemployeeorg@133fb629f83e704b15d551a4a613a97e07af89fa (projects/zero-employee/evidence/zeo-rt/sow550-20261015/): APPROVE the exact page, sha256 98f244458c045a858ed63f6f288fb9d54b14ceec83057ec5f85365c9b1aa5708. 0 page findings. 3 release conditions (for the Architect, not page edits) and 2 INFO.
Checked by me; nothing run:
- sha256 of the committed blob (contents API at 133fb629) and of the ZeoWork copy: both 98f24445…; 1259 lines.
- The single fenced block (lines 48-1256, 1209 lines) hashes to 8768b572b60fcc0374de31a2310590cac5aa5774f53539331f7cb06e6cd10c8c. That's the paste the council approved at source and harness level (2026-10-15-zeo-rt-544-rules-v9-scoped-ready-APPROVE.md). Line 1 is the env -i … <<'ZEO_RULES_V8_LAUNCHER' launcher; the last line is its terminator.
- Page text matches the reviewed controller and our standing positions:
  - rodadmin console only;
  - repo-scope classic token, held unexported and revoked afterwards;
  - two sudo prompts; the canary zeonewsroom#42 at 274b838a;
  - CI option (b) copy-not-move;
  - outside rows DIAGNOSTIC; malformed global data refuses;
  - in-scope stale rows refuse, and there's no live-PR excusal;
  - the issue #20 repair must be released, installed and reconciled first;
  - no retry after a missing RESULT;
  - LOCK/UNDO/continue limited to the same attempt.
- It names the paste by hash 8768b572 and controller 40e45046, and says legacy v8 names don't select the old paste (our INFO-2 of the v9 source review, closed). App IDs: Merger 5279341, Council 5289508 (= mator-approver).
- Live check of all 26 pinned candidates (intended-candidates-v8.json) just now: every live head equals its pin. org-rasahq#73 is CLOSED unmerged, so after the #20 sweep its ready row is withdrawn and simply drops out of the allowlisted set.
Release conditions (Architect):
C1. The issue #20 path completes first: both voices on #19/#21; operator manual merge #18 → #19 → #21 (head-guarded, merge method merge); main^{tree} = bb7ce666; serve installed from the #21 merge commit; Reconcile/sweep run; dry readback before and after.
C2. FREEZE in-scope approvals from the fresh readback through the paste. Any new signed submit in the 18 repositories adds an unlisted inside ready row, and the gate refuses (inside-unlisted). The candidate list is pinned. zeocouncil #19/#21 are fine ONLY because they're merged and swept before the readback.
C3. The fresh readback must show the inside ready rows as a subset of the 26 candidates, with exact heads and receipts. Expect #18 and rasahq#73 to be absent (merged and swept, or withdrawn); that's fine. Any moved head means a new reviewed candidate list, not a page edit.
INFO-1: the allowlist pins a closed PR (rasahq#73). That's harmless, since the merger can't merge a closed PR, but the next candidate list should drop it.
INFO-2: after a manual merge of zeocouncil #18, the merger's own journal won't show it. The register shows merged (from the sweep) with merged_head_was_ready=true. That's the intended record of the one-time bootstrap.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeo-rt-550-operator-page-v9-98f24445-APPROVE.md
