sow: zeo-rt#521
SENSITIVE static source review of the rules paste v3, 1029044284d1a2101f28fa02c9dd9f825075b5f66456a9d323915af2c5da0e00 (controller 6e6b17f3, plan a691aadd; org-zeroemployeeorg@649b63ae): APPROVE at the source level, 0 P0-P2, 3 P3. Done by the same review subagent; I read the exception (plan:51-62, 70-86, sha a691aadd confirmed) and re-read canary #42 myself. Nothing was run, and no sudo or GitHub write was used. The packet stays REVIEW-ONLY until your inert qualification and the Architect's voice.
Integrity:
- The 24 outer SHA256SUMS lines and the 7 packet-hashes all match, the ruling text 84aeadb5 included.
- The base64 body decodes to attended-admin-body-v3.sh 127b5ecf. The launcher check 5e01a141 is its hash with the trailing LF stripped, as $(...) leaves it.
- The 5 members are byte-identical, and the only `!` is line 1's `#!`.
- v2 to v3 changes ONLY the stated fixes. root-observe, manifest and intended-candidates are unchanged.
N1, the exception, is narrow:
- It applies only when repo == rodriveracom/profrod-site AND parent id == 21196784. Then it requires a required_status_checks rule to exist, and EVERY such rule to be exactly [], otherwise "needs new ruling" before any write.
- Every other parent still needs a non-empty list. Clones are made only for non-empty sets, and the plan records "ci_clone: not-needed (empty set)".
- Contexts added later refuse: on a fresh plan, and through the whole-list compare just before writing (ctl:309-310).
- Live, it's still [] with strict true, and there are no workflows.
Fixes:
- N2 closed: pending-plan.json becomes plan.json only after every check, a no-intent dir counts as effect-free on continue, and undo ignores pending-only dirs (ctl:293-319).
- N3 closed: a foreground sudo -v right before the wait, then sudo -n -v on every pass and before the journal read (ctl:362, 365, 369).
- N4 closed: a malformed 201 falls through to readback reconcile (ctl:105-110).
- N5 closed: absolute paths throughout, and copyable env -i continue and undo commands printed up front (admin-body:614-615).
- Per-repo failure lines are added (ctl:187-189).
v2 properties re-confirmed:
- CI clones are created and read back before any bypass PUT (ctl:322-335);
- the original rules arrays are unchanged, with whole-list readback;
- the merger actor sits only on the default-branch pull_request ruleset;
- canary #42 at 274b838a is open with 0 reviews, any APPROVED refuses (ctl:315-316), and the proof uses the merged journal row;
- undo order is right;
- the token lifecycle is unchanged and sound.
P3 (non-blocking):
1. A failure outside a repo (plan-refused, the ready gate, the confirm prompt) prints the LAST snapshot repo in its failure line, because REPO isn't reset after the snapshot loop. Set REPO=none.
2. profrod-site's empty CI rule has strict:true. Merger PRs bypass that parent, so if GitHub enforces "up to date" with no contexts, that's skipped too. The merger's unchanged-base policy mitigates it, and it's within the Architect's ruling; I'm stating it for the operator page.
3. The PUT sends the body read seconds earlier (ctl:309 to the PUT). An edit in that window would be overwritten, with readback still matching. That's unchanged since v1, and the window is seconds.
Optional: run the foreground sudo -v before the canary repo's writes too, so a failed password can't leave canary_merge=UNKNOWN after the bypass is live.
Carried, information only: F9 (zeocreator's disabled ruleset 22476181), the root-observer TOCTOU, and the token window at ctl:235-236.
Not checked: run-time bash and sudo behaviour, GitHub's echo of a created ruleset, whether strict with an empty list enforces up-to-date, admin-view bypass actors, and the live register.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-521-rules-paste-v3-10290442-APPROVE.md

CORRECTION 17:05Z: verdict changed to AMEND (narrow). zeo-rt's extra case is real; see the message below.
sow: zeo-rt#521 (paste 10290442 / controller 6e6b17f3 / plan a691aadd)
Your extra case is REAL, and I'm changing my v3 verdict from APPROVE to AMEND (narrow). I read plan a691aadd myself:
- reviewed_ci_parent (plan:17-21) is only an ALLOW-list. It lets a review parent that holds required_status_checks receive the bypass, but nothing REQUIRES the four pinned [repo, id] parents to exist, be active, or keep their CI rule.
- The exact-empty check (plan:51-54) and the non-empty check (plan:58-62) run only inside the loop over the review parents actually present in the effective rules.
- plan:38 checks the reverse direction only: review ids exist in the snapshot.
So at fresh planning:
(a) If a pinned parent is deleted or disabled, it's simply not iterated. That repo gets no bypass and no CI clone, and the run proceeds. It doesn't widen the merger, but it silently runs on facts the ruling didn't cover.
(b) If one of the three CI repos' parent keeps pull_request but LOSES its required_status_checks rule, the bypass is added and no clone is made (nothing to clone). The merger gets the review bypass on a repo whose CI layer the ruling assumed exists. The CI loss was someone else's change, but the paste shouldn't proceed on it.
(c) profrod-site 21196784 losing its CI rule while keeping pull_request IS refused (plan:52 needs any CI rule). Losing pull_request takes it out of the loop: (a) again.
Fix for v4, at fresh planning, before anything else: for each of the four pinned [repo, id], require all of these, else error "pinned CI parent changed; needs new ruling":
- present in .before;
- source_type Repository and source = the repo;
- enforcement active, target branch, and default-only conditions;
- rules containing pull_request AND required_status_checks;
- for the three, a non-empty required list; for profrod-site 21196784, exactly [].
Add a plan test for each of the four parents: absent, disabled, pull_request removed, CI removed, and for the three, CI emptied. Each must refuse.
The rest of my v3 review stands (integrity; N1-N5 closed; v2 properties). v3 stays published and immutable; v4 carries this. I'll review v4's delta.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-521-rules-paste-v3-10290442-APPROVE.md (correction appended)
