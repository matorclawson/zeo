---
ruling: "279"
title: "zeocore dogfooding, chartered: rebuild two existing public course-artifact repos
  (agency-data-onboarding-kit, business-transformation-tracker -- both zeroemployeeorg,
  both small single-push notebook/script artifacts with zero structured I/O and zero
  tests today, confirmed by direct research before this ruling, not assumed from their
  names) as two separate zeocore-powered example applications, living in a new public
  repo zeroemployeeorg/zeocore-examples. Purpose, per the operator's own words: live
  battle-testing of zeocore against real capability shapes, and a teaching example for
  other little Claudes building applications with zeocore. Data discipline, locked with
  the operator: dummy/synthetic data only in the public repo -- no real client records,
  no real secrets; the operator will provide real API keys locally via .env for live
  testing, never committed. Repo scope confirmed via AskUserQuestion: rebuild BOTH
  source repos (not one), as two separate example apps in one dogfood repo, not split
  across two repos."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator directive, 2026-08-17, direct to Master: dogfood and battle-test
  zeocore live, scaffold a repo, rebuild agency-data-onboarding-kit and
  business-transformation-tracker completely powered by zeocore, public repo but no
  real keys/sensitive data -- dummy data relevant to the target user instead. Locked via
  AskUserQuestion this session: both repos rebuilt (not one), living in
  zeroemployeeorg/zeocore-examples (not named after either source repo)."
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [quackverse-dogfooding]
genre: ruling
conformance: "quackverse-dogfooding-CHARTER-01 exists, assigns a spawnable stream scope
  matching this ruling's own decisions (both apps, one repo, dummy data, real keys never
  committed); the two named genuine design forks (repo structure for two apps in one
  repo, secrets/config pattern) are filed as design/ genre per RULING-286, not decided
  here; zeroemployeeorg/zeocore-examples exists as a real, public, empty-or-scaffolded
  GitHub repo before the charter is treated as spawnable"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other
  project's counter. Does not touch RULING-286's own still-open Sparring-cosign
  question -- uses the design/ genre this session already confirmed live and correctly
  scoped with zero-employee's own Master, does not re-litigate the genre itself."
---

# RULING-279 — zeocore dogfooding chartered: rebuild two course artifacts as zeocore-examples

## 0 — what prompted this, and what was verified before ruling

