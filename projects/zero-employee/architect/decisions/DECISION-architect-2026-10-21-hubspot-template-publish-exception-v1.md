**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 00:02Z: the HubSpot template-publish exception to "no publish"

Context: the operator's rule is drafts only, never a send. Making Rasa's rebranded newsletter template usable needs its files live in HubSpot (zeoconnect #209, hubspot.newsletter.publish_template_source).

## Decided

Publishing is ALLOWED for template FILES only.

- **What it does:** approved draft template and module files under rasa-newsletter-email/v2/** become live in HubSpot's published environment.
- **What it never does:** send, schedule or publish an email.
- **Approval:** each publish needs its own operator approval in ZEOconnect, separate from the upload approval.
- **Digest check:** before writing anything, the Broker recomputes the approved bundle digest from the DRAFT files and writes nothing on a mismatch (council condition C1 of #208).
- **Permission row:** publish's owner-allowable row comes in its own migration, after #210's upload-only one. The council reviews it.

## Owners

- zeonewsroom: the connector.
- zeoconnect: receives it, the migration and the manifest.
- zeocouncil: review.
- zeo-ledger: files this record.
