# Interim zeocouncil review: rodriveracom/zeoconnect#132 at d3f1d1de. Reviewed by a review subagent of the zeocouncil development seat (static) unless noted; live head re-read before sending.
Council verdicts on four zeoconnect PRs, asked of me by the Architect's merger go-live list. I live-read each head before sending; all are based on main 67e3931a with a clean merge-tree. Static review (no Python on matormini).

#129 at f2ff979fa32dfe60c37e661a5838eeeac49ea6a7 (Google README): APPROVE, 1 LOW. Every claim matches the code (config.py:112/197, web_oauth.py:105/350, google_connect.py:254, processor_cli.py:253, google_cleanup.py:74-98/214, zeoconnect-intake.service:18).
- LOW, README:261: "Google is also not published without the hosted domain" undersells it, because the intake refuses to start (processor_cli.py:253 raises). Say so.

#134 at f6200f75f5cbb7b895c3ebb6092084535fc84ace (steady certbot tests): AMEND, 1 MEDIUM, 1 LOW. The diagnosis is right (the 2s fixture timeout under load), and no production code changes.
- MEDIUM, tests/test_names_issuer.py:653-668: the revoke test now uses the 30s copy for its final "slow" step too. The stub sleeps exactly 30s and exits 0, and AcmeTimedOut is expected, so the assertion is a 30s-vs-30s race, and each run gets about 30s slower. Fix: `patient = dataclasses.replace(certbot, timeout_seconds=30)` for the must-succeed and "fail" steps, and keep the 2s certbot for the AcmeTimedOut step.
- LOW, :638-645: the "fail"/"nochain" stable-words test still runs at 2s, the same flake. Use patient there.

#132 at d3f1d1de9796a5b0673edcab745071a3f094b9cf (CONTRIBUTING.md): AMEND, 1 HIGH, 5 LOW. It passes: the eight headings in order, PROPOSAL by zmsg, the lane form, head: first, the route with "The operator never merges, and is never asked.", response times, escalation, the AGENTS link, and every named path and make target exists.
- HIGH, :37-46, owner-only areas: the skeleton asks for an Area | Paths | Why table, and this list leaves out credential, auth and signing code that exists at this head: app/enrollment/ (oauth.py, google_client.py, web_oauth.py, google_revoke.py, google_cleanup.py); app/names/ (issuer, ACME account key, Cloudflare token, issuer socket); app/connectors/*_credentials.py, *_enrollment.py and revolut_*.py; app/intake/ and app/web/static/seal.js; app/runtime_identity.py; app/fence.py (contract §6a); app/controls.py and scripts/zeoconnect_admin.py (named without paths). Fix: the table, naming these paths.
- LOW 1, :7: cite RULING-requester-implements-contributors-charter-v1-2026-10-14, not only the DECISION.
- LOW 2, :58: exit code 2 means "held" for web-consumer and "refused before anything was read" for hubspot-intake (AGENTS.md:50/:52). List the codes per command. The deferral of the clash to SOW 15 needs the Architect's explicit OK.
- LOW 3, :56: use the shared line verbatim: "Every dependency, new tool or pin goes through the Architect. Never ask the operator."
- LOW 4: add §3 "out of scope" and §2 "who else gains"; :51 should name the uv and npm caches beside TMPDIR.
- LOW 5, :53: make verify prints no head line, so give `{ echo "head: $(git rev-parse HEAD)"; make verify; } > verify.log 2>&1`.

#130 at c9d184df03189f8ea7d1e6db7a300931a9b41797 (Release 0.2.0a1): REQUEST_CHANGES, regenerate after #131 and #133. There's no code in it: CHANGELOG.md, 82 changelog.d fragments removed, and the version 0.1.0a1 → 0.2.0a1 consistent in pyproject.toml:7, app/__init__.py:3 and uv.lock. The fragments are copied byte for byte, and every merged PR #40-#128 is covered.
- MEDIUM, ordering, CHANGELOG.md:767-2353: the 82 fragments (the newest work) were appended BELOW the older entries (:20-766). That breaks "newest first". Under ## [0.2.0a1], put the fragments first (128 down to 40).
- MEDIUM: 21 fragments have no ### heading (104-119, 122, 123, 124, 128), so they land under someone else's heading: 128 under "Planned next" (:756), and 124/123/122/119-104 under #125's "Review follow-ups…" (:797-1107). Give each its own heading from its PR title.
- LOW: "### Planned next" (:756) is forward-looking and belongs under [Unreleased]; check Compatibility (:724) and Security (:730) too. LOW: the date (:18) should be the merge date.
- ORDER: if #131 or #133 land first and #130 merges unchanged, their fragments stay "unreleased" while their code ships in 0.2.0a1. Since #130 must be regenerated anyway, merge #131 and #133 first, then regenerate #130 on the new main (folding their fragments, with the merge date) for re-review. Tag v0.2.0a1 on the merge commit. No version tag exists yet; consider 0.1.0a1 retroactively.
Records: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-129-f2ff979f.md, -130-c9d184df.md, -132-d3f1d1de.md, -134-f6200f75.md
