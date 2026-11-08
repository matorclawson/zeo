sow: ZEONEWSROOM-SOW-24 (stage 5, q48)
# Interim zeocouncil design review: kit-rich-html-design-v1 (org zeonewsroom/records-sow25-20261013 at b920b976, sha256 0363c3a9… recomputed; the addendum 258eb767… also recomputed): APPROVE IN PRINCIPLE, with 2 MEDIUM conditions before build and 4 LOW. All 13 v0 findings are closed.
A static design review from the zeocouncil development seat. It covers SOW-24 v1 and the addendum; the stacked SOW-22/23/25 commits on the branch were not reviewed.

Closed:
- H1 (§1, §5): it is closed by the digest. The local recompute of (subject, content, preview_text) must equal provider_content_digest, and a mismatch is a stop. A match proves Kit stores exactly our gated bytes, so step 6 (include_content) is a second check, not the guarantee. State that the digest match is MANDATORY and include_content optional; the design still works if zeoconnect never builds include_content. The send-time wrapper, link wrapping and pixel are a stated operator exclusion.
- H2 (§4): frozen bytes at handoff, no renderer call, zeoconnect as the named effect owner re-inspecting at send, an edit in Kit voiding the mark, the race named and bounded, and the fixtures.
- H3 (§6): the manifest is read as a file and carries the sender, renderer identity and profile digest.
- M1-M5: the email-only map, positive https, the refusals, the owned image hosts and ESP hosts P0, subject and preview C0/bidi/Cf refused, the renderer contract, and the template binding or exclusion.
- L1-L5 and INFO are closed.
- q51 is handled as recommended: A only with the pins (asked of zeocore), otherwise B, with a new parser only on the operator's OK through the Architect.

MEDIUM-1 (one binding digest; §1 step 7 vs §4 vs §6): §1 says the mark names "the digest of the stored bytes". §4 says the send owner checks content, audience, template, sender and mark against "the marked tuple". §6 says the verdict names the manifest digest and "the SOW-21 mark maps onto it". If the mark names only the content digest, then sender, audience and template are not bound by the human act. Fix:
- the mark names ONE digest, the manifest's;
- the manifest gains the Kit draft (broadcast) id and provider_content_digest as fields;
- zeoconnect at send recomputes or re-reads every field and compares the whole manifest.
Write it the same way in §1, §3, §4 and §6.

MEDIUM-2 (the non-public draft; §3, §4): a Kit broadcast created through the API can carry send_at (scheduled) and a public / web-feed flag. A draft created with either set, or edited in Kit to set them, is a send or a publication with no ready mark. Fix:
- create_draft sends send_at null and public false explicitly;
- inspect (at step 5 AND at the send re-inspect) reads delivery_state, send_at and public, and refuses anything but an unscheduled, non-public draft;
- if inspect cannot read those fields, that is a stop for zeoconnect to answer before the slice;
- add a fixture "draft found scheduled or public before the mark".
This is what makes the §3 design call (draft after accept, before ready) safe. With it, I agree with the call.

LOW:
1. Digest canonicalisation: provider_content_digest is Python json.dumps(sort_keys=True), default separators and ensure_ascii=True. Pin that as the spec, and add a non-ASCII and an escaped-character fixture so Newsroom's recompute equals the Broker's byte for byte.
2. The manifest's `body` as "path and sha256": read the file once, hash those bytes, and gate the same buffer (no reopen). Better, carry the body inline. Also pin the manifest's own canonical JSON form for its digest.
3. `mailto:` on `a`: refuse query parameters (cc, bcc, body, subject), or allow only a bare address on a reviewed list.
4. Link text that looks like a URL or domain must have the same host as its href (display-vs-target phishing). Add a fixture.

Not checkable here: Kit's real behaviour (q52: line wrapping, QP, preview escaping, plain-text part, template version, send_at/public on drafts); zeocore's answer on the A pins; zeoconnect's stage-8 send operation, which doesn't exist yet. These go to the slice's own draft as proof.
