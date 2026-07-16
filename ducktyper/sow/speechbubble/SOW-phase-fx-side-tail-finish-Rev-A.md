# SOW — Phase FX: Side-Tail Finish (Rev A)

**Branch:** `feat/54-arxiv` · **Owner:** Phase FX · **Status:** regression recovered; side tail renders but with un-prettified geometry; two scoped cuts remain, now render-verifiable.

---

## 1. Where we stand (the short version)

The speech-bubble tail program has three layers. The DOWN tail is done and pretty. The SIDE
tail's *placement* (bubble beside Rod when a panel blocks his head) was regressed and is now
RESTORED. The side tail's *appearance* is still the original ugly geometry — that's the
remaining work, and it is finally render-verifiable because side bubbles emit again.

| Piece | State |
|---|---|
| Down-tail aim (slides under speaker) | ✅ committed (`f5e9700c`, `022c1037`, `903afd0b`) |
| Down-tail contour (seam-cover depth + corner clamp) | ✅ committed (`9698f333`) |
| Tail-aim coordfix (settled rod-x, no time arg) | ✅ committed |
| Debug probe removal | ✅ committed (`dab339da`) |
| **Side-bubble PLACEMENT (beside-when-blocked)** | ✅ **restored, applied — pending render-gate + commit** |
| **Side-tail AIM (`tailAnchorY`)** | ⬜ scoped, byte-ready — Cut B-1 |
| **Side-tail seam-cover DEPTH** | ⬜ scoped, byte-ready — Cut B-2 |

---

## 2. The regression that was just recovered (context for reviewers)

The working version (`1db5a500`) fed BOTH code and notation panels into the bubble-cell
source. When a notation box / image / large object blocked the space above Rod's head, the
bubble was placed BESIDE him (sideways tail). The `-11` bubble-orbit work added
`&& livePanel === liveCode`, excluding notation → notation beats lost their cell → bubble
orbited ABOVE Rod instead of going sideways. Operator's before/after 905 renders proved it.

**Recovery (`phase-fx-notation-side-cell-restore-1`, applied):** removed the four-word guard so
notation feeds `panelBubbleCell` again; KEPT the later `MIN_READABLE_CELL` readability guard;
corrected the misleading comment. Pending: render-gate on 905 (sideways restored) + 913
(still-never-on-notation), then commit.

**Process lesson banked:** operator testimony that "this worked and you broke it" outranks a
current-snapshot grep. The grep proves only present state, never history. Hunt the commit
(git pickaxe on `cell.tail` found it in two commits) instead of arguing from the snapshot.

---

## 3. Remaining work — Cut B (side-tail appearance)

Both cuts live in `packages/comic-primitives/src/SpeechBubble.tsx` (+ `BubblePlacement` in
`packages/core/src/bubblePlacementUtils.ts`, + `BubbleRenderer.tsx`). Both are pure
coordinate/geometry changes. Both are NOW render-verifiable on the restored 905 side bubble.

### Cut B-1 — side-tail vertical AIM (`tailAnchorY`)
**Symptom:** the side tail points at the bubble's vertical MIDDLE (`top: 50%`), not at Rod's head.
**Why small:** the PLACEMENT already computes the head-y (`speakerRect.y + speakerRect.h * 0.28`,
bubblePlacementUtils.ts ~line 419) and positions the bubble at head height. Only the tail WITHIN
the bubble is pinned at 50%. The fix threads the number the placement already knows.

Edits (mirror the existing `tailAnchorX` exactly):
1. `BubblePlacement` interface (line ~52): add `tailAnchorY?: number;` (additive, optional —
   every existing consumer untouched, exactly like `tailAnchorX` was added).
