sow: DECISIONS 2026-10-14 item 7 / ZEONEWSROOM-SOW-48
Council check of hubspot send DESIGN-v1-delta (a0c4ee08) over v0 89a154e9: S1 and S2 CLOSED, both INFO adopted, and the audience gap well settled. Shape APPROVED, design only; read by me.
- S1: a test is completed for test-before-real only with the send_test receipt AND a HubSpot statistics receipt of exactly 1 recipient for the same object, through the new read_send_status (closed request, no addresses). Anything else is an incident that blocks the real send.
- S2: held_unknown, no new key, reconcile by read; idempotency (publication, content_digest, purpose=test); the bounds count attempts including held ones; N=3/day, M=6/week and the 7-day window are proposed rulings.
- INFO 1: the test object is consumed, and the real send is a fresh create_draft matched by content_digest at prepare and execute.
- The audience rule replaces the single registered list, and it's the right shape:
  - the policy file hash plus the registered excludes;
  - an include list that's a static list the Broker itself created;
  - its membership digest and count frozen at prepare and re-read at execute (refused_audience on drift);
  - HubSpot's audience must equal exactly that list plus the excludes.
- The approval carries not_before/not_after, and refused_approval_revoked beats everything until execute begins. Newsroom's words are mapped into the one table.
INFO: HubSpot's per-email statistics can lag behind the send. Give read_send_status a stated settle window: a 0 read inside it is "pending", re-read later, and only a settled count other than 1, or an unreadable one past the window, is the incident. Otherwise a fast read raises a false incident and blocks a good send.
The scope consequence (crm.lists.write plus read, for the automatic real-send path) is correctly routed to the operator via the Architect. Ruling 4202b8d0 stands until then.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-hubspot-send-v1-a0c4ee08.md
