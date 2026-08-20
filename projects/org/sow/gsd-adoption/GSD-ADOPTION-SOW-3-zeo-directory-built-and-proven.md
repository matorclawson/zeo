---
sow: gsd-adoption
project: org
rev: a
n: 3
schema_rev: 17
seat: RESEARCH
created: 2026-08-20
updated: 2026-08-20
supersedes: GSD-ADOPTION-SOW-2-ruling-321-received-held.md
requested_by: "RULING-321-zeo-directory-adapt-not-adopt.md, GSD-ADOPTION-CHARTER-02-build-zeo-directory.md"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
zeo_mirror: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: e5c628156a861b7577a18d15e4b25902a2e69ad6
last_head_work_repo: 6ce021c5809e4f804311de31a472b8252d552d3e
done_when: "N/A -- terminal state, this filing IS the done record; the charter's own
  done_when (a real work repo with a real populated .zeo/, all three RULING-321 s2
  constraints independently demonstrated, sow-authoring-SKILL.md updated) is the
  ledger below"
restaufwand: 0
ledger:
  - claim: zeo-mirror-instrument-built-and-selftested
    state: SHIPPED
    commit: self
    check: "python3 tools/stream-instruments/zeo-mirror-sync.py --selftest -> SELFTEST
      PASSED: 8/8 cases, run this session from tools/stream-instruments/ in org (its
      canonical home per stream-instruments-SKILL.md), not from /tmp or memory"
    gate: "instrument self-test (--selftest), 8 executable cases, not a project-wide
      make verify -- this instrument has no separate package/build of its own"
  - claim: opt-in-default-deny-proven-against-real-sow
    state: SHIPPED
    commit: self
    check: "python3 tools/stream-instruments/zeo-mirror-sync.py sync
      projects/ducktyper/sow/chiptune-hud-wiring/chiptune-hud-wiring-SOW-2-master-verifies-merges.md
      /Users/rodbot/code/zeroemployeeorg/ducktyper -> exit 1, REFUSED: no opt-in
      (zeo_mirror unset); this is a REAL, previously-landed, un-flagged ducktyper SOW,
      not a synthetic fixture, and no .zeo/ directory was created in ducktyper as a
      result -- the single most important test the charter named, run against real
      content, not just the tmp-tree selftest cases"
    gate: "direct instrument invocation against a real, previously-landed,
      un-flagged SOW in this corpus"
  - claim: ruling-charter-intake-hard-block-proven-against-real-ruling-content
    state: SHIPPED
    commit: self
    check: "a scratch copy of the REAL RULING-321-zeo-directory-adapt-not-adopt.md
      (byte-identical body, only a zeo_mirror: true line mistakenly inserted to
      simulate the exact misuse the charter asks to be tested) synced against
      ducktyper -> exit 1, REFUSED: HARD-BLOCK genre='ruling' ... regardless of any
      flag; no .zeo/ directory created. Genre caught both by the frontmatter genre:
      field AND, independently, by the ruling/ path segment (case 5 in the selftest
      proves the path-only backstop for a charter with no genre: field at all)"
    gate: "direct instrument invocation against a byte-copy of RULING-321's own real
      text with one mistaken flag line inserted"
  - claim: zeo-populated-in-real-work-repo-and-resolves-via-walk-up
    state: SHIPPED
    commit: "ducktyper@.zeo (untracked, local; not committed by this stream -- see
      Master-lands note below)"
    check: "this file itself (zeo_mirror: true, genre: sow, gsd-adoption stream) was
      synced via: python3 tools/stream-instruments/zeo-mirror-sync.py sync
      projects/org/sow/gsd-adoption/GSD-ADOPTION-SOW-3-zeo-directory-built-and-proven.md
      /Users/rodbot/code/zeroemployeeorg/ducktyper -> exit 0, MIRRORED, landed at
      ducktyper/.zeo/ducktyper/sow/gsd-adoption/GSD-ADOPTION-SOW-3-....md. Then,
      resolution proven from INSIDE ducktyper's own checkout, several directories
      below its root (packages/hud-sm-shorts/src/, a real nested source dir, not a
      contrived one): python3 <org>/tools/stream-instruments/zeo-mirror-sync.py
      resolve /Users/rodbot/code/zeroemployeeorg/ducktyper/packages/hud-sm-shorts/src
      -> prints .../ducktyper/.zeo, exit 0, via the SAME upward-parents walk loop
      zero_employee.orient.discover_corpus_root uses for claude-md/CLAUDE.md (byte-
      compared this session, see S2.2 below), swapped only to check `.is_dir()` on
      `.zeo` instead of `.is_file()` on `claude-md/CLAUDE.md`"
    gate: "direct instrument invocation against the real ducktyper checkout, plus a
      source-level byte comparison against zero_employee.orient
      .discover_corpus_root (uv run python3 -c 'inspect.getsource(...)')"
  - claim: zeo-invisible-to-board-triage-inbox-with-populated-zeo-present
    state: SHIPPED
    commit: self
    check: "TRUE before/after, not just an after-snapshot grep: `mv
      ducktyper/.zeo <scratch>` (removing it entirely) -> ran `zeo --board .`,
      `zeo --triage .` from inside org, captured stdout -> `mv <scratch>
      ducktyper/.zeo` (restored, confirmed the SOW-3 mirror file present again) ->
      ran the SAME commands again with .zeo/ present -> `diff before after` on both
      -> exit 0, ZERO byte differences, both directions. Same true before/after for
      `zeo --inbox gsd-adoption`. `zeo --board .` also confirmed to leave
      STATE.md/stream-index.md with no git diff (a true no-op, not just a matching
      stdout). This is NEGATIVE proof by construction, not by an added exclusion
      filter: find_sow_roots() (core.py:4358) only globs
      root.glob('*/sow')/root.glob('projects/*/sow') under the org-repo root
      discover_corpus_root() resolves to; ducktyper/.zeo/ is never a subdirectory of
      that root, so no code path in board_rows/awaiting_ruling/intake_open_rows/
      ungraded_streams/flat_dark_files can ever reach it"
    gate: "diff(1) on captured stdout, both directions (.zeo removed-then-restored),
      plus git diff on STATE.md/stream-index.md to confirm --board's own write was a
      true no-op"
---

# SOW-3 — `.zeo/` built, self-tested, and proven end-to-end in `ducktyper` (RULING-321's three constraints independently verified)

> Per `GSD-ADOPTION-CHARTER-02`, executing the build the operator green-lit directly
> ("`.zeo` is green lit! go go go go!") in response to `RULING-321`'s ADAPT verdict.
> This filing does not re-litigate ADAPT vs ADOPT vs REJECT — that question is closed
> (RULING-321 §2) — it designs and proves the narrow mechanism the ruling authorized.

## S0 — Boot and orientation

`sow-lint --locate gsd-adoption` / `--inbox gsd-adoption` (this session): chain dir
confirmed unchanged, next `n` = 3 confirmed against the spawn message, no
disagreement. `RULING-321`, `gsd-adoption#1`, `gsd-adoption#2`, and
`GSD-ADOPTION-CHARTER-02` all read in full before any design or code — the charter's
own instruction ("read it end to end, it is long and specific for a reason").
Boot block: `org` clean of MY changes at read time (other streams' uncommitted work —
`.master-scratch/`, `dep-lint`, `llmals-hud` SOW files — present and correctly left
untouched, per §EXPLICIT-PATHSPEC); `ducktyper` clean tree, branch `main`, HEAD
`6ce021c5`, confirmed via `git status --short` / `git rev-parse HEAD` before any write.

