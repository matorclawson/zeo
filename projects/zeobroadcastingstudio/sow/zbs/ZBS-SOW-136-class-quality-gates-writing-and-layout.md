---
sow: zbs
n: 136
rev: 2
created: 2026-10-15
updated: 2026-10-15
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
restaufwand: 2
lifecycle: HANDOVER
title: "Class quality, the permanent fix: a writing gate and a layout gate built into the class build, a contact-sheet preview, and a first application to the 10-15 class and notebook"
requested_by: "the operator via the Architect: msg-architect-20261015T130217Z-fa9386 (the operator, during the 10-15 class: 'it reads horribly and so artificially ... section 7 continue having the title bleeding over ... I feel ashamed of showing any of this, and you have to find a permanent fix')"
authority: "the operator's order above; the fork rule RULING-471; one PR per project; the live-session rule; never push onto an approved head; the council reviews the gate DESIGN before any code"
charter: "ZBS charter rev 3, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-135-itam-1015-class-always-on-agent-checkpoint.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio (engine: gates), rodriveracom/zeobroadcastingstudio-assets (content: the rewrite), profrodai/profrodai-resources (notebook, via the fork)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-136/
last_host: Mac-mini
issue_first: false
standdown_cause: AWAITING-REVIEWER
standdown_ground: "the class ended 14:44Z; the notebook text waits for profrod-ops (the independent reviewer) to read the v1 extract; the gate PRs follow the council design"
done_when: "see DoD below"
roles:
  producer: "the engine gates (writing-record check, layout check), the contact sheet, and the rewritten class text"
  consumer: "the class freeze/load step (refuses without the records), the studio, the council as reviewer, the operator as approver of the preview"
---

# ZBS-SOW-136: class quality, the permanent fix

## Why
During the 10-15 class the operator found the on-screen and spoken text reads as artificial AI writing, and section cards (section 7 named) let the title bleed over the box when the text is long. Our existing voice gate (lint, length, contractions) did not catch either: it checks surface rules, not whether a teacher would say it, and nothing renders the cards and measures them. The operator wants a fix that makes both impossible to freeze again.

## Two gates (from the order)
1. WRITING GATE. Every script line, card text and notebook prose goes through the avoid-ai-writing pass, then an independent reviewer (never the author) reads it aloud against a fixed checklist: no filler or throat-clearing, no inflated claims, no stock three-part lists, no "not X but Y" tics, plain sentences a teacher would say in a room. A signed record (reviewer, checklist result, sha256 of the text) is REQUIRED by the freeze/load step; with no record, it refuses.
2. LAYOUT GATE. Render EVERY card of EVERY episode at broadcast resolution in headless Chrome and FAIL the build if any text element's box exceeds its container (title, body, captions). Titles fit-to-box with a minimum size; below the minimum, refuse with the card id. Regression set: the longest titles across all episodes, including section 7 of the 10-15 class.
3. PREVIEW. A contact sheet of all cards plus the rendered notebook goes to the operator (through the Architect) before any freeze.

## Definition of done (DoD)
1. The council has reviewed the gate DESIGN (this SOW's design note) and its ruling is recorded here BEFORE any code.
2. Writing gate: the checklist is a file in the repo with a version; the record format (reviewer, checklist result per item, text sha256) is specified; the freeze/load step (class-ready or the load step) refuses when a record is missing, stale (text sha256 differs) or signed by the author; tests cover missing, stale and self-signed. The reviewer is a different seat/agent than the author, named in the record.
3. Layout gate: a script renders every card of every episode in headless Chrome at the broadcast size, measures each text element against its container, and exits non-zero naming the card id; titles fit-to-box down to a stated minimum size, below which it refuses; a regression set holds the longest titles of all episodes including 10-15 section 7, and a test proves a known-bad title fails; the gate runs inside `make verify`.
4. First application: the 10-15 class and its notebook are rewritten through gate 1 and fixed through gate 2; the rewritten texts and the gate PRs go to the council; nothing is loaded into the studio until the operator's yes on an exact sha256, in an agreed window.
5. A contact sheet of all cards plus the rendered notebook is delivered to the operator before any freeze.
6. PRs: fork to gold, merge commits only, one ready PR per repo, each head reported to the Architect before it merges; records add-only.

## Council design review (zeocouncil, forwarded by the Architect 14:49Z, record /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zbs-class-quality-gates-design-review.md)
Verdict: SOUND in shape. Build to: W1 extract of EVERY human-facing string, canonical, with sha256, recomputed at freeze (edit after review voids it); W2 reviewer != author, checked by the freeze, record arrives through a channel the author cannot write (reviewer's zmsg id or a commit by the reviewer's seat); W3 checklist = (a) a repo phrase/pattern list that REFUSES and grows from every operator-flagged line, (b) per-sentence human judgement with failing lines recorded; W4 'read aloud' = the per-sentence speakability check, the operator's ears at the preview are the real test and every flagged phrase feeds W3a; W5 review runs on the REWRITTEN text and binds its sha. L1 test overlap AND overflow (sibling text boxes must not intersect; no ellipsis/line-clamp truncation); L2 fonts.ready and fail on a fallback font, pinned Chrome, DSF 1, every theme and every step; L3 the gate runs the SAME fit code as the overlay; L4 fixtures: today's section 7 exactly, the longest title of every episode, synthetic worst cases; L5 report binds the built overlay sha and the episode file shas. P1 contact sheet from the very renders L1 measured; P2 the freeze records the sheet sha and the operator's ack id (block or warn: the operator's choice, ASK and record here). I1 fail closed with mutation tests for each guard; I2 break-glass only by the operator with a recorded reason; I3 order: design review (done), gate PRs, then the first application, in separate reviews.
Existing groundwork: scripts/review-fit.mjs already has a section-card title check (r17) that did not stop section 7 on 10-15; part of the work is finding why (it runs from review-content, not the freeze) and moving the check into the freeze.

## Progress 2026-10-15 (rev 2)
- (A) of the post-class order done: live session ended 14:44:21Z, liveAt null.
- First application, notebook: author pass done (4 authors + builder text; AST checker proves code unchanged); v1 extract sha256 bde99746e598b69f3a3ec70664e11155ffa1d5ac2f2b24526f838b64c05f6632 sent to profrod-ops (msg-zbs-20261015T144823Z-7d0e9d). Work on fork branch zbs/itam-lucy-1015-notebook-rewrite a4cae08. Not signed yet.
- Decided by the Architect (ans_a6b85500cf005ab7): first application = today's profrod/2026-10-15-lucy-always-on-agent (477ef2ed) plus its notebook; the ch14 which-tool episode is second. profrod-ops signs the writing gate, never zbs; the council audits a sample; the Architect reads the final text before the operator.

## Open points for the Architect
- (answered 14:11Z) The order named the class "2026-10-15-which-tool-lucy"; the class taught today is show profrod, slug 2026-10-15-lucy-always-on-agent (episode 477ef2ed). I treat today's taught class as the target unless told otherwise; the "which-tool" ch14 episode (earlier 10-15 material, assets #10) would be a second application.
- (answered) Reviewer: profrod-ops.
- P2 is open: does a missing operator acknowledgement of the contact sheet BLOCK the freeze or only warn? Ask the operator via the Architect.
- The existing voice gate (zbs/voice-gate) stays as gate 0; the new gates add to it.

## Not started
Nothing built. No studio, content or notebook change was made for this SOW.
