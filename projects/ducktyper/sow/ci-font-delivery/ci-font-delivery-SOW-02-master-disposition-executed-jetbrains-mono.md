---
sow: ci-font-delivery
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-09-03
updated: 2026-09-03
supersedes: a
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-ci-font-delivery
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/ci-font-delivery
branch: fix/dtm6/ci-font-delivery-20260903
last_host: rodrivera
last_head_sow_repo: fba3453a
last_head_work_repo: c3da054f18db8335d7c95bd5f67d5bc1300885af
issue_first: true
requested_by: "Master dtm6 disposition on org PR #407, 2026-09-03"
ledger:
  - claim: jetbrains-mono-fetch-verify-step-written
    state: SHIPPED
    commit: "ducktyper@PENDING - written and locally behaviorally tested, commit lands with this rev's next update once verify-ci is certified"
    check: "the exact step body extracted from release.yml and run standalone against a real fonts.manifest copy in /tmp/release-step-test -> all 4 JetBrainsMono-*.woff2 fetched via the pinned-commit raw.githubusercontent.com URL and sha256-verified byte-identical to fonts.manifest; a second run with one file's bytes deliberately corrupted -> non-zero exit, fail-closed confirmed behaviorally, not just read from the if-branch; release.yml itself parsed with python3 yaml.safe_load -> valid YAML"
    gate: "local script execution (happy path + deliberate-corruption fail-closed path), pending make verify-ci run in this worktree"
  - claim: fontsource-checked-per-master-disposition-no-match-structural
    state: FINDING
    commit: "org@<this-sow-commit>"
    check: "downloaded and extracted @fontsource/space-grotesk@5.3.0 (current) and @4.0.0 (oldest available major), @fontsource/source-serif-4@5.3.0 (current) and @4.5.0 (oldest available major) from the npm registry tarballs directly -> every version of both packages ships ONLY unicode-range-subsetted .woff/.woff2 (e.g. space-grotesk-latin-400-normal.woff2), find -iname '*.ttf' across all four extracted packages -> 0 results. fonts.manifest's pins for these two families (SpaceGrotesk-Regular.ttf, SpaceGrotesk-VariableFont_wght.ttf, SourceSerif4-{Regular,Italic,Bold,BoldItalic}.ttf) are all raw unsubsetted TTF - a structural container-format mismatch, not merely a byte mismatch, so no hash comparison was even necessary to reach a conclusive no-match. Stopped per Master's explicit bound (\"if fontsource also doesn't match: STOP there\")."
    gate: "none — structural format comparison (file extension enumeration across 4 downloaded npm tarballs), not a code gate"
  - claim: cancelrender-fix-extended-to-monofont-seriffont-per-master-authorization
    state: SHIPPED
    commit: "ducktyper@PENDING - applied + prettier-formatted, commit lands once make verify-ci certifies"
    check: "git diff -- packages/comic-episodes/src/MonoFont.tsx packages/comic-episodes/src/SerifFont.tsx -> pure anchored insertion (done=true before cancelRender, same shape as FontRegistry.tsx/BrandFont.tsx, explicit comment naming this as beyond Sparring's audit scope, extended by Master's explicit authorization); npx prettier --write on all 4 touched files -> only the 2 new ones needed reformatting, both now clean; wc -l MonoFont.tsx 107 (was 91), SerifFont.tsx 111 (was 95)"
    gate: "make verify-ci — running, see restaufwand"
done_when: "both PRs open and green against zeroemployeeorg/ducktyper: (1) font-delivery (release.yml JetBrains Mono step), (2) cancelRender-hygiene (4 files); Space Grotesk/Source Serif 4 pin question routed onward by Master to Principal/Operator, not this stream's to resolve further"
restaufwand: "1) make verify-ci run to completion on fix/dtm6/ci-font-delivery-20260903 with all 5 changed files (release.yml + 4 tsx files) — in progress at filing time; 2) once green, commit release.yml (font-delivery, own commit) and the 4 tsx files (cancelRender-hygiene, own commit) SEPARATELY (one concern per commit, per CLAUDE.md s4), push, open both PRs against zeroemployeeorg/ducktyper citing the packages/image finding in the hygiene PR body per Master's instruction; 3) update this SOW's ledger commit: fields from PENDING to real shas; 4) report both PR URLs + this rev to Master dtm6"
---

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** PROGRESS

