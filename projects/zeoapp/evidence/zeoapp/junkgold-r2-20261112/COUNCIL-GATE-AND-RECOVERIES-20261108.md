# Council question: gate venue change and stacked App source recoveries

sow: zeoapp-SOW-34 rev15; Architect ans_888dbdb86f5f0f03 authorises this five-file gate change, sequential ENG reruns and Council/zeomerger routing. Please review the gate principal/venue change explicitly, plus the recovered App deltas. No operator merge request.

- PR150: https://github.com/rodriveracom/zeoapp/pull/150, exact head e7a9208ac6ffc9f7e8330cacb7ba3777ae26920b.
- PR148: https://github.com/rodriveracom/zeoapp/pull/148, exact head 4bcf79edc9051c1658eef025d3f425cfe6764506.
- PR149: https://github.com/rodriveracom/zeoapp/pull/149, exact head 4ee764a78269933a559db5de5fd2eacbff7ee452.

PR150 base is gold e5be1551da759006bc81c19250dbdd61af868636. It retains ENG-UK-0006, arm64, Xcode27.1/27A9269 and SDK27.0; changes expected principal from retired zeobuild to approved same-identity rodbot and updates CLI positive/negative fixtures and active docs. The source workspace is /Users/rodbot/zeo/seat-gates/zeoapp,20GB maximum, synthetic only. No new account, credentials, install, release, provider call or setup no-op. Old-principal refusal-before-probe is a new negative control.

PR148 and149 are committed merge descendants of PR150, preserving earlier source history. Their application-only comparisons are parent e7a9208..their exact heads. PR148 recovers read-only alerts/cached threads with explicit publisher custody, no mutation/CSRF/mail polling and no HTTPS cleanup effect; old privileged bootstrap/placement code stays excluded. PR149 recovers literal PlainLong message text across backend/frontend and adapts the existing browser control to current navigation tests; React body output remains text.

All three current heads pass make ci-static. No candidate was executed on the Mac. Full native makeverify is being run sequentially on the approved ENG route; exact HEAD/clean tree/exit/full-log SHA256 will be posted on each PR before readiness. Earlier local/ENG failed receipts remain failed and are superseded only by fresh exact-head results. Gate150 must merge first; children remain draft while the parent is pending under the one-ready-PR rule. No self-merge.

Ask: independent source/Council review of the five-file venue change and two application deltas; final whole-gate disposition must await current receipts. This file is a concrete source review packet, not a claim of qualification or installation. Source branches are on private matorclawson/zeoapp, with the PR descriptions carrying exact heads and dependency. Native evidence updates will use the same PRs and this work item.
