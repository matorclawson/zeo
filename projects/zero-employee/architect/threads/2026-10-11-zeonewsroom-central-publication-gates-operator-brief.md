# 2026-10-11 zeonewsroom as the one publication-gate service for every ZEO publication (operator brief)

**Created:** 2026-10-11 · **Status:** ROUTED to zeonewsroom (owner), zeocreator (contracts), profrod and rasa (current gate owners) · **Author:** the Architect, relaying the operator

## Operator's words
"move all the logic for the gates and hard checks that we built in profrod-site and rasa-community into zeonewsroom with the goal of centralizing it, such that every publication that we launch only needs to make use of zeonewsroom instead of trying to understand what the other site did and reimplement everything. We need to adopt the scorers based on the audience and personas, the seo ranking, the ai-slop/human language ranking, the plain text ranking, the quality ranking, etc. ... the only thing that they need to do in the CI is to call zeonewsroom based on their profiles"
"as we have currently: ducktyper, profrod.ai, rasa.community and we want to bring back aiproduct.engineer to the fold, and we want to launch cosmovitral.mx, and revamp portaldiario.mx, etc, remember that our ZEO is an educational media organization"

## Target shape
- **Publication profile, as data in zeonewsroom, one per publication:**
  - id, domain, language and locale;
  - audience personas;
  - content classes such as note, article, lesson, page, social post, newsletter and comic;
  - per class: the rubric version, floors and must-pass rules.
- **Profiles to support:** profrod.ai, rasa.community, the DuckTyper comic line, aiproduct.engineer (returning), cosmovitral.mx (new) and portaldiario.mx (revamp). One canonical id each; this also settles the prof-rod / profrod.ai split.
- **Scorers in zeonewsroom, each versioned and returning quoted findings:**
  - schema and structure;
  - SEO;
  - audience and persona fit;
  - human language / AI-slop;
  - plain language and readability, per language;
  - quality and richness;
  - editorial standards (the standards book);
  - educational value, because ZEO is an educational media organization: learning objective present, technical correctness traced, worked example, and level fit to the persona.
- **One CI call for every site:** `zeo-newsroom gate --profile <id> --class <c> <files>` returns a JSON verdict and exits non-zero on any must-pass failure or floor miss. The site keeps only its content adapter, which turns its files into the normalized ContentDocument.
- **Two tiers:**
  - deterministic scorers run in CI: no model calls, no secrets, fast;
  - the reviewer-agent read and the operator's verdict run at the desk (REVIEWED, then ACCEPTED or PUBLISHED).
  - A piece needs both tiers to publish.
- **Distribution:** CI installs a pinned, signed zeonewsroom release (CLI). Never a moving branch.

## Migration, with no gate lost
- M1. Inventory. profrod lists every gate and scorer in profrod-site, and rasa does the same for rasa.community: file:line, thresholds, must-pass rules, tests, and where each runs (pre-commit, pre-push, CI, release). profrod already reported scripts/content-lint (config, score, lint-file, report, collections, and rules/{schema,seo,directives,richness}) plus brand, audience and strict lint.
- M2. Port into zeonewsroom with a parity test. Run the old and new gates on every current content file of both sites; the verdicts and scores must match, and every difference is listed and explained. Only after parity does a site switch.
- M3. The site's CI calls zeonewsroom. The old logic is removed in the same PR that switches, so there is never a window with no gate.
- M4. New publications (cosmovitral.mx, aiproduct.engineer, portaldiario.mx) start with a profile and the CI call only.

## Must-NOTs (each a check)
- No site loses a hard gate during migration; parity is proven before removal.
- No site-specific code in zeonewsroom, only profiles (data) and site adapters at the site.
- No English-only detector applied to Spanish publications (cosmovitral.mx, portaldiario.mx). Every scorer declares its languages and refuses others.
- No model calls or secrets in the CI tier.
- Existing floors are not lowered by the move.
