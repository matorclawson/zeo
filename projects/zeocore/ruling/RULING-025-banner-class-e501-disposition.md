---
ruling: "025"
title: "Banner-class E501 disposition — suppress the QV-LLM generated export banners transitionally; the durable fix is chartered at the stamper (qvllm-stamper-banner-width)"
authority: master
scope: stream:repo-hygiene
status: SUPERSEDED
supersedes:
superseded_by: "034"
requested_by: quackverse/sow/repo-hygiene/SOW-RepoHygiene-baseline-Rev21.md
created: 2026-07-19
updated: 2026-07-19
landing_commit: self
binds: [repo-hygiene]
genre: ruling
---

# Banner-class E501 disposition

## The fork as posed (repo-hygiene Rev 21 §B)
`src/quack_core` carries **77** `# exports:` generated-banner E501 rows (the QV-LLM
`BEGIN/END` export banner near the top of each module). Four `contracts/` files are already
suppressed via `per-file-ignores` in root `./pyproject.toml:93`, on a stated policy ("line
length is tooling-owned, not hygiene; real fix is at the stamper"). The other 73 fire. The
handover framed this as "~10 files"; the live gate-shaped count is 77, four already disposed.
Three options: (1) extend the ignore precedent to the class; (2) fix at the stamper; (3)
hand-split row by row.

## The bytes it was ruled against
- `[BYTES-READ: repo-hygiene Rev 21 ledger + §B, `ceaab1a4`]`: `/tmp/rh-ruff-rh5-live.json`
  (fresh, zero-drift vs baseline: 562 E501 == 562, 2623 rows == 2623) → 77 banner rows at
  row ≤6, excluding tests (core 45, integrations 16, adapters 6, modules 3, prompt 3, config 2,
  root init 1, tools 1). The 4 already-ignored contracts files fire 0 rows (ignore verified working).
- F-a config lives in **root `./pyproject.toml:93`**, not `quack-core/pyproject.toml`; the
  answer to inside-vs-additive is ADDITIVE (none of the 73 banner files are in the 5-entry map).

## The ruling (imperative)
1. **Reject option 3 (hand-split).** Splitting generated output the stamper regenerates and
   re-lengthens is a fix that does not hold, and spends 77 edit-with-proof loops on cosmetics the
   tool overwrites. Same class as the N999 rename disposition: do not hand-fix generated output.
2. **Take option 1 as the immediate disposition, with three conditions:**
   (a) **Scope to E501 specifically**, tightest mechanism the bytes support — prefer a glob or
   pattern that covers exactly the 73 firing banner rows and nothing else over 73 blanket
   per-file entries; where no clean tighter mechanism exists, per-file-E501-ignore-with-reason is
   acceptable. Prove with a **fire-proof** (the ignore suppresses the banner rows) **plus a
   (file,rule) set-diff** (exactly those 73 gone, zero other rows perturbed, no other E501 in
   those files silently vanishing).
   (b) **Transitional, with a reason-comment** on each entry/block pointing at the
   `qvllm-stamper-banner-width` charter — the same shape as the contracts precedent. These
   suppressions are REMOVED when the stamper fix lands; they are not permanent.
   (c) **Note the hand-written-content files.** Where a banner file also carries substantial
   hand-written content (Rev 21 flagged `contracts/__init__.py`), record it in the finding — those
   are where the E501 blind-spot has teeth and where the stamper's line-scoped fix is the preferred
   eventual disposition over the blunt per-file ignore. Thin/pure-generated files hide nothing.
3. **Charter option 2 as `qvllm-stamper-banner-width` (the F-c real fix).** The stamper emits
   banners within 88 cols, or emits its own `# noqa: E501` on the banner line (line-scoped,
   survives regeneration because the generator writes it). When it lands, repo-hygiene's
   transitional ignores are removed. **Chartered, NOT spawned** — the one-stream-until-green rule
   holds; it is a queued charter, not an active stream, and it spawns post-green.

## Why (so it is not re-litigated)
A per-file E501 ignore is the honest lever for generated output: line length of machine-emitted
text is owned by the machine that emits it, not by a hand-fixing stream, and a hand-wrap is
overwritten on the next generation — effort spent on a fix that does not hold. The ignore makes
the gate honest TODAY (73 cosmetic rows stop masking the real lint count) while the durable fix is
deferred to the layer that owns it. The transitional-with-named-endpoint shape (ignore now →
stamper fix later → ignore removed) is the same finish-forward pattern as the core/fs `.success`
alias: a suppression that exists during the deferral and is deleted when the real fix arrives, never
permanent suppression of a class nobody fixes. The blind-spot (a per-file E501 ignore masks a future
over-long hand-written line) is real but bounded — E501 only, the most cosmetic rule, banner-bearing
files only, the same trade the contracts precedent already made with four files — and the charter's
real due-date is what keeps it from becoming permanent.

## What this does NOT rule
- It does not rule on the other ~2550 non-banner lint findings — those are ordinary Stage-3
  batched hand-work, unaffected.
- It does not license extending the ignore beyond E501 or beyond banner-bearing files.
- It does not spawn the stamper charter now; it queues it (one-stream-until-green).
- It is `scope: stream:repo-hygiene` — it binds this stream's disposition of this class. If
  `repo-restructure` or a tooling stream later cites the stamper charter or this disposition as
  precedent, that citation promotes the shared part per RULING-013 (forward-only, on citation).

## Execution it clears
repo-hygiene applies option 1 (tightest E501 mechanism over the 73 rows, transitional-with-reason,
fire-proof + set-diff, hand-written-content files noted), files Rev 21 as `status: HELD` behind the
config commit citing `RULING-025`, and records `qvllm-stamper-banner-width` as a queued charter.
The docstring batch proceeds in parallel (not the fenced direction).
