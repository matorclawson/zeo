# learnings - gov-master - 2026-08-02

- date: 2026-08-02
  stream: gov-master
  sow-ref: GM-RULE-213
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A CONVENIENT SIGNAL STANDING IN FOR A TRUE ONE is one defect, not many. Name which
    you used when a check has both, because the substitution is invisible at write time
    and reads as diligence.
  ground: >
    Five instances in one session, all definitional, none a coding error:
    startswith("---") for schema-era (GM-DS6-199, hid 12 Class-A files from the DARK
    meter); a per-directory ls for namespace freshness (RULING-200, three collisions I
    filed myself hours earlier); --help for capability (a Master concluded resolved_by
    was unimplemented while 23 files carried it); a directory name for stream identity
    (GM-DS6-214, --locate found nothing while the board showed 11 rows); and a
    conformance line for verifiable conformance (RULING-098 s2, cost archive-arch a
    session). Each was caught by a layer below running the definition into reality.

- date: 2026-08-02
  stream: gov-master
  sow-ref: RULING-201 s0
  kind: gotcha
  genre: learnings
  lesson: >
    Before adding a conformance line to a program, ask WHAT PRODUCES IT. A requirement no
    machine can satisfy turns an automated pipeline into a typing exercise.
  ground: >
    RULING-098 s2 required a per-file HUMAN-AUTHORED proving sentence on a program whose
    design premise (RULING-023, CHARTER-01) was an ollama loop with a retry cap and
    sampled verification. archive-arch obeyed both literally and hand-classified nine
    documents across four operator pastes. The seat did not misread the ruling; it
    obeyed it. RULING-201 s2 moved production of the sentence to the classifier.

- date: 2026-08-02
  stream: gov-master
  sow-ref: RULING-100 s0
  kind: gotcha
  genre: learnings
  lesson: >
    A CITATION CAN MISTAKE THE QUESTION FOR THE ANSWER. RULING-012's disease in a costume
    that reads like authority: the file exists, so the citation looks checked.
  ground: >
    core.py:107 read "Master ruling (SOW-52)". SOW-52 carries status RULING-REQUESTED,
    no ruling names it in requested_by, and it still rendered OPEN two weeks on. I changed
    n-collision scope on that citation and cleared 78 findings. It surfaced only because I
    had written my own doubt into DS6-SOW-04 sE and the operator told me to read it.
    RULING-100 s6: a code comment citing a SOW names the ruling that answered it, or says
    UNRULED.

- date: 2026-08-02
  stream: gov-master
  sow-ref: GM-DS6-211
  kind: craft
  genre: learnings
  lesson: >
    Verify the ARTIFACT you just built, not the source you just edited. uv caches the
    wheel BY VERSION, so a fix without a bump reinstalls the stale build and the run
    disproves a source that is already correct.
  ground: >
    Paid three times in one session by the same seat. --progress printed `0 stream(s)`
    against a full corpus after the fix had landed in source; locate_stream reported NO
    CHAIN DIR with the correct code on disk. Each time I read the failure as a defect in
    logic I had just written and nearly re-patched working code.

- date: 2026-08-02
  stream: gov-master
  sow-ref: RULING-203 s3
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A GATE TUNED AGAINST IS AN ANSWER KEY. If the only labelled set is also the tuning
    signal, a green number says nothing about the unseen cases.
  ground: >
    archive-arch revised its classifier twice against nine labelled files, then STOPPED
    and reported 5/9 rather than tuning to 9/9, naming the overfitting risk itself
    (SOW-21 s3). RULING-203 s3 adopted it: the nine are the tuning set, a held-out set
    labelled before the classifier sees it is the gate. The refusal was worth more than
    a passing gate would have been.

- date: 2026-08-02
  stream: gov-master
  sow-ref: RULING-202 s6
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    THE COST FUNCTION IS NOT min(tokens). Tax and waste are minimised; INVESTMENT -
    recon, checks, reading the source before claiming something about it - is not. A
    cheap wrong answer is the most expensive artifact this org produces.
  ground: >
    MEASURED: ~42k estimated tokens of per-session tax, ~20k of it CLAUDE.md. Every
    waste event that day traced to SKIPPED investment: a seat that cited RULING-023
    seven times unread, a Master who did not read SOW-52, nobody reading migrate.py
    before filing a claim about its control flow. Each read would have cost hundreds of
    tokens and saved tens of thousands.

- date: 2026-08-02
  stream: gov-master
  sow-ref: GM-PRE-185
  kind: craft
  genre: learnings
  lesson: >
    A COUNT IS NOT A SET. Two measurements agreeing on a number can differ in every
    underlying fact. When comparing states, diff the SET.
  ground: >
    The restructure pre-flight PASSED on counts - failed=21 before and after - while the
    project axis had silently collapsed from 7 to 0, which would have taken the whole DARK
    meter with it. Re-run comparing the failing (file, code) SET and the meter's contents,
    it passed honestly and the restructure was safe.

- date: 2026-08-02
  stream: gov-master
  sow-ref: GM-RULE-213
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    FILING IS NOT DELIVERING. A ruling the asking stream never receives is a decision that
    exists only in the corpus - the same shape as one that exists only in a chat window,
    one layer over.
  ground: >
    RULING-203 landed at GM-RULE-213 answering archive-arch's five questions. I treated the
    filing as the act and moved on; the seat stayed at RULING-REQUESTED holding a built
    pipeline it could not proceed with, and the operator had to ask whether I had replied.
    BOOT-MASTER s6 says the citing SOW is the receipt - which cannot happen if the stream
    never learns the ruling exists. This is RULING-203 s6's own defect (an answer invisible
    to the delivery mechanism) with a human rather than a matcher as the broken link.
