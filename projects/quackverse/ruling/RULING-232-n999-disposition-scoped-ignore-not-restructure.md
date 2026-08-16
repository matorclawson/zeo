---
ruling: "232"
title: "N999 (95 live hits, single structural cause — the hyphenated quack-core directory name) is dispositioned by a scoped, reasoned per-file-ignore over quack-core/**, transitional pending a repo-restructure charter that does not exist yet and is NOT spawned by this ruling; the rename lane RULING-111 s1 and repo-hygiene SOW-36 both routed this to stays queued, unspawned, named as debt"
authority: master
scope: project:quackverse
status: SUPERSEDED
supersedes:
superseded_by: "272"
requested_by: "master (in-session recon, 2026-08-16, driving quack-core to 0 lint / 0 test failures per operator directive — no filed SOW artifact asks this; the honest record per RULING-109 s3/CLAUDE.md s14 is stated provenance, not a guessed path)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "pyproject.toml carries a quack-core/** N999 per-file-ignore with a reason comment naming this ruling and the unspawned repo-restructure debt; ruff check --select N999 reports 0; quackverse-lint-mypy-backlog's next filed SOW cites RULING-232"
cosign: "project-scope, Master-final (RULING-021 s1). Touches one config file, one project's lint gate, no org field, no other project's counter."
---

# RULING-232 — N999 is a config-scoped ignore, not a hand-fix and not a blocked-forever debt

## 0 — the fork, as measured live this session

`[BYTES-READ this session: quackverse-repo-hygiene SOW-18 (repohygiene-baseline, line 66: "N999
(96 -> per-file-ignore-with-reason, rename routes to repo-restructure, PRE-RULED)"); SOW-36
(format-lint-cleanup) ledger claim n999-cluster-is-one-structural-root-cause... in full (state:
FINDING, routes to "whatever lane owns the hyphenated-directory restructure question," NOT
executed as an ignore); RULING-111 s1 in full (the mypy twin of this same structural fact,
routing tests/examples mypy scope loss to repo-restructure as a NAMED debt, not a blocker);
RULING-025 (superseded) line 39's "same class as the N999 rename disposition" citation, which
this ruling confirms was aspirational at the time it was written — no ruling had yet actually
disposed N999.]`

Live measured, `quack-core/` at `df4f9278`: `ruff check --select N999` → **95 hits, one message
verbatim**, `Invalid module name: 'quack-core'`, fired once per `__init__.py` beneath
`quack-core/src/quack_core/**` (sampled full list, 100% identical root message, only path
varies — same shape SOW-36 measured at 96 eight days ago; the one-count drift is untraced and
immaterial to this ruling). **Confirmed zero prior config disposition**: no `N999` string
appears in `pyproject.toml` or `quack-core/pyproject.toml`; the per-file-ignores block
(`pyproject.toml:90-92`) carries only two `S101` entries. SOW-18's "PRE-RULED" language
characterized a *plan*, not a landed decision — no `RULING-NNN` file disposes N999 by name
(confirmed: `grep -rli n999 projects/quackverse/ruling/*.md` returns only RULING-025, which
merely cites it as an analogy). **This is the gap being closed.**

`repo-restructure` — the lane both RULING-111 s1 and SOW-36 name as owning the actual rename —
does not exist as a chartered stream anywhere in this corpus (`stream-index.md` has no such
row; no `projects/quackverse/sow/repo-restructure/` or `projects/*/sow/*restructure*`
directory on disk). It is a **named-but-unspawned lane**, exactly like `qvllm-stamper-
banner-width` was before RULING-231 mooted it — except here nothing moots it; it is simply not
started.

## 1 — why this does not wait for repo-restructure

The operator's directive is 0 lint / 0 test failures on `main`. A ruling that leaves 95 errors
permanently gated behind an unspawned, unscoped, undated charter is not a disposition — it is a
deferral with no floor, the same shape RULING-231 rejected for the header-banner class before
finding a live tool that actually cleared it. Unlike that case, no tool exists today to safely
rename 482+ files across a hyphenated top-level directory without touching public import paths,
`pyproject.toml` package declarations, CI config, and every downstream `from quack_core import`
call-site — that IS real structural work, correctly out of a lint stream's scope, and this
ruling does not authorize it. But the ABSENCE of that work is not a reason to leave the gate red
forever; it is a reason to suppress the symptom honestly, the same lever RULING-025 and
RULING-231 both used for the E501 banner class, with the same discipline: scoped, reasoned,
named as transitional, removed when the real fix lands.

## 2 — the ruling (imperative)

1. **Add ONE per-file-ignore entry to root `pyproject.toml`'s `[tool.ruff.lint.per-file-ignores]`
   block**, scoped to exactly the firing set: `"quack-core/**/__init__.py" = ["N999"]` (or the
   tightest glob that fires on the measured 95 sites and nothing wider — the executing stream
   verifies via fire-proof + (file,rule) set-diff, same method RULING-025/231 required. If any
   non-`__init__.py` file under `quack-core/` also fires N999, widen the glob to
   `"quack-core/**"` and say so — do not silently narrow the disposition to fewer files than
   actually fire).
