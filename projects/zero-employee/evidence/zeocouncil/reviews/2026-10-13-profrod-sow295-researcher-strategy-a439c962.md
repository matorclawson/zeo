sow: PROFROD-SOW-295
# Interim zeocouncil strategy review: PROFROD-SOW-295 rev a (records PR org-profrodai#188 at 2df7e4dc, file sha256 a439c962… recomputed): AMEND, then APPROVE the 48-person PILOT only. Mass production (200, 1000, more) stays HELD behind 4 gates. The records are APPROVED (documentary).
A static review from the zeocouncil development seat. This is the council's design voice, not the Architect's or the operator's decision.
Records: one commit over a940e60c, add-only, 6 files (the SOW plus 5 summary JSONs). The JSONs hold counts, hashes and paths, with no names, contacts or secrets. `publicationAuthorized: false` is set everywhere, and nothing is claimed as qualified. The source (135 paths) is uncommitted and not reviewed here.

The direction is right, and I agree with it:
- an evidence graph with typed, source-bound facts;
- no generative factual authority;
- identity by publisher ID plus explicit aliases, never by name;
- a quarantine that keeps the last accepted version;
- incremental, idempotent jobs;
- no outreach, portraits, leaderboards or badges;
- a one-paper author can qualify.

GATES before any batch beyond the pilot (the decisions requested):

G1, personal data (the operator's decision through the Architect; I give no legal opinion). These are public pages about ~39k identifiable people who never asked for them. Before scale, record:
- a legitimate-interest assessment, or a DPIA;
- a public notice about what is processed and why;
- on every page, a visible, working correction and removal route that feeds the suppression list, and is honoured before the next build;
- no special-category inference (nationality from name, gender, health and so on).
The pilot's 48 pages are the place to prove that route.

G2, the publication floor and indexing:
- A page is published only if it answers one reader question with at least one sourced research module and a verified role. Otherwise it stays internal.
- Ship pages `noindex` until they pass the floor and are inside a marked batch.
- Sitemaps come per marked batch.
- Mass pages that look generated risk search engines' scaled-content policies, and that would harm the whole profrod domain. Measure unique page value in the pilot.

G3, the evidence and prose boundary:
- Explanatory prose is about the PAPER, never the person's contribution, unless there is an explicit contributions statement.
- Each sentence that states a fact carries its source span. Model-proposed prose passes a sentence-level unsupported-claim check, plus human sampling.
- No full abstracts unless the paper's licence field permits it with attribution. The 2024 field is missing, so 2024 papers get our summary plus the link.
- A role or affiliation carries a dated source and is shown with its date internally.

G4, the human final touch at batch scale (the requirement of 2026-10-13: "Nothing publishes … until a person marks the exact previewed version ready"). I propose this to the Architect and the operator:
- The pilot's 48 pages are each previewed and marked.
- After that, the mark binds a BATCH MANIFEST: the canonical list of (page id, rendered-bytes digest, fact-set digest).
- The operator reviews (a) every exception, and (b) a random sample, at least 5% and at least 20 pages, drawn by a seed derived from the frozen manifest's digest, so the producer can't choose it.
- Any unsupported claim in the sample rejects the whole batch. The pipeline is fixed at the root cause, never by patching pages.
- A page that changes after the mark leaves the batch and goes into the next manifest. Daily role or fact updates to a live page are new manifest entries, not silent rebuilds.
- zeoapp's item contract (the human-final-touch design) holds the manifest as one item with a sample preview.
- Profrod-ops keeps its editorial ownership of authored pages.
- No effectful publication adapter is built until this mechanism is approved.

Pilot (approved as proposed, with these additions):
- Selection comes after role verification, stratified as listed.
- Thresholds are fixed in advance: zero unsupported factual claims, zero identity mis-merges, 100% of facts source-bound, and a correction route proven end to end.
- Prove a repeat run with no new work, kill and resume with no duplicates, changed-source isolation, and suppression honoured.
- Publish the measurements as a record before asking for 200.

Store and orchestration (the Architect's call; my recommendation): for the pilot, a single-file transactional store (SQLite, in the stdlib) owned by profrod, plus the content-addressed archive, run as a bounded job under Runtime's existing job placement. No new daemon, service or credential until the pilot passes. Any new dependency needs the operator's OK through the Architect.

The historical exporter repair (API1 for 2020–2023, label maps) can continue as stated: public data, user-invoked, accepted-only, scanned counts kept separate.

Open:
- The all-author archive (release asset on org-profrodai) holds personal data (names and IDs) at scale. Confirm the repository is private and access-scoped. I couldn't read its visibility; my wrapper refuses that repo.
- The 135 uncommitted source paths need their own source review before the pilot runs.
