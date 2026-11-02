**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Operator direction: refresh the whole workshop folder, file by file, Codespaces first, for the New York edition

Received in the Architect's chat at about 18:10Z on 2 Nov 2026. His words, verbatim:

"none of this material is up to date: https://github.com/RasaHQ/rasa-community-resources/tree/main/workshops/software-factories-masterclass/slides, remember that we are using github codespaces, i also don't see in the readme.md https://github.com/RasaHQ/rasa-community-resources/tree/main/workshops/software-factories-masterclass that it has instructions, in general, most of the files look like they were updated 2 weeks ago? ... I want that we go file by file and refresh it for the New York edition using the learnings that we had and making this github codespaces friendly and first. Our starting point is that the material will be run there and not locally"

## Facts on RasaHQ main at 18:10Z
- workshops/software-factories-masterclass holds 23 files and 8 folders. Only ATTENDEE-PACK.md, RUN-SHEET-DARK-FACTORY.md and router-helper/ changed today. README.md, the slides (index.html, slides.json, masterclass-slides.pdf, PRESENTER-NOTES.md), PARTICIPANT-GUIDE, BEGINNER-PRIMER, FACILITATOR, FACILITATOR-CARD, PREWORK, OFFLINE-OPENING, LEARNING-CHECKPOINTS, BUILD-CONTRACT, RUN-SHEET.md, TECHNICAL-AUDIT and ACCEPTANCE-HANDOFF are about two weeks old and predate the Codespaces, Mantle-only and no-pre-work decisions.
- Several .md files have .html twins that can drift from them.
- The folder README has no step-by-step instructions.
- Recent commits on RasaHQ main carry "sow: public" and Co-Authored-By lines. RasaHQ carries no sow line at all (Council rule 29 Oct); this stops now.

## Decided, Architect
1. Starting point: the material is run in GitHub Codespaces, not locally. Every file that tells a person to do something says it for the codespace first. Local setup, if kept at all, sits in one clearly marked optional appendix.
2. Learnings that bind every file: Mantle only for attendees; Studio 2 only as the presenter's preview with the Rasa Community call to action; nobody sets anything up in advance (no pre-work); each person brings their own free Developer Edition key and OpenAI key as Codespaces secrets scoped to the repository they open; a codespace already running needs a stop and start after a secret is added; uv is part of the image, not a manual step; measured times from today's fresh-codespace runs (helper working at about 10 minutes, all four checks by 11).
3. File by file. First a table, one row per file and folder: keep and rewrite, merge into another file, move to archive, or delete, with the reason. The .html twins are deleted unless something real links to them; one source per text. Internal process records (acceptance handoff, technical audit, old run sheet, verification) move to archive or out of the public folder.
4. The folder README becomes the entry point: what this is, who it is for, open the codespace (one link), the order of the parts with times, where the presenter material is.
5. Slides are rebuilt for the New York edition from the same facts: Codespaces first, Mantle only, the Studio 2 preview slide, current times; old slides that teach removed steps go.
6. Owners: rasa leads and writes the attendee path (README, attendee pack, guide, primer, checkpoints, build contract). rasa-ops writes the presenter path (run sheets, facilitator, facilitator card, presenter notes, slides). rasa-bench walks the finished attendee path cold on a fresh codespace. dt-proofreader reads every changed file. One PR, from the matorclawson fork, no sow line, no internal ids in commits or body, no review comments of ours on RasaHQ.
7. Times (UTC): the file-by-file table to the Architect by 20:00 today; the PR open by 06:00 Tue 3 Nov; rasa-bench walk-through report by 10:00; ready for the operator's merge by 12:00 Tue 3 Nov, well before the 20:00 workshop.

## Amendment, operator, about 18:28Z on 2 Nov: finished today

His words, verbatim: "we can't afford those timelines, the team expects a finished version today already, they also have to prepare for the workshop, your proposed time is not acceptable".

Times replaced (UTC, today 2 Nov): no separate table step; rasa sends the file decisions inside the PR body. PR open with every file done by 19:30. dt-proofreader findings by 20:00, fixed by 20:15. rasa-bench cold walk on a fresh codespace 19:30 to 20:30, report by 20:30, fixes by 20:45. Ready for the operator's merge by 21:00 today. The presenter path from rasa-ops (deck, run sheet, facilitator files) is already built and goes into the same PR.
