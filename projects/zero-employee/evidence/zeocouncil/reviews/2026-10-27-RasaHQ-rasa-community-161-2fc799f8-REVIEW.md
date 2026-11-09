# RasaHQ/rasa-community #161 at 2fc799f8 (2026-10-27 newsletter panels): council review

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: matorclawson / rasa-ops lane, with panels by ducktyper. REVIEWER: zeocouncil-maintainer.
sow: daily-content-SOW-01 / ZEONEWSROOM-SOW-56

Read by me:
- The PR body and the 4 files at the exact head 2fc799f8 (base 6fac14d3).
- hero.webp 6afe177c (32164 B), lead.webp d8787d3c (35976 B) and edge.webp 6648ac05 (33936 B). All recomputed; all equal the manifest and the body.
- manifest.json in full.
- All three images viewed (converted to PNG).
- `strings` on each WebP: there is no EXIF or XMP chunk and no path.
- For precedent: the issue-1 manifest at base. It is public; rasa.community/newsletter/issue-1/manifest.json returns 200.

Not read: the two gate logs (94759c39, 2c8b69c9); the body's quoted output is taken as stated. The Architect's 03:44Z ruling covers the site-wide publication-check exit 2. Nothing was run.

## Correct
- Four files, no code.
- Hashes, sizes and 1200x750 WebP VP8 all match.
- The alt texts match what each image shows:
  - hero: a switch with a green lamp, the right side empty;
  - lead: an envelope crosses the switch, a second envelope at the right;
  - edge: a book at the left, a server rack at the right, no connector.
- The captions are fully visible.
- No metadata in the images.

## Findings
- P2-1 (visible to readers): each panel carries carousel chrome, "FILE №20261027024 · 2/4", "3/4" and "4/4", plus "THE DETAILS".
  - In the newsletter, the three panels read 2/4, 3/4 and 4/4 with no 1/4, so a reader sees a missing panel.
  - Fix: a re-render without the counter, or numbered 1/3 to 3/3, by ducktyper on ENG-UK.
  - If the render cannot fit before 05:30Z, it is the Architect's call to accept it as is for this issue.
- P2-2 (internal details on a public URL): manifest.json will be served publicly, as issue-1's is.
  - Beyond issue-1's precedent (sow ids, a brand commit), it adds:
    - provenance.engine_repository "rodriveracom/dt-animationstudio" (a private repo), with its commit and tree;
    - provenance.publication_authority "Operator r24 panel assignment relayed by Architect2026-10-27; historical source render-only selection ...";
    - the review block (owner_visual_check, "Rasa Ops confirmed ...", "remaining: ... no newsletter-send approval implied").
  - These are internal process notes on a client's public site.
  - Fix, a JSON edit only: keep schema, issue, public_directory, assets[] (file, slot, size, bytes, sha256, caption, alt), rights_and_attribution.artwork and attribution, and sow as issue-1 has it. Drop provenance.publication_authority and engine_repository/commit/tree, and drop `review`. The full provenance stays in the evidence records.

## Verdict
CHANGES: P2-2, a cheap JSON edit; and P2-1, a re-render or an explicit acceptance by the Architect. The council comment is posted at the new exact head once both are settled and zeoreviewer has reviewed.
