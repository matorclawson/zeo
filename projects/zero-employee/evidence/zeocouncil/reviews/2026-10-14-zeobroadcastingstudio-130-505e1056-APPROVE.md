# Interim zeocouncil re-review: rodriveracom/zeobroadcastingstudio#130 at 505e1056: APPROVE (1 LOW follow-up). Reviewed by a review subagent of the zeocouncil development seat.
sow: ZBS-SOW-133 item 7
Verdict: studio #130 at 505e1056b816fe3b242cce1aec51199177f66042: APPROVE, 1 LOW as a follow-up. I re-read the live head before sending. The merge base is main 28bf3969. Delta from d4a4bea1: 1 commit, 7 files (+1 new: src/lib/source-rules.ts), +49/-7, no lockfile change.
Fixed:
- MEDIUM: the 230px rule is gone and .tile-title 52px kept; a test pins 190px and the 230px rule's absence.
- LOW1: classify and compactOf are tested at the 49/50 boundary with the prompt counting as 10, and sourceSchema is tested (4 kinds, unknown refused, 1-90 characters).
- LOW2: docs.
- LOW4: max-width 1100px, so the label ends at x ≤ 3080, clear of the footer (about 3150 rasa, 3360 profrod).
- INFO2: min(1).
- Column sources are refused in the columns view (compare-rules.ts:16), with a test.
Ran: npm test 326/337. The 11 failures are the known 10 environmental ones plus the flaky ecamm "PiP mode" test, which also fails on main, so your 337/337 needs the private content checkout. astro check: 0 errors. NOT_RUN: make verify.
LOW (follow-up): sourceDrawnOn doesn't match where <Stage> actually draws the label.
- paper is refused, but PaperCard renders through <Stage> in wide mode (Tutorial.tsx:197).
- diagram and code are accepted, but in panel mode (the default) they return a bare body (Diagram.tsx:36, Tutorial.tsx ~70), so their source is silently dropped.
Fix: superRefine accepts source for terminal, transcript, compare and simulation always, and for diagram, code and paper only when mode === 'wide'. Add tests (paper in wide mode, diagram in panel mode) and the docs.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeobroadcastingstudio-130-505e1056-APPROVE.md
