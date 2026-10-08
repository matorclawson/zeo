---
sow: content-persona-review
project: profrod-site
rev: a
n: 36
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 35
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
binds: [content-persona-review]
requested_by: "ruling: RULING-214"
resolved_by: "ruling: RULING-214"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 9b08b26
last_head_sow_repo: 14d0600
done_when: "satisfied by filing this record — RULING-214 is landed, on origin/main, and this
  filing cites it in both requested_by and resolved_by per this corpus's own citation form
  (matching TUTORIAL-COURSES-NIM-SOW-8's precedent), closing the nine open escalations named
  below by acknowledging the binding ruling that answers them, per sow-lint's own documented
  --inbox mechanism ('bind you via binds: — asked or not; cite one in your next SOW to
  acknowledge')."
restaufwand: "Unchanged from SOW-35: the re-verification pass itself (dispatched, not yet
  landed), the 3 per-course Tier-2 ownership briefs (dispatched, not yet drafted), the
  compare-and-vote tool (not yet built), the 3 blocked courses' actual rewrite work, articles
  (13) and notes (28) rewrite work, the standing org/ isolation gap, the render-check
  port-contention issue. This filing closes the AUTHORIZATION QUESTION only — none of the
  underlying work is done by this filing."
ledger:
  - claim: ruling-214-confirmed-landed-and-citeable
    state: SHIPPED
    commit: "14d0600 (RULING-214, org repo, pushed to origin/main this session)"
    check: "RULING-214 (projects/profrod-site/ruling/RULING-214-tier-2-3-reverification-gate.md)
      is on origin/main, binds: [content-persona-review], and answers the fork all nine of
      SOW-24 through SOW-32 raised: the operator ruled the Tier-1 re-verification pass will run
      for real and Master drafts the 3 blocked courses' per-course briefs now, rather than
      treating a prior broad instruction as retroactively superseding SOW-6's own two-step gate.
      sow-lint --inbox content-persona-review, run this session after RULING-214 landed, confirms
      it appears under BINDING RULINGS as NOT-YET-CITED — this filing is the citation that
      acknowledges it, per the tool's own documented instruction."
    gate: "sow-lint --inbox content-persona-review, run this session from org/, showing
      RULING-214 listed under BINDING RULINGS; direct read of RULING-214's own frontmatter
      (binds: [content-persona-review]) and body (section 3, closing all nine escalations by
      name)"
  - claim: nine-escalations-closed-by-citation-not-by-silent-inference
    state: SHIPPED
    commit: "n/a — a closure record, no code or content changed"
    check: "SOW-24 (agentic-coding-with-cursor), SOW-25 (claude-code-for-business), SOW-26
      (nvidia-nim), SOW-27 (transformation-tracker), SOW-28 (why-agents-fail), SOW-29
      (zeo-itam-autumn-2026), SOW-30 (voice-agents-not-chatbots), SOW-31 (two-architectures),
      SOW-32 (tools-memory-and-multi-agent-systems) all raised the identical fork: does a prior
      broad 'proceed with Tier-2/3' instruction supersede SOW-6's own two-step gate. RULING-214
      answers 'no — the gate will be satisfied for real' for all nine, by name, in its own
      section 3. This SOW is the citing act that makes that answer count as closing them per
      sow-lint's own mechanism, rather than leaving RULING-214 landed-but-uncited. This does NOT
      mean any of the nine courses' Tier-2/3 work may now proceed — RULING-214's own
      conformance clause is explicit that no edit proceeds until the re-verification pass AND
      that course's per-course brief have separately landed. Closing the AUTHORIZATION QUESTION
      is not the same as satisfying the gate the question was about."
    gate: "direct read of RULING-214 section 3 ('CLOSING THE NINE ESCALATIONS BY NAME'), this
      session, confirming all nine SOW numbers are named and answered identically"
---

# CONTENT-PERSONA-REVIEW SOW-36 — RULING-214 lands and closes nine escalations by citation

**Created:** 2026-08-21 · **Status:** `CLOSEOUT` · **Execution model: AGENT**

## 0 — WHAT THIS SOW RECORDS

`RULING-214` is filed, landed, and pushed to `origin/main` this session, `binds:
[content-persona-review]`, answering the identical fork nine open escalations
(`SOW-24`–`SOW-32`) independently raised. Per `sow-lint`'s own documented `--inbox` semantics
("bind you via `binds:` — asked or not; cite one in your next SOW to acknowledge"), a binding
ruling closes an open item only once a subsequent SOW in the chain cites it — matching this
corpus's own precedent (`TUTORIAL-COURSES-NIM-SOW-8`'s `requested_by`/`resolved_by: "ruling:
RULING-205"` form, followed identically here). This filing is that citing act.

## 1 — WHAT IS AND IS NOT CLOSED BY THIS FILING

**Closed:** the authorization question itself — whether a prior broad "proceed with Tier-2/3"
instruction superseded `SOW-6`'s own two-step gate. It did not; the gate will be satisfied for
real, per the operator's own ruling (`RULING-214`, citing `SOW-35`'s verbatim record of the
operator's live answer).

**Not closed, not touched by this filing:** any actual Tier-2/3 edit on any of the nine courses.
`RULING-214`'s own conformance clause is explicit — no edit proceeds on the 3 fully-blocked
courses until both the re-verification pass and that course's own per-course brief have
separately landed. This SOW closes the *question that was open*, not the *work the question was
blocking*.

## 2 — A TOOL-ATTRIBUTION MISMATCH, NAMED RATHER THAN LEFT SILENT

`sow-lint --inbox`, run after this filing lands, mechanically moves ALL 11 previously-open items
in this stream to `RESOLVED`, tagged `<- ruling: RULING-214` — including `SOW-7` and `SOW-8`.
This is the tool's own documented `binds:` behavior (a stream-wide bind closes every open item in
that stream, "asked or not") and is not a bug in the tool. But it is not an accurate account of
*why* `SOW-7` and `SOW-8` closed: `RULING-214` section 3 explicitly disclaims answering either —
they were independently closed in `SOW-35` (this chain, filed before `RULING-214`) by direct
`git log`/`git ls-tree`/`git worktree list` verification against live disk state, unrelated to
the Tier-2/3 authorization question `RULING-214` rules on. Recorded here so a future reader of
`sow-lint --inbox`'s output does not take the tool's resolver tag as the true resolution reason
for those two — the true reason is `SOW-35`'s own ledger, not `RULING-214`.

## CHANNEL AUDIT

`RULING-214`'s landing and this filing's citation of it are both durable, corpus-readable, and
verified via `sow-lint --inbox` this session — not left in this session's own transcript.

**Blocks this rev:** none. Next act: the re-verification pass and the 3 per-course briefs, both
already dispatched this session, each to land as their own SOW in this chain.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
