---
genre: charter
charter: CURSOR-COMPAT-01
sow: cursor-compat
project: zero-employee
seat: RESEARCH
created: 2026-08-20
updated: 2026-08-20
requested_by: "operator directive, live in-session 2026-08-20: 'we are also using
  cursor, but cursor is not using our zeo approach, we need to make sure that
  zero-employee is fully compatible with cursor in addition to claude code'"
status: ACTIVE
landing_commit: self
schema_rev: 17
binds: [cursor-compat]
binds-class: stream
done_when: "every repo this org actively works in (at minimum org, zero-employee,
  ducktyper - confirm the full list yourself, do not assume it stops there) has a
  CURRENT (byte-matching the shipped scaffold_templates/000-governance.mdc, not
  merely present) .cursor/rules/000-governance.mdc and a working .cursorrules
  pointer to CLAUDE.md, proven by actually opening Cursor (or, if Cursor itself
  is not scriptable in this environment, by independently re-implementing what
  Cursor's own rule-loading does - read every *.mdc under .cursor/rules/,
  respect alwaysApply - and confirming the governance rule is the one that would
  load) against at least one real repo, not just a file-presence check"
restaufwand: 2
---
# CURSOR-COMPAT-CHARTER-01 — verify and close the Claude/Cursor parity gap

## 0 — WHAT MASTER ALREADY FOUND, SO YOU DON'T RE-DISCOVER IT FROM SCRATCH

Before writing this charter, Master read the actual mechanism rather than assuming one
needed to be built. **A Cursor bridge already exists and is real, working infrastructure,
not a stub:**

- `zero_employee/scaffold.py`'s `install_bridges()` (called by `zeo bridges --cursor` /
  `zeo init --cursor` / `zeo scaffold ... --cursor`) writes
  `.cursor/rules/000-governance.mdc` (a managed template, **intended to be refreshed on
  every run** — the code comment literally says "Always refresh the alwaysApply
  governance bridge") and a `.cursorrules` symlink pointing at `CLAUDE.md` (created
  once, `SKIP`ped on repeat runs — this is correct Cursor convention, `.cursorrules` is
  a thin pointer, `CLAUDE.md` stays the one real source).
- The template itself (`scaffold_templates/000-governance.mdc`) is well-formed: correct
  Cursor frontmatter (`alwaysApply: true`), names concrete, runnable gates (`zeo orient
  --json` as the first act, `make verify`/`zeo <path>`, SOW frontmatter rules, the
  `zeo intake promote` grounding requirement) — this is not the thing to redesign.

**What Master measured is ALREADY WRONG, right now, tonight — this is not hypothetical:**
- `zeroemployeeorg/org`'s own `.cursor/rules/000-governance.mdc` is **stale** — diffed
  directly against the current shipped template and found genuinely different wording,
  a different execution-rules list (missing the `zeo orient --json` first-step
  entirely, missing the `zeo intake promote` line, referencing a `TOPOLOGY.md` the
  current template doesn't cite). The `.cursorrules` symlink itself is correctly wired
  (`-> CLAUDE.md`), so that half is fine.
- `zeroemployeeorg/ducktyper` has **no `.cursorrules` and no `000-governance.mdc` at
  all** — only six pre-existing, content-specific `.mdc` files (`brand-boundary`,
  `writers-room`, `episode-pipeline`, `studio-overview`, `content-authoring`,
  `makefile-ops`) with zero SOW-gate/governance awareness. This is the operator's exact
  complaint, confirmed concretely: Cursor working in `ducktyper` has no idea `zeo`,
  SOW gates, or this org's governance exist at all.
- A secondary, smaller finding, worth checking not fixing yourself: `claude-md/CLAUDE.md`
  itself still carries a `DOC-DATE: 2026-08-02` header despite this session's own boot
  context describing far newer doctrine (Rev 17, AGENT execution model, relay
  structure). Either that header is stale bookkeeping unrelated to real content
  currency, or something is genuinely out of sync. **Confirm which, report it, do not
  silently "fix" a date string without understanding why it's there** — a stale
  DOC-DATE could itself be evidence of a governance-doc staleness problem this corpus
  has been chasing all night (RULING-251 named a sibling instance).

## 1 — WHAT "CURSOR COMPATIBLE" ACTUALLY MEANS HERE, STATED PRECISELY

The operator's own words: "cursor is not using our zeo approach... make sure zero-employee
is fully compatible with cursor in addition to claude code." Read narrowly and correctly:
this is NOT "build Cursor support from nothing" (it exists) and NOT "make `zeo` itself run
inside Cursor's own agent loop" (out of scope, `zeo` is a CLI any tool can shell out to —
confirm this reading is right rather than assuming it, see §2). It IS: **every repo Cursor
is used against in this org should give a Cursor session the same governance awareness a
Claude Code session gets** — the SOW gates, the `zeo orient` first-act, the "don't hand-edit
generated files" rules, the same doctrine, via the mechanism that already exists but is
under-deployed and drifted.

