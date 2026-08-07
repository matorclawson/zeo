- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-22 (claim refuted at ARCHIVE-ARCH-SOW-23 §1)
  kind: gotcha
  genre: learnings
  lesson: >
    Proving two prompts are textually identical does not prove they ask the same question.
    Text-level symmetry is a weaker claim than behavioural symmetry, and the two get
    conflated exactly when the textual check is the easier one to run.
  ground: >
    SOW-22 reported the two framings as symmetric on a textual diff of SYSTEM vs
    SYSTEM_INVERTED. SOW-23 §1 retracted it: the claim actually proven was textual, the
    claim reported was behavioural, and those are not the same fact.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-24 (claim THE-SWAP-TEST-COULD-NOT-DISCRIMINATE-ORDER-and-I-proposed-it)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A test whose outcome the architecture already determines is not a falsifier - read the
    code path before spending machine (or human) time on it. Recurs: this stream paid ~150
    minutes on an order-swap `ollama_api` is stateless per call, genre-classifier.py:352-359,
    RULING-207 s0; the same defect recurred from Master's side at RULING-211 s0, 208,974
    tokens commissioning 13 reads RULING-209 already entailed.
  ground: >
    SOW-24: the order-swap census (101/101 identical) was proposed as evidence about call
    order, but `ollama_api` sends one stateless HTTP request per pass with no shared state
    between them - the identity was guaranteed by the architecture before the run, not
    discovered by it.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-24 (claim I-PROPOSED-A-NON-DISCRIMINATING-TEST-then-OVER-CORRECTED-on-n-1)
  kind: gotcha
  genre: learnings
  lesson: >
    When a new n=1 contradicts an n=101 already in hand, doubt the n=1 first. A single
    surprising observation is cheap to over-weight precisely because it is new and
    dramatic-looking, and it takes explicit discipline to hold the larger sample as ground.
  ground: >
    AA-SWAP-68's single byte-diff between two calls with identical inputs was read as "order
    DOES affect the calls" and amplified into "every filed score is a sample" - both wrong,
    both refuted by the 202-classification, 101/101 verdict-identity already on record before
    that line was written.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-25 (claim A-MIGRATED-REFERENCE-FILE-IS-REPORTED-AS-UNMIGRATED)
  kind: gotcha
  genre: learnings
  lesson: >
    A write that lands correctly can still fail to deliver what it was traded for - check
    the layer that REPORTS the change, not only the layer that performs it. A migration is
    not done when the bytes are written; it is done when the tool the operator reads stops
    lying about the file's state.
  ground: >
    A file carrying eleven frontmatter fields including `genre: reference` and `migrated_by`
    still summarised byte-identically to an untouched dark file
    (`0 skipped (no frontmatter)` both states) because core.py:465-476's `if genre != "sow"`
    routes anything but `genre: sow` to the same SKIP bucket. The write was correct; the
    report was blind to it.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-28 §3 (the structural-reason claim)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    When a partition is defined BY a discriminator, resolving the discriminator resolves
    the partition's members in one direction predictably - check the bucket's definition
    before treating a uniform re-measured result as news, or as a coincidence worth a fresh
    sampling story.
  ground: >
    The 19-file CANNOT-GRADE bucket was, by construction, exactly the set where framing A
    and framing B disagreed. Once RULING-209 ruled the disagreement resolves toward the
    body (framing A), every member necessarily flipped to MIGRATE - 19/19 was the bucket's
    own definition working itself out, not a sampling result earned by the 13 reads SOW-28
    ran to confirm it (reads that were still correct to run, per RULING-207 s0's own
    standard: no unread conclusion).
