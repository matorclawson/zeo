**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Recorded by:** the Architect · **Given by:** the operator (account owner), in his session with the Architect, at about 16:22 UTC on 2026-10-18

# DECISION: the account owner's consent to keep selected newsletters durably in dt-library (v1)

## The consent, verbatim
> I consent, as owner of the connected Gmail accounts, to keeping the newsletters I select from them durably in dt-library, with their provenance.

## What it covers
- **Whose accounts:** the Gmail accounts the operator connects through ZEOconnect as their owner (today: rod@aip.engineer, r.rivera@rasa.com, rod@dreamhuggers.com).
- **What may be kept:** the newsletters HE SELECTS (today: the messages under the label he designates, for example "Newsletters"), as source items, plus their cleaned library items and their provenance. The categories are those of decision v3 item 5, numbers 3 and 4.
- **How long:** durably, until he deletes a collection by an explicit, separate act.
- **What it does NOT cover:**
  - other messages in the mailbox;
  - any other person's account;
  - training an AI model on the data (the Limited Use rules stay in force);
  - transfer to anyone outside the stated use;
  - human reading beyond what Limited Use allows.

## Why it is needed
Google's FAQ on the Gmail data rules: "storing, or otherwise making permanent copies of Google User Data without explicit consent" (https://support.google.com/cloud/answer/13463817; cited in BRIEF-google-oauth-gmail-constraints-v1). This record is that explicit consent for the owner's own accounts. A future user's consent is captured by the app itself, per account, before any durable copy is made.

## Consequences
- dt-library may admit real selected newsletters once the first download (M1) has run.
- Disconnecting an account revokes access and stops fetching. It does not delete the collection (decision v3 item 5).
- He can withdraw this consent at any time. A withdrawal stops new admissions; deleting existing items is his separate explicit act.

## Addendum 17:33Z (time corrected): what this record does and does not establish (the operator's precision note)
- **It records:** the operator's consent, as account owner, to ingest the newsletters he selects and keep them durably in dt-library, with their provenance.
- **It is NOT** a comprehensive legal basis, and it does not establish every applicable permission or provider requirement.
- **Constraints that remain, recorded separately:**
  1. Google's Limited Use rules (use only for the user-facing feature; no ads; no model training beyond his own; human reading only as allowed);
  2. the restricted-scope verification and security assessment that a public, verified rollout needs;
  3. whether the 'own organisation only' exemption covers our three Workspaces is an INFERENCE, to settle before any public rollout;
  4. the Google Terms of Service;
  5. the rights in the newsletters' own content (the authors' copyright) when anything is republished;
  6. data protection for the recipients on the sending side (HubSpot list consent).
- **The content-retention decision stays intact:** dt-library is a durable pool (decision v3 item 5).
