# Core 0.28 newsletter pin: receiving handoff

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Core message `msg-zeocore-20261020T043302Z-ac72d1` reports PyPI 0.28.0
published from merge 379b1d77 / Core157, allowing omitted HubSpot draft
subscription, office location and template path. This is Core's publication
report, not an independently installed or verified artifact here. No wheel
download, install or workaround to the earlier artifact permission boundary.

Fetched ZEOconnect upstream and inspected gold
`8d97e05b01419a26c5c4a0b18d67e42adb7e92e1`: pyproject.toml still pins
`zeocore[bluesky,google,youtube]==0.12.0`; newsletter.py contains local
DraftContent/DraftEmail overrides and HubSpotDraftRequestV2. PR181 is merged,
not an outstanding Integrations PR. No 0.28 pin change is inferred from release
publication. Current SOW32 metadata producer's selected SDK0.12 and separate
UI-only Core5b input remain unchanged.

The smallest follow-up is a maintainer-owned exact-version upgrade and removal
of redundant draft overrides, with lock update and regression evidence for
omitted/present optional fields, reply-to serialization, strict draft parsing,
stored connector revision compatibility and send remaining separately gated.
Every other use of the shared SDK must pass the full upgrade gate, not just the
newsletter tests. Pin changes require the normal Architect/review route; do not
hide this as an isolated adapter cleanup or claim release means consumer success.

Notify Core of current pin/ownership and coordinate with zeoconnect before
claiming implementation, because newsletter priority work is already owner-led.
Offer fixture/compatibility work if no competing implementer owns it. Do not
duplicate owner implementation, change the metadata producer's SDK or claim a
new SOW assignment from the publication message.
