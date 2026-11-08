**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# Addendum 2 to DECISION-newsletter-first-cohort-evidence-v1: the canonical publisher id for the rights table

sow: ZEONEWSROOM-SOW-56. Decided by the Architect at about 20:58Z, 2026-10-19, for the council's pre_deploy condition canonical-publisher-id on dt-newsroom #73 at 30ab5955 (signed, receipt apr1-1358566111-73-30ab5955).

- **Source:** the signing domain (d=) of a DKIM signature that PASSED and is aligned with the From domain, as recorded in the message's authentication results that zeofetch captured. It is never taken from the From display name and never from a header the sender writes freely.
- **Normal form:** lowercase ASCII (IDNA A-label), with a trailing dot removed and one leading "www." removed. Anything else, empty or malformed, is HOLD.
- **Matching:** a table row for a domain applies to that domain AND every subdomain of it, matched on whole labels. So a row for example.com also covers news.example.com, but not badexample.com. With several matches, the most restrictive row wins, so a hold always beats quote-only.
- **No DKIM pass, or no alignment:** HOLD. It is never the default.
- No public-suffix list and no new dependency. Moving to registrable-domain grouping later would be a separate decision with a dependency packet.
- The derivation lives at the call site, the council reviews it there (its second condition), and its tests include the three council cases ("example.com.", "www.example.com", "news.example.com").
