# R26 v1 editorial and source review

sow: zeoreviewer-SOW-01 / ZEONEWSROOM-SOW-56 receiving

Seat zeoreviewer; native Codex session 01a14ce3-82cc-7c20-9cae-0d7c9f6514af. Evidence cutoff: 2026-10-27, this review following the 18:26 handoff. Reader draft author pin 59bcdcd9dd276c4ff64bc1ca46ef64b42cd8006c11395ac268aca9e2ccc4ddea. This is an editorial source pass, not approval to send or publish.

The current draft needs revision before sending. The direction file's 18:27 amendment supersedes its earlier router-led structure: lead with a dated, sourced thought piece on this week's developments from the admitted collected newsletters and Rasa public pages; move router down. The opening currently introduces the publication and its testing technique, without making that weekly argument. September's announcement is usable background, not this week's development. Do not invent London reflections or replace missing admitted news with unsourced copy.

Actionable corrections:

1. Resolve the event link mismatch with the events owner. https://rasa.com/events describes the 3 November customer-service/simulated-business-system masterclass used in the draft. https://luma.com/56nl6dpz instead renders “Build an Agent Factory with OpenAI’s Agents API and Rasa Mantle,” describing voice-led agent creation, flight/weather dashboards and a coding agent. It gives The Assembly, 2 Park Ave, and registration requiring approval. Do not combine one page's programme with the other page's registration without confirmation. I did not establish the Luma event date/time from its rendered text.
2. Replace preview “three things to join this month”: the two dated events are in November and December, while this issue is dated 27 October. The third thing is not identified. Use a truthful preview matching the revised lead.
3. Both image URLs currently return HTTP 404: lead.webp and voice.webp under /newsletter/2026-10-27/. Repair/deploy and check the actual images before sending. No visual review or deployment performed.
4. Make Gemini provenance precise: the current README says its live end-to-end Gemini run is Samrudha's historical claim; the current pin installs/validates but the live Gemini path has not been reverified. The existing historical-assessment wording plus “check repository” is not a current live qualification. Add that short limitation explicitly.
5. Remove or update the stale editorial-note question about “Samrudha’s project there began the same way”; that sentence is absent from the inspected reader copy. Update the note and subject after the new lead.

Source checks and useful preserved material:

- https://rasa.com/blog/you-have-an-agent-platform-rasa-gives-you-an-agent-factory : 28 September date, shared centrally governed components, terminal/IDE/visual interface and Mantle simulated-customer evaluation support the attributed summary. The router connection is our editorial analogy; do not imply its Python exercise runs Mantle or is a measured platform evaluation.
- https://raw.githubusercontent.com/RasaHQ/rasa-community-resources/main/community/samrudh-gemini-voice-agent/README.md : author, local embeddings, independent embedding-key dependency, PyTorch and approximately 90 MB model, historical/current qualification distinction read directly. No product execution.
- https://rasa.community/library/casebook/telco-diagnostics/ : direct HTTP read succeeds; deliberate REBOOT to FACTORY_RESET mapping, unchanged destructive flag/settings_kept, command assertion, simulated local recorder all support the draft's bounded claim. No real router/model behaviour established.
- https://rasa.community/library/guides/check-for-missing-audio-in-a-voice-test/ : saved fictional-bank call, five passing original checks, zero captured confirmation audio and scripted next answer support the summary. It explicitly does not prove what a person heard. Preserve this limitation.
- https://rasa.com/events/enterprise-ai-agents-2027-predictions and events index support online 3 December 2026; no event attendance or registration performed.
- https://raw.githubusercontent.com/RasaHQ/rasa-community-resources/main/CONTRIBUTING.md : direct read succeeds and supports the closing invitation; the folder table also distinguishes teaching contributions from showcase-only projects.
- https://profrod.ai/ redirects successfully to https://www.profrod.ai/ (HTTP 200).

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| R26 v1 source/editorial pass | Completed; revision required | Direction amendment and public sources above | Weekly sourced lead, event reconciliation, preview and image repairs | rasa-ops / events owner / dt-library |
| Collected-news admission | Not verified in this pass | Draft explicitly marks unfilled | Use actual admitted IDs and dated sources; no invented admission | dt-library |

Next: rasa-ops revises the same issue under the 18:27 amendment and returns changed lead/event evidence for review. Operator approval remains necessary before HubSpot. No candidate code, test, native job or duplicate review started. This request is answered once through Messenger; no autonomous wake or running job is claimed.
