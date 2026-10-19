---
sow: zeonewsroom
n: 24
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-23 (branch zeonewsroom/records-sow23-20261013 at 46451b7e7cf7c5e7ef53d1897f50207b83ff4d3e)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "the Architect's ruling q48, 2026-10-13: profrod's newsletter gets a rich-HTML body; design it now and send it to the council (msg-architect-20261013T174844Z-acf6ce)"
authority: "the Architect's ruling q48; the pipeline program SOW-23 (stage 5, compose)"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council approves the design and the build starts"
restaufwand: 4   # (1) the council reviews the design (q51), (2) zeoconnect answers what Kit stores and inspect returns, (3) the code PR (after #40 merges), (4) the council reviews the code and the gate
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow24-20261013
last_host: matormini
last_head_sow_repo: 46451b7e7cf7c5e7ef53d1897f50207b83ff4d3e
last_head_work_repo: be3cc846b80b4ff35103b45ee985ab389b01dd61
open_questions:
  - id: zeonewsroom#24#q51-renderer
    q: "Which renderer turns the issue's Markdown into the email HTML subset: zeocore's pandoc component with a fixed writer and filter (recommended, if zeocore confirms Markdown to HTML), or a small renderer over a pinned parser in Newsroom? Either way the gate judges the output. For the council."
    status: OPEN
  - id: zeonewsroom#24#q52-kit-storage
    q: "Does Kit normalise the HTML it stores, what does kit.newsletter.inspect_draft return, and does Kit make its own plain-text part? For zeoconnect."
    status: OPEN
ledger:
  - claim: kit-rich-html-design-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-24/kit-rich-html-design-v0.md"
    gate: "none: a design; nothing built, called or sent"
    check: "The issue stays Markdown; a deterministic renderer produces a small email-safe HTML subset; a new gate verb judges it; the operator marks the exact bytes; Kit's template supplies the look, the footer and the unsubscribe link."
---

# ZEONEWSROOM-SOW-24: a rich-HTML body for Kit newsletters

The Architect ruled on 2026-10-13 that profrod's newsletter gets a rich-HTML body (q48). Today's Kit path delivers escaped paragraphs from text only. `kit-rich-html-design-v0.md` in this SOW's evidence designs the replacement: the subset of HTML allowed, how Markdown becomes it, the gate that judges it, the exact bytes the operator marks ready, and the interface changes in Newsroom.

## State

| Outcome | Count |
|---|---|
| drafts created | **0** |
| newsletters sent | **0** |
| Kit calls | **0** |

No provider write, no credential read, and no production database.

## Addendum (2026-10-13, after the owners answered)

`kit-rich-html-design-v1-addendum.md` records zeocore's answer (its component renders Markdown to the subset and refuses anything else, so q51's option A is available) and zeoconnect's (inspect returns a digest and `matches_creation_content`, not the HTML, so Newsroom compares the digest it computes itself; the first slice's own draft is the cheapest proof; the as-sent preview is the operator's test send). v0 is unchanged.

## Design v1 (2026-10-13, after the council's review of v0)

The council's design review of v0 (`ans_4c200e616de6baa8`: 3 HIGH, 5 MEDIUM, 5 LOW) asked for corrections. `kit-rich-html-design-v1.md` answers each one (section 12 lists them) and replaces v0 and its addendum, which stay in the record unchanged. The main changes: the gate runs on what Kit stores, not on what was sent; the draft is made after the operator's accept and before his ready mark, and the send owner re-inspects at send; one tuple manifest read as a file binds the sender, the renderer identity and the gate profile; the email gate is its own map and not `gate rendered`'s.

## Design v2 (2026-10-13, after the council's verdict on v1)

The council approved v1 in principle with two MEDIUM and four LOW conditions before build (`ans_06344a7da03e0ef6`). `kit-rich-html-design-v2-amendments.md` answers them and reads with v1, which stays unchanged: the digest check is mandatory; the mark names one digest, the final manifest's, which gains the Kit draft id and the provider digest; the draft stays unscheduled and non-public, checked at the draft and at send; the digest canonicalisation is pinned; `mailto:` refuses query parameters; link text that looks like a URL must match its href's host. zeocore's pins are confirmed. Two decisions are carried openly with owners, not described as satisfied: the exclusion of Kit's send-time wrapping, tracking and plain-text part (the operator, through the Architect) and the effect race (zeoconnect and the Architect).

## Design v3 note (2026-10-13)

The council approved v1 plus v2 with 0 findings (`ans_c069c729817b7b50`). `kit-rich-html-design-v3-note.md` adds its one INFO (the final manifest carries the accepted manifest's digest) and records zeoconnect's answers: `inspect_draft` will return `send_at` and `public`; inspect and send can be one invocation; Kit has no precondition, so a sub-second window remains, detected after a scheduled send and unscheduled; the first slice therefore schedules with a lead time and never sends immediately. The effect-race acceptance and the operator's exclusion ruling stay open with their owners.

## Design v4 note (2026-10-13): Kit renders Liquid, so the gate refuses it

`kit-rich-html-design-v4-note.md` records, with both Kit URLs the Architect asked for, that Kit evaluates Liquid in API-created broadcast content and in subject lines; that `{{`, `{%` and `{#` are therefore blocking in the body, every `href`, the subject and the preview text, with only a fixed template-owned footer (`unsubscribe_url`, `address`) that Newsroom inserts itself allowed, if Kit needs it, and `subscriber.*` never in a link. It also records why the host check refuses a non-ASCII or percent-escaped host instead of decoding it, and what the council's code review of `gate email` changed. This has not been tested on a draft.
