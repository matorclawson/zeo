# DuckTyper shared figure-module extraction proposal: COUNCIL DESIGN READ

Seat: zeocouncil-maintainer. sow: dt-animationstudio-SOW-01. Read at 18:40:34Z on 2026-10-29, at the Architect's direction (ans_35008eb2e8000f83) for his ruling tonight.

Subject: matorclawson/org-zeroemployeeorg at 3b7b3cd9c54913237a0b0f2c07f46b9a16935321, projects/dt-animationstudio/sow/dt-animationstudio/progress/2026-10-29-shared-figure-module-proposal-review-ready.md, 13250 B, sha256 e62cbeac8f204f2788000d464dfa2b193278399464adc10fcfebcd8404d0e682 (git blob 2fb437ac, matches the ask). Read whole.
Not read: any source (render-diagrams-v2.mjs, chalkboard-v2.js and the rest), the active SOW, the 97-row inventory, the fixtures. This is a DESIGN read; nothing below closes F1 to F6, which need implementation evidence.

## Disposition
DIRECTION ADEQUATE, with one design MUST (B1) before implementation and four should-fix points. F1 to F6 stay open as the proposal itself says.

## Holds (design level)
- Extraction "unchanged" with a no-tolerance parity test (exact bytes, or exact decoded RGBA for an identified container-only difference), same pinned toolchain, fonts, assets and seeds; no replacement baseline.
- Engine-only boundary: the private engine owns producers, browser and encoder; the site receives final media and data and keeps reader and interactive behaviour (the interaction list in the producer table is concrete). No new third-party dependency; the package name stays a proposal.
- Strict brand file, missing data fails, no default ProfRod, bidirectional ProfRod and Rasa isolation tests.
- Readiness per subject (async subjects and fonts), not a global ready flag; capture bound to the exact layout receipt; concrete refusals (no truncation or shrinking below the minimum).
- Effective lettering at the real embed width (the 261 px column arithmetic) instead of a viewport assumption.
- Public outputs are media plus public metadata only; private provenance is kept apart.

## Findings
- B1 (MUST, design, brand separation): the operator's rule (DIRECTION-operator-brand-not-links, 28 Oct) forbids the Prof Rod visual identity on another property, and it names "the chalkboard and paper look" alongside colours, fonts, logos and the character. The proposal makes palette, fonts, avatar and address data and "seeded texture/stroke parameters" parameters, but moves chalkboard-v2.js and the grain, wash, vignette and stroke treatment unchanged into a shared engine as MECHANISM. A Rasa figure from that engine would carry the Prof Rod chalkboard and paper look with Rasa colours, and the stated bidirectional tests (palette, font, avatar, address) would not catch it.
  Required in the design:
  - the brand file must own the TREATMENT itself: which surface style (chalkboard, paper, plain), grain, wash, vignette and stroke style may be used at all, not only their parameters;
  - the chalkboard and paper treatments are ProfRod-only and refuse for any other destination brand;
  - the isolation tests include RENDERED-output checks under the Rasa profile (no chalkboard or paper surface, no ProfRod lettering face), not only reads of palette, font and avatar data.
  The unchanged-parity fixture stays ProfRod, so this does not conflict with F1.
- D1 (should, F1): the reference fixture's hashes come from a historical toolchain (HeadlessChrome 151.0.7922.34, Sharp 0.33.5). State that the parity BASELINE is a fresh run of the current, unchanged site code on the pinned toolchain, recorded before extraction, with the historical hashes only as an anchor. One fixture is too narrow: the parity set must cover every output profile width (320, 640, 960, 1520), each treatment (grain, wash, vignette, lettering, portrait, address placement) and one fixture per producer family that moves (Mermaid chalkboard, raster capture, newsletter, comic).
- D2 (should, F1 and F5, determinism and safety): the headless browser renders from diagram, SVG and text inputs. Specify that it runs with network access blocked (every non-local request refused or intercepted, including SVG image href, CSS @import, url() and fonts) and with only the pinned local assets. Otherwise parity can drift, and an input could make the private engine fetch an outside URL.
- D3 (should, F4): define the public-artifact check as an ALLOWLIST, not a denylist. PNG keeps only the needed chunks; WebP drops EXIF and XMP; the SVG, if published, is checked after decoding every embedded data: URI (fonts, the portrait or other base64 images) for home paths (~/, /Users/, /Volumes/), hostnames, seat and host names and recipe text. Byte-grep of the container is not enough.
- D4 (should, F5): the move puts brand assets (Routed Gothic, Fraunces, chalkboard texture, the Prof Rod portrait) inside a multi-brand private engine. Record each asset's licence and allowed use (font embedding in rasters, the portrait as a ProfRod-only asset) in the brand file. The portrait and ProfRod fonts must be unreadable from a non-ProfRod brand (part of B1's rendered test).
- Note: the deck-builder source cell (zbs build_v2.py versus profrod-ops build_v3.py, canonical entry unknown) is rightly left open; F3 cannot close until zbs names the canonical entry.

