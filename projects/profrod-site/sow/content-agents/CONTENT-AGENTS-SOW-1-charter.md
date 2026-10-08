---
sow: content-agents
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes:
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
done_when: "content-author, content-editor and source-intake exist as .claude/agents/ roles wired to the content-skills, and one article is produced end-to-end from a fixture transcript with editor findings visible and lint >= 90 before operator eyes"
restaufwand: 4
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: content-agents] -->

# CHARTER SOW-1: build the three content-authoring roles (CHARTER C)

Opens the `content-agents` stream, binding CHARTER C of
`ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` (read in full, especially s0,
s4, s7, s11). Runs IN PARALLEL with `content-tools`, both depending on `content-skills`
(CHARTER A). Read `content-skills`'s chain before authoring any agent prompt — these three
roles are thin: they invoke the skills, they do not restate them.

## 0 — THE THREE ROLES, EXACTLY AS THE DIRECTIVE DRAWS THEM (s7)

1. **`content-author`** — drafts FROM A BRIEF using the skills. Never publishes. Never
   invents a receipt (if the brief has none, that piece was already refused at the brief —
   this role should never be reached for a brief that failed `brief-lint`, but must also
   refuse itself if handed one anyway).
2. **`content-editor`** — ADVERSARIAL, FORCE stance: the piece is generic until the bytes
   prove otherwise. Checks directive s4 clause by clause (a)-(f), register, fences, every
   `VERIFY` tag. Returns FINDINGS with required fixes, **never a rewrite**. This is a
   SEPARATE agent definition from `content-author` by design — self-grading is the failure
   this whole directive exists to prevent. Do not let it share a prompt file, a persona, or
   reasoning context with the author role.
3. **`source-intake`** — turns a raw source into a brief (transcript cleaning via
   `content-tools`'s `transcript-clean` once it exists, deck grouping via `deck-split`,
   third-party extraction). **STOPS at the brief.** The refusal rule (directive s3: zero
   receipts = piece not written) lives HERE, not in `content-author`.

## 1 — WIRING, NOT INVENTION

Each role's system prompt should point at the skills `content-skills` built (`rod-register`,
`content-kit`, `first-party-specificity`, `seo-craft`, `brief-authoring`,
`content-lint-loop`, plus whichever per-target/per-source skills exist by the time you write
this) rather than re-deriving their content. If a skill your role needs does not exist yet,
say so as a finding rather than writing the missing content inline into the agent prompt —
that is exactly the "a skill that grows a paragraph a tool could check" anti-pattern one
layer up (directive s6), and the equivalent failure here is an agent prompt that grows a
skill's content inline.

## 2 — THE END-TO-END PROOF (the DoD's teeth)

Per directive s11 CHARTER C's DoD: **one article produced end-to-end from a fixture
transcript**, editor findings visible (i.e. filed, not just described), lint score >= 90
(confirm against whatever `content-tools`'s `content-lint-loop` skill / the existing linter
actually reports — verify the 90 threshold is live in the tool, don't hardcode a number the
tool doesn't enforce), and the sequence stops at operator eyes — this stream does NOT
publish. If `content-tools`'s `brief-lint` isn't landed yet when you reach this step, hand-
verify the brief against directive s3's fields yourself and say so.

**A piece the editor passed and the linter scored is still not published until seen** — this
is the directive's own s7 closing line and it binds this charter's proof run exactly as it
binds real production: the end-to-end proof ends at "ready for the operator's eyes," not at
a live URL.

## 3 — FIXTURE

You need a fixture transcript. If none exists in this repo, either request one from the
operator (a genuine s8 checkpoint — you cannot invent a plausible Rod-voice transcript and
call it first-party) or coordinate with `content-tools`'s `transcript-clean` fixture if it
built one first — check before asking twice.

## 4 — FILING

File progress as `CONTENT-AGENTS-SOW-2`, etc. Self-lint every filing.

**Blocks this rev:** effectively gated on `content-skills` shipping the six skills (or at
least the ones s1/s2 above name as load-bearing); state clearly in your first SOW which
skills you found present vs. still missing, and proceed on what exists rather than idling.

— Master (profrod-site), 2026-08-16
