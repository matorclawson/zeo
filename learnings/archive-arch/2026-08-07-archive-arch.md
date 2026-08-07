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

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-30 (claim GEMMA4-LATEST-IS-UNREACHABLE), closed by RULING-213/215
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A proven instrument's dependency can be host-shaped even when the instrument itself is
    portable. "Proven instruments have one home" (CLAUDE.md s6) protected the CODE from
    silent rebuild; nothing protected the MODEL it calls out to from a silent host swap. A
    proven-at header that names the model but not the machine tells a seat on a different
    box nothing about why the model 404s.
  ground: >
    27 of 30 archive-arch SOWs were filed from ENG-UK-0006; this session is matormini-01.
    gemma4:latest 404s here not because it was deleted but because the work moved machines
    and the instrument's runtime dependency did not (RULING-213 s1). RULING-213 s1's
    conformance now binds proven-at headers to name the host. Separately, RULING-215 s1:
    two locally-installed models differ by one character in their tag (qwen3.6:35b vs
    qwen3.5:35b, same 23GB) - a typo in --model produces a complete, valid-looking census
    from the wrong model with no error and no warning, which is why every record now
    carries model TAG AND ID, not tag alone.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-31 (mid-session MASTER CORRECTION, ruling renumber 214->215)
  kind: gotcha
  genre: learnings
  lesson: >
    A citation that resolves to the WRONG target is worse than one that resolves to
    nothing, because it looks correct until someone opens the file. `requested_by`
    naming a ruling number instead of its content is exactly RULING-214's (the surviving
    214, DS-6's) own finding about slug drift - and I lived it from the reader's side in
    the same session it was being ruled on.
  ground: >
    I was commissioned citing "RULING-214 - the new baseline and what CAP is not" and
    read it, correctly, before starting. Mid-session two seats minted a RULING-214
    concurrently; the operator kept the OTHER one (board/resolved_by mechanism) at 214
    and renumbered mine to RULING-215, content byte-identical, path changed under me
    while I was actively citing it in a script header and a manifest field. Caught only
    because Master sent an explicit correction naming both files; grepped my own
    artifacts for the stale citation and fixed three hits (run-eval-composition.py,
    constructed-abstention-manifest.json, this diary) before filing anything that would
    have shipped a citation resolving to a stranger's ruling about an unrelated board bug.
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    When a floor needs a population of a rare ground-truth class and hunting the real
    corpus keeps returning n=1 or n=0, that is itself the finding - the corpus is mostly
    unambiguous, which is good news about the corpus and bad news for anyone needing a
    grading population. The fix is not more hunting; it is constructing ground truth you
    own by the construction itself, in the corpus's own register so the test stays
    in-distribution. A bare inventory list (items tagged to a context, no verb marking
    observed-now vs specified-for-later) is the one shape RULING-213 s4 found already
    proven ambiguous in real corpus prose (V1_COMPARISON.md S5) - reusing that exact shape,
    populated differently, is what makes 14 constructed cases defensible as testing the
    same thing the one real case tested, not a different, easier thing.
  ground: >
    RULING-213 s3/s4: SOW-30's purpose-built set reproduced n=1 CANNOT-GRADE, the same
    limitation SOW-22 named about itself; the corpus's one prior CANNOT-GRADE label
    (Rev5-FINAL) did not survive RULING-209 either. RULING-213 s5 ruled construction over
    hunting. This SOW built 14 CANNOT-GRADE-by-construction fixtures under
    tools/stream-instruments/constructed-ambiguity-set/, all using the tenseless-inventory
    shape, plus 12 negative controls (6 kept from SOW-30, 6 new from RULING-209/211's own
    settled 19-of-19-band and negative-control populations) and the one FOUND candidate
    reported separately per RULING-213 s5.3.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-31 restaufwand -> SOW-32 (Master commission, prompt-example experiment)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A `restaufwand` field is not a place to park a loose end for later cleanup - it is
    a signal broadcast to whoever reads the chain next, including a Master looking for
    exactly this kind of unclaimed thread. Naming a hypothesis and explicitly declining
    to act on it unasked is what let it get READ and PROMOTED instead of sitting unread
    in a chat message or getting actioned unilaterally and unreviewed. The discipline of
    naming-not-acting is what made the field useful, not a hedge against being wrong.
  ground: >
    SOW-31's restaufwand named "the SYSTEM-prompt-worked-example hypothesis, named not
    tested" - three of four dispositions had a worked example, CANNOT-GRADE had none.
    Master read genre-classifier.py's SYSTEM independently, measured the same gap
    (3,298 chars, CANNOT-GRADE appearing only in the rule definition and the output
    contract, never demonstrated), and commissioned SOW-32 to test it as the one
    variable. Had this SOW instead silently edited the prompt to "try it and see," or
    silently dropped the observation instead of writing it down, neither outcome would
    have reached Master for review before or after the fact.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-32 (the one-variable experiment)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A clean null result is not a wasted experiment - it is the experiment doing exactly
    its job. Adding a worked example was the single most plausible, cheapest, least
    invasive fix available (no code path touched, one prompt addition), and it was
    falsified completely: not one of 27 verdicts changed, not at the resolved-disposition
    level and not at either individual pass's raw output. That result is worth more than
    a partial recall bump would have been, because a partial bump would have left the
    mechanism's real cause undiagnosed underneath an improved number.
  ground: >
    ARCHIVE-ARCH SOW-32: added ONE CANNOT-GRADE worked example (a new, out-of-shape
    ATTRIBUTION-ambiguity document, not drawn from the graded set or the tenseless-list
    fixture pattern) to genre-classifier.py's SYSTEM prompt, preserved the prior prompt
    verbatim as prompt-eras/SYSTEM-era1-no-cannot-grade-example.txt, and re-ran the
    identical sha256-frozen 27-case manifest under the identical model
    (qwen3.6:35b/07d35212591f). Row-by-row comparison against SOW-31's run: BYTE-IDENTICAL
    - same 10 correct/17 confidently-wrong/0 abstained, same specific verdict on every
    single file, zero CANNOT-GRADE at the raw pass level in either run. The missing
    worked example is falsified as the mechanism; whatever is suppressing abstention
    survives a demonstrated example of exactly the disposition it is failing to produce.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-33 (RULING-217/A1, filed AND its evidence retracted same day)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A ruling can be answered and superseded before the stream it binds ever reads it,
    when a shared corpus moves faster than any one seat's session. RULING-217 withdrew
    RULING-203 s2's floor on SOW-31's evidence, then its own author retracted that
    withdrawal the same day - both before this seat re-checked its inbox. The two
    channels (a direct Master commission, and a ruling's self-amendment) independently
    converged on the identical experiment, which is the strongest kind of validation an
    agent-relay org can produce: not "the same seat agreed with itself" but "two
    separate reasoning paths landed on the same required test."
  ground: >
    ARCHIVE-ARCH SOW-33: read RULING-217 (withdrew RULING-203 s2 on SOW-31's zero-recall
    result) and its same-day Amendment A1 (retracted the withdrawal - the ruling's
    author filed after the requesting seat's own Sparring-round amendment, naming the
    missing CANNOT-GRADE worked example, was on disk but unread). A1 named the exact
    next act; SOW-32 had already performed it, commissioned independently by the
    coordinator before this seat had read the ruling at all.

- date: 2026-08-07
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-33 (commit collision on the shared trunk)
  kind: gotcha
  genre: learnings
  lesson: >
    Explicit-pathspec commits (`git commit -m "..." -- <path>`) protect against
    shipping a STRANGER'S staged work under YOUR message - they do not protect your
    OWN staged work from landing under a STRANGER'S message. In a shared, non-worktree-
    isolated working directory, another seat's commit can execute between your `git add`
    and your `git commit` and sweep up everything currently staged, including yours,
    under their commit message. The content is not lost - `git log -- <path>` still
    finds it - but the commit that carries it says nothing about what it actually
    contains, which is its own smaller version of the citation-resolves-to-the-wrong-
    place problem RULING-216 named for renumbered rulings.
  ground: >
    Staged ARCHIVE-ARCH-SOW-33 by explicit pathspec, ran `git commit -m ... --
    <sow-33-path>`, and the resulting HEAD (`1afc68e`) carries a commit message entirely
    about a different seat's RULING-114/MASTER-SOW-07 filing - yet `git show HEAD --stat`
    and `git log --oneline -- <sow-33-path>` both confirm the SOW-33 file IS in that
    commit's tree, byte-identical to the working copy. Verified rather than assumed:
    `diff <(git show HEAD:<path>) <path>` printed nothing. Did not attempt to amend,
    rebase, or re-commit to fix the attribution - those are exactly the destructive
    operations the org's git safety protocol forbids, and the content's durability, not
    its commit message's accuracy, is the property that matters.
