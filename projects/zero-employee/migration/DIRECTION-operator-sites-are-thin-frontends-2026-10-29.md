**Created:** 2026-10-29 · **Last-updated:** 2026-10-29 · **Status:** `ACTIVE`

# Operator direction: sites are thin frontends with a database; all logic lives outside, in DuckTyper

Received in chat at about 00:22 UTC on 29 Oct. Verbatim:

> zeosite, or dt-site should encapsule the logic, the sites should be just frontends with a database to put it in simple terms, for example, the crawlers and scrapers should live outside of the sites, the sites only get the final result in its content collection. Same goes for example for the image generators, they live outside, this means that for example, we can host the rasa site on a rasa repo without providing any ip, same for aiproduct.engineer where it is a shared property, and all this effort that we've done belongs to ducktyper and ultimately to dreamhuggers. Imagine that we launch a site as a joint venture with someone else and that person provides the hosting and other infrastructure, we should be able to deploy all that within their premises without us revealing our logic or secrets.

## What it means, binding for every site seat

1. **A site repository holds only:**
   - its frontend (pages, layout, brand theme);
   - its content collections, the final results;
   - its database schema and access.
   Nothing else.
2. **Everything that produces content lives outside the site, owned by DuckTyper (and ultimately Dreamhuggers):**
   - crawlers, scrapers, fetchers (zeofetch);
   - the library (dt-library);
   - the newsroom;
   - image and figure generators (the engine's figure module);
   - comic and animation pipelines;
   - review gates;
   - recipes and doorbells.

   It delivers its output into the site's content collection as data.
3. **No secret and no proprietary logic sits in a site repository.** Keys stay in ZEOconnect. A site can be hosted in a partner's repository and on a partner's infrastructure (Rasa today, a joint venture tomorrow) without revealing anything of ours.
4. **The shared Astro platform (dt-publication-platform / "dt-site")** is the frontend toolkit sites are built from. Proprietary production logic stays in DuckTyper's private services, never in the platform package a partner receives.
5. **Consequences for work in flight:**
   - aiproduct.engineer's migration plan;
   - the Rasa community site;
   - profrod.ai;
   - zeroemployee.org;
   - the doorbells design.

   Each must show which code stays in the site (frontend, content, database) and which moves out (any crawler, scraper, generator or prompt logic found in a site repo today), with an owner for each move.

## Sent to

- ducktyper (owner of the logic);
- the zeo-site maintainer (mailbox zeroemployee);
- profrod-site-design;
- rasa;
- rasa-ops;
- zeo-rt (doorbells);
- the aipengineer-site-maintainer, once its mailbox exists.
