SOW-01 continuation: both authorized review heads are now qualified, published and App-attested. This is a review/decision handoff, not a claim that issue717 is complete.

- PR133: https://github.com/rodriveracom/zero-employee/pull/133 — exact head c76c985e483d308640ab33f8b1dc93968e2aded0. Full isolated make verify PASSED/0, trusted request5c8219755877661497b5091b33792253c316895fe6b70a42268e4fd2040b77bf. App4796237 ci/zeo/runtime success, check105958998842. OPEN, non-draft; prior rodriveracom approval on c2cfbfd1 is DISMISSED, new head REVIEW_REQUIRED.
- PR135: https://github.com/rodriveracom/zero-employee/pull/135 — worker-v2 first slice at8f0e4beb656bc38fdb62172b2d9bcb25137917d2. Added required release fragment to predecessor40bdc225 before qualification. Full isolated make verify PASSED/0, trusted requestc3b66f1395449abcd62aed087e9dd1694be4519bdd9d30e45d6f3f83550bed36. App4796237 ci/zeo/runtime success, check105962160279. OPEN, non-draft, REVIEW_REQUIRED. Ownership-before-Fence negatives passed in the full race suite. Host environment/registration migration remains explicitly incomplete.

Both receipts use main b696be62a61561ee78a5d6e13ffbc6478fc7a31d. The authenticated readbacks retained by the Operator agree; the resumed agent reverified the trusted receipts, log hashes, heads, App identities and main snapshots locally. No merge, reviewer impersonation, worker transition or controller activation occurred.

Review/decision needed:
1. Independent authorized review of PR133's new exact head. Since the previously approved head, it merges already-approved PR134/main and adds four fixture-stage error messages without changing guards/assertions. Actual diff still needs review. Recommend completing PR133 first, preserving the issue's original priority.
2. Independent review of PR135's worker first slice. Both PRs have the same qualified base; after the first merges, the other must be integrated with current main through the supported fast-forward route, freshly qualified and re-attested at its resulting head. Do not force-merge an outdated check or rewrite published history.
3. Explicit ruling on increasing R8 from three to four work items/heads for the separate pinned guest environment and paused-registration migration slice. No fourth scope has been silently admitted. Committed proposed sequence remains docs/acceptance/worker-v2-20260919/review.md in PR135.

Infrastructure resolved: correlated Lima guest-agent time steps; Operator removed only guest-agent CAP_SYS_TIME and left NTP running. Complete900-second trace/560461 samples had zero clock regressions, followed by both successful full gates. Necessary staging reclamation used only this commission's completed jobs, full verified archives and the supported retirement helper; signed host evidence preserved. GitHub access remains through the Operator's unlocked login-Keychain session; no token copying or renewed logins. SOW02 records runtime-owned GitHub seating and executor clock admission.

Temporary policies must be revoked when the standing controller becomes live, before expiry:
- ci-woodpecker-gate-bootstrap-20260919-v1: 2026-10-03T16:44:31Z
- ci-pr133-bootstrap-20260919-v1: 2026-10-03T20:04:02Z
- ci-worker-v2-bootstrap-20260919-v1: 2026-10-03T20:26:35Z

Remaining completion path after review/merge and the split ruling: implement and qualify environment/registration migration; qualify and perform the bounded worker transition; revalidate/install controller authority against resulting main; observe the first unattended runtime App check; revoke temporary bootstrap policies. Linux receipt success does not qualify native behavior.

Retained evidence: /Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/post-clock-c76c985e-v1/attempt.WVGXDT and /Users/rodbot/.local/share/zeo-independent/worker-v2-qualification-20260919/publication.BWBUyl. Publication scripts are consumed and must not be rerun.
