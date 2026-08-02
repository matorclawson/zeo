- date: 2026-07-23
  stream: voice-cast
  sow-ref: VOICE-CAST-SOW-05 section D (org c7a0cda)
  kind: gotcha
  genre: learnings
  lesson: >
    An echoed verdict string is not control flow. A guard and the destructive act
    it gates must sit on ONE && chain, or the guard prints and execution continues.
  ground: >
    Block VC-32 tested SA_MEDIA_ROOT and echoed "vault dir MISSING - STOP" on failure,
    then ran the move anyway; the var was unset, "$SA_MEDIA_ROOT/..." expanded to the
    filesystem ROOT, and only macOS mounting / read-only stopped an mv of the sole extant
    v1 audition audio to a garbage path. Nothing was lost BY LUCK, not by design. The same
    stream had criticized this exact defect nine blocks earlier at VC-25 and then reproduced
    it in a MUTATING block. Fix shape (already in this repo's Makefile at :461/:1122):
    test -n "$V" && test -d "$V" && test -w "$V" && mkdir && cp && shasum -c && rm.

- date: 2026-07-23
  stream: voice-cast
  sow-ref: VOICE-CAST-SOW-05 section D (org c7a0cda)
  kind: gotcha
  genre: learnings
  lesson: >
    A SOW body is not shell input. Multi-hundred-line artifacts are delivered as
    sha-gated DOWNLOADS; pastes and heredocs are not a fallback at that size, they
    are the failure.
  ground: >
    Two payments in one session filing SOW-04/05: a raw paste of the body died at
    "zsh: parse error near )" (prose parens/backticks/$VARS are shell metacharacters),
    and a ~180-line quoted heredoc CRASHED the operator's terminal outright. The file
    only landed when delivered as a download and copied in (VC-36). CLAUDE.md s2
    DELIVERY-CHANNEL already says this; it was re-learned twice rather than followed.
