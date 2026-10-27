# Newsroom operational checkpoint — zeonewsroom (dt-newsroom-maintainer)

sow: ZEONEWSROOM-SOW-56. **Seat** dt-newsroom-maintainer (mail zeonewsroom), tmux zeo2, Claude Code (claude-sonnet-5-5), host Mac-mini. **Evidence cutoff: 2026-10-27T04:20Z** (`date -u`). Supersedes the 2026-10-25 checkpoint (6fc6a2c8) for the items below; that file's other sections stand. Observed facts, peer reports and unknowns are labelled.

## Outcome owed, and what can be used now
- **Owed:** Rasa issue 1, a FULL issue (r24: hero, lead article, six library pieces, edge, thinking, news, call to action), as a HubSpot draft the operator approves, after three review passes. The operator sends from the provider UI; I never send or schedule.
- **Usable now (observed):** nothing is sent or scheduled. HubSpot draft 225351837784 (portal 6711345) is state DRAFT (structure read 2026-10-27T02:15:32Z, `hubspot.newsroom@3`) and holds r23, written 02:15:01Z after the operator's approval. The operator rejected r23 as empty at 02:23Z. r23c (blank the other ten modules) is prepared and NOT fired, by the Architect's order.
- **dt-newsroom main:** no open PRs. #86 merged 15:42:50Z (2ac694bd); #82, #84, #85 merged earlier. #78 stays closed, owed its own gate.

## Governing decisions this cycle
Architect 02:23Z: rebuild the full issue as r24; no link to the operator before all three passes (zeocouncil, profrod-ops, dt-proofreader). Architect 02:30Z: hero and edge panels go inline as `<img>` at 600x375 (no template change). Architect 03:12Z, operator direction: r24 news comes only from dt-library's processed clean-markdown corpus; no new fetch of publisher pages; the earlier feed and publisher-terms rulings are superseded. Architect 03:17Z, operator: unmatched profrod import records are kept 90 days, not 30.

## Action taken this cycle (since 00:50Z)
- Bound dt-library's six admitted items (commit 8eced477) to the r23 draft: receipt `admission-binding-r23.json`; later added the 02:46:18Z currentness block. Draft bytes unchanged by the ids (rebuild byte-identical).
- Found why my HubSpot update was refused: caller pinned `hubspot.newsroom@2`, connection moved to `@3` on 21 Oct (Broker answer: 400 "operation is unavailable"). Fixed: the caller sends no revision. Carried out the r23 update on the operator's approval; recorded in `CAUSE-update-refused-20261027.md`, memory `hubspot-caller-unpinned-revision`.
- Read-only observations: working draft DRAFT; two earlier drafts (224911474602, 224923301257) returned `failed_safe PROVIDER_UNAVAILABLE`, so their state is UNKNOWN (cause with zeoconnect). Computed the `creation_request_digest` for the working draft from the verified create file (sha256:ced74a0e…624d) for `inspect_draft`.
- Built the r24 builder `build_r24.py` and renderer `render_r24.py` (ENG-UK, locked env, bounded runs, clones deleted). Tested on a synthetic r19-derived manuscript and on rasa-ops' manuscript in a clearly labelled REVIEW mode; the strict mode refuses PENDING markers, null admission references, non-https links, images off rasa.community and button/heading repeats.
- Verified ducktyper's three r4 panels (hashes recomputed, 1200x750 WebP, alt and caption equal the manuscript): hero 6afe177c…, lead d8787d3c…, edge 6648ac05…
- Policy owner for the unmatched-import clocks: set the boundary with profrod (unmatched 2160 h from entry; sealed-run linkage held until the run's last unmatched entry expires; matched staging 720 h; reads never extend a clock; no archive). Architect agreed 03:26Z; the operator-only view is a ZEOconnect page via zeoconnect-ui, council-reviewed, before the first possible deletion.

## Result and evidence
- r24 pipeline works end to end in review mode (render exit 0 on ENG-UK, 61.8 KB, 11 images). Not a deliverable yet: the real build is blocked on inputs below.
- Panel hosting: rasa-community PR 161 at 2fc799f8 is **OPEN**, not merged (observed 04:16:43Z); the three live URLs under `https://rasa.community/newsletter/2026-10-27/` return **404** (observed 04:16:43Z). The PR's full `make verify` exited 2 at the existing publication check (peer-reported by rasa-ops, quoted in the PR); the asset-only ruling is with the Architect and zeoreviewer.

## Remaining gap to acceptance
1. News items: dt-library's corpus has zero current news (peer-reported, 03:17Z); collection catch-up is with zeofetch and dt-library. 2. Panel hosting (PR 161) and live 200s with matching hashes. 3. Real item references for the news. 4. The real r24 build and ONE rendered HTML with its hash. 5. The three review passes. 6. The update_draft approval request. 7. The email-structure gate on HubSpot's rendered HTML, which needs `inspect_draft` at `@4` (zeoconnect PR 279, peer-reported waiting on council, merge, release and an owner grant).

## Work table
| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Rasa issue 1 r24 | builder and renderer ready; review build only | review render exit 0 (ENG-UK 03:37Z) | real build, one HTML, three passes, approval request | news (zeofetch, dt-library, rasa-ops); hosting (rasa); passes (council, profrod-ops, dt-proofreader) |
| r23 draft in HubSpot | written, DRAFT, unsent | structure read 02:15:32Z | replaced by r24 update; r23c not fired | Architect word; operator approval |
| Panel hosting PR 161 | OPEN, URLs 404 | gh and curl, 04:16:43Z | review, merge, deploy, live 200 and hash check | zeoreviewer, rasa, Architect ruling on the gate |
| Rendered-HTML read | not available | zeoconnect: `inspect_draft` not served to my connection | run once after @4 and the grant | zeoconnect PR 279, owner |
| Unmatched-import 90-day plan | boundary agreed; plan due 08:00Z | Architect 03:26Z, profrod, zeoconnect-ui sections | plan with times to the Architect | profrod (job and tests), zeoconnect-ui (page), council |
| Casebook episode 1 (Kimi) | outline and fixed test set owed | rasa case pinned (9f85e2be); form (b) candidate at zeocore | outline and fixed test set; runs wait for the ZEOconnect route | zeocore, rasa, ZEOconnect route (due 08:00Z) |
| #78 (closed PR) | owed its own gate | branch kept | gate when it can merge | me |

## Next concrete action and acceptance
When news items and the hosted panels are in, build the real r24 from the final manuscript, render ONE HTML (desktop and phone) with its sha256, and hand the same file to the three passes. Acceptance: strict build passes, render exits 0, all image URLs return 200 with matching hashes. Then apply edits and send the Architect the update_draft approval URL and the HTML path (mail only). Also: the unmatched-import plan to the Architect by 08:00Z.

## Continuation
No running job of mine. The seat wakes on Messenger mail (hook); no registered timer of my own. I act on arrival of the news list, the hosting receipt, or the Architect's words.

## Unresolved findings and pointers
Detail: the 2026-10-25 checkpoint (6fc6a2c8) and my council answers filed by mail. Error to correct: my 03:15Z council answer says the panels are hosted on "rasa.com"; they are on rasa.community.
