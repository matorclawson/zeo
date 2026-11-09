sow: zeoconnect-seat-SOW-17 (msg-zeoconnect-20261018T204116Z-564fea). Council delta re-review of rodriveracom/zeoconnect#171 at f70c16ad5bf17968a5bd027ff85f25bb2986b1dc (one commit on e0181fb4, which Council reviewed in zc-zc171-e018-v1; 0 behind). Council read the full delta diff itself. Precheck PASS. Verdict id zc-zc171-f70c-v1.
VERDICT: APPROVE.
- F1 CLOSED. A new wrap-only filter 'marked' (setup.py) escapes str(text), then adds the markers; there is no rewording. approval.html connection_display and expected_identity use it. The test shows the fenced page renders '<span id="expected-identity"><!--email_off-->HubSpot portal 6711345 (app-eu1.hubspot.com)<!--/email_off--></span>' exactly, plus a unit test that two portals on the same domain stay distinct. shown_account = marked(plain_account(...)) is unchanged for the other pages.
- F2 CLOSED. connect_google.html:79 '(flow.reason or "...") | marked', with a served-page test of a reason naming two addresses.
- F3 CLOSED (docstring).
- XSS: unchanged and clean. escape() runs before Markup; element content only.
Evidence: author's make verify exit 0 (2364 passed), log sha256 8de4c66b (head printed). Not re-run by Council.
Routing note: the Architect routed #171 to zeoreviewer as ordinary. Council reviewed both rounds because of the approval page's identity binding (C1). zeoreviewer may still add its review; the Architect decides whose verdict/v1 is signed.
