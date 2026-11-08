# 2026-10-11 Org topology: factory, studio, mastheads (Architect recommendation for the operator)

**Created:** 2026-10-11 · **Status:** RULED by the operator 2026-10-11 (D1-D3 as recommended; D4-D5 open) · **Author:** the Architect
**Inputs:** the operator's proposal; elder 1 and elder 2, each twice. The elders advise; the operator decides.

## What both elders agree on (adopt)
- **Three layers, not two.** Dependency only points down: mastheads consume the studio, the studio runs on the factory.
- **The factory never knows a brand or episode exists. The studio knows brands only as data passed in.** This is the same arrow the doctrine already lints for: producers never import consumer code.
- **The discipline, the software and the publication are three different things:**
  - ZEO is the organizational discipline;
  - the zeo* software is one implementation of it;
  - zeroemployee.org is a publication that teaches the discipline.
  - The site says early and plainly that the zeo tools are one way to run a ZEO, not the definition of one.
- **Ownership is four questions, not one GitHub org:**
  - who maintains the software;
  - who operates an installation;
  - who controls a publication's data, identity and publishing decisions;
  - who legally owns the IP.
  Shared software never creates shared editorial authority.
- **Adopt the boundary now, and migrate the names incrementally,** with compatibility. Move each repo once, on purpose.

