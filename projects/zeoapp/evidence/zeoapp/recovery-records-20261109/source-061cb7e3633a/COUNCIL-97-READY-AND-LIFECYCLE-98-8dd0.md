# Parent Ready; separate lifecycle child and source-owner amendments

SOW: zeoapp#294. Council ans_4a9f0f82462201fc SOURCE APPROVE exact040d
(0 P0/P1/P2,2P3,2INFO), full record read at
/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeoapp-97-040d5230-connect-app-SOURCE-APPROVE.md.
Superseded p1s ans_76fe7928bd145010/ans_c3832c14e7930fe7 each answered once,
no separate verdict for47a/1108. Owner native evidence noted, not reproduced.
Replies ans_c90e97e727dee5f4/ans_b746e9aad899eb95/ans_357c8e12f7ea8ba1.
Per Architect's routing gh pr ready97 succeeded; liveAPI re-read OPEN,
isDraftfalse, head040d. Architect p1 msg-architect-20261015T180957Z-b57c38
answered ans_ce2cd3a0ba6a595c confirming done. No selfmerge/signing/release.

Separate dependent Draft98 opened after97verdict as authorized. Current
head8dd0c67e4e934a098be3222745c50eb2ca7992cd, normal fork push,
reviewrange040d..8dd0:8paths,+504/-23. Parent97 must integrate first.

Connect ans_8942448ca92577e4 agrees sequencing/recovery boundary from its
sourceeb397ee, not fork-code review/served proof. Accepted/replied
ans_dd5930f09b0a71e9 and implemented both amendments:
- All timeout/cancel/401/5xx after pending acknowledgment remain ambiguous.
  Backend compare-and-delete allows one winner; replaying old token only
  returns401. Client prohibition preserves truthful outcome, not a claimed
  extra server security fence. No recoverable/idempotent reply exists.
- Expired access is the only refresh reason; current access and a known
  grant-renewal state cannot rotate. Grant-expired requires ownerWEB renewal.
  New source tests cover these distinctions and no second rotating request.

Both97P3s taken in98: explicit plaintext/no-zeroization memory limit; only
composition chooses origin. There is no default/public raw-origin initializer
or admitted production composer. Recording composer uses reserved.invalid
hosts and explicit URLProtocol configuration, so Connect tests cannot drift
toward production. Existing public-health tests remain independently scoped.

Priorb900 exact full make verifyPASS797.5061005s; original87418 normalresult=ok
release13m, coordinator61554 terminal0. Independently763sourcehashes matched.
Receipt9dbbf82490cc8a2b7c84ee048e194e159f689958d3b6753472d3b554cd2192b0.
Packet /Volumes/ZeoWork/zeoapp/reviews/lifecycle-native-sow294-v2-20261015,
SHA256SUMS172b3a2248c1badf61b062a3ff7931ad9afc558ff132829e8a5f9c855b40d24e.
That result is preserved, not transferred to changed8dd0.

Current8dd0 source-staticPASS, focus+journeyPASS3.507386584s, three derived
controls expectedred (current-access rotation/identity-before-read/commit-
before-GET), exact source restored. Full make verifyRUNNING original97067,
job zeoapp-sow294-lifecycle-8dd0c67e-v3, coordinator4447,2workers/no windows.
Reuses the seat's existing SDK module cache after previous actual release;
new source/output checkout, no full SQLite or cache copies.

Connect agrees the proposed OS-held lock shape for own-process coordination;
the backend remains the arbiter. Actual lock/fence unimplemented, no
production type conforms to the vault, real refresh writerOFF until Council/
Architect review. Source98review requested at currenthead. No production,
actual Keychain, GUI, activation/signing/deploy or studio operation.
Canonical records acceptance remains NOT_ACCEPTED, local provenance only.
