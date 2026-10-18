# Design note rev a: Gemini image edit and Recraft vectorize as Broker operations for ducktyper-ai

From the ZEOCONNECT seat, to the Architect and the council. SOW 02, model-API wave, providers 2 and 3. Due 2026-10-15 23:59 UTC; written 2026-10-13. Design only: code waits for #100 (the organisation grant), the Anthropic provider PR (the first sealed-paste key provider), and the review state of #124 to #126.

## What is asked

Two operations the organisation ducktyper-ai's assistants can invoke through the Broker without ever seeing the provider key:

1. `gemini.image.edit`: an input image plus an instruction in, an edited image out.
2. `recraft.image.vectorize`: a raster image in, an SVG out.

## Facts from the providers' public docs (read 2026-10-13, treated as data)

Gemini (ai.google.dev, image generation): `POST https://generativelanguage.googleapis.com/v1beta/interactions`, auth header `x-goog-api-key`; input parts of `type: image` with base64 `data` and `mime_type`; up to 14 reference images; the output image comes back inline as base64 (`output_image.data`); every output carries a SynthID watermark; multi-turn editing by `previous_interaction_id`; several model ids (`gemini-nano-banana-2.1` recommended, `gemini-3-pro-image` highest quality, `gemini-2.5-flash-image` legacy). Not read: payload limits, safety-block responses, price per image.

Recraft (recraft.ai docs): `POST https://external.api.recraft.ai/v1/images/vectorize`, `Authorization: Bearer`; JSON with `image_url` (URL or data URL) or multipart `file`; PNG/JPG/WEBP, under 20 MB, up to 16 MP, each side 256 to 4096 px; `shape_stacking` (`hierarchical` or `cut_out`); `response_format` `url`, `b64_json` or `multipart`; the default response is a hosted SVG URL that lives about 24 hours; $0.01 per call.

## Design

**Shape: sealed-paste key, one connection per provider per organisation.** Like HubSpot and Kit: an owner pastes the key at `/connections/new/{gemini,recraft}`, the browser seals it to the Broker, the intake processor settles it under a provider pin where the provider has an account notion (neither does; the pin is the organisation's own connection, one per provider, "Connect another" applies as everywhere). Neither key leaves custody; the operations are the only way to use it.

**Bytes in and out are artifacts, not arguments.** Images are too large for the operation request. The caller first puts the input as an artifact reference (the existing artifact store, 15-minute fetch window, swept an hour later by #126), the operation takes the reference and the instruction, and returns an artifact reference to the result. The result is not inlined in the response. For Recraft the Broker asks for `b64_json`, never the hosted URL, so no third-party URL is ever handed to a caller and nothing depends on a 24-hour link; for Gemini the inline base64 is stored as the artifact. The output's SHA-256, size and media type are in the response, so the caller verifies what it fetched.

**Read versus write, and approval.** Both calls spend money and change nothing at the provider that the organisation owns, so they are "effects with a cost", not content writes. Proposal: no per-call human approval (a person approving each icon defeats the use), but an organisation-level budget the Broker enforces: a per-day count and spend cap per provider per organisation, held in the database, with an operator control (`dispatch`) as the stop. Over budget answers 403 `stopped`-style, never retried. This is a ruling I need (see questions).

**Allowlist and scope.** Operations are allowlisted per device as everywhere (`ZEOCONNECT_BROKER_ALLOWED_OPERATIONS`), and per-device connection grants (M2, branch on my fork) say which connection a device may use, so ducktyper-ai's assistant devices see only ducktyper-ai's two connections.

**Inputs are bounded before the provider is asked.** Media type from a sniff of the bytes, not the caller's word; PNG/JPG/WEBP only; Recraft's 256 to 4096 px and 20 MB checked locally; Gemini's instruction length capped and refused when it contains anything beyond text; no URLs accepted as image inputs (SSRF), only artifact references of the same organisation.

**What the Broker records.** The operation id, connection, input and output artifact digests, the model id used, the provider's credit or token count where reported, and the outcome: an execution record like the newsletter operations, never the instruction text's beyond its digest and length (the instruction can be private) and never any key.

**Provider differences kept explicit.** Gemini output is watermarked (SynthID): the artifact's metadata says so, so a downstream publisher can decide. The model id is part of the operation's revision (a new model is a new connector revision, not a silent change). Gemini safety blocks and Recraft rejections map to a stable `refused` outcome with a fixed reason word, never the provider's text.

**Failure and idempotency.** An invocation carries the usual idempotency key; a replay returns the recorded result artifact without a second spend. A timeout after the request left is recorded `unknown` and not retried automatically (it may have been charged); the caller decides.

## Not in this note

Prompt-injection through the edited image's content is the caller's concern, not the Broker's; the Broker returns bytes. Multi-turn Gemini editing (`previous_interaction_id`) is out of the first slice. Gemini and Recraft key rotation follows the programme's rotation rule.

## Questions for the Architect

1. Budget instead of per-call approval: agreed? Proposed first caps: 200 calls and a spend cap a day per provider per organisation.
2. Which Gemini model id is the revision's baseline? I propose `gemini-3.1-flash-image` pending price; the choice is the organisation's.
3. Recraft `b64_json` (no hosted URL ever): agreed?

## Build order after the stand-on PRs merge

1. Provider connectors and the two sealed-paste pages. 2. The operations with artifact in/out and the sniffing. 3. Budget table, enforcement and the control. 4. Venue receipt and the contract note (a §5 addition for artifact-in operations).
