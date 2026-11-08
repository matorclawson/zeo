**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# CONFLICT TRIAGE: the 19 decision conflicts, ranked by impact (v1)

**Why:** the operator's directive of about 14:20 UTC (stabilization/DECISION-stabilization-directives-v2-2026-10-18.md, item 4): "Triage the 19 conflicts by impact: deployment, authentication, teaching and review authority first. Block only the affected action." The conflicts are C1 to C19 of stabilization/decision-register-gaps-v1.md. Their memory-side sources are now persisted in stabilization/DECISIONS-FROM-MEMORY-v1-2026-10-18.md. This file must be filed in the org by zeo-ledger the same day (records-in-org, DECISION-operator-priorities-and-backup-v1, addendum 14:14Z).

**Path shorthand:** `threads/` = `/Volumes/ZeoWork/zeo-evidence/architect/threads/`; `memory/` = `/Users/rodbot/.claude/projects/-Users-rodbot-code-zeroemployeeorg-org/memory/`.

**How to read each row:**
- **Blocks:** the ONE action that must wait until the conflict is settled. Everything else proceeds.
- **Resolution basis:** which record is newer or more specific, with the operator's own words where they exist.
- **Needs operator?** "No" means the resolution follows directly from a later dated operator decision (or from a record that is the Architect's own and is overridden by his words). "Yes" means the resolution is the Architect's reading; it goes to him as one line on his page, batched, with the recommendation.
- Nothing here edits any source file. Each "fix" is an append (a dated marker or a new revision) for the named owner; zeo-ledger files it.

## Ranking at a glance

| Rank | Id | Impact class | Blocks (narrowly) | Needs operator? | Owner |
|---|---|---|---|---|---|
| 1 | C17 | Deployment | each zeoconnect rollout step that depends on the database, until the compatibility proof | Yes, for the standing rule only | zeoconnect-ops |
| 2 | C12 | Teaching, content approval | freezing a class deck without his recorded contact-sheet look | Yes, one line; do not hold the freeze for it | Architect; zbs; profrod-ops |
| 3 | C2 | Authentication | claiming "any Google account" (audit A3) or any public rollout | No | zeoconnect; Architect (brief) |
| 4 | C9 | Merge authority, teaching | putting any PR outside three named classes on his page | No (one-line acknowledgement) | Architect; zeomerger |
| 5 | C13 | Deployment (operator acts) | posting a paste for an act that has, or should have, a product verb | Yes, one line | Architect |
| 6 | C7 | Review and CI authority, teaching | nothing now (authorized 14:20Z); only an unreviewed RasaHQ workflow cut | No | rasa; council |
| 7 | C1 | Authentication | nothing now; any Google Cloud step on his page stays refused | No | Architect |
| 8 | C8 | Review and CI authority | nothing now; a runner-signed receipt is not yet required | No | zeo-rt-sched; pomar |
| 9 | C6 | Identity | **RESOLVED** | No | zeoconnect (done) |
| 10 | C3 | Newsletter delivery (priority 1) | sending any issue without a proof report; fixing a new issue-2 date | Yes, for the waiver and the dates | zeonewsroom |
| 11 | C4 | Newsletter ownership | zeoconnect or zeocore building collection or conversion under the 10-13 owner table | No | Architect (amendment note) |
| 12 | C19 | Newsletter ownership | fetch or scrape code inside zeonewsroom | No | Architect; zeofetch |
| 13 | C5 | Newsletter design | coding any of the four contracts before zeocore agrees | No | Architect (header pointer) |
| 14 | C11 | Privacy must-NOT (runtime) | any observer code that reads session transcripts | No | Architect; zeo-rt |
| 15 | C10 | Runtime coordination | the dispatcher's idle branch for long-lived seats | Yes, one line | zeo-rt; Architect |
| 16 | C15 | Code home | any PR adding the shared publication core to zeocreator | No | Architect; zeroemployee-site |
| 17 | C18 | Records wording | nothing | Only if the phrase is his | Architect |
| 18 | C14 | Naming | nothing | No | Architect |
| 19 | C16 | Record hygiene | nothing | No | zeo-ledger, at the Architect's request |

---

## Group 1: deployment, authentication and identity, teaching, review and merge authority

### 1. C17: production migrations per release versus no manual deploys
- **Impact class:** deployment. It sits on milestone M1 of the newsletter (priority 1), because the zeoconnect release that serves `/connections/new/google` needs the partly migrated production database (audit finding 3 and 4).
- **Blocks:** every zeoconnect rollout step that depends on the database schema (CONSUMER-LOAD, the registry check, env v5, the switch), until the compatibility of the deployed app with the partly migrated database is proven. Nothing else: work on zeofetch, dt-library and the masterclass goes on.
- **Proposed resolution:**
  - For THIS release: follow directives v2 item 6 exactly. A production-equivalent non-superuser test proves compatibility (/healthz is not evidence), the already applied migrations are accounted for, the migration history stays accurate, and a recovery path exists before any dependent step. The finding, the repair evidence and the deployment state are reported separately.
  - As the standing rule (proposed): a schema migration is part of the service's CD pipeline. It runs on merge, after an automatic recovery point (Supabase's own backup where one exists, or the nightly encrypted dump to the Hetzner Storage Box) and the same non-superuser compatibility test, with rollback. The operator's only part is the one-time setup. A migration that cannot be made safe this way becomes a council-reviewed exception, not a per-release habit.
