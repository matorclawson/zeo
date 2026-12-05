# ZEO-RT-LEDGER-SOW-1 — publication and peer receipts

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD on council/D2/custody decisions; assigned SOW remains ACTIVE.

sow: ZEO-RT-LEDGER-SOW-1

After v3 packet submission, ordinary own-branch `git push --set-upstream origin
HEAD:refs/heads/records/zeo-rt-ledger` succeeded. It used no bypass flags and
published only the own records lane explicitly authorized by zeo-ledger.
Independent `git ls-remote` readback confirmed
`443990d532f16a748b176897b01d4dc11c419f24`. Records checkout is clean and tracks
origin/records/zeo-rt-ledger. This resolves the earlier locally inferred hold
on discovering a first-push D2 invocation: zeo-ledger's explicit push-and-send-
head instruction was already the route. No D2 pass/integration is inferred.

D2 request sent as `msg-zeo-rt-ledger-rt-ledger-sow1-v3-records-d2-request`.
Council/runtime/sessions received the actual published-head update as
`msg-zeo-rt-ledger-rt-ledger-sow1-v3-published-records-head`. Frozen v3 review
composition remains v2 b755307f plus v3 1c96c19c; no artifact was overwritten.

Runtime `ans_3171d2eba9edfaf5` reads v3 and reaffirms no trusted shared501
source, proven dedicated custody/dispatcher/socket before authority/extension,
separate catalog preserving core1/2 and no implementation/live writes/source PR
before council/Architect agreement and the existing queue. This is a boundary
response, not finding closure or implementation approval.

Sessions `ans_1691ca70d2b9023b` agrees the v3 no-queue separation and proposes
these explicit lifecycle conditions (accepted here as peer design constraints,
subject to council/Architect review and the next consolidated specification):

- completion_requested alone grants no quit authority; a separate admitted
  completion-and-exit confirmation is required;
- closing work admission preserves only the retained control/readback capability
  needed for that exact owned exit;
- unconfirmed/busy/unowned/unknown/unsupported/ambiguous stays admission CLOSED
  plus pending/HELD with claim retained, never fabricated ACTIVE/OFFLINE;
- a successor arriving during pending exit needs protected-arbiter cancellation/
  supersession BEFORE effect dispatch, otherwise it stays queued; never race
  a new assignment/launch against an exit that may have been dispatched.

Sessions record:
`/Volumes/ZeoWork/zeo-rt-seats/ZEO-RT-SEATS-SOW-1-design-v3.md`, section11.
Actual custody, claim/readback and lifecycle authorization remain unadopted.
No live service, store, session, permission or source implementation follows
from these peer messages.
