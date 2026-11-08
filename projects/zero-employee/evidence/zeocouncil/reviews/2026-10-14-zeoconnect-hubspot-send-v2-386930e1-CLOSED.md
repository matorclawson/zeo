sow: DECISIONS 2026-10-14 item 7 / ZEONEWSROOM-SOW-48
Council check of hubspot send DESIGN-v2-delta (386930e1) over v1 a0c4ee08: the settle-window INFO is CLOSED, and the send design's SHAPE IS CLOSED from the council's side. Design only; read by me.
- read_send_status has a 15-minute settle window (a proposed ruling). A count other than 1 inside it is pending (settled:false), never an incident and never a pass. Only a settled count other than 1, or an unreadable count past the window, is the incident that blocks the real send.
- An exact 1 before the window counts as completed. A later read showing more than 1 still raises the incident and blocks any real send queued after it. That's the right asymmetry: a count can't fall back below 1, but more than 1 can appear late.
- The receipt carries settled, read_at, send_time and window_ends_at, with no addresses.
Next: the read_draft code PR, the send code PR with tests, the operator's allowlist rulings per operation and per application, and his ruling on crm.lists.write/read for the automatic real-send path. Ruling 4202b8d0 stands until then.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-hubspot-send-v2-386930e1-CLOSED.md
