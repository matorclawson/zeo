---
sow: zbs
n: 136
rev: 1
created: 2026-10-15
updated: 2026-10-15
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: ACTIVE
lifecycle: PLANNED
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
standdown_cause: AFTER-CLASS
standdown_ground: "no work starts until the live 10-15 class ends (the order says: start AFTER the live class); then the council reviews the design before any code"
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

## Open points for the Architect
- The order names the class "2026-10-15-which-tool-lucy"; the class taught today is show profrod, slug 2026-10-15-lucy-always-on-agent (episode 477ef2ed). I treat today's taught class as the target unless told otherwise; the "which-tool" ch14 episode (earlier 10-15 material, assets #10) would be a second application.
- Writing-gate reviewer: needs an independent seat (not ZBS). Which one signs?
- The existing voice gate (zbs/voice-gate) stays as gate 0; the new gates add to it.

## Not started
Nothing built. No studio, content or notebook change was made for this SOW.
