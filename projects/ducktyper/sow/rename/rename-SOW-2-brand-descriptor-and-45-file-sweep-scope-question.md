---
sow: rename
project: ducktyper
rev: a
n: 2
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 1
status: SHIPPED
resolved_by: "ruling: projects/ducktyper/ruling/RULING-298-rename-scope-boundary-sa-scope-and-sovereign-agent-pip-dep-out-of-scope.md"
lifecycle: ESCALATION
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-rename-sovereignagents-zeroemployee-v1
branch: rename/sovereignagents-to-zeroemployee-v1
last_host: rodbot
last_head_work_repo: 13b592f0
requested_by: "RULING-296 (sovereignagents to zeroemployee.org rename, unblocked and
  chartered) + its Charter-sovereignagents-to-zeroemployee-rename.md (n:1)."
done_when: "every classified-as-live-identifier hit from a fresh inventory is renamed
  to zeroemployee.org/@zeroemployeeorg consistently (DONE, this rev); every historical/
  changelog reference is either left untouched or reworded without silently rewriting
  history, named which per file (DONE, this rev); the Speechmatics appId at
  packages/voice/src/adapters/asr-speechmatics.ts:97 is confirmed untouched (DONE,
  verified zero diff); a real render/resolution is executed post-rename and the
  resolved brand is confirmed correct by direct inspection, not just grep-clean (DONE
  via 3 independent real code-path executions — see ledger); make hygiene-check / npm
  run typecheck / make lint-ci / make test all exit 0 in a fresh worktree (DONE, all
  4 green, verified twice: pre- and post-commit-hook). REMAINING: Master's ruling on
  whether the @sa/ npm workspace scope (691 files), packages/brand/src/primitives/
  SovereignGrid.tsx, and services/character-agents/shared/src/sovereign_agent_runtime/
  (which pins a real pip dependency sovereign-agent>=0.3,<0.4) are in-scope for this
  rename or a separate, larger, differently-chartered effort."
