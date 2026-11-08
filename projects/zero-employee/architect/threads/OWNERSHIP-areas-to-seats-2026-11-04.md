# Who owns what: areas to seats

Created: 2026-11-04 · Last-updated: 2026-11-04 · Status: ACTIVE

Operator, 07:14Z: "dt-broadcastingstudio and its various actors was responsible for the itam course, profrod-site is for profrod-site, why is that so hard to understand? how to force you to really have the different seats do their area of responsibility".

The rule: every piece of work goes to the seat that owns its area in this table, and only that seat does it. A seat asked to do work outside its area replies "not my area, owner is X" and does not do it. The Architect checks this table before every commission. A change to this table is an operator decision.

| Area | Owning seats (mail name) | Not theirs |
|---|---|---|
| profrod.ai site: articles, thoughts, pages, figures placed on it, its releases | profrod-site editor (profrod-ops), profrod-site maintainer (profrod), profrod-site designer (profrod-site-design) | classes, decks, labs, Rasa |
| ITAM course and every class: outline, deck, labs, notebooks, run sheets, student projects | dt-broadcastingstudio seats (zbs and its actors) | profrod.ai articles |
| Studio, prompter, recordings and their post-production | dt-broadcastingstudio (zbs) | |
| Branded images for every brand (figures, covers, cards, newsletter pictures) | dt-brandedimage-maintainer | layout of the site that shows them |
| Comic slides and animated comics | dt-comic-slides-editor and maintainer, dt-animated-comics editor and maintainer; engine and assets: ducktyper | article text |
| Prof Rod newsletter | zeonewsroom (writing from profrod-site seats, comic from the comic seats) | |
| Rasa content, newsletter and rasa.community | rasa, rasa-ops | Prof Rod brand |
| Checking text and brand | dt-proofreader | writing |
| app.zeo.ac | zeoapp | |
| ZEOconnect | zeoconnect seats | |
| Host setup, signing, release machinery | zeo-rt, pomar | content |

Correction recorded: my memory note hub-classes said "profrod-ops leads" the class. That was wrong and is superseded by this table.

Publishing-gap alarm: a property that has published nothing new for 3 days raises an alert to the Architect and its owning seats, and appears on the operator's page if it reaches 5 days. Owner of the check: zeocontrolling.

Addendum 07:21Z, operator: "in the orgchart a description for the seat, their area of responsibility and competence, and the other part is the seat itself, the seat should verify if this is in their area of competence and refuse if it is not".
- Org chart: zeo-rt adds area, competence and not_mine to every seat in seat-registry.json (the chart's source); zeocontrolling shows them in ORG-CHART.md and .json. The registry becomes the one source and this table will point to it.
- Seat check: zeomessenger adds the receiving seat's area and not-mine line to every delivered p0 and p1 ask and to the wake text, with the refusal rule, so the check happens on every ask without relying on the seat's memory. Seats also put the rule at the top of their boot notes (sent 07:15Z).

Addendum 07:24Z: YouTube @rasahq videos: zbs produces, rasa owns content. YouTube @profrodai: zbs produces, profrod-site seats own content. Publishing gaps read live by zeocontrolling at 07:19Z: profrod.ai articles and notes 15 days (newest 20 Oct), rasa.community 1 day, @rasahq 33 days, @profrodai 279 days.

Addendum 07:32Z: @rasahq agency videos: zbs prepares the recording package; rasa writes title, description and chapters; the agency edits and uploads, handed over by the operator. No seat uploads.

Addendum 07:50Z, rows filled for repos that had no owner (Architect's assignment from zeocontrolling's evidence; the operator may change any):
| Area | Owning seats | Not theirs |
|---|---|---|
| zeoarchitect repo (zeoci runner, Architect tooling) | zeoarchitect | |
| zeomessenger repo (mail server, client, hooks) | zeomessenger | |
| zeo-site (zeo.ac static site) | zeroemployee | |
| zeomerger | zeo-ledger | |
| tools-zeoledger | zeo-ledger | |
| tools-zeroemployeeorg (ZEOconnect operations scripts) | zeoconnect-ops | |
| art-rasahq | rasa (content); zeo-ledger only moves files | |
| art-profrodai | profrod-site seats (content); zeo-ledger only moves files | |
| art-ducktyperai | ducktyper (content); zeo-ledger only moves files | |
| art-zeoledger | zeo-ledger | |

Pending closes for the operator's page (GitHub closes are denied to the Architect and seats by the permission check): tools-zeoledger#1, art-ducktyperai#1, art-profrodai#1 (all superseded, Council 07:54Z), zeomerger#22 (replaced by #23). Batch onto the page once more closes collect, not one by one.

## Addendum 11:10Z: Architect confirmation of zeo-rt's 31 draft rows (draft 4a6a14ae, zero-employee)

Confirmed as written: area and competence for all 31 draft rows (architect, dt-hud-maintainer, dt-library, ducktyper-ops,
pomar-cc, pomar-guest, rasa-bench, zeo-ledger, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeo-rt-seats,
zeoagenda-maintainer, zeoarchitect, zeocontrolling, zeocore, zeocouncil, zeocreator, zeofetch, zeointegrations,
zeomessenger, zeoreviewer, zeroemployee, dreamhuggers-expenses-maintainer, dt-clipping-maintainer,
dt-media-vault-maintainer, dt-x-capture-maintainer, sovereign-agent-maintainer, zeoerp, dt-hud-editor).
Remove the "DRAFT for Architect confirmation:" prefix.
One amendment to not_mine, applied to every row except the owners named in it: append "; figures and branded images
(owner: dt-brandedimage); slide and comic rendering (owner: dt-comic-slides-maintainer); the rendering engine (owner:
ducktyper)". These were today's actual misroutes (4 Nov: hand-built figures planned by profrod-ops; slide rendering
assigned to ducktyper). A not_mine line must name the owner a seat is most likely to be confused with.
pomar-d1-disposable-20261102: a disposable test mailbox, not a seat; list it under non_actor_or_alias_not_new_seat.
