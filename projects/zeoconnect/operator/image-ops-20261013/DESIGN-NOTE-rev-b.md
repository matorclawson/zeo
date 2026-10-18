# Design note rev b: Gemini image edit and Recraft vectorize (answers the council's verdict on rev a)

Rev a (sha256 78f1168937bd0ccdcfa631f975efbdf748c1944437f9bcca585050a8aad2204c, filed at fb7f3703) stands as written; this file adds to it and replaces only what it names. From the ZEOCONNECT seat, 2026-10-13, SOW 02.

## MEDIUM-1: the SVG is active content

Recraft's output is an SVG, which can carry script, `on*` handlers, `foreignObject`, external `href`/`url()`/`@import`, and entities. The operation does not return Recraft's bytes as they came.

- Parse with a non-resolving XML parser (no DTD, no entities, no external fetch) and ALLOWLIST: the elements `svg g path rect circle ellipse line polyline polygon defs linearGradient radialGradient stop clipPath mask title desc` and the presentation attributes those need (geometry, fill, stroke, opacity, transform, gradient and clip references that are fragment-only `#id`). Anything else, any `href`/`xlink:href` that is not a fragment, any `url()` that is not a fragment, any `style` element, `script`, `foreignObject`, `use` to a non-fragment, any `on*` attribute, any DOCTYPE or entity declaration: the whole result is refused with the stable word `svg_active_content`. Nothing is partly cleaned.
- The stored artifact is the re-serialised allowlisted tree, with its own digest, media type `image/svg+xml`, and metadata `active_content: false`. Size bounded (2 MB) and node count bounded before and after parsing.
- Gemini's OUTPUT is sniffed and bounded too: PNG/JPEG/WEBP only by magic bytes, decoded dimensions and byte size bounded, a media type that is not the one sniffed refuses `output_not_an_image`.

## MEDIUM-2: a replay after the sweep never spends again

The idempotency record keeps the result's digest, size, media type and the outcome beyond the artifact's life. A replay with the same key: within the fetch window returns the artifact reference; after the artifact's 15 minutes it answers `expired` with the digest (the caller can see it is the same result), never calls the provider. A key that was recorded `unknown` (timeout after the request left) also never calls again. Tests: replay after expiry, replay after the sweep removed the row, replay of `unknown`.

## LOWs

1. Source for the model ids: Google's page https://ai.google.dev/gemini-api/docs/image-generation, read 2026-10-13, lists `gemini-nano-banana-2.1` (recommended for new projects), `gemini-3.1-flash-lite-image`, `gemini-3.1-flash-image` (labelled previous generation), `gemini-3-pro-image` and `gemini-2.5-flash-image` (legacy). My rev-a proposal was a guess from that list; I withdraw it. The baseline is picked by the organisation from that documented list, pinned by exact id in the connector revision, never an alias; a new model is a new revision. I recommend `gemini-nano-banana-2.1` as the one Google recommends, subject to its price.
2. No price was read for Gemini. Until a price is recorded from Google's pricing page, the budget is a COUNT cap only; Recraft's $0.01 per call is documented, so its spend cap is count x $0.01.
3. Recraft upload: multipart `file` (or a data URL), never an `image_url` pointing at us.
4. Recommend to the organisation a dedicated Google project holding only the Generative Language API, with a provider-side budget alert (the key is project-wide), and a Recraft key used for nothing else.

## INFO: where the images go

The organisation's images are sent to Google and to Recraft. Before the first use I need, through the Architect, the organisation's acceptance and the providers' paid-tier terms on training and retention (read from their published terms and quoted into the connector's page, not from memory).

## Operator's money

The amounts of the budget are the operator's: I will ask through the Architect for the first caps (proposed: a count cap per provider per organisation per day, and Recraft's spend cap as count x $0.01) and for the 80% alert's recipient.
