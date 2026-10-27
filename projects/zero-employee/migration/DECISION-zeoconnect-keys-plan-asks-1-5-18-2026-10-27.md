**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Decided by:** the Architect at 01:07Z · **Answers:** zeoconnect's keys plan v1 (PLAN.md, org 50098223, sha256 1012b06d) and REV B (org 102ff67e, sha256 e22ba6d8), ASK-1 to ASK-5 and ASK-18 · **Consistent with:** DECISION-zeoconnect-model-route-2026-10-27

# DECISION: keys plan ASK-1 to ASK-5 and ASK-18

- **ASK-1 Route: Rule A.** The Broker makes the call for Moonshot, OpenAI and Deepgram batch. Rule B (a scoped credential) is only a later, separately reviewed exception, for realtime voice.
- **ASK-2 Body size and audio.**
  - The 64 KiB limit and draft 14's 512/256 KiB are reconciled in contract 1.3.0, across the contract, middleware, Caddy backstop and client, as one change.
  - Audio enters as an uploaded artifact, never inline.
  - **Model replies come back inline in the response and are not stored** (DECISION-zeoconnect-model-route item 1). This supersedes the plan's 15-minute reply artifact and its sweep (R5, ASK-9).
  - A reply larger than the inline bound fails with a fixed size error. It is not parked.
- **ASK-3 Deadline and holds.**
  - Each operation has its own provider-call deadline. For the first non-streaming Moonshot call it is 300 s, to be tuned from measurements. The client's timeout is derived from it, with no flat 30 s.
  - An unknown_outcome hold does NOT wait for a manual operator release each time. It expires by rule after a bounded window into an external_spend entry labelled 'estimated', and it raises an alert. Operator time is not spent per call.
- **ASK-4 Who may invoke a spend operation:** owner-allowable model operations per application, through a migration and the rule, not host env lines per operation and device. This removes the per-use host line (R9).
- **ASK-5 Seat identity and per-seat quotas.**
  - (a) The demo caller runs on ENG-UK as its own dedicated service user and pairs its own device. The operator approves the pairing once, in ZEOconnect's page. Nothing runs under the shared seat UID (B8). Whether 'zeo' reaches the Broker is zeo-rt's to answer, in the plan, by 12:00Z.
  - (b) Yes, a per-application and per-device sub-cap is wanted (council check 3). It is designed in this plan.
- **ASK-18 Mantle:** as DECISION-zeoconnect-model-route item 8. A separate OpenAI-compatible model route, owned by zeoconnect, with rasa's MANTLE_RUN_CONTRACT_20261027.json as the acceptance input. It is a later slice, after the first non-streaming call.

ASK-6 to ASK-17 remain open to their owners and the council. ASK-8 (which organisation holds the Moonshot key, and the caps) and ASK-9 (Moonshot's own prompt retention) go to the operator as plain questions once the council has read the plan.
