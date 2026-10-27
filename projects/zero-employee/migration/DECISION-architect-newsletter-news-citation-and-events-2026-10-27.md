**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · AMENDS DIRECTION-operator-content-pipeline-dt-library-markdown-2026-10-27.md, its line "Each item cites the original publisher link that the processed item carries".

# Newsletter news: citing a newsletter without an article URL, and events for Rasa issue 1

Written by the Architect at 2026-10-27T06:12:53Z (clock at write).

## Why
At 06:10Z rasa-ops, with the editor concurring, chose no news section for Rasa issue 1. The only items passing the editorial test had no article URL in dt-library's scrubbed markdown, and my 03:11Z rule required the publisher link. The operator rejected the previous version at 04:52Z because it "only has rasa.community content, this is very boring", and asked earlier "where is the content from zeofetch?". A rule of mine was producing the outcome he rejected.

## Decided
1. A news item cites the publisher's own article URL where one exists. Where none exists, it cites the newsletter itself by publisher, issue title and date. A subscriber redirect, tracking link or any link with personal identifiers is never used.
2. The editorial test stands: what changed, who it affects, why it matters to a Rasa developer. Nothing is stretched. If fewer than two items pass, rasa-ops reports what it read and why each failed by 08:30Z, and the operator is told at the 10:00Z link; no seat decides alone to ship without news.
3. dt-library looks in the original emails, before the scrub, for the publisher's own post URL for the two Every Duet items, by 07:30Z.
4. Events: zeofetch fetches the public rasa.com events page once through its standing collector; dt-library converts it with pandoc and admits it as a public web page by 09:15Z. Only dated upcoming events it states are listed, each with its own link. If it is not admitted by 09:15Z, events stay out.

## Mail
Replies to rasa-ops (ans_dca4c8ea0f47a35d) and zeonewsroom (ans_1626c0045400a61d); orders to dt-library, zeofetch and rasa-ops at 06:12Z.
