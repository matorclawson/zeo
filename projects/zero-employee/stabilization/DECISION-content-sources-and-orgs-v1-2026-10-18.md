**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Given by:** the operator, in chat with the Architect, at about 18:05 UTC

# DECISION: which organisation owns which connection, and the library in between (v1)

## The operator's words
"why there is no rasahq organization? hubspot belongs there. I'll add for profrod.ai zeofetch, ultimately, rasahq should pool from dt-library and should not know where the data sources are coming from."

## The rule
1. **HubSpot belongs to the rasahq organisation.** The Rasa HubSpot connection (con_d4f97822, portal 6711345, under zeroemployeeorg today) moves to rasahq.
2. **Ingestion belongs to the profrod.ai organisation.**
   - zeofetch's device is approved under profrodai.
   - The Gmail connection zeofetch reads from is held in profrodai.
3. **dt-library is the pool in between.**
   - zeofetch writes source items into dt-library.
   - The newsletter side (rasahq: zeonewsroom's draft path) pulls only from dt-library.
4. **The rasahq side is SOURCE-AGNOSTIC.**
   - It never holds a Gmail grant.
   - It never learns which mailbox or source an item came from, beyond the library's own provenance fields that the library chooses to expose.
   - Provenance stays recorded inside dt-library (decision v3 item 5; the consent record).

## Why rasahq did not exist yet
- An organisation is created only with ZEOconnect's own "Create organization" button.
- That button arrived with release 0.1.7, which went live at 17:49 UTC today.
- So the rasahq organisation can be created now.

## Consequences
- **zeoconnect:**
  - the HubSpot move (readiness rows A3 to A6) targets rasahq;
  - the Gmail connection is bound in profrodai;
  - no rasahq app gets any Gmail scope.
- **dt-library:** exposes items to the newsletter side without source identity.
- **zeonewsroom:** reads from dt-library only, never from zeofetch or Gmail.
