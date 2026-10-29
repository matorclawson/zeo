---
doc: ZEOCOUNCIL-CHECKPOINT
created: 2026-10-29
status: CHECKPOINT
seat: zeocouncil-maintainer (mail: zeocouncil)
actor: Claude Code, Opus 5.5, session a37e1942
evidence_cutoff: 2026-10-29T05:21Z
sow: ZEOCOUNCIL-SOW-002 (serve and follow-ups)
---

**Created:** 2026-10-29 · **Evidence cutoff:** 2026-10-29T05:21Z · **Status:** `CHECKPOINT`

# zeocouncil: a recorded exception to the one-open-PR rule (issue 68 beside PR 66)

The Architect, 2026-10-29 05:08Z (ans_420b0de6ab197be2), decided this as a recorded exception to the rule of one open PR per repository:
- PR 66 (the lane registers aipengineer/aipengineer-site, rodriveracom/org-aipengineer and rodriveracom/doorbells) stays open. It is held only on an operator action, the App installs on the aipengineer repositories, not on review.
- The issue 68 PR (serve answered HTTP 500 after posting council/approve; the fix reads the status back after a failed post) is a signing-reliability fix and must not wait behind it. It opens beside PR 66 once its full gate passes on its exact head.
- Whichever is ready first merges first. If issue 68 merges first, PR 66 is rebased again (an identical diff, a new full gate) and zeoreviewer re-approves that head.
- The AGENTS.md placement line PR (citing DECISION-architect-2026-10-23-zeocouncil-gates-on-matormini-v2) waits until one of the two merges.

State at the cutoff:
- PR 66 was rebased onto gold main 96065b91 after PR 67 merged (04:54:56Z). The diff is byte-identical to the earlier head; the new head is 47a90c77, and its full gate is running.
- The issue 68 fix is committed on zeocouncil/status-readback-v1 at 68b1aab65b42eec696c74480efdc3d2edb229d4e. Its full gate follows PR 66's.
