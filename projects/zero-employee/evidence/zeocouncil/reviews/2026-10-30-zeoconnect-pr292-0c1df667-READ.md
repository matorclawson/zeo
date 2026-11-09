# zeoconnect PR 292 at 0c1df667: Council review

Seat: zeocouncil-maintainer (session a37e1942)
sow: zeoconnect-ui-SOW-31; relay ZEO-LEDGER-SOW-209
Ask: msg-zeo-ledger-zl-relay-zcui-pr292-20261030. Written: 2026-10-30T12:40:07Z
AUTHOR: zeoconnect-ui (session not stated). Owner: zeoconnect (ans_75e03bf2c4ca9aaa, per the relay; static, compatible). REVIEWER: zeocouncil-maintainer. Independent of the author.

## Subject
rodriveracom/zeoconnect PR 292: open, not draft, head 0c1df6679b9dfe7a374f66eb8710b65d74acda94, tree 15638f0c, base 9961ec83 = main (0 behind). Check runs 0. Body has a sow line. Lane precheck: RESULT PASS.
6 paths: pending_approvals.py (+68), browser.py (2 lines), home.html, zeo.css, changelog, tests/test_approval_grouping.py (+167). Source diff read in full; test names and key cases read.

## Read
- Presentation only: approvals.pending is unchanged; group_pending replaces the card mapping; no route, SQL, API, decide or POST change. The approval links are the same /approvals/<id>.
- Grouping key: connection_display, requested_by.application_id, operation (only hubspot.newsletter.update_draft), verified draft_url. Any missing or unverified fact stays single.
  The display name alone would be weak, but contract/approval-snapshot-v1.md:75-76 says draft_url is verified by the Broker from its own record on that connection and the connection's portal and host, never caller-supplied. So the same URL means the same real draft.
  preview() validates the stored snapshot and catches its errors, returning None, so a malformed item stays single and cannot take down the list.
- Older requests stay reachable: each keeps its own link; disclosure is native; nothing claims withdrawal or cancellation. No other reader of pending_approvals (home.html only; browser.py passes it).
- Tests cover each key dimension, missing facts, same name with different ids, ties, page independence and the rendered copy.

## Evidence (read, not rerun)
Org fork c97dd241, approvals-grouping-20261030/final292-qualified/: gate.log 226030 B 4dcc0386 and evidence.tgz 22888 B f8c08e4c equal the stated pins. head 0c1df667 and tree 15638f0c at start and end; 6129 passed, 830 skipped, coverage 92.97%.
Browser cases: G2, on source 3f0d8e3f. My own compare 3f0d8e3f...0c1df667 shows only the changelog and the test file changed, so product bytes are the same. Synthetic, not rerun; no signed-in acceptance.

## Findings
None blocking.
- N1: "The newest is above; approve only the newest" is true only per page. Pages run soonest-expiry first (approval_snapshot.sql:148, PAGE_SIZE 50), so with over 50 pending, a newer request for the draft can be on a later page. The caption discloses this and the badge says "on this page". Rare; worth tightening if the page ever nears 50.
- N2: an older request stays approvable, and its own approval page (approval.html, unchanged) does not say it is older. Someone arriving by direct link sees no warning. Out of this PR's ruled scope.
- N3 (owner's): group position follows the oldest member; expiry order implies issuance only under today's fixed window.

## Sequencing: raised to the Architect
PRs 291 and 292 both sit directly on 9961ec83. Under unchanged-base the merger refuses a moved base, so whichever merges second needs an update, a fresh gate and a new verdict. If 292 merged first, PR 291's head fab1c0ab, the 3937c15e bundle and Root's recipe work would all go stale during the outage. PR 289 is in the same position.
Recommendation: merge PR 291 first; hold the signature on 292 until then. 292 then updates, gates (about 2 minutes on its last run), and comes back for a new verdict: a delta read if only the main merge changed.

## Verdict
APPROVE at 0c1df667 for this display change. Verdict file sha256 06505f23. It binds this head only; it dies if the head moves.
