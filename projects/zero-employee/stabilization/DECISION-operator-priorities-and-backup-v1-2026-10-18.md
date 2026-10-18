**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# DECISION: the operator's priority stack, the Hetzner backup, and no migration study (v1)

## The operator's words, 2026-10-18, about 13:50 UTC
> "yes, we can have a hetzner storage box BX11 for 1TB, we should then use it to back up all our supabase databases there, i'll get one. No on the migration study, we have other priorities that are more urgent, we might need to migrate out at some point, but right now what we urgently need: 1) the rasa newsletter end to end pipeline functioning, 2) the class for monday, 3) the content for the rasa master class on thursday on agent factories with rasa and the agents api, 4) the UI components in zeoconnect and the integrations in zeocore and the adapters in rasa-mantle to have the equivalent of veyrax-platform"

## Decisions
1. **Backup:**
   - A Hetzner Storage Box BX11 (1 TB). The operator buys it.
   - Every Supabase database is backed up there.
   - Supabase's paid plan: NO.
2. **The migration off Supabase:** NO study now. It stays a possible future need.
3. **The priority stack, in this order:**
   1. **The Rasa newsletter, end to end and working.**
      - The path: Gmail download (zeofetch), then cleaning (dt-library), then editorial and draft (zeonewsroom), then the HubSpot draft, then the operator's preview and edit, then the Friday test send to him, then the real send.
      - This WIDENS DECISION-gmail-download-critical-path-v2: the Gmail download stays the first link, and the links after it are now on the critical path too, not parked.
   2. **The ITAM classes.** Mon 19 Oct at 13:00 UTC, then Tue 20.
   3. **The Rasa masterclass, Thursday 22 Oct:** content on agent factories, with Rasa and the OpenAI Agents API.
   4. **A VeyraX-equivalent:**
      - zeoconnect UI components;
      - zeocore integrations;
      - rasa-mantle adapters;
      - together equivalent to rodriveracom/veyrax-platform ("one API key, 80+ integrations with OAuth, MCP server deployment, memory and agent flows").

## Unacceptable substitutes
- **Priority 1:** a demo or a partial chain does not count. Acceptance means a real issue draft, built from the real Newsletters label, sits in HubSpot for his preview, and the Friday test reaches him.
- **Priority 4:** VeyraX itself cannot be adopted as a dependency without a ruling. The equivalent is built on ZEOconnect (keys once, ZEOconnect's own apps and flows) and zeocore's integration contracts.

## Affected
- **Priority 1:** zeoconnect, zeoconnect-ops, zeoconnect-integrations, zeofetch, dt-library, dt-proofreader, zeonewsroom, zeocore (the r2 contracts).
- **Priority 2:** zbs, profrod-ops, dt-proofreader.
- **Priority 3:** rasa-ops, rasa.
- **Priority 4:** zeoconnect-ui, zeoconnect-tools, zeointegrations, zeocore, rasa (rasa-mantle), and zeoconnect as the maintainer.
- **Backup:** zeoconnect-ops.

Everything outside these four is PARKED, unless it unblocks one of them (the review lane, the merger and the CI cut).

## Addendum 14:00Z: the masterclass facts (the operator)
Thursday 22 Oct 2026, 14:30 London (13:30 UTC), in person, 3 hours. The participant count is unknown. The operator is the facilitator. Sent to rasa-ops and rasa (arch-masterclass-time-format-20261018).

## Addendum 14:06Z: the Storage Box exists
Hetzner BX11 #676329 zeo-backup-fsn1-01 (FSN1-BX2349); host u694405.your-storagebox.de, user u694405, SSH port 23, key zeoconnect-admin-matormini. Design assigned to zeoconnect-ops after v12 (arch-storagebox-backup-design-20261018): age-encrypted before upload, 7 daily plus 4 weekly, a restore test, scheduled as a product verb.

## Addendum 14:12Z: correction by the operator
> "I never said "veyrax survey" i said "implementation", all that must be implemented"

Priority 4 is the IMPLEMENTATION of everything veyrax-platform does (integrations with OAuth, MCP server deployment, memory, flows, UI components), built on ZEOconnect, zeocore and rasa-mantle. The Architect's framing of it as a survey or recon was wrong. The first deliverable is a build plan with slices, owners and PRs, and the build follows at once. No survey-only phase.

## Addendum 14:14Z: records live in the org (the operator)
> "the report must be in the org and you must provide me with a url to share. zeo-evidence is not versioned nor backuped, there is a high risk that zeowork one day fails and all is lost ... not in agreement with our doctrine"

- **Ruling:**
  - Every Architect and council record (decisions, rulings, reports, verdicts, signatures) is filed in rodriveracom/org-zeroemployeeorg by zeo-ledger on the day it is written, verified by its read-back sha256.
  - ZeoWork is only a scratch area.
  - The nightly encrypted Storage Box backup also covers /Volumes/ZeoWork/zeo-evidence as a second net.
- **Migration:** assigned as arch-records-into-org-20261018 and arch-council-records-into-org-20261018.