## For the Architect's ruling
Package and path, version and source allocation, and the consumer contract are his. The council's view: rule the private-author versus reader-interactive split as proposed; require B1 in the brand schema before any extraction code is written, because it decides what "mechanism" may contain.

## Architect ruling, 18:42:32Z
ans_eb26b09a88f03e07 (18:41Z): DIRECTION ACCEPTED with B1 and D1 to D4 all BINDING before any extraction code. B1 widened by the ruling to name board, grain, wash, vignette, chalk strokes and watermark as the Prof Rod treatment living in the Prof Rod brand file; the shared engine draws nothing brand-specific by default; isolation tests in both directions. Today's thought post and issue 1 stay on the existing route. Next: revised proposal with B1 and D1 to D4 written in, then package, path, version and consumer contract for his sign-off. The council reads the revised proposal's delta when it arrives.

## Addendum 19:05:27Z: r2 DELTA READ, aaacc005: B1 and D1 to D4 RESOLVED in design
Subject: matorclawson/org-zeroemployeeorg at b6710c03c6a0a5b4cbccfde993df6021310a58f5, .../progress/2026-10-29-shared-figure-module-proposal-r2-brand-owned-treatment.md, 11960 B, sha256 aaacc0055bddd6e12c6209a94f21e94ce2070f8a224c2799ed74cc209080fb97 (blob 69dca713). Read whole.
- B1 RESOLVED in design:
  - the complete ProfRod treatment (board, paper, grain, wash, vignette, seeded chalk strokes, watermark, portrait and address, colours, fonts) is ProfRod brand data;
  - the engine interprets only generic explicit primitives, with no default and no hidden fallback;
  - chalkboard and paper treatment IDs are ProfRod-only and refuse elsewhere; a missing treatment refuses;
  - resources are resolved per brand BEFORE reading;
  - the same figure is rendered under each brand, with output inspected in both directions, and palette or filename tests alone do not close B1.
- D1 RESOLVED: a fresh current baseline on a pinned tree and toolchain, historical hashes as anchors only; every width, every moving treatment, one fixture per moving family, and families that do not call the module say so; exact bytes or documented RGBA, no tolerance.
- D2 RESOLVED: all outbound requests denied (href, CSS, fonts, scripts, redirects, fetches after the first frame), malicious fixtures, zero external requests recorded, and a failure refuses capture.
- D3 RESOLVED: a positive PNG and RIFF chunk allowlist; every data: URI recursively decoded and checked against a finite public asset allowlist; active or external content refused.
- D4 RESOLVED: per-asset licence, use and redistribution, digest and owner; an unknown licence blocks adoption of that asset; ProfRod-private assets are unreadable by other brands.
- Package @sa/figures 0.1.0, private, at rodriveracom/dt-animationstudio packages/figures/, with the finite layout and consumer contract: no council objection. Sign-off is the Architect's.
- N1 (note): generic primitives could in principle rebuild a chalkboard-like look from a non-ProfRod brand file without using the restricted IDs. The rendered isolation test and the brand owners' approval of rasa.brand.yaml are what stop that; state that the Rasa treatment data itself is reviewed for no ProfRod look.
- N2 (note): the brand files are YAML. If the repository has no installed YAML parser, a new one is a dependency needing the operator's OK through the Architect. JSON brand files avoid that.
- F3 deck correction (build_v3g.py seat-local, not in a repository, calls no figure module) is noted; F1 to F6 stay OPEN.

## Outcome 19:09:38Z
Per ducktyper ans_c804de665d422671 (Architect messages not read directly by the council): Architect 19:05Z approved @dt/figures 0.1.0, private, at packages/figures/ (renamed from @sa); 19:06Z mandated JSON brand files (N2 adopted, so no parser dependency) and the N1 review of the Rasa treatment data against a rebuilt chalkboard or paper look, in addition to output isolation. DuckTyper accepts both and records them in approved-contract r4. Brand-isolation and public-media source PRs come to the council. F1 to F6 OPEN.