- **Basis:** directives v2 item 6 (the operator, about 14:20 UTC, the newest and most specific word on this release); operator-no-manual-deploys, the operator on 2026-10-17: "i don't want to be manually deploying myself, we want a CI where every time something lands on main, it is deployed"; operator-time-most-precious (2026-10-12): "My time is the most precious thing in this organization."; the Storage Box decision of 13:50 UTC ("we should then use it to back up all our supabase databases there").
- **Needs operator?** No for this release (item 6 governs it). Yes for the standing rule, because nothing he said decides whether a future migration may run without him.
- **Owner:** zeoconnect-ops (the compatibility proof, the repair, the recovery point); zeoconnect (the CD design, council R1 to R8); the council reviews; the Architect records the standing rule once he answers.

### 2. C12: every last pass by a human, versus auto-approval and delegated class review
- **Impact class:** teaching (ITAM Mon 19 and Tue 20 at 13:00 UTC; the Rasa masterclass Thu 22 at 13:30 UTC) and content-approval authority.
- **Blocks:** only the FREEZE of a class deck (and the masterclass content freeze, Wed 12:00 UTC) without the operator's recorded contact-sheet look. Building, fixing M1 to M3 and T1 to T4, the writing gate and the layout gate all proceed.
- **Proposed resolution:**
  - Publishing, sending and airing always need a human's last pass. That is REQUIREMENT-human-final-touch-v2.
  - For classes, the human pass is his contact-sheet look plus the rendered notebook: a short look, not a review job. He is also the presenter. The Architect reads the final text as his delegate (stabilization/ARCHITECT-READ-itam-1019-1020-v1 is that read), but an AI read never counts as the human pass.
  - zeonewsroom's auto-approval (10-11) covers gate results only, never the final pass.
  - "Don't send it to him for review" (10-13, 02:45 UTC) survives only as "don't make it a review job".
- **Basis:** the newer records outrank 10-13 02:45 UTC ("i won't look it over, you have to handle that"): the human-final-touch v2 requirement the same day at about 19:00 UTC ("the last pass for our content must be made by a human"), and the class quality gates of 10-15, after he said during the live class "I feel ashamed of showing any of this, and you have to find a permanent fix". spar-B's acceptance already lists "the operator has looked at the contact sheets".
- **Needs operator?** Yes, one line ("for classes, your contact-sheet look is the human final pass: yes or no"). It should not hold Monday's freeze, because the contact-sheet look is already in the plan either way.
- **Owner:** the Architect (record and the one line); zbs (contact sheet, layout gate); profrod-ops (writing gate); dt-proofreader (read-aloud).

### 3. C2: "any Google account" versus Google's own limits
- **Impact class:** authentication (the Gmail connection, newsletter M1).
- **Blocks:** claiming acceptance A3 ("an @gmail.com account that is not a test user connects") and any public rollout or paid verification. It does NOT block connecting his designated accounts in Testing mode (rod@aip.engineer is a listed test user).
- **Proposed resolution:**
  - Settled by his later word: continue with his designated accounts. The public rollout and a paid security assessment are separate decisions, each with evidence, cost and a recommendation. zeoconnect owes the factual brief he asked for (Testing versus production, unverified versus verified, user limits and warnings, refresh-token behaviour, any exception, verification and assessment for our real data flow), without assuming that publishing renews tokens.
  - Two follow-ups:
    - In Testing mode the refresh token expires 7 days after consent. The reconnect card (audit finding 10, planned by 2026-10-23) must land before the first expiry of the production connection, or the weekly newsletter loses its source silently.
    - Report 01, section 8, item 3 frames the choice as "unverified, up to 100 users ... versus paying". He has since rejected that framing (his words: Not framed as "100 users versus paying".), so withdraw item 3 in the next brief.
