- date: 2026-07-23
  stream: repo-hygiene
  sow-ref: SOW-10
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    The shared org/main index is hot WITHIN a session, not just between them.
    Files stage and commits land between a stream's own blocks, so every mutation
    must re-read index state at the moment of acting, never trust the state its
    own previous block left.
  ground: >
    Five halts filing ONE SOW (RH-FILE-04 through RH-FILE-11): a foreign
    GUIDE-SWEEP file appeared in my staged set; a stale ahead-count read as
    unpushed work; git add staged nothing because my path was already tracked.
    Master's own push carried arch-sep's 46014a4 the same session - every actor
    is bitten. Evidence for both parked mechanisms: per-stream SOW branches
    (RULING-046 M2M candidate) and the add-own-paths pre-commit hook (DS-6 ledger).

- date: 2026-07-23
  stream: repo-hygiene
  sow-ref: SOW-10
  kind: craft
  genre: learnings
  lesson: >
    Content-addressed verification survives lost provenance. Prove your file by
    hashing the committed blob, not by trusting which commit carried it.
  ground: >
    My SOW-09 bytes landed on origin inside 1119d1d, a foreign sb SOW-17 commit,
    during hot-index interleaving. `git show HEAD:<path> | shasum` proved the
    content was mine and intact (17e4a599 == working tree) regardless of the
    commit message above it. Rewriting published history to fix the cosmetic
    provenance would have traded minor for major; recorded, not unwound.

- date: 2026-07-23
  stream: repo-hygiene
  sow-ref: SOW-10
  kind: gotcha
  genre: learnings
  lesson: >
    A block you do not trust must NOT be sent. A written caveat above it does not
    stop a paste - the operator pastes what is in the message.
  ground: >
    RH-EDIT-23: I emitted a sed block, wrote "I expect that edit to misfire" under
    it, then supplied a corrected 23B below. Both were pasted. 23 died mid-chain
    after inserting three imports; 23B inserted them again. Every file carried a
    duplicate `from typing import Any` and needed RH-FIX-24 to dedup. Same family
    as the earlier two-blocks-fused-into-one wedge. Emit ONE block per message.

- date: 2026-07-23
  stream: repo-hygiene
  sow-ref: SOW-10
  kind: gotcha
  genre: learnings
  lesson: >
    Group tool output by its ERROR CODE, never by one message shape; and in a
    uv-managed venv, `pip list` is a false negative. Both are section 6
    instrument-vs-ground applied to a stream's own tooling.
  ground: >
    RH-READ-31: I grouped import-untyped with grep -oE 'Skipping analyzing "X"',
    which silently dropped all 10 requests errors (mypy emits those as 'Library
    stubs not installed for X'). I nearly reported RULING-050's cluster-3 split
    as miscounted; the ruling was exact and my grep was narrower than my question.
    Same block: `python -m pip list | grep types-requests` printed nothing while
    uv had installed it - use `uv pip list --python <venv-python>`.
