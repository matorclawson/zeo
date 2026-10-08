---
sow: slides
project: profrod-site
rev: a
n: 1
schema_rev: 16
predecessor: none
created: 2026-08-07
updated: 2026-08-07
supersedes:
status: FINDING
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: feat/slides-sow-1
last_host: ENG-UK-0006
last_head_sow_repo: bf5ff77d73c98cada5eb0dcda1a9a88482380b2e
last_head_work_repo: bf5ff77d73c98cada5eb0dcda1a9a88482380b2e
issue_first: true
ledger:
  - claim: deck-corpus-count
    state: FINDING
    commit: self
    check: "find quackslides/weeks -name '*.md' -type f | wc -l -> 31, matching the charter's fossil figure exactly; re-verify at next recon, do not assume it stays true"
  - claim: deck-shape-taxonomy
    state: FINDING
    commit: self
    check: "per-file line/word/slide-break counts + header outlines read for all 31 files; grouped below into 6 shape families by content inspection, not filename pattern"
  - claim: fossil-identification-reorder-week01
    state: FINDING
    commit: self
    check: "sed -n '1,10p' on reorder_week01/04..11 shows frontmatter-only stub files (6 lines, no body); 01's H1 duplicates week01/slides.md's H1 verbatim -> abandoned per-topic split of week01, not new content"
  - claim: site-overlap-thematic-scan
    state: FINDING
    commit: self
    check: "content/{articles,workshops,notes} enumerated at profrod-site@SITE_HEAD; title/theme correlation only -- full-body diff NOT run and is named as owed before any migration proceeds, per charter's explicit duplicate-detection requirement"
  - claim: lse-candidate-derivation
    state: FINDING
    commit: self
    check: "RULING-034 s5 second output: candidate sessions derived from corpus content read at header-outline depth; five-fact table below; gap named explicitly per s5's instruction rather than a deck stretched to cover it"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — `slides` stream — Rev a (recon complete; worked-proof migration is the next act, not yet done)

## 0. What this SOW is, and what it is not

This lands the recon phase the charter (`MASTER-CHARTER-PROFROD-SLIDES.md` + Amendment A1) and
`RULING-034 §5` require before any conversion. **Nothing has been migrated. `content/` has not
been touched.** This SOW is the measurement; the worked-proof deck is the next act, named at §6.

A note on schema: the ledger's `commit: self` borrows the ruling-schema convention
(`landing_commit: self`) for a claim whose evidence is the recon's own filing commit, per the
sow-authoring skill's own language ("its commit is the recon's own record, not a code-landing").
The SOW schema doesn't define `self` explicitly for `ledger[].commit` — flagging this as an open
schema question rather than silently inventing a convention. If wrong, Master corrects it.

## 1. The deck inventory, measured off disk

**31 files**, matching the charter's stated fossil figure exactly — worth noting, not trusting
blindly (a correct number once is not evidence it stays correct, and the corpus has no git
history for `ducktyper-ai/quackslides` at all, so currency had to be established by content
inspection and mtime, not `git log`).

**Six shape families**, by content inspection:

1. **The flagship course — `week01` through `week05`.** Five large sequential sessions (277–401
   slide breaks each, 15K–36K words each). This is the bulk of the corpus by weight and the
   primary "harness engineering" curriculum, currently written entirely in builder/engineer voice.
2. **An abandoned restructuring — `reorder_week01/`.** 12 files. Only `01`–`03` carry real content;
   `04`–`11` are 6-line stub files (frontmatter only, no body) and `12` was not separately verified
   but pattern-matches the stub group. `01`'s H1 is identical to `week01/slides.md`'s H1. **This is
   a fossil: an abandoned attempt to split week01 into per-topic files, not additional inventory.**
3. **A superseded revision chain — `two_architectures/`.** `old/slides_legacy.md` →
   `old/slides01.md` → `slides.md` (current), each step a near-total rewrite (2000+ line diffs).
   **Only `two_architectures/slides.md` is live; the two files under `old/` are historical record,
   not migration candidates.**
