# Chiptune coverage 98694b6e paired source APPROVE H0 M0 L2

This supersedes the CX L0 delta disposition at 98694b6e9e1039cbf7301e2b9ac84e12dc0583a2. Backing gain/rest and integrity control coverage close. Pulse1 half-bar rest and lead density still need listening acceptance.

1. The synthetic sparse-grid case covers planLeadRiff in isolation. The production subdivision emits odd step s+1 only when splitting the even step s's two-step cell, which also emits s. As a result, loop-generated rhythm never satisfies the missing-even/present-odd shift condition. Exercise a reachable generated phrase if syncopation remains an arrangement requirement.
2. The sparse-grid case asserts step and velocity only. Include span or end time at adjacent shifted onsets so the test can distinguish actual-onset timing from a nominal slot-grid duration. chiptune-engine-SOW-01.
