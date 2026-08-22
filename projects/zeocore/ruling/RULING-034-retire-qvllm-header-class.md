---
ruling: "034"
title: "Retire the QV-LLM header class — remove the generated header blocks at source rather than suppress their E501, project-scope for quackverse (re-file of RULING-026 per RULING-036 §3)"
authority: master
scope: project:quackverse
status: AMENDED
supersedes: "025"
requested_by: quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-03-header-class-retire-escalation.md
created: 2026-07-19
updated: 2026-08-16
landing_commit: self
cosign: "none owed — project-scope is Master-final (RULING-021 §1). Scope is the projects a decision binds, not the files it touches: a 482-file mutation confined to the quackverse repo binds one project (RULING-036 §3). Cites RULING-035 (post-landing-collision re-file mechanics, pending-cosign, independently practiced) and RULING-036 (this re-file's authorizing ruling: number 034, project home, project scope)."
binds: [quackverse-repo-hygiene]
genre: ruling
---

# Retire the QV-LLM header class (RULING-034)

> **Provenance (RULING-036 §3).** This ruling re-files RULING-026 at number 034, project home
> `quackverse/ruling/`, scope `project:quackverse`, per the Governance Master's RULING-036 §3 —
> the post-landing-collision correction (RULING-035 §4) for a number the flat counter had
> allocated to ducktyper. The DISPOSITION below is unchanged and is certified ground (RULING-036
> §3: "the disposition's proof is the QV Master's certified ground, not re-argued here"). Only the
> number, scope, home, and these citations changed from RULING-026. The old
> `quackverse/ruling/RULING-026-retire-qvllm-header-class.md` path is removed in the same commit
> that lands this file (move named in the commit message). RULING-025's `superseded_by` updates
> 026 → 034 in the same commit (mutable field, legal in-place).

## The fork as posed (repo-hygiene Rev 24 / n:3 §D)
RULING-025 (ACTIVE) held repo-hygiene to suppress the QV-LLM `# exports:` banner E501 rows
transitionally via `per-file-ignores`, rejected hand-fixing them, and chartered
`qvllm-stamper-banner-width` as the durable width-fix. Recon on the settled post-migration trunk
falsified that ruling's load-bearing premise, and an operator instruction redirected the
disposition. repo-hygiene escalated rather than execute a ruling gone stale, and requested a
supersede.

## The bytes it was ruled against
- `[BYTES-READ: repo-hygiene Rev 24 (n:3) ledger + §A–C, work HEAD 8abc6732]`
- **Premise dead:** the operator is retiring the QV-LLM header style outright — not part of the
  current governance-layer approach; the directive is to remove them fully, programmatically,
  whole-monorepo. RULING-025's every branch assumed the banners stay and the generator keeps
  emitting. A retired class is not width-fixed and not suppressed.
- **Class blunter than 025 modeled:** gate-shaped ruff (E501, Makefile scope) → **80 rows / 79
  files**, not 73. The header is multi-line; E501 fires on whichever header line is longest, and
  **42 of the firing rows are the `neighbors` line, not `exports`.** A per-file E501 ignore (025's
  option 1) would suppress the neighbors-line E501 too — the exact no-other-E501-silently-vanishing
  blind-spot RULING-025 §2a instructed the stream to guard. 025's own guard condemns 025's own
  mechanism against the real byte-shape.
- **Removal proven on a copy, real tree UNMUTATED:** `remove_qvllm_headers_v1.py` (marker-delimited,
  position-independent, fail-closed on any not-exactly-1 BEGIN/END, idempotent, dry-run default),
  triangulated three scopes on `/tmp/rh-proof-tree`: content-keyed E501 220→140 (delta exactly 80,
  0 header-line E501 remain); AST-identity over 233 py files 0 mismatches (comments are not in the
  AST → removal touched only comments, no code node moved); diff-shape over 235 files 0 non-comment
  lines added; idempotent re-run touched 0; zero ABORTs. Blast radius 482 files whole-monorepo (479
  py, 2 toml, 1 yaml), zero multi-BEGIN edge cases, no E501-firing file outside the marker set.

## The ruling (imperative)
1. **SUPERSEDE RULING-025.** Its suppress-transitionally disposition is obsoleted by the
   header-style retirement — the decision itself changes, so this is a supersede (025 → `SUPERSEDED`
   + `superseded_by: 034`, four-mutable-fields-only, body frozen), not an amendment.
2. **Retire the class at source.** Remove the QV-LLM header blocks programmatically, whole-monorepo
   (482 files), via the proven marker-delimited remover. The 80 E501 rows clear at source; NO
   per-file E501 ignores are added; the **4 existing `contracts` per-file-ignores are dead entries
   and are removed in the SAME commit** (suppression debt for a class that no longer exists).
3. **IN-SCOPE for repo-hygiene** (the §E scope-boundary fork, ruled (i)). This is a comment-only
   mutation (AST-proven: zero code nodes moved), the more honest form of the greening RULING-025
   already cleared (the same 80 rows stop firing, at source, with zero suppression debt and no
   neighbors-line blind-spot), and the stream holds the proven tool. It is a NAMED, RULED exception
   for a retired comment class — the scope boundary otherwise stands unchanged: no module moves, no
   stub deletion, no public-API change, no code-structure mutation. A future reader must not cite
   this as licence for structural work; it licences the removal of one retired comment class, proven
   comment-only.
