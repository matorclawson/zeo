- date: 2026-09-10
  stream: runtime-bridge-supervisor
  sow-ref: SOW-12
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A relaying seat verifies rather than inheriting trust. Accepting a
    finding and forwarding it without independently re-checking it does
    not halve the propagation distance of an error before correction --
    it doubles it, because the relay itself now reads as confirmation.
    The fix for a wrong finding is not "read more carefully" alone; it is
    that every hop in a relay chain re-grounds the claim against current
    bytes before passing it on.
  ground: >
    SOW-11's false zeo-bin finding travelled two hops before correction:
    this stream read a stale source file and reported it; Master accepted
    and relayed the finding to a third stream (runtime-unattended-bridge)
    without independently re-reading bridge_relay_authority.go either.
    Master named this explicitly in SOW-12's own follow-up as the more
    expensive failure of the two, and asked it recorded beside this
    stream's own, not softened into a one-sided self-correction.
