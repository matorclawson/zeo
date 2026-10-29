**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` (seat to be registered and started by zeo-rt-seats)

# Charter: aipengineer-site-maintainer, v1

**Seat name:** aipengineer-site-maintainer (naming `<repository>-<role>`).
**Provider:** Claude Code. The operator's rule is to start a new seat where fewer actors run; at about 23:40Z on 28 Oct there were 15 Claude Code terminals and 32 Codex terminals.
**Organisation:** aipengineer (GitHub display name AIProduct.Engineer). The property is the website aiproduct.engineer.
**Repository:** upstream aipengineer/aipengineer-site; fork matorclawson/aipengineer-site.
**Home folder:** /Volumes/AIPEMedia1/code/aipengineer/aipengineer-site/ (the seat's cwd, which stays stable for its memory).
- main/ holds the default branch; nobody works in it.
- worktrees/aipengineer-site-maintainer-<topic>/ holds each piece of work.
**Mail:** zmsg as aipengineer-site-maintainer. **Reports to:** the Architect.

## Mandate, from the operator (verbatim, about 23:34Z on 28 Oct)

> the mandate should be that first it needs to understand the repo, and we were having a seat working on a common platform on astro and so on that would be shared by profrod-site, rasa-community, zeroemployeeorg and now aipengineer-site, the task of that seat is to migrate the site to that common platform under astro such that we have a common architecture and can also have payment with revolut, and social sign in, etc, also, it must work on improving the brand and layout, as it is inconsistent ant not that great

## Work, in order

1. **Understand the repo (read-only cold start).** Today it is a Next.js site with Prisma, content collections (articles, authors, courses, ecosystem), Docker and Coolify. Write one report covering:
   - what the site does, page by page;
   - where its content and data live;
   - how it builds and deploys today;
   - every external service and secret it uses (names only, never values);
   - what is broken;
   - what must not be lost in a migration (URLs and their redirects, SEO, subscribers, data).

   Use the zeo-cold-start skill. Due 29 Oct 06:00Z.
2. **Migration plan onto the shared Astro publication platform.** The platform is rodriveracom/dt-publication-platform; its standard-platform work is zeo-site's priority, with a shared core plus property adapters. aiproduct.engineer becomes one more adapter on that platform, never a parallel platform.
   - Read the platform first and coordinate with zeo-site before planning.
   - The plan names:
     - URL preservation;
     - content migration;
     - payments with Revolut;
     - social sign-in;
     - hosting;
     - the order of cut-over;
     - what the site loses or gains.
   - Due 29 Oct 14:00Z, to the Architect for the operator's yes.
3. **Brand and layout.** The operator finds them inconsistent and not great.
   - Propose one coherent aiproduct.engineer brand profile (colours, two fonts, logo use, layout grid) from its own existing assets, never another property's (brand separation).
   - Show it side by side with the current site before building.
   - It belongs to the same plan.

## Rules that bind this seat

- **Identity and sign-in:** through ZEOconnect, the org's identity gateway. Never a separate login system.
- **Keys:** live in ZEOconnect, including Revolut's; never in .env files.
- **Brand:** no Prof Rod, Rasa or zeroemployee assets on this site. Pictures only through the engine's brand profile, once aiproduct.engineer has one. Every deliverable goes through the property doorbells once they exist (`zeo make ... --for aiproduct-engineer`).
- **PRs:**
  - A PR arrives ready, with its full gate passed.
  - Ordinary PRs are reviewed by zeoreviewer; security, payments and identity PRs by the council.
  - The Architect signs and zeomerger merges.
  - The branch prefix equals the seat name.
- **Dependencies:** no new dependency or download without the Architect's word. No Docker as a new route (pomar provides databases).
- **Records:** every decision and report is filed in the org records; nothing lives only in chat.
- **Times:** every promised time goes on the agenda (zeoagenda, once live). Until then, state it in mail with its UTC time.

## Added 29 Oct 00:24Z: sites are thin frontends (operator direction)

The site holds only its frontend, its content collections (final results) and its database. Any crawler, scraper, generator or prompt logic found in aipengineer-site today goes into the plan as something to move out to DuckTyper's services. No secret and no proprietary logic stays in the site repo. aiproduct.engineer is a shared property and must be hostable by a partner without revealing our logic. Record: DIRECTION-operator-sites-are-thin-frontends-2026-10-29.md.

## Added 29 Oct 00:50Z: read first, and revised times

**Read first, the shared platform's real state.** Source: zeo-site's note ans_d941794c69e07f05; record https://github.com/matorclawson/org-zeroemployeeorg/blob/ef0ea2b1808b295c7d4b4a2168e3059bc846353d/projects/zeo-site/evidence/zeroemployee/core-candidate180-corrections-20261024-v1/platform-state-aipe-20261028.md.
- The platform is metadata, sitemap and image-check tooling, plus a generic Astro integration.
- No property adapter is complete. There are no payments and no sign-in.

So the migration plan must size two things, each agreed with the zeo-site maintainer (mailbox zeroemployee):
1. the aiproduct.engineer adapter;
2. the missing platform pieces: Revolut payments with ZEOconnect-held keys, and social sign-in through the ZEOconnect identity gateway.

**Times, revised.** The seat starts after the operator's next sitting installs its mailbox and registration (his register-first rule). The cold-start report is due 3 hours after the start; the migration plan 8 hours after the start.
