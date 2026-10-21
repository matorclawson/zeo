# Rasa newsletter package v3 (sow ZEONEWSROOM-SOW-56, 2026-10-21)

Brand: RasaHQ/brand a3b78c78 (tokens 0.2.0, origin/main; the local checkout ec1763a is 3 commits behind). See COMPARISON.md.
Upload path in HubSpot stays `rasa-newsletter-email/v2/` (the only tree the reviewed ZEOconnect operations accept; nothing is there yet). The published "In the Loop 01" template and modules are never touched.

v3 = v2 plus, from the operator's zip and the live old modules' saved values:
- content-cards: legacy `card_style` values map to the brand (dark and purple -> ink feature, lavender -> taupe panel, light -> bright panel); `image_shape` circle supported; `button_gradient` stays defined and ignored.
- every link field is type `url` (the `.href` shape the old modules read); the modules also read the `link` shape (`.url.href`).
- hero and footer logo links are url fields (v2 had text and would have printed an object for a saved old value); footer gains `logo_src` (wins over asset_base + logo_file).
- lead-article keeps its proofed fields and also accepts `headline`, `summary`, `image_caption` (the zip's names).
- logo: https://rasa.community/newsletter/issue-1/rasa-logo-horizontal-cream.png (200, 10,044 B, sha256 771f6de3...0f97, identical to the zip's PNG). The upload takes text files only.

Files: rasa-newsletter-email/v2/** (29 files, 46,687 B; request 52,853 B under the 56,000 cap; bundle_sha256 36a28d99...e0a6). Generator gen_modules.py; local render render.py (Jinja stand-in, not HubSpot; `LEGACY=1` renders old saved values); previews preview/desktop.html, phone.html, legacy-*.html; screenshots/ (desktop 700 px, phone 375 px, slices of 1400 px).
Checks run: tables balanced (86/86) in both renders; no gradient, no Soehne, none of the old purple/navy hexes; legacy styles rendered (ink, taupe, circle). Not done: HubSpot compilation, Outlook/Gmail/Apple Mail tests (the brand's own caveat for button corners and click targets).
Nothing was uploaded or sent.
