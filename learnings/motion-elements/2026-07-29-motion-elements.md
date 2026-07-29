# learnings - motion-elements - 2026-07-29

- date: 2026-07-29
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-6 section 3
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Before authoring a PERCEPTUAL element, name the physical system it depicts
    and derive its parameters from that system. A hand-tuned constant has no
    theory to be wrong about, so a failed render cannot tell you which knob
    lied.
  ground: >
    The chalk dust puff took FIVE revisions and the chalk line took ONE, in the
    same session, by the same seat. Puff v1-v3 were hand-tuned and all three
    failed the operator's eye - confetti, then fireworks, then too coarse -
    each correction aimed at the wrong variable. v4 named the system (an
    advection-diffusion Gaussian puff: Rayleigh radial sampling, a
    ballistic-to-diffusive crossover, mass conservation setting the fade at
    1/sigma^2) and every fitted constant died. The chalk line was modelled
    first and passed on attempt one. LIMIT, stated because it predicts its own
    misuse: this applies where a physical system EXISTS. An index-card flip has
    mechanics but no physics worth deriving.

- date: 2026-07-29
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-6 section 2, commit profrod-site@1e9e2ca
  kind: gotcha
  genre: learnings
  lesson: >
    A parameter that COMPRESSES its input instead of ATTENUATING its output can
    do nothing at all while looking fully wired. Compute what the operator's
    chosen value actually evaluates to BEFORE shipping it, not after.
  ground: >
    ChalkLine's `texture` dial blended coverage toward 1 and then banded by
    floor(cov * 5). At the operator's chosen texture 0.2 the input range
    compresses to [0.8, 1.0], which floors to band 4 for EVERY segment - so the
    dial whose only purpose is slight unevenness produced a perfectly uniform
    line. `make verify` was green; the prop existed, was documented, was passed
    through and was applied. Nothing was wrong, and nothing happened. Caught by
    computing the band table for texture 0.2 before landing the value, at a
    cost of one arithmetic pass.
