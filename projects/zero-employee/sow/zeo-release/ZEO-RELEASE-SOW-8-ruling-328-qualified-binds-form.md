---
sow: zeo-release
project: zero-employee
rev: h
n: 8
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 7
requested_by: "RULING-328 (binds-needs-a-qualified-disambiguation-form): 'binds: accepts
  a <project>/<stream-id> qualified form, resolved against stream-index.md's already-
  tracked project field, alongside the existing bare form' - chartered to zeo-release
  s4 (Reception)."
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_sow_repo: 2816134b13d37a6eaa6660ca6e7f049758c869ae
last_head_work_repo: a9db4ab0d99d972dadec7fa889f6f6c88e95d113
resolved_by: "ruling: RULING-328"
restaufwand: 0
ledger:
  - claim: "check-binds-resolves-qualified-project-stream-form"
    state: SHIPPED
    commit: "zero-employee (uncommitted, local verification only per this stream's
      standing charter — Master lands; work_worktree HEAD at time of filing:
      a9db4ab0d99d972dadec7fa889f6f6c88e95d113, working tree carries exactly
      src/zero_employee/core.py + tests/test_stream_index.py, confirmed by
      `git diff --stat` — 2 files changed, 103 insertions, 0 deletions, no other
      file touched)"
    check: "uv run pytest tests/test_stream_index.py -q → 23 passed (17 pre-existing
      + 6 new). Full gate: `make verify` → 871 passed, GREEN, run twice for a
      zero-variance certification (865 baseline + 6 new tests both runs). New tests
      use the REAL measured profrodai/org shape (RULING-328 §1): two candidates,
      same bare id 'build', different projects 'profrod-site'/'zeo' — not only a
      synthetic single-collision fixture. Confirms: (1) binds: ['profrod-site/build']
      and binds: ['zeo/build'] both resolve cleanly (empty finding list); (2) binds:
      ['build'] alone still WARNs binds-ambiguous, byte-identical to pre-existing
      behavior; (3) binds: ['nonexistent-project/build'] produces the new WARN code
      binds-qualified-project-mismatch naming both real available projects in its
      message; (4) a qualified token on a stream id absent from the index entirely
      falls through to binds-unresolved; (5) a qualified token against a NON-
      ambiguous single-candidate id (ducktyper/arch-sep) still resolves cleanly,
      proving the new '/' branch doesn't regress the common case."
    gate: "make verify"
  - claim: "qualified-form-documented-in-ruling-authoring-skill"
    state: SHIPPED
    commit: "self (zeroemployeeorg/org, staged for this commit — see this rev's own
      commit for the exact SHA once landed) — authoring/ruling-authoring-SKILL.md"
    check: "grep -n 'RULING-328' authoring/ruling-authoring-SKILL.md → nonzero hit
      (was ZERO before this rev). The new callout sits directly under the existing
      binds:/scope: enum line (register/brevity modeled on how binds:/scope: are
      already documented there — this skill does not document requested_by's
      <stream>#<n> form at all, that lives in sow-authoring-SKILL.md, so RULING-214
      was read as a MODEL for tone/length, not a literal insertion point), names the
      measured profrod-site/zeo build/build collision, the <project>/<stream-id>
      syntax, the new WARN code, and states explicitly the bare form is unchanged."
    gate: "none — doc-only change, no code gate applies; verified by direct grep +
      re-read"
---

# SOW — zeo-release · Rev h (n:8) · RULING-328: qualified `<project>/<stream-id>` binds: form

> Implements RULING-328's charter in full: `check_binds` (`src/zero_employee/core.py:4457`,
> **not** `zero_employee/core.py:4457` as the ruling's own path shorthand reads — this repo's
> package lives under `src/`, confirmed by `find` before editing, real path noted for the next
> reader) now resolves a `<project>/<stream-id>` qualified `binds:` token against the
> already-ambiguous entry's `candidates` list, additively, alongside the unchanged bare form.
> Per this stream's standing charter, **no commit or push was made in `zero-employee`** — code
> and tests are verified locally (`make verify` GREEN, twice) and left staged-in-working-tree
> for Master to independently re-verify and land. Only the `org` skill-doc edit and this SOW
> are committed by this stream, in `org`.

## A — What RULING-328 found, and what this SOW closes

