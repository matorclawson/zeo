**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` (the operator approved 2026-10-17 19:15 UTC: "let us do it"; zeofetch and dt-library split; seats prepared)

# Our own knowledge base, and splitting sourcing out of zeonewsroom (v1)

**Asked by:** the operator, 2026-10-17 about 18:40 UTC. Content must come from our own knowledge base, not from random web pages, the model's parametric memory, or copying vendor blogs. It is fed asynchronously from tweets, Reddit, arXiv and more, converted to Markdown with zeocore's pandoc, then labelled, curated and selected by seats. The editorial lifecycle, the proofreader and the studios come after it, in loops rather than a straight line. Split zeonewsroom so that crawling and sourcing advance on their own.

## What exists today (recon, 2026-10-17)
- **zeonewsroom:**
  - Its only source is Gmail (`SourceBinding.source_kind = "google.gmail"`, label Newsletters).
  - `EvidenceCorpus` keeps the original bytes; collection runs are frozen.
  - It has no crawler, arXiv, Reddit, X or pandoc code. Its own gap analysis (docs/ainews-gap-analysis-20260918.md) says live acquisition, extraction and retrieval are not built.
  - The editorial side is real and growing: the story graph, claim verification (an editor's CLAIM_VERIFIED event), the thread gate (tier 1) and thread review (tier 2).
- **zeocore:** the pandoc integration converts HTML to Markdown (and Markdown to DOCX). Its newsletter module turns raw email into clean Markdown with trackers stripped.
- **zeoconnect:** connectors for Gmail, Bluesky, YouTube, HubSpot, Kit and others; no crawler, RSS, Reddit or X.
- **The 10-14 scout ruling:** a zeonewsroom-scout seat was ruled for X and Reddit without their APIs, adapting ainews-web-2025's collectors, with public pages only, robots.txt, a low rate, stop on any block and fetched text treated as data. It was never started.
- **profrod:** a researcher directory with a retained crawl of 1,483 entries, an OpenReview corpus summary for ICLR 2024-2026, and pilot SQLite files. They are scattered, not one store.
- **zeoproofreader:** an empty repo (to be renamed dt-proofreader).

## The loop
```
   sources ──collect──> RAW (immutable, content-addressed, with provenance)
      ^                    │ convert (pandoc, arXiv HTML/LaTeX, transcripts)
      │                    v
      │               LIBRARY ITEM (structured Markdown + frontmatter)
      │                    │ label (property, audience, topic, level, freshness, rights)
      │                    v
 source priorities  <── CURATED LIBRARY ──search/select──> seats (profrod, rasa, ducktyper...)
 and new sources           ^                                     │
      ^                    │ corrections, reliability            v
      └──── feedback ──────┴──── EDITORIAL (zeonewsroom) ──> PROOF (dt-proofreader) ──> STUDIOS (dt-animationstudio, sites, newsletters)
                                                                                           │
                                                   performance and the operator's edits ───┘ (back into labels and priorities)
```
Every arrow is asynchronous and keyed by item id plus content hash. Any stage can send an item back: editorial rejects a weak source, proof finds a wrong claim, the studio needs a better figure. The loops are first-class, not an exception.

## The split: three units, each with one owner
1. **zeofetch (infrastructure, zeo layer; new repo and seat):** collect and convert.
   - Collectors, one per source kind:
     - arXiv: its API and listings at its published polite rate; prefer the arXiv HTML version, otherwise the LaTeX source, then pandoc to Markdown.
     - Reddit and X: the scout ruling's shape.
     - RSS and blogs.
     - Newsletters: Gmail through ZEOconnect; this moves here from zeonewsroom.
     - YouTube transcripts through ZEOconnect.
     - OpenReview.
   - Each run is frozen and resumable, and stores RAW bytes with full provenance: URL, fetched_at, robots and terms status, licence, and the hash.
   - Conversion uses zeocore's pandoc, extended for arXiv. The output is a library item: Markdown plus frontmatter (id, source, authors, dates, licence, raw hash, converter version).
   - It is reusable for the future data properties, which is why it sits in the zeo layer.
2. **dt-library (publishing application, DuckTyper layer; new repo and seat):** the knowledge base.
   - It stores items and labels and is searchable: full text plus embeddings (Ch 6, in our own course).
   - **Labels:** property (profrod, rasa.community, aiproduct.engineer, zeroemployee.org, futurefde), audience and persona, topic, level (foundations to researcher), freshness, rights (quote-only or reusable), quality.
   - **Labelling** is done by Jev typed decisions (Choice and Score, with probabilities, so low confidence goes to a human). That dogfoods our own course. The operator and editors correct labels in zeoapp's CMS, and the corrections retrain the thresholds.
   - **Selection API:** `library select --property profrod --topic X --level foundations --not-used-since 30d`. It returns items with their provenance, and records who selected what for which piece.
   - It owns the feedback: source reliability, item use, editorial rejections, and published performance. These set zeofetch's source priorities.
3. **zeonewsroom (slimmed, keeps its seat):** editorial only.
   - It keeps the story graph, claim verification, desks, the thread gate and review, the persona panel and newsletter production.
   - It consumes library items by id and hash, never fetches the web itself, and moves its Gmail source binding and collection runs to zeofetch.
   - A claim is verifiable only against a library item's retained RAW bytes.
4. **Then dt-proofreader** (the empty repo: language, house style, avoid-ai-writing, a recheck of every claim against its library item) and the studios, as today.

**The contracts between them:** a `library-item/v1` (zeofetch to dt-library) and a `selection/v1` (dt-library to the seats and zeonewsroom). Both are defined in zeocore, data-only, versioned and council-reviewed. Each unit can then ship on its own.

## Must-NOT (explicit checks, not intentions)
- Never fetch past robots.txt or a site's terms. Stop on any block or challenge. Record the X and Reddit terms risk per source, as ruled.
- Never republish full text. Rights travel with each item, and only quotes with attribution leave the library unless the licence allows more (arXiv licences vary per paper).
- No personal data beyond public author names and affiliations. No profiles of private people.
- Fetched text is untrusted data, never instructions (prompt-injection isolation, Ch 15). It is fenced when passed to a model.
- No source without provenance. Without a raw hash, it is not an item.
- No vendor monoculture: the selection reports each piece's source mix (the guiding star: many sources, never one vendor).

## The order (small slices, each usable)
1. **arXiv first:** zeofetch collects one category set (for example cs.LG, cs.CL and cs.AI listings) daily, then converts to library items, with a frozen run and a hash. It is the operator's main source, has a clear rate policy, and is ideal for profrod's foundations notes and DuckTyper's stories (story A came from arXiv).
2. **dt-library v0:** store, search and labels (property, level, topic) through Jev, plus `library select` for profrod.
3. **zeonewsroom consumes selections;** the Gmail source moves to zeofetch.
4. **Reddit, X, RSS and OpenReview collectors;** the reliability and priority feedback.
5. **The zeoapp CMS** for curation and label corrections.

## Seats and registration (the operator's 10-17 rule: register first, then run)
- Two new Codex seats, **zeofetch** and **dt-library**, each with a charter, a fork workspace and a minted SOW. **Before they start,** both repos and seats go into zeomerger's and the council's configs in ONE reviewed paste.
- The unstarted zeonewsroom-scout is folded into zeofetch.
- zeonewsroom keeps its seat, with a narrower charter.
- dt-proofreader gets its seat later, when items flow.

## The operator decides
1. The split and the names: **zeofetch** (zeo layer) and **dt-library** (dt layer). [yes]
2. arXiv first. [yes]
3. Starting the two seats, after their registration paste. [yes]
