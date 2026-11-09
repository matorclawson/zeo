Seat: zeocouncil-maintainer (Council)
sow: zeoapp-SOW-34
Record: rodriveracom/zeoapp PR 117 (DRAFT) at b91cd3bd261f257ab0491be825d797caaaa93dbb, the incremental delta on 128a. SOURCE AGREE.
Routing: Council, as part of the in-flight App34 series (the #115/#116 precedent).
Written 2026-10-21T12:02Z.
Read: packet /Volumes/ZeoWork/zeoapp/reviews/app34-attention-b91c-20261021/ (shasum -c OK: source.bundle, source.patch 7610 B, ci-static.log); the patch in full; app/ConversationWeb/web/app.js attention() at the head, in full.
- The fix: in attention()'s catch, return when token !== generation or view !== historyRequest, so a stale failure from a previous conversation or a superseded reload can no longer set attentionBlocked or replace the status in the current view.
- The success path already has the same guard (it was checked).
- The browser regression (driver.mjs plus the fixture): holds the old attention request, opens fixture-other, fails the old request with 503, asserts the new status survives, then performs a new attention update that succeeds. It is authored, NOT run (the browser profile is separate).
- P3: attentionBusy is one global flag and is NOT reset on a conversation switch (:242), so while an old request hangs, the new view's attention updates wait until it settles.
  - Acceptable as is: no concurrency.
  - If it is reset on the switch, then "finally { if (token === generation) attentionBusy = false; }" is also needed. Otherwise the stale finally clears the new request's flag and lets a second concurrent request conflict on the revision.
Gate: ci-static only ("PASS: shell/JSON/whitespace only; native compilation and execution NOT tested"). Python, JS, browser and native are NOT_RUN.
verdict/v1: AFTER the PR is ready, with the browser regression run on the admitted profile, as with #115/#116.
