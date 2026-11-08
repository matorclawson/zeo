# Running dozens of content-centric publications: Architect recommendation v1

**Created:** 2026-10-11 · **Status:** SUPERSEDED-BY 2026-10-11-publications-at-scale-architect-recommendation-v2.md (section 4 withdrawn by the operator) · **Author:** the Architect (runtime seat)

**The operator, 2026-10-11, about 18:10 BST:** "we must think that this must be something that must scale, we will have N different publications with different themes, some general news like local media, others like prof rod, specialized tech educational media, etc. Think how we would manage dozens of sites that are content-centric"

## Earlier records this builds on, and what it changes
- **Topology D1 to D3**, 2026-10-11 (thread `2026-10-11-org-topology-factory-studio-mastheads-architect-recommendation.md`). Kept as is: a masthead owns its identity, the studio knows brands only as data, and nothing moves before its milestone.
- **The masthead-seat ruling**, 2026-10-11, same thread, line 113: "One seat each, as launched". **This recommendation proposes changing it** (section 4). It works for four mastheads but not for dozens. Each seat costs a Mac user, a GitHub App, a key, a mailbox, a wake route and the operator's attention.
- **The engine and operator split**, review v1 of 2026-10-11. Kept as is: operating seats run released engines only.

## The principle
At dozens of sites, **a new publication must cost data, not code or a seat**. A masthead is a profile plus its content, run by shared machinery. Anything that costs per site (a codebase, a gate copy, a seat, a deploy recipe, a manual check) multiplies by N, and that per-issue manual cost is what killed every earlier attempt.

## 1. A publication is a masthead repo of data
Each masthead keeps one small repo, created from a template by one verb (`newsroom masthead create`):
- `profile.yaml`:
  - identity, domains, languages (BCP 47) and the archetype (section 2);
  - beats and sections;
  - personas and voice;
  - its rubric instances, each with a required `base_rubric_ref` (raise, never lower);
  - palette and cast, cadence targets, and legal fields (publisher, corrections contact).
- the content, and optional overrides (a custom page or a component).

Newsroom validates the profile. Nothing about a masthead is hardcoded in the studio or the factory, as D1 already rules.

## 2. Archetypes: the house standards per kind of publication
Three or four archetypes, each a bundle of content classes, house rubrics, page types and SEO structure:
- **Local and general news** (portaldiario.mx), with classes NewsArticle, brief and correction:
  - sourcing and attribution floors, corrections and updates policy, and timeliness;
  - legal must-passes: defamation, privacy and minors;
  - schema NewsArticle, section and topic hubs.
- **Specialized education** (profrod.ai, aiproduct.engineer, zeroemployee.org), with classes note, explainer, tutorial, course and comic:
  - code that runs, sources, and "no AI slop";
  - schema TechArticle and Course, and researcher, lab and topic hubs.
- **Community and docs** (rasa.community, an external tenant), with classes guide, tutorial and reference:
  - verified companion code and versioned accuracy.
- **Culture and features** (cosmovitral.mx, if it fits), with classes feature, review, gallery and episode.

A masthead picks one archetype, then raises floors or adds classes. The archetype's house rubrics live in zeonewsroom; the masthead's instances live in the masthead repo.

## 3. One shared machinery, with N profiles
- **One newsroom, many desks.** zeonewsroom is one multi-tenant content CI. Every piece carries its masthead id through COMMISSIONED, SUBMITTED, REVIEWED, AMEND_REQUESTED, PUBLICATION_AUTHORIZED and PUBLISHED. A site's CI makes one call, by profile, and that is all.
- **One site engine.** A shared, themeable site package, the studio layer's, that renders a masthead from its profile and content: page types per archetype, SEO, internal linking, sitemaps, JSON-LD and feeds. Gates that are the same for every site run once, in the engine: the link-graph and orphan check now commissioned from profrod, the copy gates, and accessibility and performance. Each site then has them without rebuilding them.
- **One release pipeline.** The same signed Pomar build, then Hetzner, for every site, parameterized by masthead. Domains, DNS and TLS are data in the profile. D4, domains, is still open.
- **Producers are shared.** ducktyper-studio (comics), zbs-producer (video) and the desk serve every masthead from commissions; none is per site.

## 4. Seats by function, not per site (this changes the earlier ruling)
- **Proposed:**
  - editor seats per archetype or cluster, for example one tech-education editor serving profrod.ai, aiproduct.engineer and zeroemployee.org;
  - one desk seat;
  - shared producer seats;
  - one site-engine seat.
- **One editorial voice per masthead is kept, as profile data.** An editor seat writes in each masthead's voice from its profile, and the desk's rubric enforces it.
- **A masthead gets its own seat only when its volume needs one.** profrod.ai has one today and keeps it. A new masthead starts on its cluster's editor seat.
- **Effect at 30 publications:** about 8 seats instead of about 35, so 8 Mac users, Apps and keys instead of 35.

## 5. Operating dozens: one publications view
zeoarchitect's repo overview gains a **publications registry**. For each masthead it shows:
- the last piece published and the cadence against target;
- the desk pass rate and pieces waiting for review;
- SEO health: indexable pages, orphans, broken links, sitemap state;
- the deploy state and live head;
- domain and TLS expiry.

Alerts go to the cluster's editor seat, and to the operator only for an act that needs him. One board answers "which publication is behind, and why".

## 6. Order: build it when the second instance needs it, not before
1. The profile schema and masthead registry in zeonewsroom. This is already plan PR-2 under D1; it adds the archetype field and requires `base_rubric_ref`.
2. The archetype house rubrics: specialized education first, from profrod's existing gates; local news when portaldiario.mx's revamp starts.
3. **The site engine, extracted from profrod-site when zeroemployee.org launches as a publication.** That second site proves the profile seam. Don't move profrod or rasa onto it now, and don't build it speculatively.
4. The shared gates move into the engine: the link-graph check, the copy gates and the SEO structure.
5. The publications view in zeoarchitect.
6. Seats by function, from the next masthead launch on.

## Rulings requested
- **S1:** seats by function across mastheads, replacing "one seat each, as launched". Recommended.
- **S2:** one shared site engine driven by masthead profiles, extracted from profrod-site at zeroemployee.org's launch, owned by a studio-layer engine seat. Recommended.
- **S3:** the archetype list: local news, specialized education, community and docs, culture and features. Recommended as a start.
