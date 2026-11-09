Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #211 at d2db2c2d (revisions manifest @2 to @3): APPROVE

Written 2026-10-21T00:35Z. Head d2db2c2de1b6e30354cc510c8eab548041ce45d7, OPEN, not draft, on main 4e2909ca; precheck RESULT PASS. Read by me in full.
- app/connections/revisions_manifest.json gains ONE entry: the same connection as the @1 to @2 entry (rasahq, account acct-dd4c08dd..., hubspot, subject 6711345), from hubspot.newsroom@2 to @3, adding exactly upload_template_source and publish_template_source, with its own ruling (the Architect, 2026-10-21, both operations, publish per the publish-exception decision).
- Tests: the shipped manifest names only those operations per entry and the two entries share one connection with different rulings; the second entry adds only what @3 defines (checked against newsroom_registry); the shipped chain refuses the second entry on a connection still at @1 and applies it once at @2.
- No conditions on this PR. Its effect at runtime is gated by the Broker release, the revise runs (@1 to @2, then @2 to @3) and #209's post_deploy live read-back before relying on publish.
