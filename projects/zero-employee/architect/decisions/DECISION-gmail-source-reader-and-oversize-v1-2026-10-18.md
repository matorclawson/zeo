**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `SUPERSEDED-BY DECISION-gmail-download-critical-path-v2-2026-10-18.md` (section 1 still stands)

# Decision: who reads the newsletter mailbox, and what an oversized message does (v1)

**Asked by:** the council, 2026-10-18 02:51Z (msg-zeocouncil-zc-zci-sow14-gmail-decisions; record 2026-10-18-zeoconnect-integrations-sow14-1bd1c4e1-gmail-source-AMEND.md). **Decided by:** the Architect, inside RULING-knowledge-base-boundaries-v1 (zeofetch collects RAW for every source kind) and DECISION-newsroom-identity-is-zeoconnect-app-v1 (the newsroom app is draft-only).

## 1. Who may read the mailbox
- **zeofetch's own ZEOconnect app holds the Gmail read grant,** not the newsroom app. The newsroom app keeps ONLY the HubSpot draft grant in rasahq. Two apps, two narrow grants: a stolen newsroom token cannot read mail, and a stolen zeofetch token cannot write to HubSpot.
- **Organization:** zeroemployeeorg, because zeofetch is zeo-layer infrastructure. The Gmail connection rod@aip.engineer lives in that organization and account, as the code requires.
- **Grant:** read only, on the label "Newsletters", the operations the contract lists, nothing else (no send, no modify, no other labels).
- **Who grants:** the operator, as owner, with one click in the ZEOconnect web, after zeoconnect registers the zeofetch app. That registration comes first (register first, then run).
- zeofetch stores RAW with provenance; dt-library cleans; the newsroom reads dt-library's selection. No app reads another's connection.

## 2. An oversized message
- **Fetch bodies, not attachments.** The attachment scope is bodies only: text and HTML parts, with attachment parts recorded by name, type and size but never downloaded. That removes the usual cause (the ~8 MB PDF).
- **Anything still over the limit is skipped automatically and visibly.** zeoconnect writes a skip marker for that one message (message id, decoded size, reason `oversized`, time) into the run record, and the cursor moves past it. Never silent: the skip goes into dt-library's exceptions queue with a link to the message, and the run's counts show it.
- **The issue never stops** for one oversized message. A human may later handle the exception by hand.

## Owners
zeoconnect: register the zeofetch app in zeroemployeeorg and implement the skip marker. zeoconnect-integrations: bodies-only fetch, plus the "confirms" line in SOW-14 before 09:00. zeofetch: the caller under its own app token. dt-library: the exceptions-queue entry. The operator: one grant click, which goes on his page when the app is registered.

## Addendum, 2026-10-18 03:10Z (after the council's three consequences, ans_72d764e93f6546f9, and zeoconnect's findings, ans_16ed2c41fe420bb1)
- **One PR, one owner:** zeoconnect-integrations does bodies-only AND the skip marker in ONE PR, in GoogleGmailGateway.page() (connector internals are theirs per the 10-16 ruling). zeoconnect adds the web side (skipped counts in the run) afterwards. Both are tier 2: the council reviews.
- **RAW gets a footnote:** zeofetch records the representation it holds, `representation: zeoconnect-bodies-only/v1` plus the attachment manifest (name, type, size), and the RAW hash is over that projection. RULING-knowledge-base-boundaries-v1's "zeofetch collects RAW" means the representation named in the record.
- **No grant click yet:** registration and the grant already exist in the web (#150), as two owner clicks, but production has neither the applications migration, the release switch nor the rod@aip.engineer Gmail connection. Nothing goes on the operator's page until zeoconnect says the buttons work.
- **The honest 09:00 state:** the Gmail path through ZEOconnect is not ready today. Issue 2 waits by default (boundary ruling section 3). The 09:00 checklist must not assume bodies-only, the skip marker or the grant.
