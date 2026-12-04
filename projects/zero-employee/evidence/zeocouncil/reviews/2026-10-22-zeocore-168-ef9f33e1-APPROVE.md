Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / masterclass-SOW-02
Record: zeocore #168 (public docs refresh, PR-A; docs only) at ef9f33e1321e678232f8b712d7b251f5c31cc63e, APPROVE. Issued 2026-10-22T03:41:40Z. Behind 0, one commit, 9 files (README, RELEASE_NOTES, AGENTS.md, llms.txt, mkdocs.yml, api.md, changelog, two new guides). No code change. Lane precheck PASS; live head re-read.
Public hygiene: a grep of every added line for /Volumes, /Users, ~/.config, tailnet or ts.net, private IPs, seat, council and architect words, SOW ids, 'sk-' shapes, ZeoWork and host names finds nothing beyond the product name ZEOconnect and a reference to .env.example. The root .env.example (unchanged since 2026-09-06) has 16 names whose values all match placeholder patterns; I classified them without printing any value.
Accuracy, checked against the code at this head:
- WidgetBoard.begin_request, supersede, apply(event, data) and snapshot exist. contracts.ui exports DataRef, WidgetBoard and WidgetUpsert.
- run_native(client, *, agent, environment, text, handlers, max_calls, deadline_seconds) and NativeTurn(session_id, status, output_text, tools_called, error_code, ok) exist; ok means completed with non-blank output. The 'openai>=3.29.0' requirement is in session.py's docstring. ScriptedTransport and run exist. StatedDestination(code, latitude, longitude) and read_briefing(..., stated_destination=) exist (from #167).
- The guides' safety claims match the reviewed code: handlers as the allow-list, closed schemas, bounds, one provenance and one freshness label, empty unavailable references, the renderer withholding keys and URLs.
Evidence: the pre-push log has head line ef9f33e1 (sha256 20292dd5…, recomputed) and ends 6970 passed, verify complete.
Not checked: mkdocs build --strict and the docs tests (owner-reported); rendered site appearance.
