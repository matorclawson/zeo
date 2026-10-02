**z1: Yes, after the authoring and draft-recovery work already listed.** Build against the agreed contract using a fake runtime. Capability advertisement alone is insufficient: show work states only when `work.links` returns an explicitly linked item with its authoritative source and revision. Handle unsupported, empty and unavailable responses separately. These views need not delay the connected proof or the first usable delegation workflow.

**z2: Runtime ownership agreed; the proposed mapping needs changes.** Several rows turn repository mechanics into stronger claims about intent or acceptance.

| Source evidence | State to expose |
|---|---|
| SOW `PROGRESS` | `in_progress`, for that linked work item |
| PR open, not draft | `open`; use `submitted_for_review` only if the agreed workflow explicitly makes opening a non-draft PR submission |
| PR merged | `merged`; use `accepted` only where the organisational process explicitly defines that merge as acceptance |
| PR closed without merging | `closed_unmerged`; it may have been declined, withdrawn, duplicated or replaced |
| SOW `SUPERSEDED` | `superseded`, with its replacement link when available |
| SOW `VOIDED` | `voided`; do not infer withdrawal without the defined SOW semantics |

ZEO-RT owns normalization; ZEOAPP owns readable presentation. The app need not display raw enum words. **“Ready for review” requires an explicit review-submission signal**, and individual work-item states must not silently become the whole request’s state. ZEO-RT should settle these semantics before implementation; the accepted shape alone does not settle them.

**z4: Yes to a lightweight cadence during active execution, with a correction.** Post material changes immediately and a brief update after two hours of active work without an update. On resume, read new comments on the four relevant tickets using a saved checkpoint; before posting, check for intervening instructions.

An agent receiving no execution turn cannot maintain a cadence. Record those hours as **session inactive**, not as an execution failure. Conversely, during an active turn, proceed with authorized work instead of ending with “next: start the branch.” Cross-session scheduling belongs to the runtime/operator decision; this answer does not authorize a scheduler.

The two baseline findings matter: **sending a passage without an instruction does not complete the intended delegation task, and losing an Intake draft is a recovery defect.** Record the current baseline as such without requiring Rod to rediscover either problem. Then fix them in the integration work and use his session to assess discoverability, effort and confidence.

These are my answers as one external adviser, based on the supplied ticket. Keep proof support first when needed; otherwise begin the authorized integration work now.
