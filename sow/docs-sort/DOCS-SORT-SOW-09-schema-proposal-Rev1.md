# SOW-SYSTEM · SOW-09 · CANONICAL SOW SCHEMA (harvest proposal) · Rev1
**Created:** 2026-07-10 · **Last-updated:** 2026-07-10 · **Status:** PROPOSAL FOR RATIFICATION — schema (A), harvested cross-phase (§13)
**Baseline:** sows 5e052f0. Harvested from 7 independent best-in-class SOWs: materializer-split rev-D-closeout, T-10 codeblock-FINAL, notation-text Rev5-FINAL, spokenform rev-c-stage1-close, speechbubble SB5-12-CERTIFICATION, llmals rev-z, worldprops rev-q. Descriptive-then-prescriptive: every required field cites the streams that already prove it.

## THE FORM: YAML FRONTMATTER (machine) + PROSE BODY (human)
Ratified-spine consequence made physical. Structured claims go in a required `---` frontmatter block (deterministically parseable by B/C/D); the narrative prose body is UNCHANGED (the rich human-read content — depth models, discipline ledgers, gap lists — stays exactly as streams write it). Frontmatter is an additive machine-readable MIRROR of the claims, not a replacement for prose.
- Harvest basis for the mechanism: worldprops rev-q already uses YAML frontmatter (---note:---) — the ONLY corpus use, and only for a save-location note. SYNTHESIS (flagged honestly): the FIELDS are all harvested from prose across 7 streams; the CARRIER (frontmatter) is harvested from rev-q's mechanism. Combining them is a synthesis, not a claim that the corpus already put ledgers in YAML.

## REQUIRED FIELDS (each cites ≥5/7 streams unless noted)
1. status — one of a fixed vocabulary (harvest: 🟢/🟡/🟠 + lifecycle word, all 7). Proposed enum: DRAFT | DESIGN | PROGRESS | RULING-REQUESTED | HELD | SHIPPED | CLOSEOUT | HANDOVER | SUPERSEDED | VOIDED | STALE. (Lifecycle vocab harvested: MS "COMPLETE", T10 "Shipped", notation "READY TO EXECUTE", SP "STAGE-1 CLOSE", SB "COMPLETE", LS "SHIPPED", WP "SHIPPED"; + this session's ESCALATION/RULED/CHECKPOINT.)
2. created / updated — §13 dated header (CLAUDE.md Rev6). Uneven in corpus → REQUIRED, backfilled.
3. supersedes — chain pointer (harvest: MS "Supersedes Rev C", T10, notation "Rev 1-4", LS "Rev Y" — 4/7 explicit).
4. ledger[] — THE KEYSTONE (ratified spine). Array of {claim, state, commit, check?}:
   - claim: the thing asserted done.
   - commit: SHA binding (harvest: 6/7 — MS beb5f3c8, SP 5cbe569, SB 6254e766, LS c1585743/7a144e76, WP 1430a008/80aff67e/9c706f18).
   - check: the RUNNABLE proof, where one exists (Master's refinement; harvest: LS "reproduction in the gate not asserted", SP "live make episode-materialize listen on inline-query-01" — the BEST streams already name the check). Optional-but-required-where-derivable.
   Best corpus form = LS rev-z's `| Track | Cut | Status |` table with SHA column → in YAML this is the ledger[] array. That is D's Layer-1 input and C's checklist, as structured data not scraped prose.
5. issue_first — bool (doctrine: engineering yields to the content act).
6. lifecycle — the rev's genre (harvest: streams self-type — Rev B "fork for blessing"=RULING-REQUESTED, Rev F/U "handoff"=HANDOVER, Rev H "design rev", Rev R "the overclaim stated plainly"=SELF-CORRECTION). Enables B to lint genre-appropriate required fields.

## OPTIONAL / PROSE-BODY (harvested, NOT frontmatter — human-read)
Acceptance/gate section (T10 §6, notation §6, SP checklist, SB §5); discipline ledger (WP, LS, SB — "every gap caught by a gate"); carry-forward/open-threads; standing principles. These stay prose — they are narrative, not machine-checkable claims.

## WHAT THIS MAKES POSSIBLE (why frontmatter, not prose regex)
- B (linter): parses YAML, not prose → deterministic. A SOW claiming done without ledger[].commit FAILS lint (the SEAM gate). No regex misfire (this session proved prose-grepping is fragile: substring-noise, ## vs ** divergence, emoji-class paste-mangle).
- C (verifier): reads ledger[] as data; for each {commit, check} runs the check at the commit. Structured checklist, not prose interpretation.
- D (distiller): diffs ledger[] arrays across the chain = Layer-1 deterministic. Layer-2 (unique-idea prose) still human, machine-narrowed.

## FINDINGS SURFACED BY THE HARVEST (schema-nonconformance class — the linter's future job)
- SB5-12 uses `## Status` heading vs everyone's `**Status:**` inline — format divergence, finding #1.
- 265/269 SOWs have no parseable DoD; status/timestamp uneven — the corpus-wide backfill surface B will enumerate.

## PROPOSED DISPOSITION (Master rules)
1. Ratify the frontmatter+prose form. 2. Ratify the required field set + the status/lifecycle enums (or amend the vocab — the PM doctrine is yours to set). 3. Confirm ledger[] {claim,commit,check} as the required keystone. 4. On ratification → schema goes into CLAUDE.md as doctrine + a SOW-authoring SKILL.md for little Claudes; THEN B is buildable against it.

## NOT DONE (prove-first holds)
No linter/verifier built. Schema is a PROPOSAL. worldprops Layer-2 unique-claim table (findings ledger incl. Rev E/K/R/U stranded ideas) still owed as the parallel distiller deliverable.

uid: DS-09-SCHEMA-PROPOSAL-Rev1
