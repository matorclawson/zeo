---
sow: quackverse-dogfooding
project: quackverse
rev: 0
n: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: ACTIVE
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 279"
landing_commit: self
done_when: |
  zeroemployeeorg/zeocore-examples exists as a real, public GitHub repo with: (1) a
  working pyproject.toml depending on the REAL PUBLISHED zeocore package from PyPI (not
  a local path dependency -- this is the dogfooding, install it the way any real user
  would), (2) two top-level app scaffolds (one per source repo being rebuilt), each with
  at least one real, runnable, zeocore-powered tool (a BaseZeoTool subclass with a typed
  request and a real run() method) that executes successfully against dummy data and
  produces real output -- proven by actually running it, not by it merely importing
  cleanly, (3) a README explaining what this repo is, that it's a dogfooding/teaching
  example, and pointing at the two source repos it rebuilds, (4) a .env.example (or
  equivalent) documenting what real config a live-testing session would need, with zero
  real secrets anywhere in the committed tree, (5) a synthetic/dummy dataset for each app
  substantial enough to actually exercise the rebuilt capabilities meaningfully (not a
  single trivial row) -- ALL independently verified true by Master before this charter's
  own scope is considered shipped, not merely reported by the executing stream.
restaufwand: |
  UNDECLARED until the executing stream's first recon (read both source repos' full
  capability lists directly, per RULING-279's own research summary as a starting point
  but re-verified fresh, not trusted secondhand) turns "rebuild both apps" into a
  clustered list of tool-authorship units, matching this project's own standing
  restaufwand discipline (a number stated before that recon is a guess, forbidden by the
  same doctrine quackverse-coverage-90's own charter cited).
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore-examples
work_worktree: TBD-at-spawn — new repo, provisioned fresh (not a worktree off an
  existing repo — this is a brand-new GitHub repo, cloned fresh at spawn time)
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: N/A — repo does not exist yet at charter-filing time
ledger: []
genre: charter
---

# CHARTER — quackverse-dogfooding — scaffold zeocore-examples (assigns; awaiting spawn)

**Created:** 2026-08-17 · **Status:** ACTIVE (chartered, unspawned) · **Lifecycle:** DESIGN-MEMO ·
**Authority:** Master (quackverse), via RULING-279. A CHARTER assigns work; it binds nothing.

## The problem, and why this exists

zeocore (PyPI: `zeocore`, import: `zeo_core`) published its first public release, v0.1.0,
this session. It has 2005 passing tests and 90%+ coverage against its OWN internal test
suite, but has never been used to build a real application by anyone outside the session
that wrote it. The operator's own instruction: dogfood it live, battle-test it against
real capability shapes, and produce a public teaching example for other agents building on
zeocore. RULING-279 chartered the specific shape: rebuild two existing, real (if small)
public course-artifact repos — `agency-data-onboarding-kit` (B2B contact/company data
cleaning, ~10-11 capabilities) and `business-transformation-tracker` (weekly business
metrics tracking, ~5 capabilities, 1 real write operation) — as two zeocore-powered
example apps living in a new repo, `zeroemployeeorg/zeocore-examples`.

**Read RULING-279 in full before starting** — it contains the actual research (both source
repos' real capability lists, data sensitivity, tech stack) this charter's own scope
depends on, verified once already; re-verify it fresh per this project's own
never-trust-a-snapshot discipline, but do not re-derive it from nothing.

## Scope

1. **Create the repo.** `zeroemployeeorg/zeocore-examples`, public, MIT-licensed (matching
   zeocore's own license — a dogfooding/example repo under a restrictive license while
   the library it demonstrates is permissive would be an inconsistent signal). Confirm via
   `gh api repos/zeroemployeeorg/zeocore-examples` that it still does not exist immediately
   before creating it (this charter's own snapshot check is already hours old by spawn
   time).

2. **Set up the package dependency correctly.** `pyproject.toml` (or per-app
   `pyproject.toml`s, depending on how the repo-structure design fork
   — `zeocore-dogfooding-DESIGN-01`, still OPEN at charter time — eventually resolves)
   depending on `zeocore` from REAL PyPI, pinned or floor-bounded sensibly, not a local
   path/editable install pointing at the extraction repo. This is load-bearing for the
   dogfooding's own honesty: if this repo secretly depends on local zeocore source rather
   than the real published package, it is not actually testing what a real user would
   experience.

3. **Rebuild `agency-data-onboarding-kit`'s core capabilities as zeocore tools.** At
   minimum: the two pipeline operations (`clean_contacts`, `clean_accounts`) as
   `BaseZeoTool` subclasses with real typed `pydantic` request models (matching the
   original functions' real parameters, not a simplified stand-in) and real
   `CapabilityResult`-shaped returns carrying the same stats the original `dict` return
   carried, just typed. Where sensible, also wrap 2-3 of the smaller reusable utility
   functions (`clean_email`, `normalize_country`, `extract_domain`) as their own smaller
   tools — this is exactly the "many small typed tools" shape zeocore's own README pitches,
   and proving it with real code is the point.

4. **Rebuild `business-transformation-tracker`'s core capability as zeocore tools.** At
   minimum: `submit_weekly_metrics` (the one real write operation, already has a natural
   fixed-parameter shape) as a `BaseZeoTool` with a typed request model — this is the
   single highest-value capability to get right, since the original code's own real bug
   (unguarded division, confirmed in RULING-279's research: `automation_index`/
   `revenue_efficiency_multiple` calculations can divide by zero or accept nonsensical
   inputs like `automated_hours > total_hours_worked` with zero validation) is exactly
   the class of problem zeocore's typed-request model exists to catch at the boundary —
   a real, concrete "look, this bug class goes away" demonstration, not a hypothetical
   one. Confirm the original bug reproduces in the OLD code shape first (read it, don't
   assume RULING-279's research summary is exhaustive), then confirm the new
   typed-request version genuinely rejects the bad input rather than merely "happening"
   to not crash — a validation error is the correct outcome, not a silent pass-through.

5. **Generate real, substantial dummy data for each app**, per whichever approach the
   `zeocore-dogfooding-DESIGN-02` fork's own thinking points toward once it exists (design
   fork not yet decided at charter time — if this stream is spawned before that fork
   resolves, use plausible hand-authored fixture data matching each domain's real shape,
   documented as a placeholder a future round may replace, rather than blocking on an
   undecided fork for a non-load-bearing decision). `agency-data-onboarding-kit`'s own
   `samples/*.csv` (already synthetic-looking — Sarah Johnson @ Acme Corp, etc, per
   RULING-279's research) is a reasonable starting template for that app's own dummy
   data shape, adapted not copied verbatim (attribution/provenance matters even for
   synthetic data borrowed in spirit from another repo).

6. **README and `.env.example`.** The README must state plainly what this repo is
   (a zeocore dogfooding + teaching example, not a production tool), link both source
   repos it rebuilds, and show how to run each app's own example against the dummy data
   with zero real credentials required for the dummy-data path. `.env.example` documents
   what a REAL live-testing session would need (e.g. a Supabase connection string for
   repo 1's own storage layer, if that gets rebuilt too) without containing any real
   value.

7. **NEVER commit a real secret, real client record, or real business figure under any
   framing.** This is RULING-279 §1.3's own absolute prohibition, restated here as this
   charter's own binding scope limit — the executing stream is not authorized to weigh
   this against convenience, ever.

## DoD

Both apps have at least one real tool, `BaseZeoTool`-based, running successfully against
real dummy data, producing real output — proven by Master actually running it after
spawn-completion, not by the executing stream's own report. `pip install zeocore` (from
real PyPI) is what the repo actually depends on. Zero real secrets or real client/business
data anywhere in the committed tree, confirmed by an explicit grep sweep before any
SHIPPED claim (matching this project's own tonight-established discipline of a final
`grep -ri quack` sweep before calling the zeocore rename complete — the same discipline,
applied to secrets instead of naming residue).

## What this charter does NOT do

- Does not decide `zeocore-dogfooding-DESIGN-01` (repo structure) or
  `-DESIGN-02` (secrets/config pattern) — build with a reasonable, documented, explicitly
  provisional choice for each if spawned before either resolves; do not block on them.
- Does not touch either SOURCE repo (`agency-data-onboarding-kit`,
  `business-transformation-tracker`) — this is a fresh rebuild in a new repo, not a PR
  against the originals.
- Does not authorize a local-path/editable dependency on zeocore — the whole point is
  dogfooding the REAL published package.
- Does not authorize committing anything resembling a real secret, real client PII, or
  real business figures, under any framing.
- Does not merge/push to any shared trunk on its own unreviewed authority once the repo
  exists and other seats may be working in it — same merge-ritual discipline as every
  other work_repo this project touches, once this repo has more than one contributor.

## Sequencing

Spawn-ready immediately — the two open design forks are explicitly non-blocking per
scope item 5's own instruction. Master spawns at capacity; the operator may reorder.

## First act on spawn

`zeo --locate quackverse-dogfooding <sows>` (a fresh chain — this charter's own filing IS
`n:1`; the executing stream's first real SOW is `n:2`, `supersedes: 1`). Confirm
`zeroemployeeorg/zeocore-examples` still does not exist immediately before creating it.
Read RULING-279 in full, then both source repos' real current content directly (do not
trust this charter's own summary as exhaustive — it is itself one layer removed from the
original research).
