# Newsroom council checkpoint (zeonewsroom, dt-newsroom-maintainer)

sow: ZEONEWSROOM-SOW-56. Author: seat zeonewsroom (mail id `zeonewsroom`). **Evidence cutoff: 2026-10-24T17:32:50Z** (`date -u`). This is reconnaissance and recommendation. It is not permission to send anything. No newsletter has been sent by this seat, and none can be: the operator alone sends, from the provider's own web app.

Honesty rules used below. "Implemented" means code exists in a repository. "Tested offline" means unit/fake-transport tests pass. "Tested with real services" means a real provider call happened and I hold its receipt. "Deployed" means running in the production environment. "Accepted by Rod" means he said so. Where I do not hold evidence I say "not held" and name who does. Hashes in this report come from `shasum -a 256` output or from the named owner's message; I mark the latter.

---

## 1. The product outcome, plainly

| Question | Answer today | Level |
|---|---|---|
| Can ZEO operate Newsroom through its CLI? | **Partly.** `zeo-newsroom` has real commands (`collection start/status/list/plan`, `sources bind/list`, `publications list/show/schedules`, `desk status/history/submit/review`, `gate check/thread/email/rendered`, `api`, `worker`, `migrate`, `doctor`, `demo`, `local-canary`). Every `desk` and `gate` command prints one JSON line (cli_protocol 1). The newsletter-making steps that matter this week are **not** CLI commands: they are scripts in my evidence folder (issue builders, draft submitters). | implemented + offline tests; not deployed |
| Can Newsroom collect real Gmail through ZEOconnect? | **The code path exists** (`adapters.gmail`, label `Newsletters`, bounded raw-message pages, no direct Gmail client) and is tested offline. **Production start is refused** until Runtime supplies its verifier (AGENTS.md; README). Real Gmail items did reach the org: dt-fetch/dt-library collected 203 messages (95 in the window, cohort 96) by 2026-10-19, but that was their collector, and I never read the bodies. | implemented, offline-tested; real collection by other seats; Newsroom's own production collection **not run** |
| Can it retain and update stories across days? | **Implemented offline** (story/development/revision model; thread-based grouping; append-only editor events). **No real story has been built from real admitted sources**: dt-library had admitted 0 items for newsletters at my last count (2026-10-19) and I have no later count. | implemented, offline-tested |
| Can it prepare a useful, source-backed Rasa edition and Prof Rod edition? | **Rasa:** a real reviewed issue exists (r17, link-only readings, my own wording, every claim traced by dt-proofreader). **Prof Rod:** a real reviewed issue 1 exists (497 words). Both were assembled by **my hand-written scripts**, not by a repository assembler, and neither draws from dt-library items (see section 5). | real artifacts; process not yet productized |
| Can it create the corresponding HubSpot and Kit drafts? | **HubSpot: yes, proven.** An unsent Rasa draft exists (email 225351837784, portal 6711345, created 2026-10-23T23:52:45Z through ZEOconnect after operator approval). **Kit: no draft ever created; the Kit path was dropped on 2026-10-24.** The operator moved profrod.ai to **Loops**. No Loops draft exists yet. | HubSpot: real service, unsent. Loops: tooling ready, not run |
| Can it coordinate authorised sending and reconcile? | **No send path exists in Newsroom, by design.** ZEOconnect's connectors do not expose scheduling or sending for these operations (tested at three layers by zeoconnect). `issue_reconcile.py` exists and is tested offline. Real send reconciliation has never run. | not implemented as a product; sending stays the operator's act |
| What am I doing now, and what does it unlock? | Waiting on external inputs while the Loops draft is staged: see section 7. Concretely I am (a) holding the Loops upload until the 1200x750 WebP panels pass the council's visual check, (b) waiting for dt-library to ingest the three sources the operator says issue 1 must cite, (c) waiting for the operator's Loops key/connection and a Supabase-filled list. The unlock is an **unsent profrod.ai issue 1 in Loops for the operator's review**. | |

## 2. Mandate, agreements, and what has been refined

Mandate as given (operator): Newsroom belongs to org-zeroemployeeorg; Rasa newsletters serve AI teams and use HubSpot; Prof Rod newsletters serve frontier-lab candidates; collection of permitted sources, story memory, editorial judgment, distinctive authored newsletters; production integrations only through ZEOconnect with Zeocore primitives; CLI-operable by agents.

