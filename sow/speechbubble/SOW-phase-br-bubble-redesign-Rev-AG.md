# SOW — Phase BR — Rev AG · (V-b) LINT FOLLOW-UP COMMITTED `7a96b7bc` · gate green

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree) · **Supersedes:** Rev AF (immutable).
**Status:** (V-b) is COMMITTED (`7d87d6b9`) and render-verified (Rev AF); its **lint follow-up is now committed
`7a96b7bc`** and the package gate is GREEN — `lint:ci` (`ESLINT_STRICT=1 eslint . --max-warnings=0`) + tsc +
25/25 tests, render unchanged (geometry byte-identical). This rev records the follow-up and banks the process
lessons from a costly multi-round lint chase. Next: (V-c).

---

## 0. LINEAGE
… → AE ((V-b) built + shipped) → AF ((V-b) committed `7d87d6b9` + render-verified ×5; tsc-readonly + delivery
incidents banked) → **AG ((V-b) lint follow-up committed `7a96b7bc`; lint:ci + local-mirror lessons banked)**.
Rev D–AF immutable.

## 1. WHAT LANDED (the follow-up commit `7a96b7bc`, geometry byte-identical)
`lint:ci` went RED after `7d87d6b9` (1 error + 4 warnings; `--max-warnings=0` makes warnings fatal). The
follow-up cleared all of them with NO geometry change (proven 0 diffs / 3696 cases):
- **@typescript-eslint/no-unnecessary-type-assertion (error):** `DownTail.xL/xR/effW` made REQUIRED (suppressed
  carries harmless never-read dummies), removing the `tail.xL/xR as number` casts; and the last
  `kind: "body" as TailKind` removed (the `const ring: RingVertex[]` contextual type already pins the literal to
  `TailKind`). Geometry now carries ZERO `as` casts → the rule has nothing to fire on, at any plugin version.
- **sonarjs/cognitive-complexity (×2):** `buildTailedControlPoints` (28) and `boxOrganicPath` (25) → both <15 by
  extracting named helpers (`pickBottomAnchorIndex` / `scaleBodyAnchors` / `lowestBodyY` / `placeTailVertices` /
  `reEncloseTailed`; `tailedControlPoints` / `noTailControlPoints` / `assertTailedContour`).
- **unused-imports/no-unused-vars:** removed the dead `center`.
- **sonarjs/no-duplicate-string (test):** hoisted the long `"Line one.\nLine two.\nLine three."` fixture literal
  to `MULTILINE_FIXTURE` (latent (Z) debt; short literals stay under the rule's length floor); dropped the
  now-unnecessary `as number` on the test's `tail.xL/xR`.

The on-disk commit `7a96b7bc` shows `1 file changed, +1/−1` because the geometry refactor + the required-DownTail
change had ALREADY been staged into the working tree from earlier apply attempts; the final commit captured only
the last byte (the `as TailKind` deletion). The net effect vs `7d87d6b9` is the full lint delta above; the
RUNTIME geometry is identical (the renders from Rev AF stand).

## 2. INCIDENTS BANKED (the expensive ones — process, not geometry)

### 2a. verify must run `lint:ci` VERBATIM (the root cause)
The (V-b) commit passed my verify because I ran a loose per-file `eslint <files>`, NOT the CI script
`ESLINT_STRICT=1 eslint . --max-warnings=0 --cache`. The CI form treats warnings as fatal and runs sonarjs +
the strict @typescript-eslint set; the loose form did not. **RULE (banked, on the BR checklist):** the lint
verify step IS the exact `npm -w <pkg> run lint:ci` command, run from the package, never a hand-rolled eslint.
A green hand-rolled lint proves nothing.

### 2b. a clean LOCAL lint is NOT proof — my linter could not mirror CI's plugin
I stood up a local eslint (8.57) + sonarjs + @typescript-eslint to reproduce the gate, fixed against it, shipped
— and CI surfaced a `no-unnecessary-type-assertion` variant ("the receiver accepts the original type") that my
plugin version (even after upgrading to 7.18) did NOT emit. So "lint-clean in my sandbox" was a FALSE green for a
contextual-assertion case. **RULE (banked):** my sandbox linter is an approximation; only the operator's
`lint:ci` output is authoritative. Where a rule is version-sensitive, prefer a STRUCTURAL fix that can't trip it
at any version (here: drive the `as`-cast count to ZERO, so `no-unnecessary-type-assertion` is unfireable) rather
than betting on matching the plugin version.

### 2c. "fixed but still erroring" → check what's actually on disk FIRST
Two round-trips were spent because the clean file wasn't on disk — the tree still held the old cast at 544 while
a corrected version existed only in a paste/proposal. The one-shot diagnostic that ended it: `sed -n '544p'`.
**RULE (banked):** when CI flags a line a fix supposedly cleared, `sed -n '<line>p'` the on-disk file before
theorizing (cache, version, etc.). Disk truth first. (The `lint:ci --cache` flag is a real stale-result suspect
and worth clearing with `rm -rf node_modules/.cache/eslint` — but it was NOT the cause here.)

### 2d. minimal-diff fix-forward is fine for a pure lint delta
Because the geometry was byte-identical, the final landing was a 1-line edit committed directly (not a fresh
tarball). That's acceptable ONLY because the resulting file was independently verified (eslint + tsc strict &
non-strict + 0-diff/3696 sweep) and the change was provably runtime-neutral. For anything touching `d`, the full
tarball+installer+SHA ritual still holds.