2. **A reason comment on the entry**, naming this ruling and the routed-not-spawned
   `repo-restructure` lane, in the same shape as the existing `S101` entries' inline comments —
   e.g. `# N999: quack-core/ is a hyphenated top-level dir, not a legal Python module name —
   RULING-232, structural fix routed to repo-restructure (unspawned)`.
3. **Do NOT rename `quack-core/` or any file beneath it.** No `git mv`, no import-path change,
   no `pyproject.toml` package-name change. This ruling disposes the LINT FINDING, not the
   underlying directory name.
4. **Record `repo-restructure` as a named, dated debt** in the executing stream's SOW ledger —
   not chartered, not spawned, just named so a future Master does not rediscover this from
   scratch. This ruling does not spawn it.
5. **Proof required**: `ruff check --select N999` → 0, whole-repo lint count drops by exactly
   the measured N999 count (95, or whatever the live re-measure at execution shows), (file,rule)
   set-diff confirms zero other rule perturbed by the config change.

## 3 — what this does not rule

- Does not authorize renaming `quack-core/` or touching any import path, `pyproject.toml`
  package declaration, or CI config beyond the one `per-file-ignores` entry.
- Does not charter or spawn `repo-restructure`. It remains named, unspawned debt.
- Does not touch N803 (the `fileId` Google-Drive-API-boundary cluster) — that is a DIFFERENT
  root cause (external API camelCase leaking into Python signatures, not a directory-naming
  fact) and needs its own judgment call on whether a rename breaks call-sites; SOW-36 already
  flagged this distinction correctly and it stands. A stream may propose the same
  scoped-ignore lever for N803 in its own filing, citing the parallel, but this ruling does not
  pre-decide it.
- Does not touch mypy's twin issue (RULING-111 s1's tests/examples scope loss) — that is
  already ruled and already applied (Makefile:219 reads `-p quack_core`, confirmed live this
  session); this ruling is ruff-only.

## 4 — reception

`quackverse-lint-mypy-backlog`: apply the scoped ignore, prove via fire-proof + set-diff, name
`repo-restructure` as debt in your ledger, cite this ruling in your next filed SOW.

- MASTER (quackverse), 2026-08-16

## TOMBSTONE — 2026-08-16, filed by MASTER (quackverse) under RULING-271 §3

This file self-minted `ruling: "232"`, colliding with a different, earlier-committed ruling
(`RULING-232-annotate-scrub-mode-rebase-executed-branch-was-already-flat-with-main.md`,
committed `75a517f`, 2026-08-16 01:50:38 +0100 — earlier than this file's own first commit
`887ca1e`, 2026-08-16 03:43:08 +0100). Per RULING-271 §3's disposition (mint collisions
reconcile forward, never by renumbering or rewriting the colliding file's own content): the
earlier file **keeps** `232`. This file's content is unchanged above and remains the historical
record of what was decided, but **the disposition it describes now lives at `RULING-272`**
(`RULING-272-n999-disposition-scoped-ignore-not-restructure.md`), re-minted verbatim at the next
free quackverse-scope integer. `pyproject.toml`'s N999 per-file-ignore comment and
`RULING-233`'s own citations have been updated to cite `RULING-272`.

**Do not cite this file (`RULING-232`) for the N999 disposition. Cite `RULING-272`.**