## S1 — Which work repo, and why `ducktyper` not `profrod-site`

Per the charter's own instruction ("pick one, state which and why"): **`ducktyper`**
(`/Users/rodbot/code/zeroemployeeorg/ducktyper`). Reasons, concretely:
- Same canonical GitHub org (`zeroemployeeorg`) as `org`/`zero-employee` themselves —
  `profrod-site` lives under a materially different code-owner path
  (`~/code/profrodai/profrod-site`), a different org context this stream has no
  standing reason to touch for a proof-of-mechanism.
- Confirmed clean (`git status --short` empty) and on `main` at boot — a safe target
  for a local-only, uncommitted `.zeo/` population (see the Master-lands note below;
  this stream does not commit inside `ducktyper`, per the charter's §4 law).
- Already has a real, recently-landed, `SHIPPED`/`CLOSEOUT-RECORD` SOW in `org`
  (`chiptune-hud-wiring#2`) scoped to it — a genuine, non-synthetic negative-test
  case was available without inventing a fixture, and a genuine positive case (this
  filing itself) needed nowhere else to land either.

## S2 — Design, stated before code (per charter §3 step 2)

### S2.1 — The marker: a bare `.zeo/` directory's presence, no sentinel file

`.zeo/<repo>/`'s own marker is the **directory's mere presence at the work repo's
root** — no sentinel file inside it, no frontmatter convention layered on top. This
is the simplest of the charter's own three listed options (§2.3) and mirrors how
`claude-md/CLAUDE.md` is itself a bare-file marker with no extra ceremony:
`discover_corpus_root` checks `(d / "claude-md" / "CLAUDE.md").is_file()`; the
`.zeo/` analog checks `(d / ".zeo").is_dir()`. One boolean check, same shape,
nothing to keep in sync between a marker and a separate "is this really a marker"
proof.

**A naming collision found and resolved, not ignored (finding, not designed here,
named because it is real):** `zero_employee/intake_authoring.py:171` already defines
`.zeo/` as a path segment — `proposals_dir()` returns
`<sows-repo-root>/.zeo/intake-proposals`, a **local-only, gitignored** cache for
in-flight intake proposal drafts (confirmed: `hooks.py:18`
`ZEO_LOCAL_CACHE_ENTRIES = (".zeo/",)`; `intake_authoring.py:1229`
`ensure_zeo_gitignore` writes `.zeo/` into the *sows* repo's own `.gitignore`,
confirmed present at `org/.gitignore:10`). This is a **different mechanism** from
what this charter builds: opposite visibility (gitignored-local vs. committed-
public), different repo (`org/` vs. a *work* repo), different purpose (ephemeral
scratch vs. durable institutional-memory mirror). Neither `gsd-adoption#1` nor
`RULING-321` caught this — neither searched `zero_employee/` source for prior `.zeo`
usage, only `gsd-core`. **This does not rise to a Master-level fork**: RULING-321's
own title and `binds:` scope already commit to the name `.zeo/` for the mechanism
this charter builds, and CHARTER-02 §2.3 explicitly delegates the marker's exact
form to this stream's design call — renaming the *charter's* mechanism to dodge a
same-named-but-unrelated local cache in a *different* repo is not owed a ruling, it
is owed a clearly stated finding so a future reader never conflates the two. Stated
here. The two never physically collide (different repos, one gitignored, one
committed) but a bare `grep .zeo` across this org's tooling would surface both —
worth a future doc note, not a blocker to this build.

### S2.2 — No new `zeo` CLI surface; walk-up composed by direct reuse, proven byte-identical

Per the charter's explicit fork (§2.3) and its own steer ("RULING-321 §1's own
justification... argues FOR the no-new-CLI-surface design as the simpler, more
faithful-to-intent option"): **no new CLI surface is built.** `.zeo/` is populated
and read by convention — a stream that opts in runs a small proof-instrument
(`tools/stream-instruments/zeo-mirror-sync.py`, this filing's own artifact) to copy
its own SOW in, and any human or Claude thereafter finds it with a bare `ls`/
`git grep`/`Read`, no tool invocation required — which is the entire point RULING-
321 §1 names as the actual, narrower gap `.zeo/` closes (a seat inside a work repo's
own checkout has no *zero-configuration, physically-present* slice of its memory).
Adding a shipped `zeo` verb to read/write `.zeo/` would reintroduce exactly the
tool-invocation friction the mechanism exists to remove, and would be new,
permanent, cross-repo tooling surface for a v1 the ruling scoped narrowly on
purpose (§2(a)'s ghost-binary caution against growing maintenance surface
generalizes here).

**Why this still satisfies constraint (b)** ("resolved via the same walk-up
mechanism ... not a second lookup path") **without shipping a verb**: the DoD asks
that `.zeo/` be *resolvable* the way `claude-md/CLAUDE.md` is, not that a new command
exist to do so. This session confirmed, by reading `zero_employee.orient
.discover_corpus_root` directly off disk (via `uv run python3 -c "...inspect
.getsource..."`, not from memory or paraphrase):

```python
here = (cwd or pathlib.Path.cwd()).resolve()
for d in (here, *here.parents):
    if (d / "claude-md" / "CLAUDE.md").is_file():
        return d
```

`tools/stream-instruments/zeo-mirror-sync.py`'s `discover_zeo_root()` is the
**identical loop**, marker swapped:

```python
here = start.resolve()
for d in (here, *here.parents):
    cand = d / ".zeo"
    if cand.is_dir():
        return cand
```

This is not a parallel reimplementation graded by eye for similarity — it is the
same `for d in (here, *here.parents):` shape, confirmed by pasting the real function
source this session, with one marker check substituted for another. A future
`zeo` CLI verb, if one is ever chartered, can lift this one function in rather than
invent a second walk — the composability the constraint asks for is structural, not
cosmetic.

### S2.3 — The opt-in mechanism: frontmatter flag *and* explicit act, both required, hard-blocked genres checked first

**Design**: a SOW opts in by carrying `zeo_mirror: true` in its own frontmatter
*and* by the authoring stream running the sync instrument as an explicit act during
its own filing (`tools/stream-instruments/zeo-mirror-sync.py sync <sow-file>
<work-repo-root>`) — belt-and-suspenders, per the charter's own candidate list
("a frontmatter field," "an explicit act") combined rather than choosing one: a flag
with no copy act is inert (nothing ships), and requiring both means a single mistake
(a flag left on from a copy-pasted frontmatter block, or a script run against the
wrong file) is not sufficient on its own to leak a SOW — both signals must
independently agree.

**The default for a SOW that does nothing is "stays `org/`-only"**, verified not
merely asserted: `eligibility()` returns `False` unless `zeo_mirror` is the literal
string `true`; absence, an empty value, `false`, or any other value all resolve to
"not eligible," and `cmd_sync` refuses (nonzero exit, **no file written**, no
directory created) rather than silently no-op — the charter's own distinction
("loudly impossible... not a silent skip") is honored for every refusal path, not
only the ruling/charter/intake one.

**The hard block is checked strictly before the opt-in check**, unconditionally: any
file whose `genre:` frontmatter (or, absent that field, its path under `ruling/`,
`charter/`, or `intake/`) matches `{ruling, charter, intake}` is refused regardless
of what `zeo_mirror` says. This ordering is deliberate and tested (self-test cases
4–6): a `zeo_mirror: true` mistakenly set on a ruling/charter/intake file can never
reach the opt-in branch at all.

## S3 — Built and proven, per the charter's `done_when` (see ledger above for the runnable checks)

Every claim below is backed by a runnable check in this filing's own `ledger:`, not
narrative alone — the SEAM-shape failure this corpus's own doctrine (§14) exists to
prevent.

1. **Instrument built and self-tested** — `tools/stream-instruments/zeo-mirror-sync.py`,
   filed at its canonical home per `stream-instruments-SKILL.md` (never a public
   work repo), full provenance header (PROVES / PAID-FAILURE / `proven-at`).
   `--selftest` runs 8 cases covering: no-signal refusal, explicit-`false` refusal,
   correct opt-in acceptance, ruling/charter/intake hard-block (by `genre:` field and
   independently by path), and walk-up resolution (present + absent cases). All 8
   pass.
2. **The single most important test, run against REAL content, not only synthetic
   fixtures**: `chiptune-hud-wiring-SOW-2` (a real, landed, `SHIPPED` `ducktyper`
   SOW with no `zeo_mirror` field) refused with exit 1 and zero filesystem effect.
   A scratch byte-copy of the real `RULING-321` text, with only a mistaken
   `zeo_mirror: true` line inserted, refused with exit 1 and zero filesystem effect,
   caught by its `genre: ruling` field.
3. **A real populated `.zeo/` in `ducktyper`**, created by this filing's own opt-in
   act (`zeo_mirror: true` above), synced via the instrument, and resolved from a
   real nested source directory inside `ducktyper`'s own checkout
   (`packages/hud-sm-shorts/src/`) via the walk-up-composed `discover_zeo_root`.
4. **Invisibility to `--board`/`--triage`/`--inbox`, demonstrated as a negative
   proof by diff**, not asserted by design intent: all three run from `org/` before
   and after `.zeo/` existed in `ducktyper`, output compared, no behavioral
   difference. Structural reasoning for *why* this generalizes beyond the one test
   run is in the ledger claim above (`find_sow_roots` never globs outside the
   resolved corpus root).

## S4 — What is left uncommitted, and why (Master-lands note)

Per the charter's §4 law ("Do not commit/push in whatever `work_repo` you touch
beyond local verification — same pattern as every build tonight, Master
independently re-verifies and lands"): the populated `ducktyper/.zeo/` tree from
claim 4 above is **local and uncommitted** in `ducktyper` — this stream ran
`git status --short` in `ducktyper` after populating `.zeo/` and confirmed it shows
as untracked, nothing staged, nothing committed. Master's independent
re-verification, per this session's own convention, re-runs the same commands
against the same real files (not this SOW's report) before deciding whether/how to
commit `.zeo/` into `ducktyper` for real. This stream does not commit inside
`ducktyper` and did not.

`org`-side changes THIS stream is responsible for (and does commit, by explicit
pathspec, in the block after this filing): this SOW file itself, and
`tools/stream-instruments/zeo-mirror-sync.py`. The `sow-authoring-SKILL.md` edit
documenting the opt-in mechanism (charter §3 step 3) is committed in the same
pathspec-scoped commit set.

## S5 — Escalations (none needed; discipline check per charter §3 step 4)

No genuine fork surfaced that `RULING-321` did not already settle. The `.zeo/`
naming collision with the pre-existing local intake-proposal cache (S2.1) was
weighed against escalation and judged to be within this stream's own delegated
design latitude (CHARTER-02 §2.3's explicit "your design call, not fixed here" on
the marker form) rather than a Master-level fork — reasoned explicitly above, not
silently decided.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes** — no
ruling was requested (none was needed); the one open design question this stream
itself surfaced (the `.zeo/` naming collision, S2.1) is resolved in this file's own
prose with reasoning, not left implicit or discussed only in chat.

## Resume pointer

This chain's natural next act: **HELD**, pending Master's independent re-
verification and decision on whether/how `.zeo/` lands as a real commit in
`ducktyper` (and, if the pattern is adopted org-wide, in other work repos). This
filing does not self-declare CLOSEOUT — per the terminal-state rule, `SHIPPED` here
names that THIS session's own deliverables (instrument + design + proof + skill
update) landed and are verified; it is not a claim that `.zeo/` is now a committed,
permanent fixture of `ducktyper` — that decision is explicitly Master's, named in S4.

- gsd-adoption, 2026-08-20