# ci-font-delivery SOW-02 — Master's disposition on PR #407 executed

Supersedes SOW-01 (`rev: a`). Master (`dtm6`) reviewed org PR #407, read the
checkpoint doc and full SOW-01, and issued three dispositions plus one
separate note. This rev executes all three.

## Disposition 1 — JetBrains Mono APPROVED, Space Grotesk/Source Serif 4 NOT

Master approved the `v2.304` / `cd5227bd1f61dff3bbd6c814ceaf7ffd95e947d9` pin
as filed and directed building the fetch+3c-verify step for JetBrains Mono
now. For the other two families, Master explicitly rejected proceeding with
either "best candidate" pin (reasoning: my own local sha256 checks against
every tag/release/mirror already ARE what 3c's CI gate would do — committing
a pin already proven to mismatch just reproduces a known failure in CI for
free, not new information). Instead: check `@fontsource/space-grotesk` and
`@fontsource/source-serif-4` on npm, bounded (current + one or two recent
majors), then STOP if no match — this becomes a brand-fidelity question for
Principal/Operator, not mine to keep chasing.

**Fontsource result: no match, and structurally cannot match — checked and
stopped, per the bound.** Downloaded the actual npm tarballs (not just
metadata) for `@fontsource/space-grotesk@5.3.0` and `@4.0.0` (oldest
available major), and `@fontsource/source-serif-4@5.3.0` and `@4.5.0`
(oldest available). Every version of both packages ships **only**
unicode-range-subsetted `.woff`/`.woff2` files (e.g.
`space-grotesk-latin-400-normal.woff2`, `source-serif-4-vietnamese-400-normal.woff2`)
— `find -iname '*.ttf'` across all four extracted packages returns zero
results. `fonts.manifest`'s pins for these two families are all raw,
unsubsetted `.ttf` (`SpaceGrotesk-Regular.ttf`,
`SpaceGrotesk-VariableFont_wght.ttf`, `SourceSerif4-Regular.ttf`,
`-Italic.ttf`, `-Bold.ttf`, `-BoldItalic.ttf`). This is a **structural
container-format mismatch** — fontsource has never shipped a `.ttf` at all,
in any version checked — so no per-file hash comparison was even necessary
to reach a conclusive no-match; the format itself rules it out. Stopped
here, per Master's explicit instruction, rather than widening further
(no `@fontsource-variable/*` check, no other npm font-package families
tried — out of the bound Master set).

**This confirms Master's own framing:** the vendored Space Grotesk / Source
Serif 4 bytes are not reproducible from any upstream source found so far —
GitHub releases (checked SOW-01), the Google Fonts mirror (checked SOW-01),
or fontsource (checked here). Routed onward by Master to Principal/Operator
as a brand-fidelity question, not chased further by this stream.

## Disposition 1 (continued) — JetBrains Mono fetch step built

Added a new `.github/workflows/release.yml` step, "Fetch pinned brand-font
bytes (RULING-424 3a/3c)", inserted immediately before "Run the complete
repository gate (CI shape)" (so the fonts are in place before
`compose-fixture-smoke` runs). Pure insertion — `git diff --stat` shows
`+49` lines, `0` removed. Scoped explicitly to JetBrains Mono only, with an
inline comment naming that Space Grotesk/Source Serif 4 remain blocked and
must not be added without a fresh checkpoint pass.

