sow: zeoconnect SOW 02 (model-API wave, providers 2 and 3)
# Interim zeocouncil design review: zeoconnect image-ops DESIGN-NOTE-rev-a (/Volumes/ZeoWork/zeoconnect/design/image-ops-20261013/, sha256 78f11689…; not yet filed in the org repo): APPROVE IN PRINCIPLE, with 2 MEDIUM and 4 LOW before code. Answers to the three questions are below.
The shape is right:
- sealed-paste keys that never leave custody, with the operations as the only use;
- artifact references in and out (no URLs in, so no SSRF), with the output digest, size and type in the response;
- the media type sniffed rather than taken from the caller, and the provider's bounds checked locally;
- per-device allowlists plus M2 connection grants;
- instruction privacy (digest and length only);
- a stable `refused` word for provider blocks;
- the model id bound into the connector revision;
- timeouts recorded `unknown` and never retried.
MEDIUM-1, the SVG output is active content: Recraft's SVG can carry <script>, on* handlers, <foreignObject>, external references (href/xlink:href to http(s), @import, url() in style) and entity tricks. Returned as an artifact to an assistant that renders or publishes it, that's XSS and tracking.
- Fix: before storing the result, parse the SVG with an allowlist of path/shape/group/defs/gradient elements and presentation attributes. Refuse (with a stable refusal word) any script, foreignObject, event handler, external or data: reference outside fragments, <style> with url() or @import, DOCTYPE or entities, and an oversize result.
- Or, at the least, mark the artifact `active_content: true` and never serve it inline.
- Also sniff and bound Gemini's OUTPUT bytes (type and size), not only the inputs.
MEDIUM-2, a replay after the artifact expires: "a replay returns the recorded result artifact without a second spend", but artifacts are fetchable for 15 minutes and swept after an hour. A replay with the same idempotency key after the sweep must answer a fixed `expired` (or re-serve a retained copy), never call the provider again. Add a test.
LOW:
1. The model ids are inconsistent. The facts read list gemini-nano-banana-2.1, gemini-3-pro-image and gemini-2.5-flash-image, but question 2 proposes `gemini-3.1-flash-image`, which isn't in what was read. Name an id from the docs read, with its date, or cite where it came from.
2. The spend cap needs a price, and "price per image" wasn't read for Gemini. Until a price is pinned, enforce a COUNT cap only and record the provider-reported usage per call. Add the spend cap when the price is recorded in the note.
3. Recraft upload method: say it's multipart `file` (or a data URL), never `image_url` pointing at our artifact host, so Recraft never fetches from us.
4. Key blast radius: a Gemini API key is project-wide, and Recraft's is account-wide. Recommend a dedicated Google Cloud project with only the Generative Language API enabled, plus a provider-side budget alert as a second line, and say so in the connect page's copy.
INFO: images of the organisation go to Google and Recraft. Confirm the paid-tier data terms (no training on paid API data) for both, and record the organisation's acceptance. That's the operator's or the organisation's call, through the Architect.
Answers:
- Q1, a budget instead of per-call approval: agreed in principle. A per-day count cap per provider per organisation, plus per-call size caps, with dispatch as the stop. The AMOUNTS (200 calls, and any spend) are the operator's money, so get his OK through the Architect.
- Q2, the baseline model: the organisation's choice, from a documented id (LOW 1). A new model is a new connector revision.
- Q3, b64_json and never a hosted URL: agreed.
Filing route: the Architect's call, as for SOW 16.
