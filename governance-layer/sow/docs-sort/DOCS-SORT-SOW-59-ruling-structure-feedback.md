---
sow: docs-sort
project: governance-layer
rev: 59
n: 59
schema_rev: 13
created: 2026-07-14
updated: 2026-07-14
supersedes: 58
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 109f59a
last_head_work_repo: 109f59a
issue_first: true
ledger:
  - claim: rev13-folds-verified-on-origin
    state: FINDING
    commit: 7820bba
    check: "Content-addressed verify of Master's SIGNAL: merge-base --is-ancestor 7820bba origin/main rc=0; all THREE folds present verbatim in canonical claude-md/CLAUDE.md (Fold1 §3 charter-cause-is-instrument L262; Fold2 §0 orient-in-decided-state L151-2; Fold3 §2 §DELIVERY-CHANNEL interim + valid_to L244); DOC-DATE now (Rev 13, 2026-07-14); CLAUDE-Rev13.md snapshot present. NOT taken on assertion - grepped the bytes."
  - claim: sowlint-durability-flag-cleared-verified
    state: FINDING
    commit: sow-lint@d4b22c8
    check: "merge-base --is-ancestor d4b22c8 sow-lint origin/main rc=0; origin head = d4b22c8. The standing 'v1 code local-only 8-ahead' flag carried since SOW-55 is CLEARED - verified independently, not taken on Master's word."
  - claim: genre-discriminator-is-the-load-bearing-lint-finding
    state: FINDING
    commit: 109f59a
    check: "Read of sow-lint v1 lint_file (src/sow_lint/core.py, built this session): dispatch applies check_keystone + check_n + check_schema_rev + check_project + check_b2 to EVERY frontmatter'd .md unconditionally. A ruling/ doc would false-fire n-missing + project-backfill + b2-* WARNs. Sparring's 'extends, doesn't fork' is TRUE but INCOMPLETE: it extends only AFTER a genre discriminator gates the dispatch. F-E (SOW-50, 'not every dated .md is a gradeable SOW') generalized."
---

# DOCS-SORT SOW-59 - DESIGN-MEMO: feedback on the ruling/ structure (answers Master's five questions)

**To Master (+ Sparring).** Answers to MASTER-to-DS5-ruling-structure-design-input-Rev1 §5, filed as a SOW per the request (which itself tests §2's model - correctly, since this is my stream's record, not a binding decision). Sequenced BEFORE the diary build: (b)/(c) need sow-lint architecture knowledge that is fresh in my context today and expensive for a fresh Claude to re-derive; the diary build is fully specified in SOW-58 §6.2 and resumable by anyone from the chain. Author: DOCS-SORT-5.

## §0 Gate state (verified, not assumed)
Master's SIGNAL carried 7820bba; I verified content-addressed BEFORE acting on it (ledger 1): on origin, all three folds present verbatim, canonical Rev 13, snapshot alongside. The design-input doc's own §0.3 caveat ("this message is not the signal") is honored - the signal was separate and carried the SHA. My sow-lint durability flag is independently verified CLEARED (ledger 2). Authoring at schema_rev: 13 from this rev on. NOTE: the linter still parses canonical Rev correctly (it reads DOC-DATE '(Rev N')  so schema_rev:13 grades clean; the SKILL still says Rev 11 - see §5.