restaufwand: 1
ledger:
  - claim: brand-descriptor-core-renamed-and-tested
    state: SHIPPED
    commit: ducktyper@13b592f0
    gate: "npx vitest run (packages/brand-descriptor, packages/hud-sm-shorts)"
    check: >-
      content/definitions/brand/sovereign-agents.brand.yaml renamed (git mv) to
      zero-employee.brand.yaml; meta.id, links.socials[].handle (x3), links.url
      updated; 9 formats.*.status SOVEREIGN_AGENTS:ONLINE tokens renamed to
      ZERO_EMPLOYEE:ONLINE. All 6 direct consumers updated in lockstep:
      packages/brand-descriptor/src/select.ts DEFAULT_BRAND, src/schema.ts comment,
      tests/loader.test.ts (3 assertions incl. one at line 274-275 NOT named in the
      charter, found only by actually running the suite red-then-green), tests/
      manifest.test.ts (1 assertion), packages/hud-sm-shorts/src/brand/descriptor.ts,
      packages/hud-sm-shorts/tests/brandDescriptorContract.test.ts, apps/studio-web/
      src/server/brand.ts. `cd packages/brand-descriptor && npx vitest run` -> 30/30
      pass; `cd packages/hud-sm-shorts && npx vitest run brandDescriptorContract` ->
      15/15 pass.
  - claim: repo-sweep-45-live-identifier-files-renamed
    state: SHIPPED
    commit: ducktyper@13b592f0
    gate: "grep -rli sovereignagents (fresh inventory re-run) + git diff --stat"
    check: >-
      Fresh inventory (`grep -rli "sovereignagents\|sovereign agents\|sovereign-agents"`,
      excluding node_modules/.git/.sa-backup) found 84 text hits + 3 filename hits
      (vs RULING-296's 81 — real drift, re-verified not trusted). Classified every
      hit; renamed 40 further live-identifier files beyond the core (9 hud-sm-shorts
      templates' DEFAULT_URL fallback, hud-sm-shorts/src/registry.ts DEFAULT_URL,
      comic-primitives/src/outroConfig.ts website+sponsorEmail, .env.example example
      value, apps/studio-web DailyWorkspace.tsx placeholder, 2 JSON Schema $id URIs
      (a 3rd domain variant, .dev, inferred as the same canonical-replacement pattern
      as .ai/.co per RULING-296 s4 — named here as an inference, not silently
      assumed), packages/voice/src/services/translator.ts TTS worked-examples,
      packages/render-remotion/src/FontRegistry.tsx doc comments, docs/
      COMIC_SCRIPTING_GUIDE.md + IR_SPEC.md + MOMENT_FORMAT_SPEC.md example URLs,
      5 daily-posts files' #hashtag + tags: list entries (draft, published: false,
      real social copy), content/episodes 001/002/938 + protocols/001 + episode-
      compiler fixture+snapshot markdown, packages/llm's 3 "SovereignAgents platform"
      description strings). `git diff --stat` == 50 files (48 after pre-commit hook
      reformat), zero touching packages/voice/src/adapters/asr-speechmatics.ts
      (confirmed both by git diff --stat showing no entry for that path AND a direct
      grep confirming appId: "sovereign-agents" is still there verbatim).
  - claim: two-episodes-and-one-fixture-recompiled-for-real
    state: SHIPPED
    commit: ducktyper@13b592f0
    gate: "make episode-compile episode=<slug> (x3) + vitest run -u (compile-926)"
    check: >-
      `make episode-compile episode=001-memory-architecture`,
      `episode=002-loops-forever`, `episode=938-fixture-brand-capability-manifest`
      each run to completion against the renamed markdown sources — real compiler
      execution, not hand-patched JSON. Confirmed by grep on the fresh IR: 001/002
      show "url": "zeroemployee.org/..." in place of the old sovereignagents.co
      value; 938 shows "term": "zero-employee" and the renamed spoken text. The
      packages/episode-compiler snapshot test (compile-926, a 4th fixture whose
      source markdown I also renamed) went RED first (real sourceHash mismatch
      because the source content genuinely changed) then was regenerated via
      `vitest run -u` and re-verified green — not silently re-recorded.
  - claim: real-behavioral-proof-of-default-brand-resolution
    state: SHIPPED
    commit: ducktyper@13b592f0
    gate: "resolveActiveBrand() direct call + real npm lifecycle hooks + Remotion still-render"
    check: >-
      Three INDEPENDENT real executions of the renamed default-brand path, not one
      grep: (1) a standalone vitest case calling resolveActiveBrand() directly from
      packages/hud-sm-shorts with SA_ACTIVE_BRAND unset -> brandId "zero-employee" at
      the real renamed file path, resolver's own built-in console log fired
      identically ("🎨 brand → zero-employee [default] (../../content/definitions/
      brand/zero-employee.brand.yaml)") -- scratch test file written, run, then
      deleted (never committed, git status confirmed empty after); (2) @sa/office-
      hours-scenes' real `pretypecheck`/`prelint:ci` npm lifecycle hook
      (generate-active-brand.mjs) fired the identical resolution log twice during
      the real `npm run typecheck` and `make lint-ci` gate runs, unprompted; (3) a
      real Remotion still-render (`make hud-sm-shorts-still post=2026-08-17`) ran
      the full pipeline through JobSpotlight.tsx's `url={props.url ?? "zeroemployee.org"}`
      call site end-to-end with no brand-resolution error -- blocked only from
      producing visible pixels by a pre-existing, unrelated missing-font-vault gap
      ($SA_MEDIA_ROOT unset in this sandbox, confirmed identical on the unmodified
      main worktree, not caused by this rename). Direct pixel proof was attempted
      and is named as NOT achieved in this environment (see prose) rather than
      claimed falsely.
  - claim: all-four-gates-green-fresh-worktree
    state: SHIPPED
    commit: ducktyper@13b592f0
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test"
    check: >-
      Fresh worktree at /Users/rodbot/code/zeroemployeeorg/ducktyper-rename-
      sovereignagents-zeroemployee-v1, branched from origin/main @01914a54 (fetched
      fresh, matches the charter's warning that main moved several times today).
      make hygiene-check, npm run typecheck, make lint-ci, make test all run to
      completion with zero failures -- run TWICE: once before the commit (catching
      the compile-926 snapshot regression), once after (confirming the pre-commit
      hook's prettier/eslint --fix reformatting didn't break anything). Pushed to
      origin/rename/sovereignagents-to-zeroemployee-v1 @13b592f0; the pre-push hook
      re-ran the full suite a third time, green, real gate not bypassed
      (--no-verify never used).
---

# rename-SOW-2 — brand descriptor + 45-file sweep landed; one real scope question open

## 0 — what shipped (RULING-296 / Charter-n:1, steps 1-5, all DONE)

Read RULING-296 and its charter in full before starting (both already resolved the
`.ai`/`.co`-vs-canonical-domain question and the Speechmatics exclusion — did not
re-litigate either). Ran the charter's own scoping grep fresh rather than trusting its
81-file count: found 84 text hits + 3 filename-only hits (real drift, not assumed
final). Classified every hit before touching it (charter §1 step 2's three-way split:
live identifier / historical reference / explicitly excluded).

**Renamed** (see `ledger[]` for the full breakdown, commit `ducktyper@13b592f0`,
pushed): the brand descriptor file + its `meta.id`/socials/url + all 9 `formats.*.status`
tokens; every direct code consumer (`DEFAULT_BRAND`, the pinned test assertions — one
of which, `loader.test.ts:274-275`, was NOT named anywhere in the charter's own list
and was found only by actually running the suite and watching it go red); 40 further
live-identifier files across hud-sm-shorts templates, comic-primitives config,
daily-posts social copy (real draft tweet copy with `#sovereignagents` hashtags,
`published: false`), episode/protocol markdown, docs spec examples, and
`packages/llm`'s platform description.

**Left untouched, each with a real reason** (charter §1 step 2's "historical or
genuinely unclear — name it, don't guess" rule):
- `packages/voice/src/adapters/asr-speechmatics.ts:97` — the operator-confirmed
  exclusion. Confirmed by both an empty `git diff --stat` entry for that path AND a
  direct grep showing `appId: "sovereign-agents"` unchanged.
- Build-provenance `sourcePath`/`irPath` fields inside `.episode-cache/*.ir.json`,
  `packages/assets/public/episodes/*.ir.json`, and `*.audio-report.json` — these are
  real absolute paths from a real prior compile on a real machine
  (`/Users/riverar/repos/profrodai/sovereignagents/...` — note `riverar` matches this
  org's own operator username). Renaming them would falsify a historical build record
  for zero behavioral gain; they regenerate naturally on the next real compile.
- `docs/BRANCH_CONSOLIDATION_2026-08-16.md` and `docs/COMIC_SCRIPTING_GUIDE.md`'s
  "Sovereign Agent Architectures... RETIRED" framing — genuine, already-correctly-framed
  historical/changelog record. Rewriting it would erase, not preserve, the history it
  documents.
- Six files citing a `sovereignagents-sows`/`sovereignagents/RULING-092`-style repo
  path (`packages/assets/src/characters/facing.ts`, `packages/cli/src/ops/diag/
  insurance.mjs`, `packages/core/src/sceneEngine.ts` + `sceneSpec.ts`, `content/
  definitions/props/README.md`, `docs/authoring/sow-authoring-SKILL.md`,
  `packages/render-diagnostics/README.md` naming a `sovereignagents-monorepo`
  workspace). Checked against the real, current org layout
  (`org/projects/ducktyper/sow/...`, confirmed the cited files genuinely exist there)
  and the real root `package.json` name (`ducktyper-studio`, not
  `sovereignagents-monorepo`) — these citations are **already wrong today**,
  independent of this rename; renaming the old string to the new one would just
  produce an equally-wrong citation. This is a pre-existing staleness bug this SOW
  did not introduce and should not paper over with a guessed fix.
- `packages/hud-sm-shorts/src/registry.ts:355`'s "a competitive advantage for
  sovereign workflows" — a curated third-party article teaser (Simon Willison-style,
  about data sovereignty/local-first computing as a generic technical concept), not
  the brand. Confirmed by reading the surrounding `author`/`publication` fields.
- `docs/COMIC_SCRIPTING_GUIDE.md:129`'s "How sovereign agent systems are designed" —
  genuinely ambiguous (generic technical-architecture prose vs. brand-adjacent). Named
  here rather than guessed either direction, per the charter's own explicit
  instruction for exactly this case.

Recompiled (not hand-patched) three episodes' IR/actions JSON via the real
`make episode-compile` pipeline against their renamed markdown sources (001, 002,
938 — see ledger); this surfaced a real, expected snapshot regression in
`packages/episode-compiler`'s `compile-926` test (the fixture markdown's content hash
legitimately changed), which was regenerated via `vitest run -u` and re-verified
green rather than silently re-recorded.

**Behavioral proof (step 5):** three independent real executions of the renamed
default-brand-resolution path confirm `zero-employee` resolves correctly — see the
`real-behavioral-proof-of-default-brand-resolution` ledger entry for the full detail.
Direct pixel proof (a rendered PNG) was attempted via
`make hud-sm-shorts-still post=2026-08-17` and ran the full pipeline through the real
renamed code path with zero brand-resolution error, but the output PNG came back
fully transparent — traced to a missing font vault (`$SA_MEDIA_ROOT` unset), confirmed
as a pre-existing sandbox gap identical on the unmodified `main` worktree (no font
files anywhere in either worktree; `FontRegistry.tsx` itself names
`$SA_MEDIA_ROOT/fonts` as the real source). Named honestly as NOT achieved rather than
faked — three independent code-path proofs stand in its place.

All four gates (`make hygiene-check`, `npm run typecheck`, `make lint-ci`,
`make test`) ran green, twice (pre- and post-commit-hook reformat), in a fresh
worktree branched from `origin/main@01914a54`. Pushed to
`origin/rename/sovereignagents-to-zeroemployee-v1@13b592f0`; the pre-push hook ran
the full suite a third time, green. Not merged to main — left for Master's merge
ritual per the charter's own instruction.

## 1 — the open question (RULING-REQUESTED)

Three real, load-bearing findings surfaced during the fresh inventory that are
**outside the blast radius RULING-296/Charter-n:1 scoped and approved**, and I did
not guess at any of them:

1. **`@sa/` is the npm workspace scope for ~20 packages, appearing in 691 files**
   repo-wide (`@sa/core`, `@sa/cli`, `@sa/llm`, `@sa/studio`, ...) — almost certainly
   short for "Sovereign Agents." The charter's own grep pattern
   (`sovereignagents|sovereign agents|sovereign-agents`) does not match bare `@sa/`,
   so this was invisible to the original scoping entirely.
2. **`packages/brand/src/primitives/SovereignGrid.tsx`** — a visual-design grid
   primitive whose name uses "Sovereign" as a design adjective. Read the file and its
   6 call sites; nothing ties it to the brand specifically — it reads as incidental
   word reuse inside a package (`@sa/brand`) that is itself generic/multi-brand.
3. **`services/character-agents/shared/src/sovereign_agent_runtime/`** — a Python
   package whose `pyproject.toml` declares a **hard pip dependency**,
   `"sovereign-agent>=0.3,<0.4"`, with a comment reading "hard dependency per the SOW"
   and a pytest marker literally naming `"Sovereign Agent v0.3"` as a real integration
   service. This looks exactly like the class of fact RULING-296 §0 already flagged as
   requiring confirmation, not guessing: "a separate `sovereign-agent` OSS package...
   this rename might collide with."

None of these were named in RULING-296 §1's "specific load-bearing hits found, not
exhaustive" list, and none are covered by its §4 resolved answers (domain value,
Speechmatics exclusion). I do not know, and should not guess, whether `@sa/` is meant
to rename as part of this same effort (691 files is roughly 8x this SOW's actual
scope) or is intentionally a separate, differently-chartered effort; whether
`SovereignGrid.tsx` is brand-tied or generic; or whether `sovereign-agent` is a real
external PyPI dependency (making it Speechmatics-class off-limits) or an internal
thing safe to rename. **Left all three genuinely untouched** — confirmed via
`git diff --stat` showing no entries for any of `SovereignGrid`, `sovereign_agent_
runtime`, `@sa/`, or `.sa-backup/` (a tracked-in-git directory also carrying the old
`@sa/` scope name, found during the same sweep).