**Refinements and supersessions since** (all via the Architect, from operator rulings, 2026-10-18 to 2026-10-24; message ids in my mailbox, not reproduced here):
- **Prof Rod platform: Kit replaced by Loops** (operator, 2026-10-24). The Kit draft path is dropped. Issue 1 is a Loops email in LMX plus a web twin page.
- **One reader database per property; Supabase is the single source of truth** (operator, ~16:40Z today). Kit contacts go into profrod.ai's Supabase first; the Loops list is filled only from sendable Supabase rows. Active Kit subscribers import as confirmed. Many addresses per person, linked only by proof. Replaces the earlier "operator imports a Kit export into Loops himself".
- **Authorship:** newsletters are authored by Rod Rivera.
- **Prof Rod newsletters use individual comic panels from dt-animationstudio (DuckTyper engine)**; four panels (hero, idea, reads, exercise) for issue 1; operator ruled today **1200x750, 16:10, WebP**, well under 400 KB each; draft waits for them, no fallback art. **This conflicts with the mandate line "DuckTyper is not on the newsletter critical path":** for Prof Rod issue 1 it now is. Resolution owner: the operator/Architect. I treat the later ruling as controlling.
- **Sources must come from dt-library** (operator refused an exception, ~15:55Z). Issue 1 cites dt-library item ids; the existing path cannot admit public HTML yet (dt-library, 16:22Z).
- **Link-only readings and briefs** (name, link, 1-2 sentences in our words; no quote, image, embed or date) need no admission (Architect, 2026-10-24T00:50Z). Superseded for Prof Rod issue 1 by the previous bullet; still in force for Rasa.
- **Sending:** operator only, from the provider UI. Standing since the start.
- **PRs:** a PR arrives only when the full gate has passed on the exact head; no early drafts (operator ruling ~15:55Z, replaces the Architect's 14:28Z line). My standing operator instruction "No code pushes, no merges, nothing destructive" is still in force; the Architect is asking the operator whether it lifts for two small PRs.

**Remit and holds.** Active SOW: ZEONEWSROOM-SOW-56 (lead). Seat roles: maintainer of `rodriveracom/zeonewsroom`; contributor to `rodriveracom/zeoconnect`; the Architect signs, zeomerger merges, I never merge. Holds and exactly what each prevents:
| Hold | Prevents |
|---|---|
| Operator: no code pushes | pushing my finished route-helper fix (gate green, bundled locally); also WIP backup pushes |
| Operator: only he sends | any send or schedule by me; the connector cannot do either |
| My upload hold on the panels | any Loops write of images until the council verdict on exact hashes |
| dt-library ingestion | citing sources for Prof Rod issue 1 |
| Production startup refusal (README) | Newsroom's own production collection/worker until Runtime supplies its verifier |

## 3. Workflow and where it breaks

| Stage | Actual capability / status | Latest execution evidence | Gap | Owner / next |
|---|---|---|---|---|
| Gmail collection | Code + enrollment model; production start refused pending Runtime verifier. Other seats collected real mail. | dt-fetch: 203 fetched (95 in window), cohort 96 (reported 2026-10-19; I hold counts only) | Newsroom's own collector never ran for real | Runtime (verifier); dt-fetch continues collecting |
| Immutable source storage | Relational byte retention in `EvidenceCorpus` (offline); dt-library holds real bytes | offline tests | Supabase Storage adapter not built (stated in runbook) | zeonewsroom, Runtime |
| Extraction/conversion | `newsletter_prepare` (MIME body choice, html5lib, process-isolated) **merged #70 (2026-10-21)** | dt-library reported converted 4 audited (1 gate pass pending privacy, 3 hidden_max_size), 199 not attempted | conversion failures on real bodies are dt-library's to run; size cap and privacy hold | dt-library (runs my code in its containment) |
| Source qualification / admission | Admission lives in dt-library, rights in `newsletter_rights` (merged #73, #74) | admitted 0 items (2026-10-19) | no admitted items; public-HTML path missing (16:22Z) | dt-library, Architect |
| Story grouping and updates | Thread-based development grouping, append-only revisions (offline) | tests | never run on real admitted items | zeonewsroom after admission |
| Publication-specific selection | Personas registry **merged #75** (rasa-community populated; profrod-site and zeo-site empty); exclusions receiver **#72 open** (parked) | tests | profrod persona empty; exclusions not merged | profrod-ops (persona); zeonewsroom (#72) |
| Composition | **Hand scripts** (build_r17.py; build_lmx.py with 13 negative guard tests). No repo assembler yet | Rasa r17 request 195f9693...; Prof Rod LMX d3bdfe24... | assembler `scripts/newsletter_issue.py` not written | zeonewsroom |
| Editorial review | dt-proofreader proofs; council design pass; profrod-ops voice pass | Prof Rod LMX rev3 delta PASS (dt-proofreader 04:41Z); Rasa r17 final delta PASS; council design pass on LMX before upload PASS | panels not yet accepted; Rasa r17 awaits profrod-ops writing pass | dt-proofreader, council, profrod-ops |
| Provider draft | HubSpot create/update/read/template publish proven; Loops caller written, **never run live** | HubSpot draft 225351837784 created 2026-10-23T23:52:45Z; ZEOconnect 0.1.70 (with Loops) live 15:36Z today | Loops key/connection/rows by operator; no body readback op for HubSpot (inspect_draft PR not started) | operator; zeonewsroom (inspect_draft); zeoconnect |
| Authorised sending | none by design | n/a | n/a | operator |
| Receipts and editorial memory | `issue_ledger`, `issue_anchor`, `issue_reconcile`, editor events (offline) | tests; sample dry run 2026-10-18 (fake transport) | never exercised with a real send | zeonewsroom, Runtime |

```mermaid
flowchart LR
  G[Gmail collection<br/>dt-fetch real; Newsroom blocked on Runtime verifier] --> S[Immutable storage<br/>dt-library real]
  S --> C[Conversion<br/>#70 merged]
  C --> Q[Admission dt-library<br/>0 admitted; public HTML path missing]
  Q -.blocked.-> ST[Story memory<br/>offline only]
  ST -.blocked.-> SEL[Selection personas #75]
  SEL --> COMP[Composition<br/>hand scripts]
  COMP --> REV[Review<br/>proofreader, council]
  REV --> DR[Provider draft<br/>HubSpot real unsent; Loops not run]
  DR -.operator only.-> SEND[Send]
  SEND -.never run.-> MEM[Receipts and memory]
  subgraph proposed
    ASM[Issue assembler script]
    IDR[inspect_draft readback op]
  end
  ASM -.proposed.-> COMP
  IDR -.proposed.-> REV
```

**Latest real run.** Scope: Gmail label `Newsletters`, by dt-fetch/dt-library, reported 2026-10-19: fetched 203 (95 in the window), cohort 96 (unique messages; retries not counted), converted 4 audited of which 1 gate-passed pending a privacy check and 3 hidden by the maximum size, 199 not attempted, admitted 0, story rows 0, used in drafts 0. Losses: 107 outside the cohort window, the rest not attempted for lack of conversion run time, and all blocked at admission. These are cumulative for that one run; I do not hold a later run. Newsroom's issues since then draw from first-party articles and link-only readings, not from this pool.

## 4. Collection, conversion and memory

- **Gmail enrollment/scope:** one Gmail connection through ZEOconnect, one configured label `Newsletters` resolved to its ID, no fallback to INBOX (runbook). Backfill versus incremental versus resume is chosen by `collection plan`. Runs are immutable and resumable; checkpoints are per source with cursor and failure recorded (`collection status`).
- **Provenance:** exact MIME bytes retained in scoped immutable artifacts; extracted text is separate editorial text. A source is evidence only after admission (dt-library) and rights (`newsletter_rights`: per-publisher, quote-only by default, HOLD on unknown, item flags no-redistribution/no-quotation/rights-unknown). An editor must record `CLAIM_VERIFIED` for a claim; capture confidence never verifies.
- **Stories:** development when items share a provider thread; story continues only when a new item shares one; corrections are append-only events that revoke or hold dependent plans. Persistence target is Supabase (Postgres + Storage); I hold no deployment or migration evidence for production and no recovery drill beyond offline tests and `docs/runbooks/recovery.md`.
- **Conversion issues:** html5lib process isolation done (#70). Stylesheet and Pandoc issues named in the request are dt-library's conversion path; I do not hold their current status.
- **Other sources:** web and social sources are proposed only (the filed capability proposal). Link-only X-post cards are possible without admission; none exists.
- No credentials, mailbox contents or subscriber data appear here.

## 5. Editorial product

**Rasa (HubSpot, AI teams).** Voice: Rasa's own, practical, no hype; persona registry entry `rasa-community`. Structure (template v3 published 2026-10-23T23:52:04Z): hero, lead article, readings, a limits section, an exercise, briefs, one call to action, footer. Issue 1 redo (Monday 26 Oct, content from 19 Oct): lead = Rasa guide "Check for missing audio in a saved Rasa voice test"; 3 link-only readings; 3 briefs; no "From Rasa" section. Best artifact: request `update-v3-draft-r17.json` sha256 195f9693245792dbd09b1279b52a16f3339bb6757c4562a4386d93180bdfa605 and render `rebrand-v3/preview-final/r17-desktop.html`, under `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/rebrand-v3/` (1,115 words). The existing unsent HubSpot draft 225351837784 holds the older r11 content; r17 is applied by updating that draft after a template upload and publish.

**Prof Rod (Loops, frontier-lab candidates).** Voice: tech-neutral, author Rod Rivera. Issue 1 "The check decides what gets paid" (497 words; preheader "A loose check pays for guessing. Break yours before a policy does."). Sources: two profrod.ai articles (committed in `rodriveracom/profrod-site` at 71633b3a..., pins from ProfRod) and one Rasa guide link. Artifacts under `profrod-issue1/`: text `issue1.md` 33abe8ff8a8cb18a4c937815cf5cac4877489d4bf70fda4ad5884a5191d8d6da; email `issue1.lmx` d3bdfe24c4fac401e4104777434a1b9cbf06747f92065a9b9d5a9dedbf3eed44; web twin `issue1.web.json` abf7fa88ede4a02bfd9d02e62eadb6bd85e278450b6c13313e010daddb86cb8d. Panels: four 1200x750 WebP candidates (hero 40,678 B, idea 55,944 B, reads 46,046 B, exercise 46,954 B) received 17:27Z, with the council's visual check pending. No Prof Rod draft exists in any provider yet.

**How the system supports quality** (what is real): every sentence traced by dt-proofreader; link-only items carry no reproduced text; rights table; exact-byte binding of each draft to its request hash; council design pass on exact bytes; promotional copy (call to action, footer, cross-promotion) is separate from evidence sections. **What is not real yet:** continuity between editions (only one issue per property exists), automatic incorporation of Rod's corrections (done by hand through the Architect), and any admitted-source-driven selection.

**What still makes output generic or machine-like (candid):**
1. Issues are authored by me and reviewed by agents; no Rod-written corrections loop is in place. Fix: a short "Rod's notes" intake before each draft, recorded as editor events.
2. No admitted sources: every claim leans on first-party pieces and link-only readings, so the Rasa edition has little original reporting. Fix: dt-library admission, then story-driven selection.
3. Sameness risk across issues: one template, one structure; no repeat/continuity check. Fix: the assembler's length budgets plus a "previous coverage" check against issue ledger.
4. Automated checks (linter, gate, parity) establish structure and consistency, not quality. Editorial judgment comes from dt-proofreader, profrod-ops and the council, and from Rod; nothing automated scores "interesting".
5. Image fidelity is a judgment call: the 64-colour and WebP exports shift colours; palette fidelity rests on the council.

## 6. Agent operation and delivery readiness

**CLI that exists** (verified today by `--help` only; I did not execute them against services): `zeo-newsroom doctor --json`, `collection plan|start|status|list`, `sources bind|list`, `publications list|show|schedules`, `desk status|history|submit|review`, `gate check|thread|email|rendered|help`, `demo`, `local-canary`, `api`, `worker`, `migrate`, `openapi-export`. `gate` and `desk` print one JSON result line per command with stable exit codes; `collection start` explains exactly what blocks it. **Proposed, not built:** `issue plan|assemble|check|draft`, `draft inspect`, `audience check`.

**Scripts doing the real work (outside the repo CLI):** HubSpot: `hubspot_issue_draft.py` + `hubspot_issue_transport.py` (in repo, tested offline, route to ZEOconnect) and evidence scripts for template upload/publish and draft create/update. Loops: `loops_ops.py`, `loops_step.sh` (evidence only; prepared against the signed ZEOconnect head, never run live). Resumability: one write per call with a stable idempotency key; zeoconnect confirmed (16:22Z) that a lapsed approval on the same key and request is replaced with a fresh 30-minute window and a consumed one replays its result.

**Approval binding:** every provider write is its own ZEOconnect approval (30-minute window) showing the exact request digest; the draft request is bound to the issue's rendered bytes; the Loops LMX is pinned by sha256 in the caller.

**HubSpot (proved):** template publish and draft create (real, approved by the operator); structure readback; destination: portal 6711345. Not proved: body text readback (no op), sending authority, delivery status, uncertain-outcome reconciliation. **Loops (not yet proved):** connector live (ZEOconnect 0.1.70, `loops.newsletter.*`: create_campaign, update_email_message, update_campaign_audience, create_upload, complete_upload; reads: inspect_account, get_campaign, get_email_message, list_themes, list_mailing_lists). No send or schedule operation exists. **Kit:** retired for this seat.

**Duplicate-send prevention:** there is no send path in Newsroom or in the approved connectors, so a duplicate send by us cannot occur; duplicate draft creation is prevented by idempotency keys (retired keys are never reused). The operator-sent step has no machine check beyond the operator.

**Responsibilities as agreed:** Newsroom: sources, story memory, editorial composition, issue preparation. Creator (zeocreator 0.5.4): contracts, rubric (PR #40 waiting an operator hand-merge, per my last report). Zeocore: transport and models (Newsroom pinned at 0.11.0; my submit scripts use 0.28.0 in an isolated environment because the pins conflict). ZEOconnect: all provider access and approvals. Runtime: scheduling, authority, the production verifier (missing).
**Mismatches/obsolete:** zeocore pin conflict (0.11.0 vs 0.28.0); Kit connector references obsolete for this seat; the mandate line on DuckTyper (section 2); HubSpot `EmailDraft` shape lags what ZEOconnect serves (earlier incident, fixed by revision discipline).

## 7. Engineering and coordination state

Source `rodriveracom/zeonewsroom`: origin/main `4a95fd0f7df1a6848516d3bfee6cca89890c36ef`. Local branch `zeonewsroom/route-helper-refresh-20261024` HEAD `71f805ff6bce6a8157007f17e0b877215584ce45` (two commits, **not pushed**): the route helper refreshes once on a first 401 and stops if the refresh or retry 401s. Full `make verify` on ENG-UK at that exact head: EXIT 0, DIRTY 0, log `/Users/rodbot/zeo/gate-route-helper-20261024T144919Z.log` sha256 43eee65fc31ff011d9e068463dad3091ae7f398a682322e7438134baacbbcb5c (a first run failed one test that encoded the old one-request behaviour; fixed, then green). Bundle on ZeoWork sha256 ffd90def202caccfdb00e421f747e48793aa6575ce870347ad43f0d761d96de9. Deployed revision of Newsroom: **none known; production startup is refused**. Pins: zeocreator==0.5.4, zeocore[http]==0.11.0. Open PRs: zeonewsroom #72 (exclusions, open since 2026-10-19, parked). Unexecuted: any live Loops call; any live Gmail collection by Newsroom; mutation run on the helper change; the `inspect_draft` PR is not started. Difference local versus admitted environment: the gate ran on ENG-UK's internal disk, not through Runtime placement (permitted by the Architect's own-lane ruling).

| Blocker | User-visible consequence | Owner | Exact request | Latest response/date | Work possible meanwhile | Unblock condition |
|---|---|---|---|---|---|---|
| Loops key, connection, ten operation rows, list | no Prof Rod draft | operator | store key; connect in profrodai; tick rows on application with device `newsroom-profrodai` | Architect 15:41Z asked app name; I answered 15:43Z (device name; application name unknown to me) | prepare uploads and request keys | rows ticked |
| Landscape panels accepted | no images in the email | DuckTyper, council | 1200x750 WebP files with receiving | candidates received 17:27Z; routed to council 17:3xZ; alt text typo (`for39`) sent to DuckTyper | rebuild LMX around Loops-hosted URLs once uploaded | council PASS on the exact hashes |
| dt-library ingestion of 3 sources | issue 1 cannot cite library ids | dt-library, Architect | ingest two profrod.ai articles + one Rasa guide | 16:22Z: cannot admit public HTML; no ids, no ETA | write citation block | item ids assigned |
| Supabase-filled Loops list | no audience | profrod, zeoconnect, zeointegrations | import/export design, Kit list access | profrod design 17:05Z; accepted my four receiving needs 17:19Z; review-ready source conditional 18:15Z | set audience once list id read | list exists with count equality |
| Production verifier (Runtime) | no Newsroom-run collection | Runtime | supply verifier | not re-asked today | offline work | verifier supplied |
| Push permission | finished helper PR not visible | operator via Architect | confirm lift for two small PRs | Architect 14:43Z: asking him | local prep | operator answer |
| Rasa r17 writing pass | Rasa redo not reviewable | profrod-ops | writing pass then council packet | pending | template upload prep | pass given |

Distinguishing: requests above are **sent**; commitments I hold from peers are only dt-library's coordination and profrod's accepted receiving; **delivered capabilities** are ZEOconnect 0.1.70 with Loops, the WebP candidates (as candidates), and the proofreader's LMX rev3 PASS. **Messaging caveat:** my mailbox tool reported "unavailable; mail status unknown" at times today and printed quota lines instead of receipts; I confirmed delivery of some messages by finding them in the mailbox store, and I do not claim receipt for the others.
**Work continued that no longer serves the newsletter priority:** none identified; the route-helper fix and the capability proposal serve it indirectly. The Kit-era scripts (`kit-issue1/`) are obsolete and idle.

## 8. Recommended sequence

1. **Real reviewable Prof Rod issue 1 (unsent, in Loops).** Deliverable: draft in Loops with the council-passed WebP panels, ids cited from dt-library, audience from Supabase. Owner: me, with operator, DuckTyper, dt-library, profrod. Acceptance: Loops preview and readback match LMX d3bdfe24 plus panels; dt-proofreader and council receive the uploaded body; operator reviews. Now: stage; external: key and rows, panels, ingestion, list. After the last prerequisite about 90 minutes of approvals (eleven separate approvals in three rounds).
2. **Real reviewable Rasa issue.** Deliverable: r17 in HubSpot draft 225351837784, unsent. Owner: me, profrod-ops, council. Acceptance: HubSpot readback, preview to the Architect. Needs: profrod-ops pass; template upload and publish approvals.
3. **Correct provider drafts**: as 1 and 2. Add `inspect_draft` (zeoconnect PR) so the stored body can be proofread. Owner: me.
4. **Reliable recurring operation:** (a) issue assembler script in the repo with length budgets and golden render tests; (b) personas for profrod-site; (c) dt-library admission feeding story selection; (d) Runtime verifier and scheduling through ZEO Runtime; (e) real send reconciliation designed with ZEOconnect, operator sends.
**Recommend deferring or stopping:** exclusions PR #72 until the assembler needs it; further Kit-path work; any new renderer or engine work not on the issue 1 path; the zeocore pin bump until a dependency check is agreed.

**Decisions needed (recommendation; consequence of delay):**
1. *Lift "no code pushes" for the two small PRs (route helper, inspect_draft).* Recommend yes, with the full gate recorded on the exact head. Delay: fixes stay invisible; the 401 stall can recur.
2. *Confirm DuckTyper panels are on the Prof Rod critical path despite the mandate line.* Recommend yes (the operator's later ruling). Delay: ambiguity about whether issue 1 can ship without panels.
3. *Whether Prof Rod issue 1 may cite first-party commits while dt-library ingests,* or must wait for library ids. Recommend wait as the operator ruled, but fund the ingestion contribution now (finite receiving change). Delay: every Prof Rod issue stalls at admission.
4. *WebP in the email body versus an email-only JPEG copy.* Recommend WebP now, JPEG copy only if the preview test shows a client problem (Outlook for Windows desktop is the known risk). Delay: only affects preview readiness.
5. *Assign the Runtime verifier.* Recommend naming an owner and date. Delay: Newsroom stays offline-only for collection and stories.

---
Evidence index (private path, no secrets): `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/` : `profrod-issue1/` (including `ISSUE1-EXECUTION-PLAN.md`), `rebrand-v3/`, `rasa-issue1-fresh/`, `newsletter-capability-proposal/` (filed by zeo-ledger at records/zeo-ledger commit fee6de38), `dry-run/`, `route-helper-refresh-20261024.bundle`.