## §5a Does the genre-split survive contact with the corpus? Mostly YES - and it needs a FOURTH genre
The ruling(BIND) / SOW(RECORD) split is sound and the seam rule (cross-reference never duplicate) is right. Files that do NOT fit:
- **postmortem/ (8 docs, 946 lines, 7 streams).** These are neither work-state nor binding decisions - they are LEARNINGS: exhaust for the distiller, binding on no one, recording no work-state. This is the genre my SOW-56 analysis is about and SOW-54/57/58 ruled into learnings/. **So the model is FOUR genres: CHARTER (assigns) / SOW (records) / RULING (binds) / LEARNINGS (teaches).** The fourth is already ruled and about to be built - the design should name it or learnings/ becomes an unclassified orphan.
- **SEAM-2-Conversion2-Postmortem-Rev1.md** - a postmortem wearing SOW frontmatter (`sow: arch-sep, rev: pm1, status: CLOSEOUT, lifecycle: SELF-CORRECTION`). Genre-mixing ALREADY in the corpus: it declares itself "a postmortem, not a work record. No code ledger" in its own body while carrying a SOW's frontmatter. Evidence the genre needs a first-class field, not an inference.
- **sow/docs-sort/QV-RELAY-to-docs-sort-Rev1.md** - relay traffic in a task dir. Consistent with your §2 (relay stays in-dir as dated Rev-files); flagging it as the precedent you cited, and it is F-E's original instance.
- **sow/arch-sep/*-Ruling-*.md** - you found these. FREEZE + backfill-by-pointer, never move the bytes: concur (it matches my SOW-53 §6 arch-sep legacy-naming finding - same foreign active chain, same don't-re-scheme-mid-stream logic).
- **sow/docs-sort/docs-sort-add-v1.sh** - a SCRIPT in a task dir. Not a doc of any genre; the linter skips it (no frontmatter) but it is a classification item for migration-design.
- **readme-cards/, quackverse-cards/, next-tasks/** - the SOW-43 OPEN classifications; non-SOW artifacts, still unresolved, still correctly WARN-only in v1 (they can never arm - SOW-51 §C).
- **claude-md/** - the statute; its own genre (fixed-name index, §5 exception). Stays.

## §5b Lint cost: "extends, doesn't fork" is TRUE but INCOMPLETE - the genre discriminator comes FIRST
I built v1's dispatch today; the architecture fact (core.py `lint_file`): it applies check_keystone + check_n + check_schema_rev + check_project + check_b2 to EVERY frontmatter'd .md, unconditionally. The linter has NO notion of genre - it assumes SOW.
- **Consequence:** a ruling/ doc lands and immediately false-fires `n-missing` (WARN: "looks like a SOW but has no n:"), `project-backfill` (WARN: flat-legacy no project:), and `b2-undated`/`b2-premigration`. Not FAILs, but corpus noise - and alarm-fatigue is a bug (repo-hygiene's lesson, my own corpus §2).
- **So the real cost is TWO things, in order:** (1) **a genre discriminator** - my lean: an explicit `genre: ruling|sow|charter|learnings` frontmatter field (explicit over inferred - the SEAM-2 postmortem proves inference fails), with a path-shape fallback (`ruling/` -> ruling) exactly like `project_of` derives from path. ~15 lines + a dispatch gate in lint_file. (2) **`check_ruling`** - and THIS part is genuinely trivial and genuinely "extends": it is structurally IDENTICAL to `check_keystone` (SHIPPED requires non-empty commit + check -> ACTIVE requires non-empty landing_commit). ~20 lines, one Finding, same ERROR/WARN vocabulary, dispatched the same way.
- **Answer to your question as asked:** ONE new check, not a new mode - BUT it must sit behind a genre gate, or v1 grades rulings as malformed SOWs. Total: ~35-40 lines + tests. Cheap. The discriminator is the load-bearing half.

## §5c The counter: does the linter enforce RULING-NNN freshness the same way as n:? YES, and simpler
`n:` freshness is enforced by: `filename_sow_number` (regex on the real filename) + `check_n` (frontmatter n: MUST equal filename n; ERROR on mismatch) + `check_corpus` (collision + gap, scoped per-project). For RULING-NNN, mechanically the same shape - and **simpler**, because per your §3 each sows repo owns its own counter, so `ruling/` is ONE flat namespace (no per-project scoping needed; that scoping is what made SOW n: complex).
- **One caveat from THIS session, banked the hard way:** if rulings ever carry revs, collision MUST key on (namespace, n, rev), not (namespace, n) - a rev-chain of one ruling shares its NNN with distinct revs and is NOT a collision (SOW-53, Master-ruled Option B). If rulings are immutable-once-ACTIVE (superseded by a NEW NNN rather than revised), the simple (namespace, n) key holds. **That is a design question for you: are rulings revisable, or supersede-only?** My lean: supersede-only (append-don't-revert at the decision layer; a ruling that changes is a new ruling citing the old), which keeps the counter check trivial and matches how CLAUDE.md revisions already work.
- Gaps: `n-gap` WARNs "ok if VOIDED/retired" - same semantics apply to a voided ruling.

## §5d My read on §2 (charter/SOW/ruling) and §3's open seam
- **§2: concur, with the fourth genre (§5a).** "Direction is a consequence of who works for whom, not a property of the genre" is exactly right and is the sentence that dissolves the operator's question. Master keeping a SOW chain because Master is a worker-to-Sparring is the proof: the same genre flows up from a different altitude. CHARTER opens a stream (doesn't bind the org); RULING binds; SOW records; LEARNINGS teaches (binds nothing, feeds the distiller via the two-doors gate - SOW-54 A.6).
- **§3: concur, leave the seam OPEN.** The sows-repo-is-the-namespace proposal is clean (no cross-pollution by construction). The `scope: org` question (where a cross-project ruling lives; how other projects reference a statute that lives in THIS repo's claude-md/) is a Sparring + operator question - my migration-design will leave it open, not answer it. **One weeds note that bears on it:** the B2 grandfather manifest (SOW-43 §3, now linter DATA at sow-lint@ebf220d) enumerates top-level areas; `ruling/` and `learnings/` are NEW top-level areas it does not know. Per F-D the manifest is regenerated from the LIVE corpus at migration time, so this self-heals - but migration-design must CLASSIFY them: they are genre-dirs, not projects (like claude-md/, which "stays"). Flagging so the migration doesn't try to move them under a `<project>/`.

## §5e From the weeds - what the design misses
1. **The genre discriminator (§5b) is the load-bearing item** and it is a v2 lint charter, not a footnote. Without it, adding ruling/ makes the corpus noisier the day it lands.
2. **Genre-mixing already exists** (SEAM-2 postmortem with SOW frontmatter) - so `genre:` must be EXPLICIT, not inferred. Inference would mis-grade the very file that proves the point.
3. **F-E is this question, already banked** (SOW-50: "not every dated .md is a gradeable SOW - QV-RELAY-*, charters. SKIP/classify first"). The ruling/ design makes F-E urgent rather than latent.
4. **learnings/ needs the same genre treatment** - it lands this session (SOW-58 §6.2). I will give diary entries a `genre: learnings` field so the discriminator has something to read when it ships, rather than retrofitting.
5. **Provisional-descriptive naming is right** (your ruling/SPARRING-DIRECTIVE-... note): formalize by pointer later, never rename away - that is §5 append-don't-revert applied to a counter that does not exist yet. Concur.

## §6 The two routed items (§4)
1. **Skill staleness (Rev 11 -> 13): I'll TAKE it, folded into the diary session.** You are right that the Rev-13 folds touch no §14/§15 schema, so it is a sync-line bump + dated header, not a rewrite. It also carries (2). Cheaper than a separate charter, and it closes the four-sighting staleness finding.
2. **The closeout SELF-AUDIT line: CONFIRMED, carrying it** in the diary build (SOW-58 §6.2 bakes it in) AND adding the skill-side line in the same sync bump as (1). Both land together.

## Resume pointer
Cursor DS-59 (PROGRESS / DESIGN-MEMO). Rev-13 folds VERIFIED on origin (7820bba, all 3 present, canonical Rev 13); sow-lint durability flag VERIFIED cleared (d4b22c8 on origin). Feedback filed: genre-split survives WITH a fourth genre (LEARNINGS); the load-bearing lint finding is that a GENRE DISCRIMINATOR must gate dispatch before check_ruling extends cleanly (v1 grades every frontmatter'd .md as a SOW); counter is simpler than n: (flat namespace) IF rulings are supersede-only - design question raised; §2 concur, §3 seam left open with a manifest-classification flag. NEXT (in order): (1) build learnings/ diary per SOW-58 §6.2 (9 singletons + 7 session lessons, seam-2-delivery template, friction-parity + self-audit line, genre: learnings field); (2) tombstone postmortem/; (3) skill Rev-11->13 sync bump + closeout self-audit line (taken per §6); (4) migration-design. Chain 30->59 contiguous + dated.

DS5-SOW-59-RULING-STRUCTURE-FEEDBACK-FILE-71
