# Running dozens of content-centric publications: where things live and how the newsroom works (v2)

**Created:** 2026-10-11 · **Status:** RECOMMENDATION, partly ruled · **Supersedes:** `2026-10-11-publications-at-scale-architect-recommendation-v1.md` · **Author:** the Architect (runtime seat)

**The operator, 2026-10-11:** "we must think that this must be something that must scale, we will have N different publications with different themes ... Think how we would manage dozens of sites that are content-centric".

**Rulings (the operator's answers, 2026-10-11):**
- **Seats are unchanged:** "i did not mean speficially the seats, each publication gets their own, i was referring to where we store things and how the newsroom works". v1 section 4, seats by function, is **withdrawn**. "One seat each, as launched" stands.
- **One shared site engine:** chosen. It is extracted from profrod-site when zeroemployee.org launches as the second site.
- **Archetypes:** start with **specialized education** only. Local news and the others come when their publication starts.

## 1. Where things live, per publication and shared
| What | Where | Why there |
|---|---|---|
| Identity, profile, voice, personas, chosen floors as rubric instances with a required `base_rubric_ref` | The **masthead repo**, one per publication (`<masthead>`), owned by its seat | D1: the publication owns its identity |
| Content source: articles, notes, courses, briefs, captions | The same masthead repo, as Markdown or MDX with frontmatter (id, class, language, beat, revision) | Git is diffable, reviewable and append-friendly; one PR is one change |
| Site config: domains, sections, navigation, overrides | The same masthead repo; there is no engine code in it | The engine is shared and pinned by version |
| Media and binaries: images, renders, comics, audio, video | The **media vault**, content-addressed object storage, with each item referenced by digest from the content and a receipt per render | Binaries never go in git; one copy, verifiable |
| Records: SOWs, decisions, evidence | `org-<masthead>`, private | As today (org-profrodai) |
| Desk decisions: COMMISSIONED to PUBLISHED, scores, findings, amendments | The **newsroom ledger**: one append-only, multi-tenant store in zeonewsroom, keyed by masthead id and content digest | One desk, one audit trail; a decision binds to exact bytes |
| The published state a site may render | Exported by the newsroom per masthead, as a signed snapshot (piece id, digest, authorized revision) | The site renders only what the desk authorized |
| House rubrics per archetype and class, the scorers, the AI-slop gate | zeonewsroom (private) | Opinionated house standards |
| Fundamentals: ReviewRubric, evaluate_rubric, content-document-v1 | zeocreator (public) | Shared and neutral |
| The site engine: page types, SEO, internal linking, JSON-LD, feeds, the shared gates | One studio-layer package, versioned; each masthead pins a version | Built once, fixed once |
| Secrets and deploy keys | The release pipeline (Pomar, then Hetzner) per masthead, never in a repo | As today |

Today profrod.ai has code and content mixed in profrod-site, plus a separate resources repo. At extraction, profrod-site splits into the engine (shared) and profrod's masthead repo (profile and content). No move happens before that milestone (D3).

## 2. How the newsroom works with N publications
1. **A registry.** zeonewsroom keeps one row per masthead: id, former ids, repo, archetype, profile digest, domains, languages, seat and cadence target. Adding a publication means creating its repo from the template, and the registry row is the only Newsroom change. No code changes.
2. **The intake is the masthead repo's PR.**
   - On a content PR, the repo's CI makes one call, `newsroom check --masthead <id>`. That runs the house rubric for the piece's class, the masthead's rubric instance and the AI-slop gate, and returns findings on the PR.
   - On merge, the piece is SUBMITTED to the desk at its exact digest.
   - Producers (ducktyper-studio for comics, zbs for video) submit manifests the same way, tagged with the masthead.
3. **The desk is one queue, partitioned by masthead.** Each review loads (archetype, class) plus the masthead's instance. An amendment is a new revision. PUBLICATION_AUTHORIZED binds a digest.
4. **Publishing.** The site engine builds from the masthead repo plus the newsroom's signed published-state snapshot, and renders only authorized revisions. The release receipt comes back as PUBLISHED, two-phase, atomic per deploy.
5. **Isolation.** A bad profile, a failing gate or a stuck build in one masthead never blocks another. Queues and quotas are per masthead.
6. **Commissioning.** Each masthead's cadence target becomes standing commissions in its queue. The comic and video producers take commissions from the shared queue, by masthead.
7. **One shared corpus view, for SEO across sites.** When two mastheads cover the same piece, one is canonical and the other links to it; the engine sets `rel=canonical`. Internal-linking gates run per site; cross-site links are explicit.

## 3. What to build, in order
1. The registry, plus the profile schema with archetype and a required `base_rubric_ref`. This is plan PR-2 under D1.
2. The specialized-education house rubrics, from profrod's existing gates.
3. `newsroom check --masthead` as the one CI call; then the move of profrod's and rasa's editorial scorers, already in the plan as PR-4 and PR-5.
4. The signed published-state snapshot per masthead. This is plan PR-8.
5. The engine extraction at zeroemployee.org's launch, with the template masthead repo and the `newsroom masthead create` verb.
6. The publications view in zeoarchitect: last publish against cadence, desk queue, SEO health, deploy and domain state, per masthead.

## Open for the operator
- **Content storage:** the masthead repo in git, as recommended above, or the newsroom's own store. The recommendation is git.
- **The media vault's home:** object storage (for example R2) or the current media volume. It is needed before the second site.