4. **A three-generation talk chain — the voice-agent family.** `why-voice-ai-og` →
   `why-voice-ai-2` → `voice-agents-not-chatbots`, each a substantial rewrite (1400–1800 line
   diffs), same underlying talk. **`voice-agents-not-chatbots` is the current version**, most
   recent mtime, most refined title. The other two are superseded.
5. **Paired conference deliveries, not duplicates — `cdtm-saturday` and
   `sovereign-agent-masterclass`.** Same three-archetype curriculum, materially different content
   (named-researcher failure-mode citations — Horthy, Lopopolo — appear only in `cdtm-saturday`;
   `sovereign-agent-masterclass` is later, 2026-07-01, and reads as the refined delivery). Treated
   as one shape family with two variants rather than a duplicate pair; the later one is the
   stronger migration candidate if only one is chosen.
6. **Standalone single-session talks**, each independent: `cdtm_thursday` (client case-study
   format — see §4 flag), `two_architectures_one_day` (a full-day compressed harness-engineering
   session, "eLab"), `claude-code-business` (business-audience-facing, newest deck, 2026-07-07),
   `packt` (OpenClaw product walkthrough — see §4 flag), `why-ai-projects-fail` (audience-neutral,
   liability/cost framed), `week14-devrel-update` (an internal DevRel status report, **not
   teaching content — excluded from the inventory entirely**, it is not a deck for migration).

## 2. Overlap against published material — thematic, not yet content-verified

Enumerated `content/articles/` (10), `content/workshops/` (6), `content/notes/` (26). Thematic
correlations worth checking at full-body depth before any migration, named here so a later
conversion doesn't duplicate:

- `content/articles/what-claude-code-actually-costs.md` ↔ `claude-code-business` deck's
  cost/evidence sections — same territory, unverified whether same argument.
- `content/articles/why-ai-agents-dont-dissolve-the-firm.md` ↔ `why-ai-projects-fail` /
  `cdtm-saturday`'s firm-level argument — same territory, unverified.
- `content/notes/` — 26 short Claude-Code-operational notes. No deck maps to any single note
  directly; the week01–05 course likely *contains* material several notes already cover in
  compressed form, but this needs a real pass, not a title guess.

**This is the gap in this SOW's own rigor, named plainly rather than hidden: full-body duplicate
detection was not run.** The charter is explicit that a deck repeating a published article is a
duplicate, not a candidate — that check is owed before the worked-proof deck is chosen, and is
part of §6's next act.

## 3. Translation pricing, per shape (charter §1)

| Shape | Recommended treatment | Why |
|---|---|---|
| week01–05 flagship course | **Prose reconstruction**, highest cost, staged over 5 lessons | Monolithic, dense, builder-voiced; a transcript-shaped page would be unreadable. Matches the site's existing `courses`/`courseLessons` shape best of any deck in the corpus. |
| `reorder_week01` | **None — fossil, exclude from migration entirely.** | Superseded by week01 itself; converting it would ship duplicate, incomplete content. |
| `two_architectures` chain, voice-agent chain | **Deck as artifact, page as introduction**, for the current version only | Talk-shaped, dense conference decks; a short framing page + downloadable deck likely beats a full prose rebuild for a single-delivery talk. Superseded revisions excluded. |
| `cdtm-saturday` / `sovereign-agent-masterclass` pair | **Prose reconstruction of the later variant only** | Represents the flagship course's applied/case form; worth the cost once, not twice. |
| `claude-code-business` | **Prose reconstruction, lowest cost of the business-facing decks** | Already business-audience-voiced; least translation loss of anything in the corpus. Strong worked-proof candidate — see §6. |
| `two_architectures_one_day`, `why-ai-projects-fail` | **Deck plus narration notes if notes exist (unverified — not yet checked for HTML comment density beyond the earlier automated scan), else artifact+intro** | Single-session, moderate density. |
| `cdtm_thursday`, `packt` | **Hold — licensing/permission check owed first (§4).** | Not a translation-cost question yet; an authorship question. |
| `week14-devrel-update` | **Exclude — not teaching content.** | Internal report, out of scope by genre, not by translation cost. |