- **Basis:** directives v2 item 7 (the operator, about 14:20 UTC): "Continue with his designated accounts. Public rollout or a paid assessment is decided separately, with evidence, cost and a recommendation"; "Do not assume publishing renews tokens." This is newer than the audit (14:28 file time, findings 8 and 9) and the report.
- **Needs operator?** No for the current action. The later rollout decision is his, on the brief.
- **Owner:** zeoconnect (the brief, the reconnect card); zeoconnect-integrations (the typed expiry mapping); the Architect (puts the brief on his page).

### 4. C9: "the operator merges nothing" versus a growing list of hand merges
- **Impact class:** merge authority. It also touches teaching: the masterclass's RasaHQ #110 and #111 wait on his hand merge (spar-B open concern).
- **Blocks:** putting any PR on his page outside the three permitted classes below.
- **Proposed resolution:** one exceptions line, filed as a single record:
  - (a) RasaHQ PRs, with the council's approval as a comment at the exact head;
  - (b) workflow-file PRs that zeomerger cannot merge, as ONE batch;
  - (c) a one-off he chooses himself (for example zeocore #141 on 10-18).
  - Everything else merges through zeomerger only.
  - Separately, a proposal to zeomerger's owner, stated as the exact permission change and who authorizes it, never a bypass: a reviewed path for workflow files, so that class (b) can shrink.
- **Basis:**
  - "i don't do pr merges anymore" (2026-10-12 21:15 UTC);
  - "for everything under rasahq, we will need to have the approval of the council as a comment, but the pr merges will need to be manual" (2026-10-13 19:30 UTC);
  - the workflow-file batch in DECISION-full-gate-before-pr-smoke-in-pr-v1 and DECISION-local-ci-on-pomar-actions-minimal-v1 (both 2026-10-18), with the scoped workflow edits authorized in directives v2 item 5;
  - the mandate's rule that missing permissions are reported as the exact change.
- **Needs operator?** No. Each class has a dated operator source; the list only puts them in one place. A one-line acknowledgement on his page is enough.
- **Owner:** the Architect (the record); zeomerger (the workflow-file proposal); the council (reviews it).

### 5. C13: one-paste heredocs, no scripts, buttons, click by click, at most 3 steps
- **Impact class:** deployment, in the form of the operator acts. Today's zeoconnect rollout (the v8 recovery point, CONSUMER-LOAD, env v5) puts acts on his page.
- **Blocks:** posting a paste for an act that has a product verb or button, or should have one under an app's active update SOW.
- **Proposed resolution:** one precedence order, filed as a single record:
  1. A product verb or a UI button.
  2. If none exists yet: ONE reviewed, sha-pinned, self-undoing paste with one result line. It goes out only when that app's update SOW is already active, and is named as its last packet.
  3. On his page: at most about 3 plain steps, each ending "send me the last line".
  - "Every step is click by click" (10-13) is retired.
- **Basis:** later words override earlier ones:
  - 10-15: "these adhoc scripts to update things are totally inappropiate ... this should be as simple as zeo update";
  - 10-16: "this must be a UI experience within zeoconnect";
  - 10-18, about 02:50 BST: "why do we keep running adhoc weird scripts like this";
  - these outrank 10-13 03:35 UTC ("a single heredoc that i copy paste and handles verything");
  - 10-14, "just update your todo and make it simple", outranks 10-13's click-by-click page rule.
- **Needs operator?** Yes, one line, because the order is the Architect's synthesis, although each part is his.
- **Owner:** the Architect.

### 6. C7: GitHub Actions on RasaHQ
- **Impact class:** review and CI authority. It touches teaching through RasaHQ/rasa-community-resources #110 (the touched-only check), which the masterclass work waits on.
- **Blocks:** nothing now. The only thing still refused is cutting a RasaHQ workflow without the council's workflow-only review.
- **Proposed resolution:** the 10-18 local-CI decision wins: Actions only on public repos, at most one smoke job, with no PR CI in Actions on the internal RasaHQ repos. On the open point ("not ours to run"):
  - the operator authorized the scoped workflow edits for the agreed CI cuts at 14:20 UTC;
  - every RasaHQ PR is merged by his own hand (C9 a), so his merge is Rasa's consent in Rasa's org.
  - The 10-12 memory line is now carried as SUPERSEDED in DECISIONS-FROM-MEMORY entry 30. The Architect still marks the memory itself.
- **Basis:** DECISION-local-ci-on-pomar-actions-minimal-v1 (10-18) over the 10-12 rule "GitHub Actions: allowed on RasaHQ's repos, because Rasa pays"; directives v2 item 5: "AUTHORIZED: the scoped workflow edits for the agreed CI changes. This is not blanket permission to remove checks, weaken protections, or bypass platform restrictions."
- **Needs operator?** No.
- **Owner:** the rasa seat (rasa-ci-cut 01 and 02); the council (the workflow-only class); the Architect (memory mark).

### 7. C1: Google client, Internal and console steps versus the web button
- **Impact class:** authentication.
- **Blocks:** nothing now. Any Google Cloud Console step on his page stays refused, as before.
- **Proposed resolution:** already settled in the records:
  - DECISION-gmail-download-critical-path-v2 carries "SUPERSEDED-IN-PART, 13:45Z": the Google-client steps of the 03:45Z and 04:05Z addenda are superseded by the web-button decision, "Do not follow them".
  - Remaining: the 10-12 memory line "Google: we have Workspace, so an Internal app" is still unmarked in memory. DECISIONS-FROM-MEMORY entry 30 now carries it as SUPERSEDED; the Architect marks the memory.
- **Basis:** DECISION-gmail-connect-is-a-web-button-v1 (2026-10-18), the operator: "when I for example connect to a gmail client, I never have to go to console.cloud.google.com".
- **Needs operator?** No.
- **Owner:** the Architect (memory mark).

### 8. C8: who signs the gate receipt, and where it runs
- **Impact class:** review and CI authority.
- **Blocks:** nothing now. Until pomar CI posts `zeo-ci/gate`, the gate is the seat's full local `make verify` before the PR, with its summary in the PR body, plus the council's own run at the head (local-CI decision, item 4).
- **Proposed resolution:** already settled in the records. DECISION-full-gate-before-pr-smoke-in-pr-v1 carries "AMENDED-BY, 13:45Z" pointing at the local-CI decision: the pomar runner on ENG-UK signs the receipt, not the seat. This is consistent with the council's accepted requirement 3 (12:50Z): "The seat key is not an identity boundary on matormini."
- **Basis:** DECISION-local-ci-on-pomar-actions-minimal-v1 (10-18), which states that it amends the full-gate decision.
- **Needs operator?** No.
- **Owner:** zeo-rt-sched and pomar (the runner receipt); the council (sampling).

### 9. C6: identity, OS service users versus the app token: RESOLVED
- **Impact class:** identity.
- **Status: RESOLVED, 2026-10-18 13:41Z.**
- **Evidence:**
  - zeoconnect checked release d9b63b6 and found no OS-user or peer-uid check on the Broker invoke path. Admission is by device token and allowlist, then the grant (app/broker/member.py:1102-1135). Identity is the ZEOconnect app token.
  - Recorded in stabilization/decision-register-gaps-v1.md, row C6.
  - Both 10-11 memories now carry the dated note "Note 2026-10-18: for an app or device, identity is its ZEOconnect token (DECISION-zeoconnect-is-the-identity-gateway-v1, DECISION-newsroom-identity-is-zeoconnect-app-v1). The OS user is defence in depth only. Verified 10-18: the Broker invoke path at d9b63b6 has no OS-user or peer-uid check (app/broker/member.py:1102-1135)": memory/seat-one-front-door-zeo-rt.md and memory/org-identity-apps-owned-by-operator.md.
  - The persisted entries say the same (DECISIONS-FROM-MEMORY entries 2 and 3).
- **Remaining caution:** the code reference is SEAT-REPORTED by zeoconnect; it was not re-read for this triage. The unblock is that zeofetch and zeonewsroom, running as app-token callers under the seat runtime, are not refused for lacking an OS service user. The newsletter's M2 (first download) will demonstrate it.
- **Owner:** zeoconnect (done).

---

## Group 2: newsletter delivery (priority 1, outside the four named classes)

### 10. C3: issue 2 timing and the proof waiver
- **Impact class:** newsletter delivery (priority 1, M4 to M7).
- **Blocks:** sending any issue without a dt-proofreader proof report, and fixing a new issue-2 test or send date. Pipeline work on cleaning, drafting and HubSpot proceeds.
- **Proposed resolution:**
  1. "No issue without Gmail" stands: no issue content from anything but real Gmail sources.
  2. v2's "nobody spends time on issue-2 drafting until the Gmail download delivers" is superseded by the 13:50 UTC priority stack: the links after Gmail are now "on the critical path too, not parked". Building them proceeds in parallel; issue content waits for real RAW.
  3. The proof waiver: by default, issue 2 waits for the proof. This matches the knowledge-base ruling section 3 ("WAITS ... by default") and the Architect's 14:08Z "no waiver by default" (spar-A1). v2 dropped "the 'issue 2 waits or goes labelled' choice"; that wording most likely covers this very waiver. So whether he keeps a personal right to send without the proof, with the visible label, is his call.
  4. The 10-14 dates (test Fri 16, send Mon 19) are stale. Earliest under the standing cadence: the Friday test on 23 Oct and the Monday send on 26 Oct, if M1 to M5 are met.
  - Fix: one dated line in the knowledge-base ruling and in the two 10-14 rulings, pointing at v2 and the priority stack.
- **Basis:**
  - the operator, 2026-10-18 about 03:15 BST: "there can't be an issue at all without the gmail path, stop wasting your time with fantasies and focus on making the gmail download work";
  - the priority stack, about 13:50 UTC: "the rasa newsletter end to end pipeline functioning";
  - the list policy decision of 10-14 21:20: "Rasa Community (HubSpot) goes out on Mondays";
  - the Friday test to him only (RULING-rasa-newsletter-preview-cms-design-friday-test-v1).
- **Needs operator?** Yes, for (3) and for the new dates (his preview, test and send are his acts anyway). (1) and (2) follow directly.
- **Owner:** zeonewsroom (principal A, the end-to-end checklist); the Architect (markers, his line).

### 11. C4: newsletter pipeline owners
- **Impact class:** newsletter ownership.
- **Blocks:** zeoconnect or zeocore building collection or conversion stages under the 10-13 owner table.
- **Proposed resolution:** the 10-17 design and the 10-18 ruling win:
  - zeofetch collects and keeps RAW;
  - dt-library owns cleaning and conversion, calling zeocore's converters;
  - zeonewsroom is editorial only.
  - Fix: an "Amended by" note appended to REQUIREMENT-newsletter-pipeline-v1-2026-10-13.md.
- **Basis:** RULING-knowledge-base-boundaries-v1 (10-18), triggered by the operator about 01:30 BST: "all that sounds like things that need to go into dt-library".
- **Needs operator?** No.
- **Owner:** the Architect (the note); zeo-ledger files it.

### 12. C19: the scout seat's charter
- **Impact class:** newsletter ownership.
- **Blocks:** fetch or scrape code inside zeonewsroom.
- **Proposed resolution:**
  - The 10-17 design wins: the scout is folded into zeofetch, and zeonewsroom never fetches.
  - The 10-14 scraping rules (allowlisted sources, robots and terms, provenance) carry over to zeofetch.
  - Fix: a pointer from both 10-14 seat rulings to the design.
- **Basis:** DESIGN-knowledge-base-and-newsroom-split-v1-2026-10-17.md (status "ACTIVE (the operator approved ...)"), newer than RULING-three-new-codex-seats (10-14) and its v2.
- **Needs operator?** No.
- **Owner:** the Architect (pointers); zeofetch (carries the rules).

### 13. C5: the knowledge-base design versus its ruling
- **Impact class:** newsletter design.
- **Blocks:** coding any of the four contracts (`raw-ref/v1`, `library-item/v1`, `selection/v1`, `proof-report/v1`) before zeocore agrees as owner. Nothing else.
- **Proposed resolution:**
  - The ruling's own "Amends" line already resolves it: newsletter first, dt-library converts, four contracts.
  - Fix: an "Amended by" pointer in the design's header.
- **Basis:** RULING-knowledge-base-boundaries-v1, header: "Amends: DESIGN-knowledge-base-and-newsroom-split-v1-2026-10-17.md"; the operator: "for the newsletter, dt-library and dt-proofreader are essential".
- **Needs operator?** No.
- **Owner:** the Architect (pointer); zeocore (the agreement).

---

## Group 3: runtime, records and naming

### 14. C11: the seat observer reading transcripts
- **Impact class:** a privacy must-NOT in the runtime. Transcripts are message content.
- **Blocks:** any observer code that reads session transcripts, even for metadata.
- **Proposed resolution:**
  - The council's correction wins (SOW-07 A1, 2026-10-16 02:15Z): the observer reads a content-free activity record written by the harness or hook, and its absence is an `observer_gap`.
  - Fix: REQUIREMENT-seat-observer-v2, superseding v1's "transcript activity metadata" line.
- **Basis:** the requirement is the Architect's own; the operator's standing word, 2026-10-09: "you do what the council says and if in doubt, ask the council".
- **Needs operator?** No.
- **Owner:** the Architect (v2); zeo-rt (the observer, #656).

### 15. C10: a seat with an empty queue, offline or BACKLOG SOW
- **Impact class:** runtime coordination.
- **Blocks:** the dispatcher's idle branch for long-lived seats (zeo-rt SOW-658 on #656).
- **Proposed resolution:**
  - A long-lived seat always has a standing BACKLOG SOW, so "queue empty" does not happen and the seat never goes offline for that reason.
  - A seat summoned by the scheduler for recurring work is ephemeral: it does its run, writes its result and handover, and exits. That exit is not "idle".
  - v3's offline path survives only for a seat whose charter names no backlog.
  - Fix: REQUIREMENT-resume-after-mail-v4.
- **Basis:** the operator, 2026-10-16 about 12:06 UTC: "if the seat is idle or without tasks, it assigns it one from the sows, in the case of this seat, if it has nothing to do, it must continue working on rigging". Later the same day, about 17:30 UTC, recurring work goes to ephemeral seats (scheduled-summons-ephemeral-seats, which moves away from "long-lived seats on tmux waiting days to be pinged"). Both are newer than v3 (10-13).
- **Needs operator?** Yes, one line, because joining his two 10-16 statements is the Architect's reading.
- **Owner:** zeo-rt (dispatcher); the Architect (v4).

### 16. C15: where the shared publication core lives
- **Impact class:** code home.
- **Blocks:** any PR that adds the shared publication core or the shared Astro integration to zeocreator (dt-creator).
- **Proposed resolution:**
  - Its home is dt-publication-platform.
  - The 10-14 ruling was "Decided by: the Architect" (at the council's request), so the operator's later words override it directly.
  - Confirm with zeroemployee-site that the "framework-agnostic publication-and-inventory core" of the 10-14 ruling is the same component as the "shared Astro site integration".
  - Then mark RULING-shared-education-core-home-zeocreator-v1 SUPERSEDED with a pointer.
- **Basis:** the operator, 2026-10-16: "it did not make sense to have it in zeocreator, zeocreator is a python repo, this is typescript, and zeocreator is for authoring of content, not for shared website infrastructure."; DECISION-repo-renames-go-v2 (10-17) names dt-publication-platform as the common Astro platform.
- **Needs operator?** No (a fact check with the seat, not a decision).
- **Owner:** the Architect (marker); zeroemployee-site (the identity check).

### 17. C18: "records repos get one PR per seat"
- **Impact class:** records wording.
- **Blocks:** nothing.
- **Proposed resolution:**
  - Keep the sourced rule: one open PR per repository at a time, and one super PR per records repo, built by zeo-ledger from all approved heads, never two open on the same records repo.
  - Drop the unsourced phrase from the register's next revision.
- **Basis:** the operator, 2026-10-11: "i only merge 1 PR per project, if there are more, request that they do a super pr"; 2026-10-10: "in org-zeroemployee we need super prs, i won't merge that manually" (memory/org-records-super-prs-only.md).
- **Needs operator?** Only if "one PR per seat" was his own newer word. No record of it was found.
- **Owner:** the Architect.

### 18. C14: rename timing
- **Impact class:** naming.
- **Blocks:** nothing.
- **Proposed resolution:**
  - 10-17 wins: the renames go now.
  - Fix: append a dated "superseded by DECISION-repo-renames-go-v2-2026-10-17" marker to D3 ("no repo moves yet") in the topology record, as D2 already has.
- **Basis:** DECISION-repo-renames-go-v2-2026-10-17.md, a later operator word ("carry out").
- **Needs operator?** No.
- **Owner:** the Architect.

### 19. C16: Prof Rod guiding star v1 still ACTIVE
- **Impact class:** record hygiene.
- **Blocks:** nothing (v4 is current and carries v1 to v3 forward).
- **Proposed resolution:** append "SUPERSEDED-BY RULING-profrod-guiding-star-v2-idea-lineages-2026-10-14.md" to v1's header line, as was done for v2 and v3.
- **Basis:** v2 states that it supersedes v1.
- **Needs operator?** No.
- **Owner:** zeo-ledger, at the Architect's request.

---

## New conflicts found while persisting the memory (not in C1 to C19)

| Id | Conflict | Impact class | Blocks | Proposed resolution | Needs operator? | Owner |
|---|---|---|---|---|---|---|
| N1 | The Architect reviews and signs, versus the council approves and "no Architect bottleneck". memory/architect-reviews-every-pr.md (10-10: "any PR that is issued by any actor is something that you must review") and the Architect's interim delegate signing (memory/council-register-cutover.md), against council-approves-prs (10-12: "they should be the ones giving the greenlight, not you") and directives v2 item 3 ("Explain what the Architect's signing is ... Move routine signing ... to their proper owners. No Architect bottleneck.") | Review authority (HIGH) | nothing new; every Architect signature should be labelled as an administrative attestation or a substantive approval, naming the real reviewer | "Every PR gets a review" is the council's duty, now shared with zeoreviewer for tier 0, tier 1 and the workflow-cut class. The Architect signs a substantive verdict only (a) as the second voice on zeocouncil's own repo (10-18 00:30 BST) and (b) where the council asks for a second voice. Every other Architect signature is an administrative transcription naming the real reviewer, and moves to the council's own signer. | Yes: directives v2 asked for exactly this explanation | the Architect; zeocouncil |
| N2 | The Broker "Yes, HubSpot only" (10-12 11:20 UTC, memory/operator-time-most-precious.md) versus the Gmail read routes of 10-18 | Authentication (LOW) | nothing | Overtaken by the 10-18 Gmail decisions, which he made himself; mark the memory line | No | the Architect |
| N3 | "never put a request or a decision to the operator" (10-09, memory/zeo-ledger-council-binding.md), and its premise "as long as we don't have all actors seated", versus operator-talks-only-to-architect (10-12), the mandate's section 8 "operator decisions needed" (10-18), and the principals and sparrings approved in directives v2 item 2 | Coordination (MEDIUM) | nothing | The later records win: his decisions come to him batched, through the Architect. Whether the 10-01 binding of the Architect to council suggestions narrows now that principals and sparrings are seated needs his word. | Yes, for the binding's scope | the Architect |
| N4 | Self-permission pastes "give the heredoc text in chat" (memory/operator-one-paste-acts.md, 10-13) versus "Never give him steps only in chat; update the page and send him the link" (memory/operator-org-url-only.md, 10-13 16:55 UTC) | Operator acts (LOW) | nothing | Put the text on his page as a pinned file like any other paste, marked "untested by the Architect: it changes the Architect's own permissions" | Yes, one line | the Architect |

## Deadlines surfaced while persisting (no conflict, but they can ambush)
- **2026-10-26:** the shared rodbot credential that seats use on the forks expires ("a transition that expires 2026-10-26", memory/operator-no-more-prs.md). Its replacement (seat App identity through `zeo pr open`, memory/lint-everything-prs-too.md) has no recorded finish date. Owner: zeo-rt and zeoarchitect.
- **About 7 days after the production Gmail consent:** the Testing-mode refresh token expires (C2). The reconnect card is planned for 2026-10-23. Owner: zeoconnect.
- **The zeocore approval freeze** "until the step 6.1 go-live controller reports PROVED or UNDONE" (memory/council-register-cutover.md): whether it was formally lifted is UNKNOWN; the merger has been live since 2026-10-15. Owner: the Architect, to confirm and mark.
