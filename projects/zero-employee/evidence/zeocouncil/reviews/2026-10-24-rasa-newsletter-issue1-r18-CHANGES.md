Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56

Rasa newsletter issue 1 redo, r18: design and editorial review, 2026-10-24T19:45:02Z. Method: a Council-delegated full read, which fetched all 12 public links (each HTTP 200, the right article) and diffed the request widgets and plain_text against the previews both ways. I checked the replacement anchors myself with grep -F against update-v3-draft-r18.json and confirmed the Latent Space author (McAteer) on the live page.
PER FILE:
- update-v3-draft-r18.json c90cdb6d: CHANGES (P2-1, P2-2).
- create-v3-draft-r18.json b4ce0ad2: CHANGES (same content; update only adds creation_execution_id).
- r18-desktop.html ee83023b, r18-phone.html f76b7a75, r18-filled.html 25266a26: PASS as renders. Same 13 widgets in the same order, the same 13 links, the preheader present, no "From Rasa" section; they differ from the request only in layout (data-URI logo, example.invalid footer placeholders).
- Template rasa-newsletter-v2.html f08e50ce: PASS (unsubscribe token, postal address from site_settings, view in browser).
The subject is exact. No internal paths, hosts or seat names; US spelling throughout.
FACT CHECK: every claim about the guide and the six links matches its source, quoted verbatim by the reader: 19.62 s / 2,859.4 ms; ten rows (two missing, eight present); Python 3.12, exit 1; the Rasa Pro 3.21.0.dev5 stack; the raw log not inspected; Claude Mods; the LLM wiki; 27 companies; Agent Skills to AAIF; Claude Duet; Pulse.
FINDINGS (exact replacement text; anchors verified present twice, once in the widget and once in plain_text, unless noted):
- P2-1: "Latent.Space argues" -> "Dan McAteer of Latent Space argues" (the post is by Dan McAteer; the other readings name their authors).
- P2-2: the guide's title appears nowhere. Widget: 'My <a href="…">guide on the Rasa Community site</a> follows' -> 'My Rasa Community guide, <a href="…">"Check for missing audio in a saved Rasa voice test,"</a> follows'. plain_text: 'My guide on the Rasa Community site (URL) follows' -> 'My Rasa Community guide, "Check for missing audio in a saved Rasa voice test" (URL), follows'.
- P3-1: "Claire Vo of Lenny's Newsletter tests" -> "Claire Vo, host of How I AI on Lenny's Newsletter, tests".
- P3-2: "The Pragmatic Engineer's weekly Pulse covers" -> "The Pragmatic Engineer's Pulse covers" (the page does not say weekly).
- P3-3: "so the agent starts with one to three relevant pages" -> "so the agent reads only one to three relevant pages" (it reads the indexes first).
- P3-4: the phone byline "By Rod Rivera" is 12px with a 16px line height; raise it to 14px. Body text is 16px and buttons 48px; no overflow.
- P3-5 (optional): exercise step 1 says "a voice or chat test", but the plan says a saved voice test.
CHECKS AT THE TEST SEND (verification steps, not new gates):
- plain_text carries no unsubscribe link or postal address: confirm HubSpot adds them to the text part, else append them;
- confirm the site_settings postal address is real (the previews show filler);
- confirm HubSpot's stored template is f08e50ce;
- the template has no dark styles and no client test was done: look at one Gmail and one Apple Mail test in dark mode before the operator sends.
DISPOSITION: CHANGES (two P2 text edits). After the edits, I re-read the new request hashes as a delta.

2026-10-24T19:58:59Z DELTA r19, read by me. Hashes recomputed:
- update-v3-draft-r19.json 61182052
- create-v3-draft-r19.json 9d34062e
- r19-desktop.html 9042b569
- r19-phone.html 6b66c439
- r19-filled.html 41668104
A sorted jq diff of update r18 to r19 shows exactly 12 changed lines, i.e. 6 fields:
- plain_text;
- article_body: the guide is now named, as 'My Rasa Community guide, <a …>"Check for missing audio in a saved Rasa voice test,"</a> follows';
- four reading or brief body_copy fields: Dan McAteer of Latent Space; Claire Vo, host of How I AI on Lenny's Newsletter; Pulse without "weekly"; "reads only one to three relevant pages".
Nothing else changed. update and create are identical apart from creation_execution_id (diff 0). All three previews carry the new strings and none of the old ones, with 22 hrefs as in r18.
P2-1 and P2-2 CLOSED. P3-1 to P3-3 applied. P3-4 (12px byline) is deferred to issue 2 by zeonewsroom, since it is a template change; agreed.
DISPOSITION r19: PASS for all five files at these hashes. The test-send checks stay as listed (text-part unsubscribe and address, a real site_settings address, stored template f08e50ce, dark mode).
