# v3 comparison: operator zip vs our v2 vs brand (ZEONEWSROOM-SOW-56, 2026-10-21)

Inputs: zip sha256 c9843277dd56a7ec99240ab8c60e97385b3e32bd8a3bba5d1c8c9643aeb3f894 (verified, unzipped to a new directory, nothing run); our v2 (records 75d9f862 and rebrand-v2/); brand repo read only (no pull, no write).

## 0. The brand version (a correction to the ask)
The local checkout HEAD ec1763a (2026-09-29, "adding back logos") is NOT newer than a3b78c78. `git branch -vv` says main is "behind 3" of origin/main; origin/main is a3b78c78 (2026-10-16 "improving rendering of files"), and a3b78c78 is not an ancestor of ec1763a. ec1763a carries tokens 0.1.0 (28 Sep): it has no docs/email.md, no examples/email, no build-email.py and drops the semantic accent roles and the coral/gold/orchid/periwinkle/sage/seafoam ramps. a3b78c78 is token 0.2.0 (16 Oct), which is exactly what the operator's zip says it was built from ("token 0.2.0 of 16 Oct, docs/email.md"). Our v2 was built on a3b78c78. So: v3 stays on a3b78c78 (read with `git show origin/main:...`, no pull); the colour values that matter are identical in both (ink #181210, taupe 50/100/200/300/700, pink 600 #AA1E54) and pink-400 #E85A91 (our button) exists only in 0.2.0's ramp.

## 1. Where the "old skin" in draft 224928035859 comes from
Not a gap in template v2. That draft was filled on the OLD template and the OLD six modules (rasa-newsletter-email/template + /modules, read through ZEOconnect after #204): purple #5A17EE, lavender, navy, 100px pill buttons with gradient fills, Söhne, bold-sans h3. Those are still what the draft renders. Neither v2 nor the zip is on HubSpot yet, so no email can use them. The fix is the upload and publish of the new modules plus a NEW draft on the new template (the operator's own reading, "we were not using the modules", is correct).

## 2. Zip vs v2, per piece
| Piece | Zip | Our v2 | v3 decision |
|---|---|---|---|
| Template | 14 module instances, all seven modules, Outlook wrappers, brand hex only (#181210 #FAF6F0 #FFFBF5 #F3EEE7 #C8C0B6 #AA1E54), logo via get_asset_url of a bundled PNG, folder rasa-newsletter-october | same structure, 14 instances, adds #E85A91 and #524A43 (both 0.2.0 tokens), logo URL from ASSET_BASE on rasa.community, tree rasa-newsletter-email/v2/ | keep ours; logo by URL (section 3) |
| hero / section-header / insight-list / cta-band | fields reconstructed from HTML | fields from the live old modules (same names) | field names agree (checked programmatically); keep ours |
| content-cards | maps legacy card_style purple->ink, lavender->taupe; button_gradient ignored | knows light/feature; button_gradient ignored | ADD the legacy mapping so saved values from the old modules still land on a brand style |
| footer | adds logo_src beside asset_base+logo_file | asset_base+logo_file only | ADD logo_src (additive) |
| URL fields | type "url" read as `.href` | `link` type read both ways | keep reading both shapes (`.href` and `.url.href`); the live old HTML reads `.href`, so the "url" type is the faithful one for older modules |
| lead-article | eyebrow, headline, summary, image, image_caption, byline, button | eyebrow, title, standfirst, byline, image, body, takeaways, button (proofed issue copy lives in these) | keep ours as the primary; ALSO accept headline/summary/image_caption as fallbacks so either field set renders |
| module.css / module.js | explanatory comments only | empty css, no js | keep ours (no JS; css empty) |
| notes | PREVIEW.html and FIELDS.md named in the notes: FIELDS.md is in the zip, PREVIEW.html is too (46,866 B, not run); the task text said both were missing, they are present | | not used |

Brand rules either package breaks: none found. Both use inline CSS, tables, literal hex, Georgia/Arial/Courier fallbacks, no gradients, no Söhne, 4px button radius. Unresolved for both (the brand's own caveat): corner rounding and Outlook click targets need a real inbox test; STK Bureau fonts are not licensed for email, so fallbacks apply.

## 3. Logo
The ZEOconnect upload accepts text files only (extensions .html .css .json .js .md .txt, UTF-8 content in JSON); a PNG cannot go through it, so (a) get_asset_url of a bundled PNG is not possible by our route. Recommend (b): the cream logo already live on our own HTTPS host. Verified now: https://rasa.community/newsletter/issue-1/rasa-logo-horizontal-cream.png returns 200 image/png, 10,044 B, sha256 771f6de3...0f97, byte-identical to the zip's PNG (rasa-community PR 159 merged 2026-10-20 11:06Z). It also satisfies the house gate (images only from rasa.community).

## 4. Route, portal and folder
- Portal: the draft already created through our ZEOconnect connection (con_hubspot_1d93...) is in portal 6711345, the portal the zip names. The upload does not name a portal; it uses that connection.
- Folder: the reviewed code refuses any path outside `rasa-newsletter-email/v2/` (safe_path, WRITE_TREE). The zip's `rasa-newsletter-october/` is outside it and would need a code change. Nothing has been uploaded to `rasa-newsletter-email/v2/` yet, so v3 goes THERE: no zeoconnect change, no manifest change, and the published "In the Loop 01" template and its modules (`rasa-newsletter-email/template`, `/modules`) are never touched.
- Route: ZEOconnect upload (operator approval), readback by the publish digest check, publish (second approval), then a NEW unsent draft. No HubSpot CLI, no personal access key.