## 3. STATE — (V-b) fully landed
✅ (V-0) shadow [`c6523971`] → ✅ (V-a) smooth body [`f5397b8b`] → ✅ **(V-b) tail-join [`7d87d6b9`] + lint
follow-up [`7a96b7bc`]** — render-verified ×5, `lint:ci` + tsc + 25 tests green. The in-contour DOWN tail is a
single solid contour on the smooth body; no-tail/suppressed/rect byte-identical to (V-a).

## 4. OPEN NOTES FOR MASTER (carried, unchanged — both about the tail, independent of (V-c))
1. The re-enclosure reflow scales BODY anchors (never the tail) after a sparse-ring bottom-anchor removal; the
   alternative (denser bottom ring) is flagged, not built.
2. The un-aimed tip defaults to centered (`tipFrac=0.3`, `tailAnchorX ?? boxW/2`); one-line tunable to the
   committed hard down-left corner (`tipFrac=0` + left default) if master prefers.
3. Harness follow-up (non-blocking): the TAIL-ATTACH-CORNER probe reads `tailTopY=null` now that the tail left
   the CSS `<svg>`; re-point it at the in-contour tail so the diagnostic measures real continuity again.

## 5. NEXT — (V-c) spiky-shout edge + tailless
Build the "spiky" edgeStyle (sharp alternating radial spikes for shout bubbles) on the same `buildAnchors`
scaffold (spiky perturbation replaces the smooth harmonics; edgeStyle stays a seed term), plus the tailless
option (`tail: null` is already byte-identical, so this is wiring `tailDirection: "none"` through SpeechBubble +
a golden). Pipeline unchanged, with the new checklist items from §2: sandbox-verify → deterministic tarball +
hardened installer (unique name; readonly-Point rule; ZERO-cast geometry) → apply → **run `lint:ci` verbatim** →
tsc → render → gated commit. The render is the verdict.

---

**For master, in one line:** (V-b)'s lint follow-up is committed `7a96b7bc` and the package gate is green
(`lint:ci` + tsc + 25 tests, geometry byte-identical so the Rev-AF renders stand) — the fixes were all
lint-only (required-DownTail removed the type-assertions, helper extraction dropped two cognitive-complexity
warnings, a dead var and a duplicated test literal cleaned up, and the geometry now carries zero `as` casts).
The chase cost several round-trips and the lessons are banked: verify runs `lint:ci` verbatim (not a hand-rolled
eslint), a clean local lint is not proof because my sandbox linter can't mirror CI's plugin version (so prefer
structural fixes that can't trip a rule at any version), and "fixed but still erroring" gets a `sed -n` disk
check before any theory. The three open tail notes are unchanged. Proceeding to (V-c) spiky-shout + tailless.
