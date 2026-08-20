---
sow: session-handover-2026-08-20
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 6f670cb0
requested_by: "operator, live in-session 2026-08-20: 'we will start a new
  session. prepare a sow handover and everything required for your
  successor'"
resolved_by: null
done_when: "N/A -- this filing's own job is to exist as the successor's
  entry point, not to close a work item."
restaufwand: 4   # (1) fallback-pose-vocabulary design call, real,
  # sharpened twice by evidence this session, not started; (2) Quackster's
  # F1 collision, real, needs its own ruling, not started; (3)
  # RULING-316 §5/§6 (the preference-GP selection algorithm, composeWorld/
  # scene-hero re-enable), the two largest unaddressed pieces of that
  # ruling, deliberately held back pending a fresh dispatch decision
next_three_acts:
  - "Read this SOW in full first. It is the entry point; the ledger below
     names every real open item with its own real evidence trail, so a
     fresh Claude does not need to re-derive state from scratch."
  - "Decide, with the operator if needed, which of the three open items
     (fallback-pose-vocabulary expansion, Quackster's F1 collision,
     RULING-316 §5/§6) to charter next -- none is blocking any other;
     none was silently dropped; all three are real design/scope
     decisions this seat did not have standing to make unilaterally."
  - "Run sow-lint --board fresh before assuming anything about the wider
     fleet beyond ducktyper -- this filing's own ledger is a verified
     snapshot at handover time, not a promise the fleet hasn't moved."
  - "A fourth item, separate from the three design-call items above:
     `cli-productivity-SOW-1` (filed this same session, DESIGN status,
     unstarted) charters five real dt-CLI friction fixes this session
     hit directly, each root-caused with file:line evidence -- the
     SA_MEDIA_ROOT/dt-doctor gap (highest priority, root-caused down to
     the exact command), a Playwright bootstrap gap, false git-branch-
     merged warnings, a pre-push hook re-running the full gate on
     tag-only pushes, and an open investigation into dt's own command
     coverage. Ready to dispatch as its own stream whenever chartered."
ledger:
  - claim: comic-slides-and-covers-fully-merged-independently-verified
    state: SHIPPED
    commit: "ducktyper@6f670cb0"
    check: "Every real item chartered this session across both surfaces
      is merged to ducktyper main and independently re-verified by
      Master with fresh renders before merging -- not trusted from any
      stream's own report alone. See s0-s1 below for the full real
      chain, each entry with its own SOW/ruling citation and commit."
    gate: "fresh renders, viewed directly by Master, for every merge --
      see the per-item citations below"
  - claim: board-regenerated-and-confirmed-accurate-at-handover
    state: SHIPPED
    commit: "N/A -- board regeneration, not a code landing"
    check: "sow-lint --board found a malformed local STATE.md fence
      (a gitignored, generated-only file, confirmed via `git check-ignore
      -v STATE.md` before touching it) blocking the write. Deleted the
      stale local copy and regenerated clean. Fresh board confirms:
      comic-slides-bubbles SHIPPED/16, covers SHIPPED/36,
      covers-palette SHIPPED/8, composition-canvas SHIPPED/1 -- all
      matching this session's own real merges, not asserted from
      memory."
    gate: "sow-lint --board, read directly by Master after the fence
      fix, before writing this filing"
---

# SOW — session-handover-2026-08-20, Rev 1 (successor briefing)

## Why this exists

The operator asked Master to prepare a full handover before starting a
fresh session. Read this in full before doing anything else — it is the
entry point, and the ledger above plus §0-§3 below carry the real state
so a fresh Claude does not need to re-derive it.

## 0 — what shipped this session, in the order it landed

All of the following are merged to `ducktyper` main (`6f670cb0`), each
independently re-verified by Master with a fresh render or a fresh
independent gate/test run before merging — not trusted from any stream's
own self-report alone. Cite the named SOW/ruling for full detail rather
than re-deriving it:

