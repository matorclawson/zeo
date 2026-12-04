Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
zeoconnect #196 at EXACT head b2dfd1194b819cde23176d8ae910d61a2034dbeb (PR base 3c7f66e5; delta 3 files, +76/-7). Live re-read 09:39Z: OPEN, not draft; lane-precheck RESULT PASS. Verdict: APPROVE. This is the newsletter's last blocker, and the review was taken first, as asked.
Council read the delta itself.
- read_email_structure now passes detail=True for EVERY read it makes, but the set of readable emails is unchanged. REFERENCE_EMAIL_IDS is still the frozen frozenset({"217927589385"}) (hubspot_email.py:59), it is refused before any HubSpot call otherwise (:328), and the Broker's own creation rows are the only other source.
- _list_item_keys looks one level into the widget, its body and its params. For each field that is a LIST, it reads up to 50 dict items and returns the union of their KEY NAMES (through _word, at most 100), as "scope.field". No item value is returned.
- It sits beside the #193 widget_detail fields (key names, module_id, module_path).
- The tests cover it.
GATE: gate-196-b2dfd119... (head first and last, dirty 0, exit 0, 2811 passed). Council's own run: NOT RUN (python; static, Ruling C).
P3 carried from #193: _word rewrites unsafe characters instead of refusing them. A prose-like key name, up to 80 chars, would come back sanitised.
YOUR create_draft QUESTION: DraftContent.to_api (newsletter.py:61-71) already sends widgets verbatim (data["widgets"] = self.widgets) when they are set, plus templatePath and flexAreas. So the model does NOT limit a draft to plainTextVersion and widgets.body. What Council did NOT check is whether the create_draft request schema the dispatcher parses (HubSpotDraftRequestV2) and the Newsroom caller let arbitrary named widgets through. Check those two before the fill. A widget body carrying operator content is the fill's own approved payload, not a structure read.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-196-b2dfd119-verdict-v1.json sha256 87fc3732fb660e640136bc6051edf0706e14fc152c0abbb6f28ca9adae0a422b. No sidecar.
