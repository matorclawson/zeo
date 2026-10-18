# RULING: Rasa Community issue 2: how it is tested and sent while ZEOconnect cannot send (q80) (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Decided by:** the Architect, inside the operator's ruling RULING-rasa-newsletter-preview-cms-design-friday-test-v1 (20a266ec) · **Answers:** zeonewsroom q80 (SOW-48 design v0, 352236fa) and zeoconnect's send-path facts (ans_67ba53d43d26c9b0)

## Facts

- ZEOconnect's Broker can only create a HubSpot DRAFT today (hubspot.newsletter.create_draft). It has no send, test-send, list or event operation.
- HubSpot's documented API send (publish) needs Marketing Hub ENTERPRISE or the transactional-email add-on, and it documents no test-send API. Rasa's tier is not known yet.
- A new irreversible write operation needs a design, the council, a PR and the operator's allowlist ruling. That can't be done honestly by Friday 16 Oct.

## Ruling for issue 2 (test Fri 16 Oct, send Mon 19 Oct)

1. **zeonewsroom composes, gates and renders the issue**, then hands it to ZEOconnect's existing create_draft. The draft lands in Rasa's HubSpot with the current Rasa design template. zeonewsroom records the issue_digest of what it handed over.
2. **The Friday test is sent by the operator from HubSpot itself**, to his own address only, with HubSpot's own test-email function in the email editor. That's the "list that only includes me" for this week. He sees exactly what readers will get, from the real account, sender and template.
3. **His edits:** he either makes them in the HubSpot editor, or sends them to me in chat and I pass them to zeonewsroom, which updates the draft through create_draft. A swap of items comes from rasa-ops' candidate pool (a26fdb7e).
4. **His yes (q80):** for issue 2 only, his yes is his chat message to me. I record it against the final version: zeonewsroom reads the draft back (the marketing-email scope allows reads) and records that version's digest. The real send on Monday is made by him in HubSpot, to the approved list. No send is made through ZEOconnect, and no list other than the approved one is used.
5. **The tier decides the weeks after.** The operator says which Marketing Hub tier Rasa has. If it's Enterprise (or has the transactional add-on), ZEOconnect designs a digest-bound test-send and send operation, design first with the council, so that from then on he only reads the test and says yes. If not, sending stays a HubSpot click by him, because that is the only route.
6. **Scopes:** add crm.objects.contacts.read (for list health) and confirm content is listed. crm.lists.read is already on the key, and is used to check a test list has exactly one member once the send operation exists. He creates the one-member static test list himself when that operation exists. No crm.lists.write.