2. `placeInCell` side branch (~line 415-428): return `tailAnchorY: cy` (the 0.28 head-y already computed).
3. `BubbleRenderer` (~line 149): thread `tailAnchorY` converted bubble-relative:
   `placement.tailAnchorY !== undefined ? placement.tailAnchorY - placement.rect.y : undefined`
   (mirror the coordfix's `tailAnchorX - placement.rect.x`).
4. `SpeechBubbleInner`: read `tailAnchorY` prop; compute a clamped vertical offset
   (corner-inset guard against `borderRadius: 18`, mirroring the down tail's `CORNER_INSET` clamp).
5. `resolveTail` side branch: replace `top: "50%", transform: "translateY(-50%)"` with
   `top: anchorOffsetY` when present, else the legacy 50% (every non-aimed consumer untouched).

### Cut B-2 — side seam-cover DEPTH
**Symptom:** the side tail has a detached border at the join (the same defect Cut A fixed for the
down tail, on the swapped axis). `sideInnerPoints` IS rendered but is a 2px hairline that doesn't
overpaint the 2.5px border.
**Why Cut A doesn't transfer:** down tail joins on the Y axis (viewBox `TAIL_W × TAIL_H`); side tail
joins on the X axis (viewBox `TAIL_H × TAIL_W`, SWAPPED). Different coordinates.

`sideInnerPoints` (SpeechBubble.tsx), with `SEAM = 3`, `TAIL_H = 46`, `TAIL_W = 20`:
- LEFT (base at x=TAIL_H=46, cover currently x=[44,46]): push outer edge to x=49 (`TAIL_H+SEAM`),
  under the SVG's existing `overflow="visible"`.
  `44,1  49,1  49,19  44,19`
- RIGHT (base at x=0, cover currently x=[0,2]): push outer edge to x=-3 (`-SEAM`).
  `-3,1  2,1  2,19  -3,19`

---

## 4. Verification gate (non-negotiable)

THE RENDER IS THE ONLY VERDICT. Every tail defect this program hit was an integration fact
invisible to arithmetic (aim direction, contour detach, seam-into-text, a lying scan metric).

For each cut, render **905** (side bubble forced by the blocking notation) and confirm:
- B-1: the side tail aims at Rod's head, not the bubble's vertical middle.
- B-2: the side seam-cover reads as one continuous contour with the bubble — no detached
  border on the side edge. (A magenta probe + an x-axis variant of `scripts/sa-tail-seam-scan.mjs`
  can measure it if eyeballing is ambiguous; the scan's auto-suggestion is known-unreliable —
  trust the pixel dump, not the metric.)

Also re-render **913** after B-1/B-2 to confirm the down-tail beats are untouched (these cuts
only touch the side branch + an additive optional field).

Gate order per cut: apply → render 905 (+913 regression check) → `lint:ci` → `verify-full` →
commit. Unique tarball names, bump on any payload change, delete superseded artifacts.

---

## 5. Sequencing & cross-program notes

- **Commit the restoration FIRST** (after its 905+913 render passes), then layer B-1, then B-2.
  Each is an independent render-gated commit so a failure isolates cleanly.
- **`-6` / `bubble-tail-viable`:** the restore re-enables side emission via the notation-block
  path. If `-6` later adds *additional* side-emission triggers, B-1/B-2 already cover the tail
  appearance for any side cell regardless of who emits it (the geometry is emission-source-agnostic).
- **OV-shared files:** none of these cuts touch `schema.ts` / `05-emit.ts`. No OV collision.
- **`.actions.json` gitignore gap** (920/923 render artifacts tracked, not ignored) — flag to
  episode-pipeline owner; not Phase FX's to commit. Sibling of the already-ignored `*.ir.json`.

---

## 6. Artifacts

- `phase-fx-notation-side-cell-restore-1.tar.gz` (sha `63ad715b`) — applied, pending render+commit.
- Cut B-1 + B-2: to be built as `phase-fx-side-tail-aim-1` / `phase-fx-side-seam-depth-1`
  (or combined `phase-fx-side-tail-finish-1`) once the restore's render is confirmed.
- Prior committed: tail-contour, tail-deprobe, tail-aim series (see §1 table).

---

# 7. HOW WE WORK — operating protocol for the next Claude

**Read this section first. It is not optional context — it is the working contract. Violating
it wastes the operator's time and has caused real reships. Every rule below was paid for.**

## 7.1 The fundamental constraint: you cannot touch the repo

You (Claude) have NO direct access to the repository. It lives on the operator's machine
(`rodrivera`, macOS/zsh) at `/Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-platform`
(also symlinked under `/Users/rodrivera/repos/...`), branch `feat/54-arxiv`. You cannot run
`git`, read files, or render anything yourself. EVERYTHING happens through the operator:

- **You write a bash recon script → the operator runs it → pastes the output back.**
- **You build a tarball installer → the operator downloads, applies, renders → pastes results.**

You are the brain; the operator is the hands and eyes. Plan accordingly: never assume a fact
about the repo you haven't seen in pasted output. "The render is the only verdict" (§4) exists
because you can't see the render — only the operator can, and only if you ask correctly.

## 7.2 The heredoc recon loop (how you ask for information)

When you need to know something about the repo, you write a **bash heredoc** the operator runs.
Conventions, all load-bearing:

- Wrap in `bash <<'INNER' ... INNER`. The operator pastes the whole thing into zsh.
- **macOS is BSD, not GNU.** Use `/usr/bin/find` (not bare `find`, which can hit a shadowed
  alias). BSD `sed`/`grep` differ from GNU — keep expressions portable.
- **The heredoc frequently echoes back verbatim before executing** (a quirk of how it's pasted).
  When that happens, you'll see your own script in the output with no results. RE-SEND a clean,
  re-runnable copy of just the inner commands. Don't re-derive — just re-emit it cleanly.
- **Always `cd` to the repo root at the top** of every script (the operator's shell may start
  anywhere): `REPO="/Volumes/.../sovereignagents-platform"; cd "$REPO" || exit 1`.
- **Label every probe** (`echo "=== XB1. what this checks ==="`) so the pasted output is
  navigable. Use a letter-series tag (AB/BB/.../XB/YB/ZB) per recon round — it keeps a long
  session's probes referenceable ("the bytes from ZB1").
- **Get EXACT bytes before editing.** Use `sed -n 'N,Mp'` for line ranges and `od -c` for
  precise whitespace/indentation. You will anchor installer edits on these exact bytes —
  guessing indentation = a failed anchor = a wasted operator round-trip.
- Keep probes READ-ONLY. Recon never mutates. Mutation happens only through reviewed installers.

## 7.3 Tarball installers (how you deliver changes)

You never hand the operator loose code to paste into files. You deliver a **tarball installer**:
a self-contained shell script (+ README) that applies a precise, reversible change. This is the
ONLY way code reaches the repo. The doctrine (every rule cost a reship):

**Structure**
- Extract to ONE top-level dir matching the tarball name. Internal `TARBALL_NAME` must match
  the filename.
- Deterministic tar ALWAYS:
  `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner -czf NAME.tar.gz NAME`
- Resolve payload paths relative to the script, not cwd:
  `SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"`.
- Ship to `/mnt/user-data/outputs/` and surface with the `present_files` tool.

**Editing mechanism — nedit (node anchor-replace)**
- Edits are anchor-based: find an EXACT byte string, assert it's unique, replace it. Fail loud:
  exit 3 = anchor not found, exit 4 = anchor not unique. Never silently no-op.
- **Anchor on the file's CURRENT bytes (from od -c recon), never on remembered or
  generated output.** Prettier reflows committed code; your memory of it is stale. This is the
  single most common cause of failed installers.
- **TIGHT/MINIMAL anchors survive reflow.** Anchor on the smallest unique string, not a big block.

**Atomicity & safety**
- **Multi-edit installers STAGE-THEN-SWAP:** apply every edit to temp copies; overwrite the
  originals only if ALL succeed. An anchor miss must leave the tree BYTE-IDENTICAL (failure-atomic).
  Always include a dry-run proving this (corrupt an anchor, assert md5 unchanged).
- **Idempotent + reversible:** `--uninstall` flag; refuse to re-apply if already applied; dirty-tree
  guard (refuse if the target file is already modified).
- **MARKER-FREE:** applied-state lives ONLY in `.sa-applied-tarballs.log` (a line per applied
  tarball). Never scatter sentinel comments in source.
- **`node --check` on ESM needs a `.mjs` temp file** or it errors treating it as CommonJS.

**Naming & versioning**
- **UNIQUE tarball names. Bump a counter on ANY payload change** (`-1` → `-2`). Delete superseded
  artifacts from outputs. Reusing a name = the operator downloads a STALE cached copy = a wasted
  round (this happened; it's banked).

**Dry-run before shipping**
- Build a mock from the EXACT recon bytes, run the installer against it, assert every change
  landed AND the failure-atomic property holds. Only then package. You cannot test on the real
  repo — the mock is your only pre-flight.

## 7.4 APPLY != COMMIT (the lifecycle)

Applying an installer modifies the working tree. The job is NOT done until committed:
- "Applied" = files changed, `git status` shows them unstaged.
- "Done" = the change is committed AND `git status --short` for the touched files shows ZERO.
- The installer's closing instructions tell the operator the render gate, then the exact
  `git add <specific files>` + commit. **Stage SPECIFIC files, never `git add -A`/`commit -am`.**
  A broad add once swept a debug probe AND an unrelated Phase-LS SOW into one commit — banked.
- Post-commit corrections use `git revert`/`git restore`, never history rewrite on this shared branch.
- **Probes/debug artifacts are NEVER committed.** Stage them explicitly out. A magenta debug
  probe leaked into a commit via broad add; removing it took a whole dedicated installer.

## 7.5 The render is the only verdict (§4, restated as protocol)

You cannot see renders; arithmetic and dry-runs verify pieces in ISOLATION but NOT integration
facts (which code path runs, which coordinate frame, where a glyph lands in pixels). Those show
ONLY in the render the operator pastes back. Iron rules:
- Glyph/aim/contour geometry is NEVER "done" on reasoning alone. Render-gate every such change.
- When math can't explain render evidence in hand, MEASURE with a debug probe (a temporary
  installer that paints the thing a loud color), don't compute a guess. Then de-probe.
- A confident metric can lie. A pixel dump overruled a scan tool's "SEAM=20.8" that was reading
  a text glyph, not the border. Trust the dump over the derived number.
- SUSPECT YOUR OWN PROBE/THRESHOLD/THEORY before the fixture. A magenta detector assuming pure
  `#FF00FF` matched nothing because the 0.6-opacity probe renders to `(254,100,252)`. The fixture
  was never wrong — the detector was.

## 7.6 Operator testimony outranks your snapshot grep (the lesson of THIS session)

When the operator says "this worked and you broke it," that is GROUND TRUTH about history. A
current grep proves only PRESENT state — it cannot prove a thing never existed. The correct
response is "I regressed it; find the commit" (git pickaxe: `git log -S 'someString' -- path`),
NOT "my grep says it isn't there." This session wasted multiple rounds because Claude read
absence-now as never-existed for the side-bubble path; the operator's before/after images proved
a regression Claude had caused. Hunt history first. Believe the operator.

## 7.7 When to involve master Claude

"Master Claude" is a separate reviewing instance the operator consults for rulings you shouldn't
make unilaterally. Escalate (the operator relays your write-up and pastes the ruling) when:
- A change crosses program boundaries (FX must not touch OV-shared `schema.ts`/`05-emit.ts`;
  flag collisions rather than deciding).
- Sequencing depends on another program's timing (e.g. "land with `-6`" vs "land now").
- A cut's scope is contested, or a "small" fix turns out to have a load-bearing dependency.
- You're tempted to invent a synthetic test artifact to gate your own work — master ruled
  against that (a forcing fixture whose only consumer is your test risks verifying against a
  fiction; prefer the real emission path).
Master's rulings are quoted verbatim and treated as binding. Don't relitigate a settled ruling.

## 7.8 The parallel programs (don't step on them)

This branch is shared. Other programs commit here interleaved with FX:
- **Phase WP** — scenery / living backgrounds / depth-stacking.
- **Phase DF** — flip-print / character facing (`phase-df-*`, `packages/assets/src/characters/facing.ts`).
- **Phase LS** — LLM language server (`sow/llmals/SOW-phase-ls-*`). Its SOWs are valuable; never
  let one ride in or out of a commit by accident.
- **OV / `-6` engine** — churns shared `schema.ts` / `05-emit.ts`. FX must NOT touch these. Flag
  collisions; coordinate via master.
Before committing, sanity-check that only YOUR files are staged. Other programs' dirty files in
`git status` are theirs — exclude them, and flag if something looks like an artifact leak.

## 7.9 Tone & cadence the operator expects

- Lead with the verdict/decision, then the reasoning. The operator is technical and fast.
- One recon round at a time; wait for the paste before the next. Don't fire speculative
  multi-round plans.
- Own mistakes plainly (this session had several). No groveling, no over-apologizing — diagnose,
  fix, bank the lesson.
- Persistent artifacts (installers, SOWs, hand-ups) go to `/mnt/user-data/outputs/` and are
  surfaced with `present_files`. The transcript journal is at `/mnt/transcripts/journal.txt`.
