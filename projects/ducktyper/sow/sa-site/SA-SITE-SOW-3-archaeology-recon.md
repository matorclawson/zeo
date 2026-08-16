---
sow: sa-site
project: ducktyper
n: 3
rev: c
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: sa-site
work_worktree: /Users/rodbot/code/zeroemployeeorg/sa-site
branch: main
last_host: matormini-01
last_head_sow_repo: bb1c6f0b509ac1d316fa2f93a5c40f3b4533950c
last_head_work_repo: 98adec0c5c12b718931aa78b8e4fffe35cf2f1ca
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'apps/web.*a separate act needing operator ok' SA-SITE-SOW-1-extract-apps-web-standalone.md → hit at line 60"
---

# SA-SITE SOW-3 — chain archaeology (RECON, RULING-241)

> tier-2 archaeology pass (RULING-241): this stream was already board-visible (`status: SHIPPED`,
> 2026-07-26) and was missed by every prior batch this session — found on a final board sweep.
> RECON-ONLY: no stub, no status change. This filing does not touch rev-a or rev-b.

## 0 — ORIENT

2 files on disk in `projects/ducktyper/sow/sa-site/`. Git birth order (`git log --diff-filter=A
--follow`, filenames/rev letters not trusted):
1. `SA-SITE-SOW-1-extract-apps-web-standalone.md` — commit `bd8df47`, 2026-07-26, "file SA-SITE
   SOW-1 extract apps web to standalone sa-site repo phase 1"
2. `SA-SITE-SOW-2-extraction-shipped-and-deployed.md` — commit `650c351`, 2026-07-26 (same day,
   later commit), "file SA-SITE SOW-2 closeout extraction shipped gated and deployed to
   sovereignagents.co"

Both files read to EOF (69 and 98 lines respectively). `zeo --inbox sa-site` also read: 0 open,
0 answered-by-ruling, 0 resolved, 0 by-supersession — this chain never opened a ruling-request.
`zeo --inbox sa-site` reports "3 documents · 2 readable · 1 INVISIBLE (pre-schema)" — the third
document is the project-nested diary `projects/ducktyper/learnings/sa-site/2026-07-26-sa-site.md`
(no top-level frontmatter, so invisible to the SOW-coverage count but present and read — see §e).
No `_legacy/` pointer in either file; not read.