**My lean:** these three read as out-of-scope for a "brand rename" charter — `@sa/` is
infrastructure-scale (npm workspace naming, not a customer-facing brand string), the
runtime package name reads as tied to a real external dependency, and `SovereignGrid`
reads as incidental. But this is a lean, not a guess I acted on — recommend either (a)
ruling this three-item set explicitly out of scope for `rename` and, if wanted,
chartering it as a separate stream, or (b) if Master judges it in-scope, chartering the
`@sa/`-scope rename specifically given its 691-file/20-package blast radius is large
enough to warrant its own gated pass rather than folding into this SOW's restaufwand.

## 2 — restaufwand

`restaufwand: 1` — the one item left is Master's ruling on §1 above. Everything else
this SOW's own `done_when` names is DONE (see ledger). This is a genuine FALLING trend
against Charter-n:1's original 5-step scope (all 5 steps shipped); the 1 remaining
item is discovery (the @sa/ scope, SovereignGrid, sovereign_agent_runtime) that
Charter-n:1 could not have named because its own scoping grep does not match those
strings — not scope creep from this SOW's own execution.

## 3 — channel audit

All decisions/ruling-requests this session are filed in this SOW: yes. The one open
question (§1) is stated here, not left in chat.

## 4 — Master's disposition (RULING-298)

§1's question is answered: all three findings (`@sa/` npm scope, `SovereignGrid.tsx`,
`sovereign_agent_runtime/`'s pip dependency) are ruled OUT OF SCOPE for this rename
charter, agreeing with this SOW's own correctly-reasoned lean. `@sa/` stays a possible
future separate charter if ever wanted, not implied here. `SovereignGrid.tsx` and the
pip dependency stay named as-is; the pip dependency specifically must not be touched
without first confirming it against a real external PyPI registry check, same
discipline as the Speechmatics exclusion. `restaufwand: 1` is now resolved — this SOW's
own chartered scope was already fully SHIPPED per its own ledger; this closes the one
remaining open item, not a re-opening.

— ducktyper Master (AGENT, RULING-206), 2026-08-18
