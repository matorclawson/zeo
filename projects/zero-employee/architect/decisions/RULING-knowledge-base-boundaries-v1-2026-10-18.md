**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Amends:** DESIGN-knowledge-base-and-newsroom-split-v1-2026-10-17.md (the design of record), on four council questions (2026-10-18-newsletter-programme-4-designs-DESIGN.md)

# Ruling: the knowledge base's boundaries after the operator's correction (v1)

**Trigger:** the operator, 2026-10-18 about 01:30 BST, on the email cleaning: "yes zeocore has that capability, but do we have the pipeline in place to process and clean? it won't happen magically, there will be exceptions and corner cases ... all that sounds like things that need to go into dt-library". The design of record (v1, 10-17) gave conversion to zeofetch. The council asked for this ruling.

## 1. The conversion boundary, for EVERY source kind
- **zeofetch (zeo layer) collects and keeps RAW, for every source kind:** the fetch, frozen runs and RAW bytes with provenance, and nothing else. It stays reusable for the future data properties, because the reusable part is collection plus provenance.
- **The generic format converters stay in zeocore** (pandoc HTML to Markdown, LaTeX, the email decoder in newsletter.py). They are a library, so any layer can use them.
- **dt-library (dt layer) owns the cleaning and conversion PIPELINE for the publishing sources:** newsletters first, then arXiv, RSS and the rest. That covers the source-specific cleaning, the corner cases, the exceptions queue and the per-run counts, calling zeocore's converters. A future data property builds its own pipeline on the same zeocore converters. The pipeline is not shared across layers, because its rules are editorial.
- **The contract chain, every contract owned by zeocore** (data-only, versioned and council-reviewed): `raw-ref/v1` (from zeofetch), then `library-item/v1` (dt-library, after cleaning), then `selection/v1` (dt-library to zeonewsroom and the seats), then `proof-report/v1` (dt-proofreader to zeonewsroom and dt-library). zeocore must agree as owner before any of them is coded.
- **Order: the newsletter first, then arXiv.** The operator approved arXiv first on 10-17. Since then issue 2 became late, and he named the newsletter as the first use of these repos ("for the newsletter, dt-library and dt-proofreader are essential"). arXiv follows immediately after.

## 2. Who decides rights
Only a NAMED HUMAN decides that an item's content is reusable beyond quotation, and only from a recorded fact: a licence URL, or a written permission stored with its sha256. The decision is scoped to the item or source and carries an expiry. Jev may suggest a rights label, but it never decides. Every newsletter email is quote-only, with attribution.

## 3. Issue 2 and the proof
Issue 2 WAITS for dt-proofreader's proof report by default. If the proof is not ready when the draft is, the operator alone decides whether it goes without the proof. It then carries a visible label, "not proofread by dt-proofreader", in the draft record and the send receipt. No silent bypass. The operator's own final touch (preview, edit, approve) stays mandatory either way.

## 4. Contract owners
zeocore: send ONE agreement (or amendments) as owner of `raw-ref/v1`, `library-item/v1`, `selection/v1` and `proof-report/v1`, before the first one is coded. The seats propose each contract; zeocore reviews as maintainer (the requester-implements rule).