## 4. Two findings requiring an answer before migration, not mine to resolve

- **`cdtm_thursday` names real third-party companies** (Unite, R. STAHL, Krämmel) with described
  architectures. `RULING-028 §6` requires licence established before third-party material is
  copied; this deck's content is arguably the operator's own analysis *of* those companies rather
  than their material, but I can't make that call from the deck alone. **Flagging, not resolving.**
- **`packt`'s content is entirely about "OpenClaw"**, a tool self-described in the deck as
  free/open-source, and the directory name suggests delivery to or for Packt (the publisher). No
  copyright/NDA/confidentiality language was found in the deck body (a `grep` for "nda" matched
  only the substring inside "Age**nda**" — a false positive, corrected here so it isn't miscited
  later). Absence of a flag in the text isn't the same as a cleared license. **Flagging, not
  resolving.**

## 5. Second output — business-school candidate sessions (`RULING-034 §5`)

Framing per the operator's direction: **upskilling and relevance** — what changes for someone
whose profession is being repriced, not how agents work mechanically.

**Strong candidates**, five facts each:

| Title | Overview | Duration | Audience | Format |
|---|---|---|---|---|
| What Changes When Your AI Can Act *(derived from `claude-code-business`)* | The gap between a model that suggests and an agent that reads files and runs commands, and why that gap reorganises a working week rather than speeding one up — evidence over assurances, "done" is not proof, delegation practices for non-engineers. | 90 min | Executives, non-technical managers, no engineering background needed | Lecture with live demonstration |
| The Cost of Getting It Wrong *(derived from `why-ai-projects-fail`)* | Why demos succeed and projects fail: liability, unmeasured cost, and the five warning signs that a deployment is confidently wrong. Reframed from an engineering post-mortem into a management risk briefing. | 60–75 min | Executive programmes, risk/operations faculty | Lecture |

**Note on the two existing cards that don't map to this corpus:** `the-zero-employee-organization`
(management-theory audit — Coase, Williamson, Simon, Beer, Penrose, Nonaka) and
`steering-an-agent-operation-by-the-numbers` (German cost-accounting tradition) **do not
correspond to any deck in `quackslides/weeks`.** Their content reads as sourced from the ZEO
theory dossiers (`profrodai/brand`, per `RULING-017`) rather than the Marp corpus. They may be
entirely legitimate — I have no visibility into that other source — but this stream's inventory
cannot claim to support them, and per `RULING-034 §5`'s own instruction ("the derived set
supersedes any that the corpus does not support"), that gap is named rather than papered over.

**The gap, stated plainly as the charter asked:** **no material in this deck corpus addresses a
manager or executive overseeing a team whose roles are changing** — job redesign, workforce
transition, or "what should a non-builder ask before approving a deployment." Every deck in this
corpus is either (a) written for the person doing the building, or (b) a firm-level/theoretical
argument. The middle-manager, change-management angle — arguably the single most obvious LSE
executive-education angle — **has no source material here.** Stretching `week01`'s builder content
to cover it would misrepresent what exists. **This is a genuine content gap, not a migration
task.**

## 6. What is NOT done, and the resume pointer

- **The worked-proof deck (charter §5, DoD) is not chosen or converted.** Leaning toward
  `claude-code-business` as the representative pick: newest, least translation loss, and already
  aligned with the business-audience register the property wants — but this is a lean, not a
  ruling, and the operator/Master may prefer a course-shaped example instead since that's the
  higher-cost, higher-value case to prove.
- **Full-body overlap verification (§2) is owed before any conversion**, so a migrated lesson
  isn't shipped as a duplicate of a live article.
- **§4's two licensing questions are open** and this stream does not resolve them.

## Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: yes, no exceptions —
nothing above was decided in chat and left unrecorded.
