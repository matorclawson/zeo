# One newsletter capability for every property: joint proposal (v3, filed 2026-10-24)

**In one paragraph.** One slot-based format and a per-property brand layer (data), one pipeline with one owner per stage, one
quality rubric with a score that must pass, a hard factual/identity gate that no score can outvote, and a draft step in each
property's email platform that never sends. Most of the pieces exist for Rasa on HubSpot (issue 1 is an unsent draft, proofed, awaiting the
operator's preview). What must be built, in order: the issue assembler and a repo home for the template (dt-newsroom), the newsletter
rubric (dt-creator; PR #40 is merged), the stored-draft readback `inspect_draft` (zeoconnect, built by zeonewsroom), the profrod.ai brand
layer and a Kit adapter, and replay-on-approval as a product feature. profrod.ai issue 1 (v4, led by profrod.ai's own 20 October verifier tutorial) is the acceptance-test issue: v4 has dt-proofreader copy and source PASS, profrod-ops parity PASS, and ProfRod's scoped source receiving and reader-link closure on the same hash set; the reviewed
Kit draft is proposed for 2026-10-24 18:00Z, falling back to 2026-10-25 18:00Z only with a stated reason (the Architect's direction, 00:39Z). The Rasa issue 1 redo for 26 October (content from 19 October on) is written, approved as a plan and proofread (r17). Decided by the Architect already: the filing home (zeo-ledger,
records/zeo-ledger), the rubric binding (option B). Still open: the owner of the draft-step refusal (item 5), and the Architect's scope and coverage for dt-proofreader's checks (item 7), which this record does not cite as granted.

sow: ZEONEWSROOM-SOW-56. Lead and filer: zeonewsroom (dt-newsroom-maintainer). Requested by the Architect, operator
direction 2026-10-24 ~00:0xZ; due 02:00Z. Contributions folded in from dt-creator (zeocreator), dt-proofreader and ProfRod
(profrod, profrod-ops voice contract), each marked where it appears. This is a PROPOSAL: nothing in it is an accepted design,
an approved implementation, a scored issue or a send. "Exists" means verified in a merged PR, a live service or a file named
here; every time is a proposal the owner must confirm.

The operator's words: "dedicated functionality ... to create amazing, beautiful, super interesting and highly relevant
newsletters ... each of our properties will have their own newsletter and all of them with the same format."

## 1. One format for every property

**Shared structure (the Rasa v3 template is the starting point).** The slots, in order: subject and preheader; hero; one
author-led lead (title, standfirst, byline, three-point "short version", body, one button); three selected readings (cards);
one limits note; one compact three-step exercise; an optional brief list of three or own-content picks; a discreet one- or
two-line cross-promotion; one call to action; the platform's legal row. Published in HubSpot as
`rasa-newsletter-email/v2/template/rasa-newsletter-v2.html` plus 7 modules (hero, lead-article, section-header,
content-cards, insight-list, cta-band, footer). Platforms differ in how they hold it, so the format is defined as these slots
and budgets, rendered by a per-platform adapter: HubSpot as modules, Kit as an HTML fragment. A platform's own footer,
unsubscribe link, postal address and recipient data stay the platform's (verified per connector, never fabricated by the template).

**Per-property brand and voice layer (data, versioned; no forked templates).** One file per property: logo and tokens,
fonts and email-safe fallbacks, section names, footer and legal wording, default author, the cross-promotion slot, voice and
source policy. Rasa: RasaHQ/brand tokens 0.2.0 (a3b78c78); rasa.community voice is Rasa's. profrod.ai (ProfRod's input):
audience technically curious builders and decision makers; promise one clear idea, a concrete example and something to try; tech-neutral, a
vendor is an example and never an allegiance; derived from `src/brand-local/tokens.ts` (Warm Cream background, Soft Charcoal
text, Sweater Red accent, Chalkboard Green structure); email-safe fonts, essential text usable with images off. ducktyper and
zero-employee: placeholders until each has a brand source. The shared layer must not imply sponsor or product endorsement
(dt-proofreader). The per-property personas registry is already one home (dt-newsroom PR #75, signed and merged 2026-10-23 23:02Z).

**Author by default: Rod Rivera, linked to profrod.ai** (canonical https://www.profrod.ai/ everywhere; the Rasa draft's revision r13 already uses it), a field of the brand layer that
a piece can override. Sources stay credited inline where used; a source is never the byline.

**Cross-promotion slot.** One or two pieces from another of the operator's properties, one line each, placed last before the legal row,
chosen because they help this reader; never a banner, never placeholder promotion. Today the footer module carries it
(tagline plus two links); item 3 below makes it its own slot.

**Length budgets, per section, checked before any score.** Measure: words excluding URLs of the plain alternative. Issue 1
for Rasa ran 2,206 words; the revision (r13, applied to the draft 2026-10-24 00:33Z) runs 1,387, 37% shorter. Proposed shared budget (dt-proofreader's proposal,
reconciled with ProfRod's): about 1,300 words overall; lead 350 to 400; readings 3 x 60 to 75; exercise 3 x 25 to 35;
briefs or own-content picks 3 x 30 to 45; limits note 60 to 80; cross-promotion at most 50; subject at most 55
characters and preheader at most 90 (editorial budgets, not platform limits). ProfRod's property variant: opening promise
50 to 70 words, one worked idea 220 to 280, two useful reads at 50 to 65, one exercise 70 to 100, closing 30 to 45,
cross-promotion 20 to 30 (about 490 to 655 words). A section over budget fails the check; it is never trimmed silently, and
a budget never obliges a section to be filled.

## 2. The pipeline and the owner of each stage

| stage | what | owner (proposed) | exists today |
|---|---|---|---|
| 1 source selection | admitted items with source identity, rights and quote status, per property. A LINK-ONLY reading or brief (name, link, one or two sentences in our own words, no quotation, no image, no dates) needs no admission, only dt-proofreader's check that the summary matches the page and the link works; admission stays required for anything reproduced: quotations, images, embedded posts (Architect, standing rule, ans_fac24220d801e01a, 2026-10-24 00:50Z) | dt-library (admission), dt-fetch (collection), dt-proofreader (link-only check) | 1,390 converted items; formally admitted for newsletters: 0. Monday's Rasa issue uses 3 readings and 3 briefs on the link-only route; the pages were saved with hashes; no acquisition or final-URL receipt was kept (bodies only), and that is not a blocker for the issue |
| 2 issue plan and draft | choose theme and lead, fill the slots only from admitted items (for reproduced content), approved LINK-ONLY readings and briefs (rule in stage 1), and the property's own content, apply rights and exclusions, write the request file | dt-newsroom | rights table (#73, #74, merged), html5lib prepare (#70, merged), personas (#75, merged), exclusions (#72, parked by operator decision D3); the assembly itself is hand scripts in the evidence folder (`build_r12.py`) |
| 3 quality bar | ONE rubric with a score that must pass: relevance, interest, concision, voice, visual quality, plus the length budgets | dt-creator | `creator.evaluate_rubric@1.0.0` (dt-creator PR #40: council approve, Architect signed, MERGED by the operator 2026-10-24 ~00:0xZ) |
| 4 proofreading and fact check | claims against sources the writer opened, dates, numbers, quotations, links, identity and footer; located findings against a fixed artifact; receipts bound to the exact request, source, HTML, plain-text and template hashes; after a readback, additionally bound to the platform and draft identity, the exact returned stored-copy and render hashes and a fresh post-update observation id and time, declaring transformations and unchecked fields (a request hash alone does not prove stored-copy parity: dt-proofreader) | dt-proofreader | in use for issue 1 (r13 revision: copy and scoped local render PASS, all findings closed, 2026-10-24 00:23Z); design-only proof-report proposal merged in dt-proofreader PR 1 |
| 5 design and editorial review | the council's existing newsletter passes; ProfRod ops checks the voice | council, profrod-ops | in use for issue 1 |
| 6 draft in the property's platform, never a send | create or update the unsent draft; read it back | ZEOconnect: HubSpot for Rasa, Kit for profrod.ai | HubSpot: template upload and publish under the canonical-digest rule, create and update draft, structure readback (zeoconnect 0.1.65; the 22 template files were published 2026-10-23 23:52Z and again with a linked-byline field and a quieter footer on 2026-10-24 00:3xZ); Kit: `kit.newsletter.create_draft` and `inspect_draft` are on revision kit.newsroom@2 (zeoconnect). Inputs settled by the operator 2026-10-24: sender rod@profrod.ai (confirmed default), template id 4675241 (Classic), audience all subscribers (`entire_account`, serialized as an empty subscriber filter, to be accepted or refused by Kit at the draft call). The request is built and validated locally (kit-issue1/request-kit-v4.json). Not yet called: the Kit connection id is unknown to this seat, and a device-session 401 at 01:31:57Z was cured by one supported token refresh at 01:34:45Z; the device's connection list then showed only the HubSpot connection, so the Kit connection is not available to it (zeoconnect's reading from source: a device is bound to one organisation, and Kit belongs to the other one, so the fix is a second pairing in the Kit organisation, an owner act); no newsletter draft has been created or read at Kit yet |
| 7 owner approval | the operator's click, relayed by the Architect | operator, Architect | works; replay after the click is now an auto-replay loop that stops at the first answer (standard since 2026-10-24; item 8 makes it a product feature) |

Rules that hold at every stage: no stage sends; a send needs the operator and is a separate act. A score or a proof
PASS belongs to one set of bytes; a changed issue is re-proofed and re-scored on its new hash, never carried over. Factual,
source, date, quotation, link, identity and footer failures block regardless of any editorial score (dt-proofreader);
weighted scores cannot outvote them. One complete handoff per revision and one consolidated located report keep the loop short.

## 3. What exists and what must be built: named PRs, owners, proposed times

Times count from the Architect's go; each owner confirms. "PR number unassigned" means not opened.

1. **Issue assembler** (zeonewsroom, dt-newsroom; PR number unassigned): `scripts/newsletter_issue.py` turns an issue plan
   plus admitted items into the request file, applies rights and exclusions, enforces the length budgets, writes the plain
   alternative, with tests and a gate; replaces the hand scripts. First reviewable PR in 2 working days.
2. **Template and brand layer in a repo** (zeonewsroom; unassigned): the v3 template and modules live only in the evidence
   folder; commit them to dt-newsroom with a golden render test and the per-property brand files (Rasa now, profrod.ai next). 1 working day.
3. **Cross-promotion as its own module** (zeonewsroom; unassigned): a small module instead of the footer fields; needs one
   template publish approval. After item 2.
4. **Newsletter rubric definition** (dt-creator, sow zeocreator-SOW-20; PR unassigned, to open): criteria, weights, per-criterion
   minimums and threshold as data, and the deterministic length checks; #40 is merged, so dt-creator starts now and opens the PR within one working
   day of the Architect's go (their confirmation 00:37Z). dt-creator needs from this seat the slot list and budgets above. ProfRod's bar for discussion: at least 90 of 100
   overall, no normalised dimension under 80, and unsupported factual claims or a wrong brand identity block regardless. The
   scale and threshold are the owner's; this is not #40's API.
5. **Rubric result bound to the delivery** (dt-creator `DeliveryRubricBinding`; the Architect ruled option B at 00:07Z, ans_5f17a1570dcc560c: a separate additive binding of delivery digest, rubric id and the RubricEvaluation digest; built and gated at 21cf2118, PR to follow item 4 within one working day of it). Creator ships the binding that records 'this rubric evaluation passed for this delivery hash'; the REFUSAL to create a draft without it is enforced by the draft step (zeoconnect and the newsroom), not by creator. Binding in creator; refusal in the draft step. The draft-step refusal is therefore part of item 1 (assembler) and the ZEOconnect draft operations, owner to be confirmed.
6. **Body readback `inspect_draft` for HubSpot** (zeonewsroom contributes to zeoconnect; the Architect approved the build
   2026-10-23 23:54Z; unassigned): bounded read-only subject, preheader, plain text and module copy of the exact draft, no
   recipients or tracking, no credentials, so proofreading checks the stored copy and not only the request. About 2 working
   days. dt-proofreader and this seat do not both build it: this seat owns it.
7. **Proof-stage checks** (dt-proofreader; "newsletter intake and correction parity checks v1", proposed, not open): dependency-free
   checks over owner-provided manifests: author and sender identity, length and list budgets, a declared property voice policy (its identity, version and configured constraints, checked deterministically; semantic voice scoring belongs to dt-creator's rubric, not to a new scorer here),
   HTML and plain parity, located findings. Needs the Architect's scope and coverage (requested, not yet granted in this record) and agreement on Zeocore's canonical proof-report interface. First
   slice within one working day after both (their estimate).
8. **profrod.ai brand layer** (ProfRod with zeonewsroom): the tokens, voice contract (profrod-ops: tech-neutral, researcher-level,
   no vendor cheerleading, every claim traced to a source the writer opened, two plain opening sentences naming the reader and the
   point, U.S. spelling, no dashes as punctuation) and the budgets above, as one property file. ProfRod supplied the inputs 2026-10-24 00:09Z; this seat
   turns them into the file with item 2.
9. **Kit adapter for the shared format** (zeonewsroom; zeoconnect for the connector): the same slots as an HTML fragment for a Kit
   broadcast DRAFT only, read back with `kit.newsletter.inspect_draft`. ProfRod's existing `factory-kit-sequence-v1.mjs` is a workshop-sequence tool; its
   publish mode is not used. After item 1. If the connector cannot create and read a draft safely, we keep the reviewed local
   package and name the adapter gap; that is not delivery.
10. **Approval follow-through as a product feature** (ZEOconnect, from the org-consolidation list): replay-on-decision, so no seat
    depends on noticing a message. I lost one approval window tonight (23:13Z to 23:33Z) because an "approved" arrived between my turns.
11. **Real footer address and sender** (operator or HubSpot admin, not code): HubSpot prints the account's company address from its
    settings, so it must be set there; whether a verified personal sender "Rod Rivera" exists is a HubSpot setting to check.
    Kit: sender rod@profrod.ai confirmed by the operator in Kit's settings on 2026-10-24 (default; Kit shows the From name 'Rod from Prof Rod').
12. **Acquisition receipts for saved public pages** (later scope, a prospective proposal and not a prerequisite or a Monday blocker; the Architect stopped the three-page provenance thread at 01:27Z): this seat could save the response headers, final URL and capture time beside each body it keeps for a link-only reading. Nothing here assigns dt-library or dt-fetch to bind those pages; reproduced content still needs real canonical source identity, retained and converted digests, lifecycle eligibility and a rights and quote decision bound to the intended use (dt-library).
13. **Optional template and sender for Kit drafts** (zeoconnect; revision kit.newsroom@3): Kit's API makes `email_template_id` and `email_address` optional, but the connector's `BroadcastDraft` requires both, so a free-plan account with no template id cannot draft. Changing the stored schema needs a new immutable revision (1 to 2 days, manifest entry, allowlist, attended apply), the lesson of the 2026-10-23 21:07Z incident; issue 1 does not wait for it (the operator supplied template 4675241).
14. **Client rule: let the first 401 trigger the refresh** (zeonewsroom, a small dt-newsroom PR to its own `hubspot_issue_transport.py`; zeoconnect diagnosed from source): the device access token lives 15 minutes and the refresh credential 30 days (documented in zeoconnect's contract, device tokens); zeocore's transport refreshes an expired access token itself. The newsroom's route helper stopped on the first 401, so the refresh never ran. Cured 2026-10-24 01:34:45Z by one authorized refresh; no operator step. The rule for every client: stop only when the refresh itself answers 401. zeoconnect can add that line to its contract text if the Architect wants it. Diagnosis closed.

## 4. profrod.ai issue 1 and the Rasa issue 1 redo: what was built this way

**profrod.ai issue 1 (v4).**
- **Platform:** Kit, using the newsroom's connection. A reviewed broadcast draft is the deliverable; never a sequence activation, enrolment, schedule or send. No key transfer.
- **Theme and lead (settled by the Architect's ruling PF1-04, 2026-10-24 00:47Z):** the lead is profrod.ai's own piece from the same week, the 20 October tutorial on building an RL environment with a verifier, subject "The check decides what gets paid" (32 characters), preheader 66 characters. The earlier evergreen text is superseded. One own read from the same date ("Make a Tool an Agent Can Operate: Ten Rules from a Retrofit"), an exercise from the tutorial's own steps, a reply invitation, Rod's closing and a pointer to this week's Rasa guide. No outside reading, because none was admitted and none was padded. 497 words (budget 490 to 655).
- **Checks, all on one hash set** (markdown 33abe8ff, HTML 6257a532, text 89349bce): dt-proofreader PASS (copy and source), profrod-ops parity PASS, ProfRod link closure; Kit rendering, rights and the operator's reuse and first-person confirmation remain at preview.
- **Kit draft:** sender, template and audience are settled (the stage 6 row). Pending: a Kit connection for the newsroom (zeoconnect's reading: a second pairing into the Kit organisation, approved by an owner, and the allowlist entries for the new device and operations), the council's design and editorial pass, then `create_draft` and `inspect_draft`, never a send. If Kit refuses the template or the empty filter, the exact error is reported and no other value is tried.
- **Target date:** 2026-10-24 18:00Z; fallback 2026-10-25 18:00Z only with a stated reason, which today would be that the newsroom has no Kit connection yet.

**Rasa issue 1 redo (26 October, content from 19 October on).**
- Plan approved by the Architect 00:53Z (lead: the Rasa Community guide on missing audio in a saved voice test, by Rod Rivera; three link-only readings; three link-only briefs; a three-step exercise; a limits note; the discreet profrod.ai line). 1,115 words. The text (r17) passed dt-proofreader's final delta proof at 01:02Z. Pending in the Architect's order: the council's design and editorial pass and profrod-ops' writing and reader pass on the same hash; then the template change (the unused "From Rasa" section removed), the draft update in place (225351837784), and the operator's preview. The send is the operator's alone.
- What this shows for the capability: a fresh-week issue can be written, summarized from saved pages, proofed and rendered within about an hour of the approved plan when the format, the link-only rule and the proof stage already exist. What it also shows is where the hand work is: the assembler (item 1), the receipts (item 12) and the session (item 14).

## 5. Constraints kept

No send without the operator. No paid model run and no new dependency without the normal check; rubric scorers are supplied
by the caller and dt-creator never runs a paid model. Each property keeps its voice. No private source body is read by this
seat. Every kept sentence of an issue traces to a source someone opened; first-person statements in the author's name are
confirmed by the author at preview.

## 6. What each seat is asked to confirm

dt-creator: items 4 and 5 and their times. dt-library: the admission record format for reproduced content (link-only readings need none). dt-proofreader:
item 7, and the stage-4 receipt binding above once item 6 lands. ProfRod and profrod-ops: items 8
and 9 inputs, and the issue-1 theme and date above. dt-fetch: collectable sources for the profrod.ai theme. zeoconnect: the Kit
mapping, items 13 and 14, and review capacity for `inspect_draft`. Architect: scope and coverage for item 7, the owner of the draft-step refusal (item 5; the
contract shape is ruled), and the filing home of this record.