`RULING-208` correctly rules a same-id stream collision `AMBIGUOUS` and refuses to auto-pick a
winner. It never gave a human a way to WIN that question for a specific citation: `check_binds`
only ever produced a `binds-ambiguous` WARN, with no qualified syntax to disambiguate. Measured
live: `profrodai/org`'s `stream-index.md` genuinely carries two `build` streams —
`projects/profrod-site/sow/build` and `projects/zeo/sow/build` — and a peer session needed to
cite one specifically in a ruling's `binds:` and had no way to, dropping the citation entirely.

## B — Recon: the real data shape (read before designing, not assumed)

Read `build_stream_index` (`core.py:4372-4413`) in full before writing any resolution logic, per
the charter's own instruction not to assume the shape:

- `entries[sid]["candidates"]` is a list of **relative directory path strings**
  (`str(dirpath.relative_to(root))`), each shaped `<project-dirname>/sow/<stream-dirname>` —
  because `build_stream_index` computes `project = r.parent.name` where `r` is a `sow/` root
  under a project dir, and a candidate path is `r.parent`'s sibling `sow/<streamdir>` joined
  under that same project — i.e. the candidate path's **first path segment IS the project
  dirname**, the same value `project` would hold if the entry weren't ambiguous.
- `entries[sid]["project"]` is `projects[0] if len(projects) == 1 else None` — **it is always
  `None` on an ambiguous entry** (line 4410, `len({...}) > 1` when two+ different projects
  declare the id). This is why the qualified-form resolver cannot read `e["project"]` — that
  field is deliberately blanked exactly in the case this ruling needs to resolve. The only
  available signal is `candidates`' own path structure, cross-referenced by its first segment.
- `entries[sid]["path"]` is likewise `None` when ambiguous (line 4407) — confirms there is no
  shortcut around reading `candidates`.

This recon changed the design from what the ruling's prose loosely suggested ("filtering to the
one whose `project` matches the qualifier") — that field doesn't exist to filter on once
ambiguous. The actual implementation cross-references `pathlib.PurePosixPath(candidate).parts[0]`
against the qualifier instead. Recorded here because SS0's discipline (grep first, verify the
shape, don't assume) is exactly why this diverges from the charter prompt's literal phrasing
while remaining faithful to RULING-328 §2's actual intent.

## C — The fix (`check_binds`, `core.py:4457`)

