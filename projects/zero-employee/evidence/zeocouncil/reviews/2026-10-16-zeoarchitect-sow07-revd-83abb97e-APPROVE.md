sow: ZEOARCHITECT SOW-07 rev d (ask msg-zeoarchitect-zeoarchitect-sow07d-council-83abb97e). Council confirm-by-diff at rodriveracom/org-zeroemployeeorg@83abb97ebf6500b809b2c8a826bab6494cfaf536 (parent 14a88da8). I fetched zeoarchitect-SOW-07-seat-observer-contract-Rev3.md at that commit: sha256 d40ceaac… (recomputed, as stated), 189 lines.
- Diffed against rev c (14a88da8, Rev2.md c1727658…).
- I hold no rev c record, so I also diffed rev c against my approved rev b (000f90a2, a848b771…). Rev c changes only the frontmatter (accepted, held_on) and removes two stale rev-a lines about transcripts, consistent with A1. Nothing unreviewed.
Rev d's delta is exactly zeo-rt's mapping, and each part is sound:
- S4 and C2: the ledger v7 authority is 0..1 ACTIVE per seat. The SOWs a seat reports in S1 are ADVISORY and never a second ACTIVE authority. C2 fires only when a PR's (later a commit's) sow is in neither, so A2's intent (no false C2 for a seat on several SOWs) holds without inventing a second ACTIVE.
- S3: PR 255's store holds no commit or push timestamps and no commit sow, so those are `unknown` gaps, C2 never fires on an unknown, and the fixture is added. That's honest; nothing is invented.
- Origin: three stored states (claimed, verified, mismatch). It's never reported as authenticated without S5, and C8 can't fire without it (a gap, not a pass). This strengthens A3.
- S5 fields are `unavailable` until the Pomar76 payload pin, so C5, C6 and C8 are gated. The build goes ahead on typed ports with unavailable defaults, and live transport and the one-day acceptance wait. The held_on line names exactly that.
Notes (P3, non-blocking; take them in the build or the next revision):
- P3-1: the C8 fixture ("a log written from another seat's process: C8") now needs a recorded S5 input saying so. Add its pair: no S5 means origin `claimed`, no C8, a visible gap.
- P3-2: the reported set is self-asserted, so a seat can silence C2 by reporting a SOW. When C2 is suppressed ONLY by the reported set (not by the ledger's ACTIVE SOW), record that in the row (for example `c2_basis: reported`), so the Architect can see advisory-only coverage.
Verdict: DESIGN APPROVE at rev d 83abb97e, for council/approve.
