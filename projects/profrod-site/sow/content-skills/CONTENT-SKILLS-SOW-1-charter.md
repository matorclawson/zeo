---
sow: content-skills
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
done_when: "every skill named in s6 of the Sparring content-authoring directive exists on disk under .claude/skills/<name>/SKILL.md, each carries the Rev-teaching header this org uses everywhere, each names its canon source by path, and a read-through against the fixture piece named below passes"
restaufwand: 6
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: content-skills] -->

# CHARTER SOW-1: build the content-authoring skill set (CHARTER A)

This charter opens the `content-skills` stream and binds it to CHARTER A of the operator's
directive, landed verbatim at `ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md`
(read that file in full before any other act — it is the spec, this charter only sequences
it). Read `ruling/SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` sections 0, 3, 4, 5,
6 and 11 closely; they are this charter's ground.

## 0 — BEFORE YOU WRITE ANYTHING: VERIFY THE GROUND OFF DISK

The directive's own attestation says its collection paths were RELAYED, not read from the
repo. You must verify, in `profrod-site` (`work_repo` above), before authoring a single
skill:
- the exact content collection paths (`content/courses/<course>/lessons/`, `content/articles/`,
  the notes collection, the newsletter/issue collection — confirm each exists or find its
  real name; `find content -maxdepth 2 -type d` is your first command);
- the existing content-lint tool's actual CLI contract: `scripts/content-lint/` and
  `scripts/lint-content.mjs` exist per this Master's own recon this session — read both,
  confirm the `--json` flag, the score bands (floor to commit, 90 to publish per the
  directive s6), and what dimensions it currently grades (presentation/richness/SEO per the
  directive s0 — confirm, don't assume);
- `RULING-007` (register/voice), `ROD.md` if it exists, ANY existing brand/register canon
  file in this repo or `brand/` sibling — grep before you write `rod-register`'s pointer;
- any existing kit/block documentation (`the-content-kit.md` or equivalent) before writing
  `content-kit`.

Where the directive's relayed paths disagree with what you find on disk, THE DISK WINS —
report the drift in your SOW, don't silently correct the directive's prose.

## 1 — ASSIGNED WORK: THE SIX SKILLS (directive s6)

Author these six, each `.claude/skills/<name>/SKILL.md`, each with a `name`/`description`
frontmatter and the Rev-teaching header this org's skills use (see
`authoring/ruling-authoring-SKILL.md`'s own header for the pattern: what doctrine Rev it
teaches, when it was synced, what makes it stale):

1. `rod-register` — pointer to `RULING-007 §3` + whatever register/voice canon exists on
   disk (verify the filename, s0 above).
2. `content-kit` — pointer to the-content-kit.md or equivalent: which block (steps / tabs /
   diagram / checkpoint / cta) EARNS its place, paste-ready skeletons.
3. `first-party-specificity` — the directive's own s4 (the non-generic law) as a checklist:
   the five clauses (a)-(f), the receipt-density-by-length rule, the first-party-turn rule.
4. `seo-craft` — the directive's s5 plus the content-lint tool's actual `seo` dimension
   (read the tool, don't guess its bands).
5. `brief-authoring` — the directive's s3 fields verbatim, the refusal rule (zero receipts
   = piece not written), and points at `brief-lint` (CHARTER B — not yet built; say so, do
   not invent its interface).
6. `content-lint-loop` — how to run the existing linter `--json`, read `findings` then
   `nextActions`, fix, re-run to the target (floor to commit, 90 to publish), the iteration
   cap, and the rule that content is never edited to game a metric.

**Each skill is a POINTER, never a restatement.** Per directive s6's own closing line: "A
skill that grows a paragraph a tool could check is a skill that owes a tool." If a skill
starts explaining mechanics a tool should enforce, that is a signal to name the tool CHARTER
B should build, not to write more prose.

## 2 — WHAT THIS CHARTER DOES NOT COVER

The per-target skills (article-authoring, lesson-authoring, note-authoring, issue-authoring)
and per-source skills (deck-to-lessons, transcript-to-piece, third-party-to-commentary,
exhaust-to-receipt) named in directive s6 are NOT part of this charter's six. If you judge
they are needed before CHARTER C's fixture piece can be produced end-to-end, say so as a
finding and propose a CHARTER A2 rather than silently writing them — Master mints charters,
not streams.

## 3 — THE DoD (repeated from frontmatter, stated in prose)

Every skill exists, carries the header, names its canon source by path, and a read-through
by the content-editor role (not yet built — CHARTER C) is not required to CLOSE this
charter, but your closing SOW must name a FIXTURE PIECE (real or a short invented example)
you read each skill against yourself, adversarially, as a stand-in check.

## 4 — FILING

File your progress as `CONTENT-SKILLS-SOW-2`, etc. Self-lint before every filing
(`zeo <path>`). If you find the directive's relayed paths wrong, or the content-lint tool's
contract different from what CHARTER B will need, that is a finding for THIS Master, filed
in your own chain, not silently worked around.

**Blocks this rev:** none — this is the opening charter.

— Master (profrod-site), 2026-08-16