A `binds:` token containing `/` is now treated as `<project>/<stream-id>`:
1. Split on the first `/`. Look up `entries.get(sid)`; take its `candidates` (empty list if the
   id isn't in the index at all).
2. Filter candidates to those whose first path segment equals the qualifier. **Exactly one
   match** → resolved, no finding (same silent-success shape as an unambiguous bare match).
3. **Zero matches, but the id exists with OTHER candidates** → new WARN
   `binds-qualified-project-mismatch`, naming every project that DOES have a candidate for that
   id (sorted, deduped) — so the seat can correct the citation without re-discovering the
   collision from scratch. This is the ruling's own stated rationale (§2, bullet 2): "better than
   a generic 'unresolved,' since the ambiguity is already known and the fix is telling the seat
   what it can actually pick from."
4. **Zero matches and the id has NO candidates at all** (absent from the index) → falls through
   to the existing `binds-unresolved` code, unchanged — a qualifier on a nonexistent id is still
   "this id doesn't exist," not a project-mismatch (there's nothing to mismatch against).
5. **More than one match** (the index has two directories under the SAME project declaring the
   same id — not the case this ruling was measured against, but a possible future shape) → the
   existing `binds-ambiguous` code, RECORDED not resolved, same posture as plain ambiguity.

The bare-token path (no `/`) is **completely untouched** — the new `/`-branch is a new `elif`
sibling above the existing lookup, and every prior test in `tests/test_stream_index.py` (17
tests) still passes byte-for-byte against the unmodified code paths.

## D — Tests (`tests/test_stream_index.py`, 6 new)

Built the fixture matching the ruling's own measured shape — `BUILD_IDX`/`BUILD_PROJECTS` — two
candidates (`profrod-site/sow/build`, `zeo/sow/build`) under the same bare id `build`, not a
synthetic single-collision fixture:
- `test_qualified_form_resolves_cleanly_against_the_real_build_build_collision` —
  `binds: ["profrod-site/build"]` → `[]`.
- `test_qualified_form_resolves_the_other_candidate_too` — `binds: ["zeo/build"]` → `[]`
  (both sides of the real collision, not just one).
- `test_bare_form_on_the_same_collision_still_warns_ambiguous_unchanged` — `binds: ["build"]`
  alone → still exactly one `binds-ambiguous` finding, unchanged.
- `test_qualified_form_wrong_project_gets_a_clearer_warn_naming_the_real_options` —
  `binds: ["nonexistent-project/build"]` → one `binds-qualified-project-mismatch` finding whose
  message names both `profrod-site` and `zeo`.
- `test_qualified_form_on_an_id_absent_from_the_index_entirely_is_unresolved` — a qualifier on a
  stream id with zero candidates anywhere falls through to `binds-unresolved`.
- `test_qualified_form_on_an_unambiguous_single_candidate_id_still_resolves` — sanity check against
  the pre-existing `IDX` fixture's `arch-sep` (single candidate, non-ambiguous): `ducktyper/arch-sep`
  still resolves cleanly, proving the new branch doesn't regress the common case of a qualifier on
  an id that was never ambiguous to begin with.

## E — Documentation (`authoring/ruling-authoring-SKILL.md`, in `org`)

Added a short callout directly under the existing `binds:`/`scope:` enum documentation (the
natural insertion point — that's where a future author already reads to learn `binds:`'s shape).
Named the measured `profrod-site`/`zeo` `build`/`build` collision, the `<project>/<stream-id>`
syntax with a worked example, the new WARN code, and stated explicitly that the bare form is
unchanged. Kept to one short paragraph, matching this skill's own register — not RULING-214's
literal insertion point (that form lives in `sow-authoring-SKILL.md`'s `requested_by:` doctrine,
not in this skill at all; RULING-214 served only as a tone/brevity model per the charter's own
framing, not a place to duplicate text into).

## F — Discipline ledger

- **Recon before design**: read `build_stream_index` in full before writing resolution logic,
  per the charter's explicit instruction — found `e["project"]` is `None` on every ambiguous
  entry (the exact case this ruling needs), which changed the design from a naive
  `e["project"] == qualifier` filter (which would never match anything) to cross-referencing
  `candidates`' own path structure. See SS B.
- **Real-shape fixture, not synthetic-only**: per the ruling's own §4 reception instruction,
  built `BUILD_IDX` matching the measured `profrodai/org` `build`/`build` case exactly (two
  projects, same bare id), and tested BOTH candidates resolve, not just one.
- **Regression discipline**: all 17 pre-existing `check_binds`/`check_binds_corpus` tests pass
  unchanged; `git diff --stat` confirms only the two intended files touched, no line elsewhere.
- **Gate**: `make verify` GREEN, 871 passed, run twice for a zero-variance certification
  (both runs identical pass count).
- **Circle-of-control**: `binding_rulings_for_stream` (`core.py:4599`) also consumes
  `_binds_tokens` and matches by exact `tok.lower() == stream_l` equality — a qualified
  `project/stream-id` token there simply falls through unmatched (same as any other unresolved
  token in that function today). RULING-328 §2 scopes reception to `check_binds` only; extending
  qualified-form awareness to `binding_rulings_for_stream` is a DIFFERENT function with its own
  contract and was not chartered here. **Recorded, not fixed** — a future ruling can pick this up
  if a qualified `binds:` token is ever meant to also drive proactive-ruling delivery to a
  specific qualified stream.
- **Channel audit**: all decisions/findings this session are filed in this SOW; no chat-only
  decision, no ruling-request opened (RULING-328 already provided the design; this rev
  implements it per its own charter, with the one documented divergence in SS B being a
  RECON-DRIVEN correction to a design detail, not a scope change).

## G — Resume pointer

Nothing outstanding on this stream's own charter (`restaufwand: 0`). Master's next act:
independently re-verify (`make verify` in `zero-employee` — trivially re-runnable, `git diff
--stat` confirms exactly `src/zero_employee/core.py` + `tests/test_stream_index.py` touched, no
other file), and land by explicit pathspec. The `org`-side skill edit is committed by this
stream directly, no Master action needed there beyond the normal fleet-visibility read.
