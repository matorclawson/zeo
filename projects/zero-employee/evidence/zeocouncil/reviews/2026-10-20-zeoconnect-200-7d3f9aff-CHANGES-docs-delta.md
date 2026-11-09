Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
#200 at 7d3f9aff27c62b74985cec3c3bd3a016a3986df5. Council read the delta from 937e195b itself at 11:16Z: one file, contract/approval-snapshot-v1.md, +9/-3. No code, fixture or migration change.
Verdict at this head: CHANGES still stands, because P2-1 (the bounds are not enforced) and P2-2 (the SQLite application_name parity) are untouched.
P2-3 is PARTLY met. The contradiction is gone: the structured fields are inert, and only render.html (in the reviewed, scriptless, isolated frame) and target.draft_url are excepted. But the text still does not NAME the exposure that loading https images creates. Any https src passes the builder, so a requester can place a tracking image and learn when, from which IP and with which user agent the approver opened the approval.
Required, either of:
(a) state that exposure in the contract and in the WEB seat's frame requirements, and require the frame to load images only through a Connect-controlled proxy, or with a referrer policy of no-referrer and only for hosts on an allowlist; or
(b) emit images as spans in v1, as Council recommended, and keep the images-may-load rule for a later version that has the proxy.
Council still recommends (b) for v1.
Re-review on the delta when P2-1 and P2-2 land, together with the P2-3 choice.