4. **VOID `qvllm-stamper-banner-width`** (status VOIDED, reason: header class retired, width-fix
   moot). You do not width-fix a generator whose output is being deleted.
5. **Sequence the retirement BEFORE the sibling rebases.** The three parked worktrees
   (quackverse-fixes @ d56a881c, quackverse-fs @ 1213881f, quackverse-linters @ f994e725) rebase
   onto chore/repo-hygiene's base; a 482-file comment removal moves that base. The rebase/merge is
   Master's (RULING-007); repo-hygiene lands the retirement on its branch and Master drives the
   integration.

## Conditions on execution
- Re-run the three-scope proof on the **REAL tree** at execution (the copy proof cleared it to
  attempt; the real run is the verdict). Fail-closed on any not-exactly-1 BEGIN/END.
- Land as ONE reviewable commit (or one-per-clean-batch if 482 files exceeds a reviewable diff —
  stream's call on batch shape, coherent reviewable unit either way), the 4 dead contracts ignores
  removed in the same commit.
- Set-diff, whole gate scope, keyed (file,rule): confirm 80 E501 → 0 and ZERO other E501 or any
  other rule perturbed.

## What this does NOT rule
- It does not license any code-structure change; the scope boundary stands for everything but this
  one retired comment class.
- OPEN DEPENDENCY: whether the annotate GENERATOR/target is also retired — if it still runs it
  re-emits the class and the retirement is transitional. Routed to the operator; the removal is
  correct regardless, but its DURABILITY depends on the generator also being disabled/removed.
  Fast-follow, does not block the removal.
- It does not touch the parked siblings' worktrees or their rebase (Master's, RULING-007).

## Execution it clears
repo-hygiene re-proves on the real tree, lands the 482-file retirement + the 4 dead-ignore removals
as one reviewable commit, set-diff-confirms 80→0 zero-else-perturbed, then resumes the original
queue (mypy A, RULING-2 deletion, drift repair). The repo-hygiene hold (RULING-036 §4) lifts when
this ruling is contained in origin/main and the stream's next SOW cites RULING-034.

---

## AMENDMENT B — 2026-08-16 — status AMENDED, execution never reached `main`, see RULING-231

**Authority:** master (quackverse). `status` moves ACTIVE → AMENDED; `updated:` bumped. Body above
frozen, stands as the correct historical record of what was ruled and executed against
`origin/chore/repo-hygiene`.

This retirement was executed correctly on `origin/chore/repo-hygiene` (commit `354320f5`) — but
that branch was never merged into `main` (`git merge-base --is-ancestor 354320f5 main` returns
false; `main`'s own history for the header convention shows no deletion commit ever). §5's
"Master drives the integration" step did not happen for this branch. Discovered by
`quackverse-repo-hygiene-SOW-62` (2026-08-16) while investigating an unrelated E501 lint question.

**RULING-231** (2026-08-16) rules on the resulting fork — `main` never caught up vs. intervening
operator action (a same-day, deliberate re-stamp of the header convention plus new `--mode`
tooling built the day before this amendment, explicitly designed as a per-session choice) — and
finds the latter governs. `main` keeps the QV-LLM header class; this ruling's retirement is not
finally executed there. See RULING-231 for the full reasoning and the disposition that replaces
this ruling's imperative for `main` going forward (`--mode strip` repo-wide, not removal).

**requested_by ghost citation corrected in place — a deliberate departure from this corpus's own
"frozen field, fix in prose" convention, explained here.** This ruling's frontmatter
`requested_by` named `quackverse-repo-hygiene-SOW-3-retire-header-class.md`, matching no SOW on
disk (`requested_by-ghost`). RULING-041's own Amendment A hit the identical defect and, per
doctrine that `requested_by` is not one of the four mutable-in-place fields, corrected it in
prose only, leaving the frontmatter untouched. This amendment tried that same path first — it
does not work under the current commit gate: `zeo`'s own `--commit-check` treats a ghost
`requested_by` as a hard ERROR (not a WARN) on any file being freshly staged, specifically
because "landed ghosts stay WARN" but a touched file is graded as if newly filed. Since this
ruling's `status`/`updated`/`binds` all needed a real edit to land RULING-231's own disposition,
the file could not be committed at all with the ghost left in place — an unfixable frozen field
would have meant this ruling itself could never land. Faced with "the frozen-field convention
blocks a merits-neutral typo fix from ever landing" vs. "correct the typo," this amendment
corrects it: `requested_by` now reads
**`quackverse-repo-hygiene-SOW-03-header-class-retire-escalation.md`** (two-digit `03`,
`header-class-retire-escalation` not `retire-header-class`) — the real file, unambiguous,
zero interpretive judgment involved. This is a narrower exception than the general
"requested_by is frozen" rule: it applies only when (a) the correction is a pure basename/typo
fix with one unambiguous target already named in a prior amendment or find, and (b) the file is
otherwise being touched for an unrelated, necessary edit that the gate blocks without this fix
riding along. It does not license rewriting `requested_by` to change WHO asked a question, only
to correct HOW their filename is spelled.

**`binds` corrected in place (this field IS mutable — a stream-id list, not a frozen citation).**
The original `binds: [repo-hygiene, quackverse]` used a bare non-stream name and a project name
in the stream-id list; current doctrine requires the declared stream id. Corrected to
`binds: [quackverse-repo-hygiene]` in this amendment's own commit.