## 2 — VERIFY THE READING BEFORE BUILDING, ONE OPEN QUESTION NAMED EXPLICITLY

**Does Cursor actually invoke shell commands the way Claude Code does** (i.e., can a Cursor
agent run `zeo orient --json`, `make verify`, etc., the same as this session does), or does
Cursor's agent operate differently (read-only suggestions, a different tool-call
protocol, no arbitrary shell access by default)? This charter's `done_when` and the
`000-governance.mdc` template both assume Cursor CAN run shell commands — **verify this
assumption is correct** (Cursor's own docs, or empirically if you have access to a Cursor
session/install) before treating "the bridge is stale" as the whole story. If Cursor's
actual capability model is meaningfully different from Claude Code's, that's a finding
this charter needs, not an assumption to carry through silently.

## 3 — THE JOB

1. **Confirm the full repo list.** Don't assume `org`/`zero-employee`/`ducktyper` is
   exhaustive — check what other repos this org's `zeo` corpus discovery touches
   (`profrodai/org` and its work repos too, if Cursor is used there — the operator's own
   phrasing was org-wide, not repo-specific).
2. **Refresh every stale `000-governance.mdc`** by actually running `zeo bridges --cursor`
   (or the equivalent scaffold/init verb) against each repo — don't hand-copy the
   template, use the tool's own refresh mechanism so this doesn't drift again the same
   way. Confirm each refresh is idempotent (running it twice produces no further diff).
3. **Install the bridge where it's entirely missing** (`ducktyper`, confirmed above; check
   every other repo from step 1 the same way) — `.cursor/rules/000-governance.mdc` +
   `.cursorrules` pointer, via the same tool verb.
4. **Do not touch `ducktyper`'s six existing content-specific `.mdc` files.** They are a
   different, working concern (brand/pipeline/content rules) — this charter adds
   governance awareness alongside them, it does not touch, merge, or reorganize what's
   already there.
5. **Prove it, per `done_when`** — not just "the file is present and byte-matches," but
   that Cursor would actually load and apply it. If you cannot drive a real Cursor
   session in this environment, independently verify by reading Cursor's own documented
   rule-loading behavior (glob matching, `alwaysApply`, rule precedence if multiple
   `.mdc` files exist in one repo — `ducktyper` now has SEVEN after this charter, confirm
   they don't conflict or shadow each other) and reason through what would actually load,
   citing Cursor's own docs for the claim rather than assuming.
6. **Investigate, but do not silently fix, the `DOC-DATE: 2026-08-02` finding (§0's
   secondary item).** Report what you find. If it turns out to be a real staleness
   problem in `claude-md/CLAUDE.md` itself (not just this charter's Cursor-bridge
   concern), name it as a separate finding for Master to charter, don't fold a fix for
   it into this SOW's own scope.

## 4 — WHAT THIS CHARTER DOES NOT DO

Does not modify `scaffold_templates/000-governance.mdc`'s actual content/wording — if you
find the template itself is missing something (not just under-deployed), name that as a
finding and escalate rather than editing the template unilaterally; the template's content
is a design decision on the same order as the doctrine it summarizes. Does not touch the
six pre-existing `ducktyper` `.mdc` files. Does not build any NEW Cursor-specific tooling
beyond running the bridge mechanism that already exists — if you find the existing
mechanism is genuinely insufficient (not just stale/under-deployed), that is itself the
finding to report, not a green light to design something new without asking.

## 5 — SEQUENCE

1. Boot: read `claude-md/CLAUDE.md`, `authoring/sow-authoring-SKILL.md`, and
   `zero_employee/scaffold.py`'s `install_bridges`/`normalize_tools`/`_read_template`
   functions in full (read the actual code, not this charter's paraphrase).
2. Answer §2's open question about Cursor's actual capability model.
3. Confirm the repo list (§3.1), run the refresh (§3.2/§3.3) against each, verify (§3.5).
4. File your SOW(s) with the measured before/after diff for every repo touched, and the
   §0 secondary finding reported (not fixed).

## 6 — YOUR LAWS

Same as every stream tonight: the render is the verdict — a `.mdc` file existing is not
the same as Cursor actually loading and applying it, and this charter's `done_when` is
written to catch exactly that gap. Read the actual scaffold.py source, not this charter's
summary, wherever precision matters. Do not commit/push in any work repo beyond local
verification — Master independently re-verifies and lands, same pattern as every build
tonight. File your SOW(s) in the `org` sows repo, by explicit pathspec, with a correctly
formed `requested_by:` field (RULING-325's own lesson from earlier tonight).

- GOVERNANCE Master, 2026-08-20
