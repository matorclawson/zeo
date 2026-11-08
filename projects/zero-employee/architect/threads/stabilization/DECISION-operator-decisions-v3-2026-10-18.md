**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Source:** the operator's message to the Architect, about 16:00 UTC. The full text is kept in the Architect's session record. The points below are his decisions, stated as binding.

# DECISION: the operator's decisions v3 (review capacity, migrations in CD, review UIs, library retention, closing decisions)

## 1. Council capacity: complete the split into parallel independent review
**What exists today (the Architect's reconciliation):**
- **zeocouncil** reviews every tier-2 PR and writes approve/changes verdict files. It is the ONLY tier-2 approver today.
- **zeoreviewer** is a second, independent reviewer on a different model. It writes approval verdict files too, but only for tier 0 (records and docs), tier 1 (tests and small follow-ups) and the workflow-cut class.
- **zeo-rt-review** is NOT a reviewer. It builds tooling that pre-computes merge-only delta facts, to reduce review work.
- **The Architect signs** each verdict as an administrative attestation.
- So ordinary product PRs had ONE reviewer. The split was incomplete.

**The arrangement now (operator-authorized):**
- **zeoreviewer** becomes the independent reviewer for ORDINARY product PRs (tier 2 that is not sensitive), in parallel with the council.
- **zeocouncil** keeps the SPECIALIST classes: credentials and custody, database migrations, production operator scripts, security and identity, CI and rulesets, and the council's own repo.
- **Routing:** each PR has exactly ONE review owner, set by path rules (a sensitive path means the council, otherwise zeoreviewer). zeo-rt-review turns the rules into a machine check. Until then, the council routes at intake and logs every routing.
- **Extra review:** only for sensitive or disputed PRs. Repository protections are unchanged.
- **If zeoreviewer's queue grows past 24 hours of waiting,** a second zeoreviewer instance is started (authorized), with the same charter.

## 2. Routine database migrations run inside deployment
- **The CD consumer applies the release's migrations automatically**, after three things:
  1. the production-equivalent non-superuser migration test passes on that exact commit;
  2. a verified recovery point is taken (the Storage Box backup once it exists; until then the same data export v12 uses);
  3. a freshness check.
- **On failure:** the rollout stops, the old app stays serving, and an actionable report is written: the full error, the statement, the migrations applied, and the recovery point.
- **EXCEPTIONS that still need the operator's decision:**
  - intentional data destruction (DROP TABLE or COLUMN, TRUNCATE, DELETE of existing rows, a type change that loses data);
  - changes outside the approved scope of the release;
  - changes to authentication or security roles that widen access;
  - migrations that cannot run inside one transaction.
- **Owners:** zeoconnect-ops (consumer and scripts) and zeoconnect (the migration test, the destructive-statement detector). A new SOW is minted.

## 3. Visual approval of every ZBS class and video, in the app
- **His approval is required; seat checks prepare for it.**
- **The app (zeoapp):** a review item with the contact sheets and preview; the actions Approve this version, Request changes, or Reject with a reason; a compact feedback form proposed by zbs (overall issue, affected slide or scene, requested correction, optional free text).
- **Stored per item:** the artifact version (sha), the decision, the feedback, and the time. The seat retrieves the feedback, addresses each item, and submits a revision.
- **Approval binds to the reviewed version.** Any change requires re-approval, and the diff is shown.
- **Mon 19 and Tue 20:** the current review surface (the contact-sheet links) is used, and his approval is recorded durably by the Architect in the org, naming the exact episode sha. The UI build does not block the classes.
- **Owners:** zeoapp (UI and store) and zbs (the form, retrieval, revision).

## 4. Newsletter editing and approval: a UI with durable records
- **The workflow:** inspect the draft, edit it or give structured feedback, and approve the FINAL version. Use the best existing surface (HubSpot, zeonewsroom or the zeoapp CMS); no new editor unless necessary.
- **Persist:** each draft version, the edits, the feedback and the approval.
- **A direct HubSpot edit** is reconciled into the workflow as that exact version, and the checks run on it. If a check cannot run, the record says precisely what remains unchecked.
- **The approved version must be the version sent.** Any later change voids the approval. Draft approval and permission to send stay separate and explicit.
- **Owners:** zeonewsroom proposes the concrete flow and implements it under ZEONEWSROOM-SOW-56 (amended), with zeoapp for the CMS surface and zeoconnect for the HubSpot read-back of the exact sent version.

## 5. dt-library is a durable content pool: no blanket deletion
- **WITHDRAWN:** the Architect's rulings of 15:3xZ, an enforced 14-day deletion of RAW and of library derivatives, a purge of library content on disconnect, and app-level age encryption. The Architect wrongly called them Google requirements.
- **What Google actually says** (brief, BRIEF-google-oauth-gmail-constraints-v1, with its citations):
  - The ToS bars "creating permanent copies of Google User data", and the FAQ wording is "without explicit consent".
  - The extra security measures for restricted scopes (encryption at rest, HSM-grade key management) are stated as NOT applying "if an app is only used by users within your own organization". Whether that covers our accounts across three Workspaces is an INFERENCE to settle before any public rollout.
  - Tokens are encrypted at rest today (the Broker).
  - The 14-day figure was zeofetch's observation window, NOT a Google rule.
- **Categories, kept separate:**
  1. credentials and tokens: encrypted in the Broker, revoked on disconnect;
  2. temporary processing files: deleted after processing;
  3. source newsletters deliberately ingested into the library: durable;
  4. cleaned library items, provenance and published material: durable.
- **Disconnecting a connector** revokes access and stops fetching. It does NOT delete a content collection; deleting a collection is a separate, explicit action.
- **Compliant design for durable retention:** record the operator's explicit consent, as the account owner, to keep selected Gmail-sourced newsletters in dt-library. That answers the "without explicit consent" condition. Assess the existing storage protections (ZeoWork is unencrypted, with no FileVault) and report the gap with a recommendation. Start no app-level encryption project.
- **Owners:** zeoconnect leads the joint compliance note, with zeofetch and dt-library correcting their sections.

## 6. Close decisions; do not reopen them
- These decisions are recorded once and assigned. New questions come only with new material evidence, or when an action genuinely requires the operator; progress goes into the consolidated report.
- Routine execution is autonomous. His judgment is captured through UI review steps, and decisions and feedback stay available to the acting seats.

## Addendum 16:30Z: decision S, the private repositories in free-plan orgs
The operator, verbatim: "S: archive and move. operator here, if we have not worked on them, they are not relevant, we should just archive them, if we need them, we can bring them back".
- **Scope:** the 26 repositories from RULES-AUDIT-all-repos-v1 that GitHub refuses rules on. None of them is in the council's or zeomerger's repository lists.
- **The packet:** archive-free-private-v1 (script 5a789352), reviewed by the council under C3, and run once by the operator on his iMac.
- **Reversible:** `gh repo unarchive`.
