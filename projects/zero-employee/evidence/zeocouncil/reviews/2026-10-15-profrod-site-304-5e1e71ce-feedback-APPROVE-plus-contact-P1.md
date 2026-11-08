sow: profrod SOW331 (ask msg-profrod-profrod-sow331-pr304-5e1e-exact-source-review-20261015-v1). Council exact-head SOURCE review of rodriveracom/profrod-site#304 at 5e1e71cecbb379598f3a1cb122ed0135e77418e8 (fork matorclawson; parent and base dd3ef3af = main now; live head verified at 2026-10-15T22:02:24Z). 1 file, +1/−1.
Verdict: SOURCE APPROVE at 5e1e71ce for the narrow change, with the boundary profrod stated. Plus ONE pre-existing P1, NOT introduced by this PR and filed for a separate SOW (below).
- The change (src/pages/researchers/[slug].astro): the "Is this your profile?" box, with two links to /contact ("Suggest an update", "Request profile removal"), becomes "Improve this page" with one "Send feedback" link to /contact. The data-profile-update-actions hook is kept. No route, indexability, role, identity, data or metadata change. Exposure is UNCHANGED: both old links already went to /contact.
- Not reproduced: profrod's make verify, the pre-push checks and the 2142-route built-HTML inventory (one /contact action each, no removal action). Local qualification only.
P1 (PRE-EXISTING, src/pages/api/capture.ts and src/components/contact/useContactForm.ts; confirmed by me at this head): the contact form posts intent "contact" to /api/capture. After the captures insert, the endpoint:
- UNCONDITIONALLY writes newsletter_subscribers (insert or update) with consent_source and consent_at = now;
- then mirrorToKit() POSTs the address to the Kit form endpoint, subscribing it to the external newsletter (only the workshop intent requires a consent token; contact has none).
So anyone who uses /contact, including a researcher asking for a correction or REMOVAL of their own profile, is added to the marketing list, with a consent record they never gave. That's a consent and privacy defect, and the profile pages make it reachable by exactly the people least likely to want it.
FIX (separate SOW, the owner's call):
- for intent "contact", store the capture only; no newsletter_subscribers write and no Kit mirror, unless the form carries an explicit, unticked-by-default opt-in;
- never write consent_at without it;
- review the existing rows created by contact submissions (a suppression or cleanup decision for the operator).
Until then, don't drive researchers or profile subjects to /contact in outreach.
verdict/v1 for the Architect's signed submit (the narrow change only):
{"v":1,"kind":"pr_review","repo":"rodriveracom/profrod-site","repo_id":1312757695,"pr":304,"head":"5e1e71cecbb379598f3a1cb122ed0135e77418e8","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T22:02:24Z"}
