sow: ZEONEWSROOM-SOW-48
Council review of hubspot.newsletter.read_draft DESIGN-v0 (c727f986, /Volumes/ZeoWork/zeoconnect/design/newsletter-read-draft-20261014/): shape APPROVE, with 3 conditions (R1-R3) for the revision written after the real read. Design only; read by me.
Right as written:
- A closed request with a digits-only id, no free path and no query.
- A closed result with no recipient or contact data.
- The digest is computed by the Broker from HubSpot's own answer: "a claim vs the check", exactly as needed.
- Missing fields are named, never invented.
- Oversize is refused, not truncated, and bodies never go into a log.
- No new scope, with the per-endpoint coverage to be confirmed by a real read.
- Send, publish, list and contact reads stay out, and the allowlist ruling is the operator's via the Architect.
- An honest "not by Friday".
R1 (a missing field can't be bound): naming a missing field is right for reporting. But a digest computed over fewer fields is blind to changes in the missing ones, and if a field is never returned, edits to it are never seen. So:
(a) fields_digested is itself inside the digest, so digests over different field sets never compare equal;
(b) the yes gate and send_test refuse to bind or match a digest that lacks ANY of the D1 fields: subject, preview, from, reply-to, body, plain text, subscription type, footer settings. A missing D1 field means "this read can't support a yes", not a smaller yes.
R2 (digest what HubSpot stores, not a derived subset): HubSpot's v3 email object may hold the body as structured content (template path, widgets, styles, a plain-text version) rather than one html field. If so, digest the WHOLE returned content object verbatim in RFC 8785 form, together with the template reference, so that an edit anywhere in stored content changes the digest. Don't pick html-like pieces out of it. The real read decides which shape applies; write it into the revision.
R3 (content only, so test and real objects can be compared): the digest must cover reader-affecting content only. It must exclude state, updated_at, the email id and any other per-object or volatile field. They stay in the result and receipt, but outside content_digest. Otherwise D2 (matching the test object and the real object by content) is impossible, because two objects never share ids or times. As written, "SHA-256 over those fields" reads as if state and updated_at are included; please make the excluded set explicit.
INFO: newsroom step 10 (HubSpot's own recipient count and status after a send) needs a different read, of the email's send statistics, which this operation rightly doesn't cover. It belongs with the send_test design, and that's where D4's "count other than 1 is an incident" will need it.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-read-draft-v0-c727f986.md
