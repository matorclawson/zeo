# CHARTER — ARCH-SEP: the engine/brand/content separation recon (scope-only, no code)

## What this is
A **read-and-analyze scoping stream**, not a build. Its deliverable is a
DECISION DOCUMENT, not a merge: what exists today, what the real boundaries are
in the bytes, what breaks when engine/brand/content separate, the candidate
target topologies with tradeoffs, and a phased plan to reach the chosen one.
No code changes. No merges. Zero repo mutation. The output is
`ARCH-SEP-Decision-Doc-Rev1.md`, filed in the sows repo for Master + operator.

## Why now (the driver is IP protection + access control, not maintainability)
This is NOT the master doc's buffer-gated SPLIT (an internal cleanliness
extraction). The driver is stronger and clearer: **DuckTyper is the moat and
must be IP-worthy** — the RunwayML test (Runway ships an API/UI; no client or
partner ever sees the codebase). The requirement, stated as access control:

- **A content contributor can add content with ZERO access to engine code.**
  Concrete cases the topology must serve: Jens contributes to AIPE but must
  never obtain DuckTyper (he'd take it to a competitor); a newspaper intern
  who "can barely send emails" uploads article markdown through a friendly
  NON-GIT surface (web form / CMS / Ghost / watched cloud folder) and never
  sees, is scared by, or can leak the engine.
- **Every person with repo access is an exfiltration surface.** Minimizing who
  can read the engine is the security goal; the separation is the mechanism.

The requirement is fixed; the topology is open. Hold the requirement, evaluate
the shapes.

## The recon's questions (answer on live bytes, not inference)
The operator raised several "likely"s — treat each as a hypothesis to VERIFY,
because the sprint's deploy pieces (D2-B watcher, Wave-1 server container) would
otherwise bake in whichever turns out wrong:

1. **Content ingestion / content-collections build.** content-collections
   compiles markdown → typed objects at BUILD time. If content lives outside
   the engine repo, does the collection rebuild on new content, or is content
   baked into the image? Runtime-mount vs build-dependency is a real fork with
   deployment consequences. Map exactly how content enters the pipeline today
   and what a mounted/external content source would require.
2. **Render-path filesystem assumptions (containerizability).** Renders invoke
   `make` targets against the local tree today. PH1-C made fonts/media
   vault-relative (`SA_MEDIA_ROOT`) — which HELPS containerization — but verify
   the render path has no OTHER absolute-path or repo-relative assumptions that
   break in a container. This determines how clean the DuckTyper container is.
3. **Brand descriptor boundary.** The seam already isolated `@sa/brand-
   descriptor` (pure, zero-dep, loadable-everywhere). Verify: does it MOUNT
   cleanly as external data, or is it currently a build dependency of the
   engine? (It's the closest to already-separable — confirm how close.)
4. **The dependency-law audit (what actually couples today).** The law is
   "consumers import the engine; the engine imports no brand; brand reaches the
   engine only as validated descriptor data." The seam enforced it for HUD —
   but audit the WHOLE graph: does any engine package still import brand or
   content? Every such edge is a separation blocker. (This overlaps MH — note
   the overlap; MH's manifest-hygiene work is a prerequisite the split shares.)
5. **The content-delivery surface for the non-technical contributor.** This is
   first-class scope, not an afterthought (operator's explicit requirement).
   Evaluate friendly non-git ingestion mechanisms — web form, headless CMS,
   Ghost (already in the roadmap), watched cloud folder (Dropbox/S3) → pipeline
   pickup — against the "barely sends emails" bar. Which does the current
   pipeline most cheaply support? (The D2-B watcher is adjacent — note whether
   a content-ingestion watcher and the distribution watcher are the same
   mechanism or two.)

## The topologies to evaluate (hold the requirement, compare the shapes)
At least these three, with honest tradeoffs on each — access control,
deployment complexity, contributor ergonomics, release-cadence independence,
and reversibility:
- **A — Three git repos** (engine / brand / content), engine consumed as a
  versioned dependency. Clean IP boundary; but a git-based content repo still
  faces the intern with GitHub.
- **B — Engine private + content via a friendly non-git surface.** Engine repo
  private to the core team; content enters through CMS/form/Ghost/watched
  folder; brand as its own repo or mounted config. Serves the non-technical
  contributor best; more moving parts in the pipeline.
- **C — Hybrid by contributor.** Technical contributors (Jens) get a content
  repo; the non-technical intern gets the friendly surface; DuckTyper stays
  private. Different access surfaces per contributor class, one private engine.
- (The recon may propose a D it discovers — these three are the floor.)

## The Docker insight to test (the load-bearing reframe)
Master's hypothesis for the recon to confirm or refute: **the boundary that
matters for deployment is the CONTAINER boundary, not the git-repo boundary.**
Docker can give the three-repo RUNTIME shape (engine container + mounted
content + mounted brand) sourced from the monorepo TODAY, with the git-split
happening LATER invisibly to the running system — IF the mount-boundaries are
drawn in the right place now. If true, this de-risks the sprint: deploy the
correct runtime topology now, split git repos when content is shipping, no
concrete poured wrong. The recon's most valuable single output is a verdict on
this: **where must the mount-boundaries be, so a later git-split is invisible
to the deployed system?**

## What this recon GATES and what it does NOT
- **Gates:** D2-B (watcher — assumes where content/folders live) and Wave-1
  (the server container itself). These should build against the recon's
  mount-boundary verdict, not ahead of it.
- **Does NOT gate:** D3 (a third brand rendering a card locally is unaffected
  by container/repo topology — profrod proceeds in parallel). D1 (authoring
  tooling — unaffected). Issue #1 (unaffected — ships regardless).
- **Is NOT the SPLIT build itself.** Executing the separation is a later
  chartered stream, still ratchet/buffer-gated. This recon produces the PLAN
  and the now-constraints; it does not extract anything.

## Governance
Scope-only stream, read/analyze, no ratchet spawn cost (it mutates nothing).
Runs in PARALLEL with the sprint — its findings feed D2-B and Wave-1 before
they harden. Deliverable to Master + operator; the topology CHOICE is the
operator's strategic call, informed by the doc. The eventual external-facing
shape (private-forever vs API/SaaS-someday) is explicitly left open for the
doc to lay out — the operator hasn't decided, and the recon should make the
decision well-informed rather than presume it.

## DoD
`ARCH-SEP-Decision-Doc-Rev1.md`: (1) current-state map (ingestion, render-path
fs assumptions, brand boundary, dependency-law audit — all on verified bytes);
(2) the mount-boundary verdict (the Docker reframe, confirmed or refuted);
(3) topologies A/B/C(/D) with tradeoffs against the fixed requirement;
(4) the non-git content-surface recommendation for the non-technical
contributor; (5) a phased plan (what's safe/valuable now, what waits behind the
ratchet, what the sprint should build split-compatibly); (6) an explicit list
of what D2-B and Wave-1 must assume so they don't get rebuilt. No code, no
merge, no repo mutation.