1. **RULING-313** (comic-slides x-slot not enforced) → fixed as a real
   solver hard filter, including a second bug the stream found on its
   own (the `cta` archetype, not just `bubble-over`). `comic-slides-
   bubbles-SOW-12/13`.
2. **RULING-315** (Sparring's own direct review of the RULING-313 batch)
   → confirmed the fix holds; corrected one citation error in Master's
   own `SOW-13` (a "worked example" wrongly attributed to `RULING-310`
   §4 — it was `RULING-313`'s own prose). `comic-slides-bubbles-SOW-14`.
3. **RULING-316** (Sparring's covers batch review + the full selection-
   algorithm program) → §3 (field-vectorizer staircase fix) and §4
   (motif-scatter replacing the panel-clip defect) landed and merged.
   §2 (the `assertCover` pre-render gate) landed and merged. **§5 (the
   full preference-GP selection algorithm) and §6 (`composeWorld`/
   scene-hero re-enable) were deliberately NOT dispatched** — held back
   pending a fresh dispatch decision, named explicitly, not silently
   dropped. `covers-SOW-31/32/33/34`.
4. **RULING-317** (comic-slides baked-geometry validation gap) → H1/H2/
   H9 now validate the actual baked/rendered bubble+tail geometry, not
   an unperturbed rect; effect text routed through the solver; a real
   scale cap (H13) landed; unlaned/ungrounded props are now a build
   error; real H3/H4/H5 two-speaker hard filters landed (previously
   unconditional stubs since `RULING-307`). `comic-slides-bubbles-
   SOW-15/16`.
5. **RULING-318** (Master's own disposition ruling) → H3/H4/H5's own
   conformance is met at the "written and tested" level; the live
   comic-slides two-speaker render path (`S2`) is NOT yet migrated onto
   the new filters (confirmed by a byte-identical `S2` render before
   and after the dispatch) — that migration is real, separate,
   chartered-forward work (`RULING-307` §2's own long-deferred "step
   3"), not required to consider item 5 closed. Also corrects a real
   wording gap in `RULING-317`'s own conformance clause, named as
   Master's own drafting error.
6. **`cursor/compose-phase-3-authoring`** → reviewed (a dedicated pass,
   independently re-checked by Master) and merged. Real, sanctioned
   Phase 3 of an already-shipped initiative (Phases 1/2 landed
   2026-08-15, `SPARRING-MEMO-COMPOSITION-CANVAS-01`), not an
   unreviewed experiment. `composition-canvas-SOW-1` (this stream's own
   genesis filing — no prior SOW chain existed for it before this
   session).
7. **`covers-defect-pass-3`** (RULING-311 §3 items 1-3) → item 1's real
   fix landed (the fallback-tier-band relevance fix); item 2 (scene-hero
   disable) was already fixed, freshly re-confirmed; item 3 (crop rules)
   was investigated, a real defect found, and honestly escalated rather
   than shipped as an uncalibrated detector. `covers-SOW-29/30`.
8. **`SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20`** (superseding
   an earlier, now-`SUPERSEDED` hue-opposition ruling — both landed to
   the org repo this session) → F3' (a signed, mode-specific, chrome-
   eroded cluster-mass rule) replaces the `hasWarmBody` boolean. Un-
   starves Mator (cell (i): both `navy` and `foreground` anchors
   admitted). A real cast-coverage fixture built (9504 combinations,
   not the ruling's own illustrative 2304 figure, which undercounted
   the real 33-variant registry). **Surfaces a real, separate finding,
   NOT fixed by this work: Quackster has ZERO F1-passing anchors across
   his entire real 9-variant set** — a genuine F1 hue collision, out of
   F3's own jurisdiction (`RULING`'s own §2: F1 untouched), reported
   plainly per that ruling's own escape-hatch instruction. `covers-
   palette-SOW-7/8`.
9. **The operator-reported pose-repeat defect** (901/907 both shipping
   `profrod:act-teaching`) → a real, deterministic hard variant-recency
   exclusion landed (fail-open, never a deadlock). Fixed the exact
   chartered repeat. **Also surfaces, honestly, a NEW adjacent
   collision** (907/910 now both landing on `act-reading`) — not a bug,
   confirmed as the fail-open path correctly firing because 910's real
   content only ever had one legal candidate. Independently reproduced
   by Master with a fresh render before merging. `covers-SOW-35/36`.

## 1 — the one thing worth internalizing before trusting any future "verified" claim

This session's own opening act was reading a prior handover (`session-
handover-2026-08-19-SOW-1`) that named `RULING-313` as the single most
important open item precisely because a PRIOR Master's own verification
process had been insufficiently rigorous — checking pass/fail booleans
instead of comparing the actual rendered composition against Sparring's
own worked example. That lesson held all session: every merge in §0
above was independently re-verified with a FRESH render or a FRESH,
independently-run test suite, not trusted from any stream's own
self-report. Two Sparring rounds this session (`RULING-315`, `RULING-
317`) caught real errors in Master's own prior filings (a misattributed
citation; an under-verified claim) — both corrected on the record, named
plainly, not quietly absorbed. Continue this discipline. It is not
optional overhead; it is the only reason this session's own claims are
trustworthy.

## 2 — what is genuinely done and needs no further attention

Everything named in §0's own 9 items — merged, gated, independently
re-verified, closed out with a real SOW citing real evidence. `SA_MEDIA_
ROOT`'s local doctor state is discussed in §4, an operational note, not
a work item.

## 3 — what is open, named plainly, none silently dropped

Three real items, none blocking any other, none this seat had standing
to resolve unilaterally:

1. **The fallback-pose-vocabulary expansion.** `covers-SOW-29` first
   named this as a real design call (a 4-pose fallback vocabulary is
   coarse enough that real episode content legitimately converges on
   the same pose). `covers-SOW-35`'s own real evidence sharpens it a
   second time: a hard recency exclusion can rearrange which episodes
   collide but cannot manufacture a candidate that doesn't exist when
   the real pool is 1-2 candidates deep. Needs an operator/Master
   decision on whether and how to expand the vocabulary — not another
   mechanical patch.
2. **Quackster's F1 collision.** Zero of 288 candidates pass `F1` for
   ANY of his 9 real reactive variants — confirmed independently by
   Master, not merely relayed. Genuinely out of `F3'`'s own jurisdiction
   (F1 is untouched by that ruling, by design). Needs its own charter —
   whether that means a new anchor, an F1 threshold review, or something
   else is Sparring's own specified-math territory, the same reasoning
   that originally routed the Mator fork to Sparring rather than being
   decided by a stream.
3. **`RULING-316` §5 (the full preference-GP selection algorithm:
   filter → relevance → DPP-weighted Thompson sample from a learned
   beauty posterior) and §6 (`composeWorld`, the real precondition for
   re-enabling the `scene-hero` archetype).** Both are large, real,
   already-specified (concrete pseudo-code, concrete knob defaults, in
   the ruling itself) — deliberately held back this session pending a
   fresh dispatch decision, not because they are lower priority in any
   permanent sense, just because §2/§3/§4 needed to land and be verified
   first, per the ruling's own §7 dispatch order.

## 4 — operational notes for whoever picks this up

- **`SA_MEDIA_ROOT` is unset in a fresh shell for the main `ducktyper`
  checkout** (confirmed via `dt doctor` at handover time, not assumed).
  `.env` has the correct value; Master's own direct `Bash` tool calls in
  this checkout do not source it automatically. Any direct render/doctor
  command in the main checkout should pass it explicitly
  (`SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media npx dt ...`) until
  this is fixed at the environment level — persisted to `~/.zshrc` this
  session for FUTURE interactive shells, but that does not help a fresh
  Claude's own tool-call environment. **Root-caused, chartered, and
  ready for a fresh dispatch: `cli-productivity-SOW-1`** (filed this
  same session, after this briefing's own first draft) — `dt doctor`
  turns out to be a DIFFERENT command from `dt preflight`, and only the
  latter actually loads `.env`; read that SOW before re-investigating
  this from scratch, it already has file:line root cause and four other
  related friction points from this session's own experience. **This bit Master once this
  session**: a comic-slides render silently landed in a repo-local
  `renders/` directory instead of the vault, and was only caught because
  the operator checked the real vault path directly and found it empty.
  Check the real destination path before reporting a render "done."
- **`dt doctor` in the main checkout also needs its own Playwright
  browser binary** — `npx playwright install chromium-headless-shell`
  was run this session to fix a real render failure; should now be
  cached, but a fresh worktree will need this run again.
- **Branch/worktree hygiene, done this session**: 5 fully-merged local
  branches (confirmed via `git merge-base`, not assumed) were tagged
  `archived/<name>` and pushed as tags, then deleted locally. **Remote
  branch deletion is blocked at this repo's own mechanical level**
  ("archive-before-delete... leave the deletion to the operator") — 9
  archive tags exist on `origin` right now (`git tag -l 'archived/*'`)
  whose corresponding remote branches are tagged and ready but not yet
  deleted; that deletion is the operator's own act, not a future
  Master's.
- **`STATE.md` (org repo) was found with a malformed fence** (only an
  `<!-- END STATE -->` marker, no matching open) at handover time.
  Confirmed gitignored/generated-only (`git check-ignore -v STATE.md`),
  deleted and regenerated clean at the time. **CORRECTION, added after
  this briefing's own first draft**: a peer (governance Master) later
  identified the REAL root cause, org-wide, not local to this file --
  this host's global `zeo`/`sow-lint` uv tool had silently drifted to
  an abandoned, dead repo (`zeroemployeeorg/sow-lint`, 12+ days stale),
  so every governance fix landed in the real `zero-employee` package
  (including the exact fence-hardening fix for this failure shape,
  `state-fence-hardening`, `d628b51`) was invisible on PATH regardless
  of which org's checkout was being read. Filed as `RULING-319`
  (org/ruling/), fixed on this host by reinstalling from PyPI
  (`uv tool install --force --reinstall zero-employee`), independently
  confirmed by Master this session: `uv-receipt.toml` carries no
  `directory:` field, `sow-lint --version` reads `0.4.1`. Master's own
  in-session workaround (delete + regenerate the local file) was safe
  and correct for THAT moment, but the deeper fix was this global
  reinstall, not a per-repo one -- a future STATE.md fence issue on a
  DIFFERENT host should check `uv-receipt.toml` first, per RULING-319
  §4's own conformance clause, before assuming it's this same local-file
  artifact.
- **Two long-standing untracked files in the org repo, both pre-dating
  this session** (`.master-scratch/ducktyper-sweep.md`, dated 17 Aug;
  two loose SOW files under `dep-lint`/`llmals`, also pre-dating this
  session's own earliest filing) — confirmed not this session's own
  creation, correctly left untouched at every filing this session made.
  Not this handover's to resolve.
- **Two real worktrees remain beyond `main`**: none. (`ducktyper-covers-
  palette` and every other stream worktree opened this session were
  removed after their own merge landed.) A fresh `git worktree list`
  should show only `main` — if it shows more, something changed after
  this filing.

## 5 — channel audit

All decisions and ruling-requests this session are filed in the SOW/
ruling chain: yes. `RULING-313/314/315/316/317/318`, `SPARRING-RULING-
COVERS-PALETTE-F3-2026-08-19` (superseded) and its `-PRIME` successor,
and every merge this session carries its own closeout SOW with a real
ledger citing fresh, independently-gathered evidence — not one trusted
report. The three open items in §3 are named here precisely because they
are NOT yet in the SOW/ruling chain as chartered work — they are real
findings awaiting a charter, not decisions already made and merely
unrecorded.

— ducktyper Master (AGENT, RULING-206), 2026-08-20, handing over