The operator, immediately following tonight's zeocore extraction/release work, asked for
a live dogfooding project: prove zeocore works by rebuilding real capability-shaped code
with it, publicly, as an example other agents building on zeocore can learn from. Two
candidate source repos were named directly: `agency-data-onboarding-kit` and
`business-transformation-tracker`, both `zeroemployeeorg`, with one idea offered ("rebuild
these completely powered by zeocore") explicitly as an idea to evaluate, not a locked
decision — the operator's own words framed it as one option among possible approaches.

**Verified, not assumed, before ruling:**

- Both repos confirmed real and public via `gh api repos/zeroemployeeorg/<repo>` directly:
  `agency-data-onboarding-kit` (pushed 2025-10-03, language mix Jupyter Notebook 52.5KB /
  Python 28.7KB / PLpgSQL 15.6KB), `business-transformation-tracker` (pushed 2025-10-17,
  Jupyter Notebook 96.6KB / Python 24KB).
- A dedicated research pass (general-purpose agent, `WebFetch` against both repos' real
  README/source content, not assumed from names alone) found: both are course-teaching
  artifacts for the same creator's "Billion" AI-agency curriculum, not production
  software or internal ops tools — single initial push each, 0 stars/forks, unmaintained
  since publish. Neither has any structured I/O today (no pydantic, no dataclasses, bare
  untyped function signatures) and neither has any test suite or CI. This means a zeocore
  rebuild is a genuine rewrite adding a typed layer from scratch, not a port of an
  existing typed layer — named explicitly here so no future reader mistakes this for a
  smaller mechanical-translation task.
- **`agency-data-onboarding-kit`**: ~10-11 separable capabilities (2 pipeline functions +
  ~9 reusable utility functions: email/phone/LinkedIn cleaning, domain extraction, country
  normalization, dedup, completeness scoring). Touches B2B contact/company PII (names,
  work emails, phone, LinkedIn, employer data) — real sensitivity, requiring genuine
  dummy-data design, not a trivial fake. Storage: Postgres/Supabase, schema provided.
- **`business-transformation-tracker`**: ~5 functions, 1 real write operation
  (`submit_weekly_metrics`, already has a fixed named-parameter shape, the closest thing
  to a natural typed-request candidate) plus 4 read/render variants over one DuckDB
  table. Data: self-reported ratios only, explicitly never absolute currency (per the
  original README's own "Privacy First" framing) — no PII at all, dummy data trivial.
- Neither repo maps to an existing project directory under `org/projects/` — this is
  genuinely new scope, correctly requiring a fresh stream, not an addition to an existing
  chain.
- `zeroemployeeorg/zeocore-examples` confirmed NOT to already exist
  (`gh api repos/zeroemployeeorg/zeocore-examples` → 404) before naming it as the target.

## 1 — the ruling: both repos rebuilt, one dogfood repo, dummy data only

Per the operator's own confirmed answers (AskUserQuestion, this session):

1. **Scope: rebuild BOTH source repos**, as two separate example applications, not one.
   The research above shows the two repos exercise genuinely different capability shapes
   (repo 1: many small, PII-adjacent, validation-heavy tools; repo 2: few tools, one real
   write operation, privacy-safe data) — rebuilding both gives a stronger teaching example
   of zeocore used two different ways than either alone would.
2. **Repo: `zeroemployeeorg/zeocore-examples`**, public, new. Named generically (not after
   either source repo) so it can hold both apps without over-committing to one repo's own
   name, and can grow to hold further examples later without requiring a rename.
3. **Data discipline, binding on every stream that touches this repo**: dummy/synthetic
   data only, ever, in anything committed to this public repo. No real client records
   (repo 1's own domain), no real business metrics (repo 2's own domain), no real API
   keys or secrets of any kind. The operator will supply real keys locally via `.env` for
   the operator's own live testing — that file is never committed, and no stream may
   commit anything resembling a real secret under any framing ("just for this test," "it's
   already rotated," etc.) — the same absolute prohibition this corpus already holds for
   `.env` reads elsewhere (`roles/TOOL-RUNBOOK.md`'s own standing deny list, confirmed
   this session still mechanically enforced under bypass mode).
4. **Purpose, stated plainly so a future executing stream does not lose it**: this repo
   exists to (a) genuinely battle-test zeocore against real capability shapes — if
   zeocore's own API is awkward, missing something, or wrong for a real use case, THIS is
   where that gets found, not assumed away — and (b) teach other agents (the operator's
   own words: "other little Claudes") how to build a real application on zeocore, by
   example, not by prose alone.

## 2 — what this ruling does NOT decide (two genuine design forks, filed separately)

Two real, bounded questions surfaced while researching this ruling that are NOT decided
here, per the same restraint this session already applied correctly to the earlier
zeocore-extraction design forks — a real either/or gets a `design/` filing (RULING-286),
not a paragraph buried in this ruling's own prose:

- `zeocore-dogfooding-DESIGN-01-repo-structure.md` — how two example apps should be
  arranged inside one repo (independent top-level app directories vs. a shared
  `zeocore`-usage-pattern library both apps import from, vs. some other real structural
  option).
- `zeocore-dogfooding-DESIGN-02-secrets-and-config-pattern.md` — the concrete mechanism
  for "real keys live locally, dummy data ships publicly" given zeocore's own
  `zeo_core.config` YAML/env-var loader already exists as a candidate tool, versus a
  simpler `.env.example` + manual documentation pattern, versus something else.

Both are filed alongside this ruling, `requested_by: "ruling: 279"`.

## 3 — what this ruling does NOT do

- Does not itself scaffold the repo, write any application code, or generate any dummy
  data — that is the chartered stream's own act, per §4 below.
- Does not decide the two design forks named in §2 — those await their own resolution,
  same as `zeocore-extraction-DESIGN-01`/`-02` from this same session's earlier work.
- Does not authorize touching either SOURCE repo (`agency-data-onboarding-kit`,
  `business-transformation-tracker`) directly — those stay exactly as they are; this is a
  fresh rebuild in a NEW repo, not a PR against the originals, since they belong to a
  different, unrelated course/curriculum context the operator has not asked this stream
  to touch.
- Does not authorize committing any real API key, credential, or genuine client/business
  data under any circumstance — §1.3's prohibition is absolute, not a default to be
  weighed against convenience.

## 4 — reception, and the next act

1. `quackverse-dogfooding-CHARTER-01` (filed alongside this ruling) assigns the actual
   scaffolding work: create the public GitHub repo, set up its own `pyproject.toml`
   depending on the real, published `zeocore` package (not a local path dependency — this
   IS the dogfooding, install it the way any real user would), scaffold both app
   directories, and stand up a working skeleton before either design fork needs to be
   resolved (both apps can start with obviously-placeholder structure/config that the
   design decisions later refine, rather than blocking all work on two decisions that are
   real but not load-bearing for getting started).
2. A future round resolves the two design forks (§2) once enough real implementation
   experience exists to have genuine evidence on both sides — filing them now, before
   building, is intentional: the comparison should inform the build, not be reverse-
   engineered from whatever the first stream happened to do.
3. Master re-verifies every claim of "done" the same way this session's own zeocore
   extraction work was verified throughout — a stream's report is not the check; running
   the actual application against real (dummy) data and confirming real output is.

— MASTER (quackverse), 2026-08-17
