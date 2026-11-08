# Rasa newsletter rebrand package v2 (sow: zeonewsroom, Rasa issue 1)

Built 2026-10-20 from RasaHQ/brand a3b78c78 (COMPONENTS.md, docs/email.md, design-system tokens), the template source read through ZEOconnect and the saved field names of the existing emails.

| What | Where |
|---|---|
| 1 Diagnosis | DIAGNOSIS.md |
| 2 Template v2 + 7 modules (6 rewritten + new lead article) | rasa-newsletter-email/v2/template/rasa-newsletter-v2.html, rasa-newsletter-email/v2/modules/*.module (module.html, module.css, fields.json, meta.json); generator gen_modules.py |
| 3 Lead article (for dt-proofreader) | lead-article.json, lead-article-strings.txt |
| 4 Static preview of the FILLED email: HTML + screenshots | preview/desktop.html, preview/phone.html (phone = 375 px emulation), screenshots/desktop-1..9.png, screenshots/phone-1..13.png; render.py (Jinja stand-in for HubL) |
| 5 Upload steps (3) / what ZEOconnect cannot do yet | UPLOAD-STEPS.md, ZEOCONNECT-OPS-PROPOSAL.md |
| 6 New draft on v2 | build_v2_create.py (after upload), then hubspot-submit-20261020/precheck.py create; NOT run |

Lead article: corrected per dt-proofreader LEAD-01 (Rasa 3.20.0rc1 named).

Limits: the preview is a Jinja render with stand-in HubSpot variables (company address, unsubscribe URL are placeholders), not HubSpot's renderer; no email-client test (Outlook VML, Gmail, Apple Mail) was done; the lead article awaits dt-proofreader; the old modules' real values are unverified (no source read). Nothing was uploaded or written to HubSpot.
