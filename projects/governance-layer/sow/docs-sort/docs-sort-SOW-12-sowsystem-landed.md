---
sow: docs-sort
n: 12
predecessor: docs-sort-SOW-11-claudemd-landing-blocked.md
legacy_name: DOCS-SORT-SOW-12-sowsystem-landed-Rev1.md
project: governance-layer
corpus: org
rev: 12
created: 2026-07-10
updated: 2026-07-10
supersedes: 11
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
ledger:
  - claim: sow-authoring-skill-landed
    state: SHIPPED
    commit: 6614cb9f
    check: "ls docs/authoring/sow-authoring-SKILL.md in platform @ 6614cb9f → present, beside moments-markdown-SKILL.md"
  - claim: rev6-promoted-into-canonical-claude-md
    state: SHIPPED
    commit: 7888974
    check: "wc -l claude-md/CLAUDE.md → 648 (was 340 stale); grep '## §12' '## §13' '## §14' CLAUDE.md → all 3 present (canonical no longer ends at §11)"
  - claim: sow-schema-14-landed-as-rev7
    state: SHIPPED
    commit: 7888974
    check: "grep 'Rev 7 (2026-07-10' claude-md/CLAUDE.md → present; §14 references §12/§13 which now exist in-file (coherent)"
  - claim: rev7-frozen-snapshot-written
    state: SHIPPED
    commit: 7888974
    check: "diff claude-md/CLAUDE.md claude-md/CLAUDE-Rev7.md → identical (canonical == newest snapshot; Q2 sync tell)"
  - claim: both-repos-pushed
    state: SHIPPED
    commit: 7888974
    check: "git -C sows / platform: origin/main == HEAD (pushed f24095db..6614cb9f and d5c38d2..7888974)"
---

# SOW-SYSTEM · SOW-12 · SCHEMA LANDED — Phase 0 + landing CLOSED

**The founding failure is now structurally impossible in a conformant SOW.** A completion claim cannot be written SHIPPED without a commit and either a runnable check or an explicit `check: none — <reason>`. This SOW is itself the first artifact authored fully in the schema — its five `ledger[]` entries are commit-bound, check-bearing claims about its own landing, verifiable by a fresh Claude who wasn't here.

## What landed (per the ledger above, all commit-bound + checked)
The SOW-authoring skill (platform `6614cb9f`); Rev6 promoted into the canonical CLAUDE.md, fixing the §13 staleness disease in §13's own home file (sows `7888974`, 340→648L); §14 the SOW schema as Rev7; the frozen CLAUDE-Rev7.md snapshot atomic with the canonical update (Q2); both repos pushed.

## The arc, closed
Falsified charter (RECONCILE one-time-audit) → census proved the corpus non-auditable as-is → reframed to the SOW-SYSTEM program (A schema / B linter / C verifier / D distiller) → prove-first: D proven hybrid (deterministic ✅-ledger + machine-narrowed semantic), A harvested cross-phase (7 streams) → schema ratified, dogfooded on its own proposal → landed as doctrine. Built by using the thing it builds.

## Standing findings recorded for their owners (not this stream's to fix)
- CANONICAL-SYNC RULE (Master, Q2): a CLAUDE.md revision is the snapshot AND the promotion into the canonical name, same commit — decoupling them is what caused the staleness. Now banked in Rev7's own trigger.
- ONE-RULE EXCEPTION (Master, Q4): CLAUDE.md is cross-project doctrine — a third category the DOCS-SORT ONE rule doesn't cover; lives in the shared-doctrine home (today sows/claude-md/), not either repo's docs/.
- CHARTERED-DEFERRED: give the cross-project handbook its own home (Q3) — a deliberate relocation, not tonight.

## Still open (unblocked, resume fresh)
- B (linter) — Master writes its charter against the LANDED schema (§14 now in canonical CLAUDE.md). SOW-10 is the first backfill target (dogfooded schema, wants only its ledger[]).
- worldprops Layer-2 findings pass (Rev E/K/R/U stranded ideas incl. Rev K "render-geometry as shared tool") — the parallel distiller deliverable + first real findings ledger.
- Phase-1 tail: leave f24095db (ruled); closeout hygiene (docs/README arbiter rule, sows .gitignore + 3 .DS_Store).

uid: DS-12-SOWSYSTEM-LANDED-Rev1
