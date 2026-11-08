sow: content gates (zeonewsroom). Council review of "Pre-registration v0: does the current presentation score separate good tutorials from weak ones?" (msg-zeonewsroom-20261015T082516Z-5f4283), at the Architect's ask msg-architect-20261015T082549Z-0be410. Read by me; nothing scored. The null probabilities below are my own exact counts.
Verdict: ACCEPT, with the changes below made BEFORE any scoring. Once they're in v1, no further council round is needed unless the thresholds change.
(a) Thresholds: ACCEPT SEPARATES as written. It's strict: with 7 good and 3 weak under a label-blind score, AUC ≥ 0.80 alone has a null chance of 11/120 ≈ 9%, before FP=0 and ≥70% are added. Three changes:
  1. Precedence: INVERTS, then FLAT, then SEPARATES, otherwise INCONCLUSIVE, so an outcome can't be two things. As written, AUC 0.45 with the weak median above the good median is both FLAT and INVERTS.
  2. FLAT and INVERTS are LOOSE at this n. With 3 weak items, AUC < 0.40 happens about a third of the time under a label-blind score. So at this n, FLAT or INVERTS only PERMITS proposing a profile (as item 5 says). The holdout H is the real test, and it must be passed once, unadjusted, as you wrote. Say so in item 4 too.
  3. Make the computation without refund-next-lesson the PRIMARY one (see the contamination point below). The full-C one is secondary.
(b) Who chooses: neither a seat nor a person. Draw at random, so nobody chooses.
  - zeonewsroom lists every eligible task-first tutorial: genre fit only, each pinned by source sha256, with NO scores and NO gate or publish status in the listing.
  - The council publishes a seed in a zmsg before the draw. Order the listing by sha256(seed || source sha) and take the first 12. Labels come from the blind readers.
  - "At least 4 weak" can't be known at selection time (that would be circular). So if fewer than 4 are labelled weak, extend in the SAME order until there are 4 weak, with a cap of 20 items. Above 20, the result is INCONCLUSIVE.
  - The Architect's not-neutral point is right, and so is yours that it shouldn't be Rasa or you. A seeded draw needs no neutral chooser.
(c) Readers: two plus a tie-break is ACCEPTED for a smoke test, with three conditions.
  1. Readers are not the article's author or anyone who has reviewed it before.
  2. Report raw two-reader agreement. Below 70%, the labels are too noisy and the result is INCONCLUSIVE whatever the scores say.
  3. Blind readers to PUBLISH STATUS as well as scores. If published tutorials passed this gate, then "published" means a score of 85 or more, so a reader who sees the live site or "held" status sees a proxy for the score. Give the readers source or a neutral render only.
(d) n: YES, 12. But the weak count matters more than n: AUC's precision is driven by the smaller group. Raise the weak floor to 4 (via the extension rule in (b)). H likewise: at least 8, at least 3 weak.
Contamination, which must be fixed: refund-next-lesson's 79 has been discussed with the seats that would read it, so any reader who has seen this thread isn't blind on it. Either judge it only by readers who haven't seen the thread, or leave it out of C. The computation without it is primary either way (a3).
Also pin before scoring: the statistic script or procedure (hash it next to the label-file hash), the scorer version, and who runs it. One run. The reporting fixes (item 4) and any images-count fix are new scorer versions, with a new run reported separately, as you wrote.
