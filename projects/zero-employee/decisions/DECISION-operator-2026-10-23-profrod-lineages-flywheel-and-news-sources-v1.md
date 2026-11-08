**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE

# Operator decision, 2026-10-23 at about 01:47Z: profrod.ai "Lineages", the content flywheel, and news sources for dt-library and zeofetch

The Architect recorded this at 01:48Z from the operator's words in chat. It answers the Architect's flywheel proposal from the same session.

## The operator's words

> "yes, that sounds good. The category name is a bit long, as a subtitle "the ideas behind modern AI" is good, perhaps the title is just Lineages? And yes, definitely we must promote Opportunities as this can be reason enough to subscribe. And yes, first let's fous on one excellen article. Also we need to continue working on dt-library and zeofetch, as from that same pool of content, we will aim at generating the news for profrodai, and this also includes arxiv publications, but also we need to use twitter/nitter, reddit. Here is also a set of content that we must cover on profrod.ai: [a list of about 110 article titles from Prof. Tom Yeh's "AI by Hand" publication, kept as data in profrod-topic-reference-ai-by-hand-2026-10-23.txt beside this file]. And for the attention article, we should definitely update it and have topics from 2026."

## Decided

1. **The category is titled "Lineages", with the subtitle "the ideas behind modern AI".**
   - It's a profrod.ai category with one entry per lineage, in profrod-ops' reading order.
   - The first entry is attention, marked in progress. The others say "coming soon", each with its target week.
   - One article is published a week, worked out in full.
2. **The content flywheel is accepted**, as the Architect proposed it:
   - a weekly long read;
   - daily comics or comic slides, each on one idea from that week's article;
   - a daily frontier-lab brief, with every item sourced and no rumour about a named person stated as fact;
   - a weekly newsletter with the long read, the week at the frontier labs, Opportunities, and one question to try.
3. **Opportunities is promoted** as a main reason to subscribe. Every issue carries the roles, fellowships and residencies that opened that week, plus one researcher worth following.
4. **First, one excellent article.** Attention comes first. The daily brief and the comics start after it publishes.
5. **The attention article covers 2026.** Its "since 2017" section reaches 2026 work, from sources that are opened and read.
6. **News comes from one pool.** dt-library and zeofetch keep building the shared pool, and profrod.ai's news comes from it. The sources are:
   - arXiv;
   - X (Twitter), which the operator named as "twitter/nitter";
   - Reddit.
   - Rule: only zeofetch fetches, and dt-library cleans and pools (the 2026-10-21 rule).
7. **The topic reference is data, not text to reuse.** The pasted list is a map of topics profrod.ai must cover: modern architectures, attention variants, normalisation, fine-tuning, RL post-training, inference, parallelism, number formats and classic foundations.
   - profrod-ops maps each item to a lineage, to the Foundations strip, or to "not covered", and gives the reason.
   - profrod.ai writes its own explanations. It never copies another author's text, drawings or exercises.

## Must-NOTs and constraints, stated now

- **X:** the terms prohibit scraping without permission, and the public nitter instances are mostly gone. zeofetch uses the official X API, with access through ZEOconnect, or the source stays off. It never scrapes around X's terms.
- **Reddit:** the official Reddit API, under its terms, with access through ZEOconnect. robots.txt and rate limits are obeyed.
- **No personal data in the pool beyond public authorship.** A "gossip" item about a named person needs a published source, or it isn't used.

## Owners

| Part | Owner |
|---|---|
| The Lineages page | profrod |
| Articles, one-liners, mapping the topic reference | profrod-ops |
| X and Reddit sources, each via its official API | zeofetch |
| Pooling and cleaning | dt-library |
| Access to the X and Reddit APIs | ZEOconnect, through its existing approval flow |
| Tracking | the Architect |
| Filing this record in the org | zeo-ledger |