## The layout, with facts checked today
| Layer | Home | Members |
|---|---|---|
| 1 Factory: agent-operations infrastructure | `zeroemployeeorg` | pomar, zeocore, zeoconnect, zeomessenger, zeo runtime (zeo-rt), **zeorecorder**, zeoapp, the org records and governance |
| 2 Studio: content and media infrastructure | `ducktyper-ai` | ducktyper (becomes Ducktyper Animation), zeobroadcastingstudio (Ducktyper Studio), zeonewsroom (Ducktyper Newsroom), zeocreator (Ducktyper Creator) |
| 3 Mastheads: publications with readers | each its own home | profrod.ai, **zeroemployee.org**, cosmovitral.mx, portaldiario.mx, aiproduct.engineer; rasa.community as an external tenant (RasaHQ's) |

Checked today:
- **zeorecorder is factory.** Its code says it is "the single writer of the org memory repositories" (org-memory DESIGN-01), with its own GitHub App. It records org memory, not media.
- **Where the repos live today:**
  - ducktyper, zeobroadcastingstudio, zeonewsroom, zeorecorder and zeoapp are PRIVATE under `rodriveracom`;
  - zeocreator is PUBLIC under `zeroemployeeorg` (and on PyPI).
- **Correction to elder 2:** the DuckTyper engine is at `rodriveracom/ducktyper`, not in `sovereignagents`. That line in CLAUDE.md §10 is stale.
- **R-36 forks every golden repo into the one `matorclawson` account** (R-36b and R-36c, cited in pomar-ci-record-DESIGN-01). So generic repo names from two orgs can collide in that fork namespace. Elder 2's naming point holds.
- The Mermaid diagram from elder 1 matches this table.

## The sorting tests
- Would a lab that never publishes anything still want it? Then it is **factory**.
- Does it know what a brand, an episode or an audience is? Then it is **studio**.
- Does it have readers? Then it is a **masthead**.
- profrod.ai versus zeroemployee.org:
  - a lesson that changes what **a person** can do goes on profrod.ai;
  - a lesson that changes how **an organization** works goes on zeroemployee.org.
  - Software factories appear in both, each with its own editorial treatment.
- zeroemployee.org stays commerce-free, as an existing ruling; checkout stays on profrod.ai.

## Decisions for the operator
**D1. Where a masthead's identity lives.** This covers its personas, voice, editorial line, palette, cast, series, and its rubric floors.
- Elder 2 recommends: with the masthead, read by the studio as input.
- This conflicts with today's plan, where the profiles are data inside zeonewsroom (plan r2, PR-2).
- **Architect recommendation: adopt elder 2.**
  - The masthead's repo owns `publication-profile.json`, validated against Newsroom's schema.
  - Newsroom ships the scorers, the house standards book, and default rubric instances.
  - A masthead may tighten floors, never lower them below the house floor.
  - This keeps opinion private: the masthead repos are private, and Newsroom stays private.
  - It also makes the studio multi-tenant by construction.
- Cost: one change to PR-2. Profiles are read from the masthead's path, and PR-2 ships fixtures only.

**D2. Repo names.**
- Elder 1 suggests short names (`ducktyper-ai/newsroom`); elder 2 says keep the prefix because of the R-36 fork namespace.
- **Architect recommendation:** prefixed, hyphenated names: `ducktyper-animation`, `ducktyper-studio`, `ducktyper-newsroom`, `ducktyper-creator`.
- Product names are spaced: "Ducktyper Newsroom".
- Python import and package names stay unchanged until a planned rename. `zeocreator` on PyPI stays published, and a later `ducktyper-creator` takes over through a compatibility shim, never a silent rename.

**D3. Sequencing.**
- **Architect recommendation:** adopt the charter now, but move no repo until each product's current milestone lands:
  - Newsroom's desk PR-1 and PR-2;
  - zeomessenger 31;
  - the comic pilot.
- Then move one repo at a time. Each move goes through a checklist of every place that names the repo:
  - redirects;
  - the merge queue and monitor rows;
  - the wake map;
  - CI and Pomar job names;
  - the records repos;
  - the R-36 forks.
- Seats keep their names unless renamed on purpose.
- zeocreator moves once, directly to `ducktyper-ai`.

**D4. Domains.**
- Reserve `newsroom`, `creator`, `animation` and `studio` under `ducktyper.ai` now, if the domain is owned.
- Build public surfaces only when external tenants are real; until then they are internal.
- Factory docs could live under `zeo.ac`; that is elder 1's suggestion.

**D5. Does the `ducktyper-ai` GitHub org exist?**
- Records already live at `rodriveracom/org-ducktyper-ai`, but I did not find a `ducktyper-ai` org on GitHub.
- Creating it and setting its admins is an operator act.

## The organizing principle, for the charter (elder 1, as corrected)
**ZEO is the organizational discipline; the ZEO infrastructure operates the work; Ducktyper produces and prepares the media; each publication owns its voice, audience and publishing decisions.**

## Operator ruling, 2026-10-11, answering the Architect's three questions
- **D1:** a masthead's identity lives WITH EACH PUBLICATION. Newsroom validates it and supplies the scorers, the house standards and the house floors. A masthead can raise a floor but never lower it.
- **D2:** repo names `ducktyper-animation`, `ducktyper-studio`, `ducktyper-newsroom` and `ducktyper-creator`. Product names are spaced, as in "Ducktyper Newsroom".
- **D3:** the charter is adopted now. Repos move later, one at a time, after each product's current milestone, through the move checklist.
- **Still open:** D4, domain reservation, and D5, whether the `ducktyper-ai` GitHub org exists and who administers it. Both are operator acts.

## Who owns and who does the migration (Architect, 2026-10-11, answering the operator's "who owns all that? who does it?")
Every seat answered "I rename nothing", which was right under D3, but it left the program without an owner. Ownership:
| What | Owner (decides and is accountable) | Who does it |
|---|---|---|
| The topology program: charter, move order, move checklist, verification after each move | **Architect** | The Architect writes it. zeo-ledger files it into the records, because the Architect never writes records repos. |
| Creating the `ducktyper-ai` GitHub org, admins, repo transfers, domain reservations | **Operator** (admin acts) | The operator, from one prepared packet per move with exact clicks |
| Inside each moved repo: package metadata, docs, CI config, remotes in worktrees, release names, compatibility shims | **That product's seat**: ducktyper, zbs, zeonewsroom, zeocreator | The seat, as a reviewed PR right after the transfer |
| Wake map and seat working directories after a move | zeomessenger | Through the install verb |
| CI and Pomar job identities, R-36 forks for the moved repo | pomar, plus the R-36 rollout owner | Seat PRs |
| The org chart shows the three layers; seats are tagged factory, studio or masthead | zeo-rt | Seat PR |
| Records repos per layer (org-ducktyper-ai already exists) | zeo-ledger | Super PRs |
| Each masthead's identity, profile and site | **The masthead's seat**: profrod for profrod.ai. **No seat exists** for zeroemployee.org, cosmovitral.mx, portaldiario.mx or aiproduct.engineer. | Operator decision: seat them, or assign them to an existing seat |

## Operator ruling, 2026-10-11: masthead seats
"One seat each, as launched":
- zeroemployee.org is seated NOW, since it is becoming a publication.
- cosmovitral.mx, portaldiario.mx and aiproduct.engineer are each seated when their launch or revamp starts.
- One editorial voice per seat.
- A seat starts when the operator starts its session; zeomessenger registers its mailbox and wake route.
- The Architect writes each seat's charter first.
