---
sow: rename
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-18
supersedes:
status: DRAFT
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: TBD
last_host: rodbot
issue_first: true
done_when: "every classified-as-live-identifier hit from the fresh inventory is renamed to
  zeroemployee.org/@zeroemployeeorg consistently; every historical/changelog reference is
  either left untouched or reworded without silently rewriting history (named which, per
  file); the Speechmatics appId at packages/voice/src/adapters/asr-speechmatics.ts:97 is
  confirmed untouched; a real render is executed post-rename and the resolved brand is
  confirmed correct by direct inspection (not just grep-clean); make hygiene-check / npm
  run typecheck / make lint-ci / make test all exit 0 in a fresh worktree"
restaufwand: 1
requested_by: "RULING-296 (sovereignagents to zeroemployee.org rename, unblocked and
  chartered). Operator confirmed real-world domain (zeroemployee.org) and handle
  (@zeroemployeeorg) ownership directly, live in-session 2026-08-18, lifting this session's
  standing block on the rename."
genre: sow
---

# Charter — sovereignagents to zeroemployee.org rename (RULING-296)

## 0 — what this is

The operator has confirmed real-world ownership of `zeroemployee.org` and the
`@zeroemployeeorg` handle across socials, unblocking a rename this session held back on all
along pending exactly this confirmation. **Read RULING-296 in full before starting** — it
records the real scoping already done (81 files, ~19 areas) and two real open questions
already resolved by asking the operator directly (domain value, Speechmatics exclusion).
Do not re-litigate those two — they are settled. Everything else in this charter is real,
careful execution.

## 1 — scope

1. **Fresh, complete inventory.** RULING-296's own scoping grep
   (`grep -rli "sovereignagents\|sovereign agents\|sovereign-agents"`) found 81 files —
   re-run it yourself (do not trust the count as final; broaden to check `.json`, `.css`,
   asset filenames, and anything vaulted in `$SA_MEDIA_ROOT` that might carry the old name
   too, not just source-code text matches).
2. **Classify every hit before touching it:**
   - **Live identifier — rename.** Concretely, at minimum: `content/definitions/brand/
     sovereign-agents.brand.yaml` (the file itself, plus its internal `meta.id:
     sovereign-agents`, `links.socials[].handle: "@sovereignagents"` ×3
     platforms, `links.url: sovereignagents.ai` → `zeroemployee.org`);
     `packages/brand-descriptor/src/select.ts:52`'s `DEFAULT_BRAND = "sovereign-agents"`;
     the pinned test assertions in `packages/brand-descriptor/tests/manifest.test.ts:100`
     and `packages/brand-descriptor/tests/loader.test.ts:67,144` (update in lockstep with
     the id rename, don't leave them failing red against an old expected value).
   - **Historical/changelog reference — leave, or reword without erasing history.** A doc
     entry describing what something used to be called is not the same as a live
     identifier; use judgment, and if genuinely unsure, name it in restaufwand rather than
     guessing either direction.
   - **Explicitly excluded — do not touch.** `packages/voice/src/adapters/
     asr-speechmatics.ts:97`'s `appId: "sovereign-agents"` — operator confirmed leave as-is
     (RULING-296 §4). Confirm this file is untouched in your final diff before reporting
     done; if a broad sweep tool would have caught it, exclude it explicitly, don't rely on
     remembering to skip it by hand.
3. **File-rename the brand descriptor itself** (`sovereign-agents.brand.yaml` →
   presumably `zero-employee.brand.yaml` or similar — pick a name consistent with this
   repo's existing brand-descriptor filename conventions, check `content/definitions/
   brand/` for the pattern other brand files use) and update every reference to the old
   filename/path.
4. **Sweep the remaining files** (roughly 75 more, per RULING-296's own breakdown:
   `packages/assets` 14, `packages/hud-sm-shorts` 12, `content/daily-posts` 5,
   `content/episodes`, `docs/`, `apps/studio-web`, others) — batch sensibly, classify each
   per step 2's rule, don't do a single blind global sed across all 81 without per-area
   review given the real risk already found (a default-brand identifier and pinned tests
   among them).
5. **Real behavioral proof, not just grep-clean.** After the rename, actually resolve the
   default brand (whatever code path `DEFAULT_BRAND` feeds) and render something real —
   confirm by direct inspection that the correct (renamed) brand is what actually resolves
   and renders, matching this session's own standing discipline that a config-identifier
   change needs behavioral proof, not just a passing grep for the old string.

## 2 — what NOT to do

Do not touch `packages/voice/src/adapters/asr-speechmatics.ts:97` (RULING-296 §4,
operator-confirmed exclusion). Do not touch profrodai/profrod-site's own repo — unaffected,
different brand entirely. Do not guess at any further real-world fact that surfaces mid-work
(another external-API-facing string, an unclear historical-vs-live classification) —
escalate to Master rather than assume, matching this whole thread's own standing discipline.
Do not let this block on or wait for RULING-291's covers-first sequencing hold — different
class of work, proceeds independently.

## 3 — gate

`make hygiene-check` / `npm run typecheck` / `make lint-ci` / `make test`, all green, fresh
worktree rebased onto current `origin/main` (which has moved several times today — check for
real drift, not just conflict-free rebase). Real render evidence for step 5 above.

## 4 — resume pointer

Start by reading RULING-296 in full, then re-run its own scoping grep yourself to get a
fresh, current hit list (files may have changed since this ruling was filed). Then work
through §1's steps in order — the brand descriptor and its direct code consumers first
(steps 2-3, the load-bearing core), the broad sweep second (step 4), the behavioral proof
last (step 5) since it depends on everything else being correct first.
