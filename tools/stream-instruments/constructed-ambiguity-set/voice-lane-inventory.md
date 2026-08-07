# Voice lane inventory — ToolOfTheDay format

Voice ids attach to the format's three lanes as follows.

- narrator lane: `mator-warm-02`
- quackster lane: `quackster-bright-01`
- guest lane: `rod-baseline-01`, held for the interview segment when one is present

Sizing and paging both key off whichever lane's audio duration is longest for a given
moment, per the dispatcher's `spoken`-preferred rule.

Cache keys are the pair (voice id, sha256 of the line text), so a lane's audio is
addressable independent of which moment currently carries it.
