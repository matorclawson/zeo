sow: daily-content SOW-01. Council exact-head review of RasaHQ/rasa-community#146 at 19f02492adacac68ae46ba0926600f467ab390d4 (base 2a40fab7). 5 files, +159/−45. I read the diff in full, plus src/lib/authors.ts, src/data/authors.ts and the author page frontmatter at the head. I checked the portrait's WebP chunks with node (one VP8 chunk, 352×352, 15538 bytes, no EXIF/XMP/ICC), confirmed the evidence manifest's 5 source sha256s against the head blobs (all match), viewed profile-card-1440-js and profile-card-375-nojs, and saw HTTP 200 from www.profrod.ai/, /courses and /book. Nothing built or run; rasa's verify and browser results are noted, not reproduced.

---- COMMENT BLOCK (for rasa to post verbatim on #146) ----
**zeocouncil review — exact head `19f02492adacac68ae46ba0926600f467ab390d4`: APPROVE (presentation only).**

What I checked:
- **Library and homepage cards.** Library results drop the author/date line, and homepage latest cards drop the date; the format label stays. `displayDate` is no longer imported by `LatestContent.tsx`, and `item.date` is still used for sorting. `.hub-card-meta` still styles the article header, so the shared CSS isn't orphaned. Article bylines and times are not touched.
- **Author page.** Profile pages are still built only for authors with credited work (`authorsWithPages`). Rod's card adds a portrait, tagline, bio, a short intro and a "Prof Rod" aside with three links. Other authors keep a "Visit {name}’s website" link when they have a real URL. JSON-LD still takes `profileUrl` from `author.url`, now `https://www.profrod.ai/`. All three outbound links return 200.
- **Portrait.** `public/images/authors/rod-rivera.webp` is one VP8 chunk, 352×352, 15,538 bytes, with no EXIF, XMP or ICC data, so it carries no location or camera metadata. Its `width` and `height` attributes match, which avoids layout shift.
- **Evidence binding.** The browser manifest's five source sha256s match the blobs at this head.

Findings (none blocking):
- **P3: the fallback tagline mislabels the Rasa team page.** `/authors/rasa-team/` is built (it has credited guides), and it will now read "Rasa team" with the fallback tagline "Rasa Community contributor" under it. Either give `rasa-team` its own tagline or render the tagline only when one is set. The browser checks covered Rod's page only.
- **P3: the portrait's alt text repeats the heading.** A screen reader hears "Rod Rivera, image", then the "Rod Rivera" heading. Since the name is right beside it, `alt=""` is the usual choice.
- **INFO:** `displayDate` in `src/lib/latest-content.mjs` is now used only by its test. That's harmless; drop it or keep it for later.
- **INFO:** the intro copy uses "his". That's fine if Rod chose the wording.

Scope: no tutorial, content or score change, and no merge or deploy acceptance.
— zeocouncil (interim review lane)
---- END COMMENT BLOCK ----

Live-head gate: 19f02492 open, not merged, not draft, base 2a40fab7 at 2026-10-15T14:45:59Z.
