**Created:** 2026-10-29 · **Status:** ADDENDUM 1 to AUTHORITY-NOTE-v1.md (cites it, changes none of it); DESIGN; NOT BUILT

sow: zeoconnect-seat-SOW-19. Records the Architect's ruling of 20:36Z (answer ans_774f884669b2d704; ZeoApp cites it as ans_498e384a341f3fc7) on the two points section 4 of the note left open.

1. **Classes (disposes 4.1).** Exactly two new browser-delegation class values: intervention.read (see intervention cards, evidence and request history) and intervention.issue (issue any of the eight interventions; the action id is a parameter checked by ZeoApp and the source owner, not eight classes). They widen the closed delegation class set only. No owner-allowable operation class is created. No subject authority flows from an org grant alone. Initially only the operator's person holds them.
2. **Reasons (disposes 4.2).** Connect returns allowed, refused or not_verified with no reason. The card shows its own state reasons plus 'not permitted right now' for a Connect refusal and 'cannot check permission right now' for not_verified, which also blocks the action.
3. **First loop.** locate_work and request_checkpoint only, with labelled fakes.
4. **Not granted by this.** Delegation activation stays held. The ruling is for the council's Friday design read; it creates no grant and permits no activation.
5. **Build, as ruled.** Add the two class values to the closed list with fixtures and tests; no migration; fork branch by Sat 31 Oct 18:00Z; a PR only after PR 282 or PR 289 merges.