Mechanism: for each of the four required `.woff2` files, `curl`s from
`https://raw.githubusercontent.com/JetBrains/JetBrainsMono/<pinned-commit-sha>/fonts/webfonts/<file>`
into `packages/assets/public/fonts/` (the exact path `make link-fonts`
targets locally), then verifies the fetched bytes' sha256 against the
existing `fonts.manifest` entry for that filename, `exit 1` on any mismatch.

**Behaviorally tested locally before trusting it, not just read:**
extracted the step's exact shell body and ran it standalone in
`/tmp/release-step-test` against a real copy of `fonts.manifest` — all four
files fetched via the pinned-commit URL and verified byte-identical.
Separately, deliberately corrupted one fetched file's bytes and re-ran the
verify function alone — confirmed non-zero exit (fail-closed), not just
inferred from reading the `if` branch. Both the happy path and the failure
path are proven, not assumed.

## Disposition 2 — cancelRender-hygiene fix: commit past the packages/image red

Master read the SOW-01 A/B stash proof and agreed: `release.yml` doesn't run
`make build` at all, so the proven-pre-existing, proven-unrelated
`packages/image` break doesn't touch what actually gates a release, and the
fix itself is proven non-regressive on everything that does matter. Cleared
to commit past it — see `restaufwand` for the commit/PR step, pending
`make verify-ci`'s fresh certification (now including the two newly-touched
files below) at filing time.

## Disposition 3 — extend the fix to MonoFont.tsx and SerifFont.tsx

Master authorized extending the same one-line `done = true` fix to
`packages/comic-episodes/src/MonoFont.tsx` and `SerifFont.tsx` (the same
catch-shape defect Sparring's audit didn't name, per SOW-01's Discipline
ledger finding), explicitly as a Master-authorized extension beyond
Sparring's own audited scope — not this stream overriding that scope on its
own authority. Applied identically to the `FontRegistry.tsx`/`BrandFont.tsx`
shape, each site's comment explicitly states it is "beyond Sparring's named
audit scope ... applying for consistency" per the instruction's exact
phrasing, not silently folded in as if Sparring had audited these too.
Reformatted with `npx prettier --write` (only the two new files needed it;
the two from SOW-01 were already clean) — `git diff` confirms pure anchored
insertions after formatting, no unrelated lines touched.

## Not mine — noted, not acted on

- `packages/image/src/renderer/remotion-stub.tsx`'s missing `cancelRender`
  re-export: Master is dispatching a separate stream. Not touched here.
- The missing durable landing of
  `SPARRING-FINDING-FONTREGISTRY-CANCELRENDER-HYGIENE-2026-09-03.md` on
  `origin/main`: Master is chasing this separately. Not re-investigated here.

## Carry-forward / resume pointer

1. Check `make verify-ci` completion (log: `/tmp/verify-ci-run2.log` on this
   machine) on `fix/dtm6/ci-font-delivery-20260903` with all five files
   (release.yml + FontRegistry.tsx + BrandFont.tsx + MonoFont.tsx +
   SerifFont.tsx). If green: proceed to step 2. If red: diagnose per
   CLAUDE.md §7 before touching anything — do not assume it's the known
   packages/image break (`verify-ci` doesn't reach the `build` stage at
   all, so a red here would be new and real).
2. Commit in TWO separate commits (one concern each, §4 APPLY≠COMMIT +
   §EXPLICIT-PATHSPEC): (a) `.github/workflows/release.yml` alone —
   font-delivery; (b) the four `.tsx` files alone — cancelRender-hygiene.
   Push, open two PRs against `zeroemployeeorg/ducktyper`. The hygiene PR
   body MUST cite the `packages/image` finding as a known,
   proven-pre-existing, proven-unrelated red (Master's explicit
   instruction, so nobody mistakes it for something the PR caused).
3. Report both PR URLs to Master `dtm6` (this response satisfies that via
   chat; a future rev should still record the URLs in the ledger once real
   commits exist).