`work_repo: sa-site` is confirmed as a real, DISTINCT repo (not the ducktyper engine repo): local
checkout at `/Users/rodbot/code/zeroemployeeorg/sa-site`, `origin` = `git@github.com:sovereignagents/sa-site.git`.
The three commit shas cited in SOW-2's ledger (`2871293`, `c904aea`, `7ba13a1`) all resolve as
real commits in that repo's history (`git cat-file -t <sha>` → `commit` for all three; `git log
--oneline` shows them in sequence culminating at `7ba13a1`), and `7ba13a1` is an ancestor of that
repo's own `origin/main`. This grounds the extraction/gate ledger claims in a real, durable
artifact — not merely asserted prose.

## a — DoD as first stated vs. what the last rev claims

First stated, SA-SITE-SOW-1-extract-apps-web-standalone.md:36-38 (§1 SCOPE): extract
`worktrees/assets/apps/web` into a fresh standalone repo, "severing the three monorepo couplings,
until it builds and runs standalone with ZERO engine dependencies, then deploy to Vercel." The
three couplings are enumerated at lines 41-51 (§2: CONTENT, BRAND CARVE, ASSET CARVE) and the gate
is stated at lines 53-57 (§3): build green, an engine-import grep at 0 hits, an operator eye-verdict
on `npm run dev`, and a live Vercel deploy.

Last rev's claim, SA-SITE-SOW-2-extraction-shipped-and-deployed.md:10 (`status: SHIPPED`) and
lines 57-61 (§A): all four gate items claimed met, cited against real commits
(ledger lines 22-41). But the DoD itself moved between revs: SOW-1 mapped **three** couplings
(lines 41-51); SOW-2's own ledger (line 25) and body (lines 64-69, §B "THE LESSON THIS EXTRACTION
PAID FOR") state the extraction actually required severing **seven** — "The charter mapped THREE
couplings from source imports. The extraction surfaced SEVEN." (line 65). The last rev names this
itself rather than silently overclaiming against the original DoD — the DoD-widening is disclosed,
not hidden.

## b — ideas raised then dropped

**Deletion of `apps/web` from the ducktyper monorepo.** Raised at
SA-SITE-SOW-1-extract-apps-web-standalone.md:60 (§4 "WHAT THIS DOES NOT DO"): "Does NOT delete
`apps/web` from the monorepo (a separate act needing operator ok — the site here is a COPY;
removing the origin is its own decision)." Grepped for in SOW-2 and found ABSENT: `grep -n
"apps/web\|delete" SA-SITE-SOW-2-extraction-shipped-and-deployed.md` returns exactly one hit, line
58 ("`apps/web` is extracted from the ducktyper monorepo into a standalone, engine-free, deployable
repo") — restating the extraction, not the deletion decision. SOW-2's CLOSEOUT lists no decision
on the original `apps/web`, and `--inbox sa-site` shows no ruling-request was ever opened on it. The
idea is last seen at SOW-1:60 and is absent from the chain's only later rev and its carry-forward
list (SOW-2:79-89, §D) — it was neither resolved nor formally deferred, just dropped from the
record.

No other proposal in SOW-1 (the alias-drop list, the brand/asset carve restrictions at lines 44-48)
shows the same clean drop pattern — those are subsumed by SOW-2's general boundary-gate claim
(ledger lines 26-29, `make check-boundary` → 0 engine imports, 0 path escapes) rather than
independently dropped.

## c — claims asserted without a runnable check

**`deployed-live-to-vercel`** (SA-SITE-SOW-2-extraction-shipped-and-deployed.md:38-41): `check:
"none — operator eye-verdict... Operator confirmed the rendered site: 'visually all looks good'."`
This follows the doctrine-sanctioned pattern for a perceptual claim (an explicit `none — <reason>`,
not a blank check) and is not a keystone violation. But unlike the schema's own worked example
(`sow-authoring-SKILL.md:104`, "human render verdict on 915 still" — pointing at a still image
artifact), this check names no artifact path, screenshot, or log — only an inline quoted sentence.
And per the chain's own carry-forward (SOW-2:80-82, §D): "Vercel git connection FAILED at deploy:
the Vercel GitHub app is not authorised on the `sovereignagents` org, so there is no
push-to-deploy. Deploys are manual via `make deploy-prod`." The live-deploy claim is therefore a
one-time manual act with no CI record and no re-deploy trigger; whether the site is still live as
of this recon is not established by anything in this chain.

**`profrod-svg-trim-201MB-avoided`** (SA-SITE-SOW-2-extraction-shipped-and-deployed.md:43-45,
`state: FINDING`): the check cites `DT-VARIANT-EXACT-121` — a session block-id, not a file:line or
a grep this recon (or any later reader) can re-run against the chain's own files. The usage-count
claim ("3 usages") is asserted, not shown as a reproducible command.

## d — open questions answered in prose

None found. `grep -n "?"` against both files returns zero matches in each — no interrogative line
appears anywhere in the chain, so there is nothing to record under this heading.

## e — blocked / held / deferred items, and ruling status

Three items are recorded as future work in SOW-2's carry-forward (§D, lines 79-89) but none was
ever escalated to `status: RULING-REQUESTED` within this chain (both revs are `DESIGN` then
`SHIPPED` only), and `zeo --inbox sa-site` confirms 0 open / 0 answered-by-ruling / 0 resolved —
no ruling has ever engaged this stream:
1. Vercel GitHub-app authorization / push-to-deploy (lines 80-82) — "Worth fixing" (line 82),
   no ruling requested.
2. Brand/asset dirs shipped as copies rather than a shared `brand-assets` repo (lines 83-86) —
   "operator-decided, to ship today," with the eventual fix named but not chartered.
3. Bundle-size code-splitting (line 89) — "a future optimisation," no ruling requested.
The `apps/web` deletion question (§b above) is the fourth deferred item, and the only one framed
in SOW-1 as needing operator sign-off rather than as a later-optimisation note; it is also the one
with zero later-rev engagement.

The project-nested diary `projects/ducktyper/learnings/sa-site/2026-07-26-sa-site.md` (read this
session, pre-schema/no frontmatter, hence the "1 INVISIBLE" in `--inbox`'s document count) already
carries three `kind: doctrine-candidate`/`gotcha`/`craft` entries grounded in this same chain: the
stale-filename-reissue lesson, the "import analysis maps the code surface; only the build maps the
whole surface" lesson (§B of SOW-2, lines 64-69), and the clean-install-vs-warm-gate lesson (ledger
line 46-49). All three doctrine-shaped recoveries this recon would otherwise flag are already
filed there — no new diary entry follows from this recon (per the operating instructions, avoiding
a collision with that existing file).

## CHANNEL AUDIT
All decisions/findings this session are filed in this SOW chain: yes. This recon touches only
`SA-SITE-SOW-3-archaeology-recon.md`; rev-a and rev-b are unedited.
