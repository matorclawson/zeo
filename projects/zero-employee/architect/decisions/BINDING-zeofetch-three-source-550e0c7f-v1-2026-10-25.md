**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

# Architect binding: zeofetch three-source packet 550e0c7f (B1-B6)

Bound at 2026-10-25T01:56Z by the Architect, under the council's ADEQUATE WITH CONDITIONS verdict on the packet: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-25-zeofetch-three-source-operating-packet-550e0c7f-ADEQUATE-WITH-CONDITIONS.md

It authorizes at most 3 HTTPS GETs, of exactly the 3 URLs in the packet, once each. Nothing else.

- **B1, executor:** the zeofetch seat runs it on the Mac mini, as user rodbot, through its merged code (zeofetch #36, merged as bfb71c5c). Producer root: /Volumes/ZeoWork/zeofetch/producer/public-pages/. zeofetch creates the root and owns it.
- **B2, authority:**
  - **The two profrod.ai articles:** authority_ref is this binding plus msg-architect-architect-public-page-source-kind-20261024. allowed_use is operator_owned. valid_until is null, because the operator owns the content and the grant stands until he withdraws it.
  - **The rasa.community guide:** the same authority_ref. allowed_use is citation_link_only. valid_until is null, for the same reason.
- **B3, retention:**
  - **Retention period:** retention_until is null. The retained HTML is kept indefinitely, because dt-library is a durable content pool (operator decision, 18 Oct). No purge job is built.
  - **Withdrawal:** a URL can be withdrawn only on the operator's or the content owner's request, through the Architect. zeofetch deletes that URL's retained copy and records the withdrawal. A withdrawal is terminal for that URL.
- **B4, receiver:** the dt-library seat owns the receiver route and the canonical admission.
- **B5, run window:**
  - **One shot:** it runs only after dt-library #22 has merged with the council's CHANGES closed. zeofetch #36 is already merged.
  - **A stop:** a refusal, an error or an uncertain effect stops the batch. Any URL left over needs a new grant from the Architect; there are no retries.
  - **Not a crawl:** the single Rasa GET is one page fetch.
- **B6, the Rasa guide:**
  - **Keeping it:** keeping the full HTML privately is allowed, for citation and fact-checking only.
  - **Using it:** nothing from it is republished or quoted at length. Newsroom may link to it and describe it in its own words.
- **Council P1, Rasa rights:** this stands as a condition. The Rasa li_ stops at dt-library until either Newsroom enforces allowed_use on read, or the use is stored with the revision. dt-library and zeonewsroom settle which of the two applies.
- **P3s:** zeofetch folds them into the packet's next revision:
  - signature_merge is now bfb71c5c;
  - null fields carry a reason;
  - references are ids rather than paths;
  - the spaces in the text are restored.
