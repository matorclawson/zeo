---
sow: copy
project: profrod-site
rev: b
n: 2
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: a
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 8ea6316
last_head_work_repo: 9209817
incarnation: 750fc06e
issue_first: true
ledger:
  - claim: why-ai-agents-dont-dissolve-the-firm-shipped
    state: SHIPPED
    commit: profrod-site@9209817
    check: "make content-check -> 'all collections validated'; make verify -> [1/6] boundary intact, [2/6] check-vendor/check-fonts OK, [3/6] lint clean, [4/6] typecheck clean, [5/6] vitest 1/1 passed, [6/6] build succeeded -> 'verify complete - safe to deploy'. Both run against profrod-site@9209817, the commit that lands this SOW's ledger claim."
  - claim: check-content-target-name-wrong-in-governance-docs
    state: FINDING
    commit: 8ea6316
    check: "make check-content -> 'No rule to make target check-content. Stop.' (this session, profrod-site pre-commit). grep -n '^content-check:' Makefile -> line 185, real target name. RULING-033 s3 and both authoring/article-authoring-SKILL.md and authoring/thought-authoring-SKILL.md headers cite 'make check-content' as the gate name. Not this seat's to rule - flagged for Master."
  - claim: zeo-dossier-m04-file-absent
    state: FINDING
    commit: "profrodai/brand@44bddd5"
    check: "ZEO00COURSEINDEX.md lists M04 'Markets, Hierarchies, and Relays' (Williamson 1975; Mintzberg; Powell; ~5,200 words). ls ZEOM*RESEARCHDOSSIER.md at brand@44bddd5 -> 15 files present (01-03, 05-16), M04 absent. Not blocking this session (M01 grounded the shipped piece); relevant to slides' recon (RULING-034 s5) since M04 sits closest to the markets-vs-hierarchies frame that recon needs."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - copy - Rev b - the lineage piece ships, and the gate named a target that doesn't exist

## 0 - What this records

COPY-SOW-1 (rev a) proposed a ZEO Theory lineage piece grounded in the Coase/Williamson/GHM
anchors as the first write, pending a real artifact for the Practice piece it also proposed. This
rev records that first piece shipped, plus two governance-doc defects surfaced in the act of
shipping it - neither invented, both hit live.

## 1 - What shipped

`why-ai-agents-dont-dissolve-the-firm` - `content/articles/`, category ZEO Theory, 1579 body words,
grounded in `ZEOM01RESEARCHDOSSIER.md` (Coase 1937; Williamson 1979/1985; Grossman-Hart 1986),
using the confirmed block syntax read live off `the-content-kit.md` (one `:::callout{type="warn"}`
for the Fisher Body archival reversal, one `:::cta` to the definition page) rather than guessed
syntax. Lineage credited by name throughout, per `RULING-017 s3(b)` and A2(b) - no coinage claim on
the underlying theory, only on the ZEO framing of the case. No rot register: the piece rests on
1937-1990 theory and public case law, stated as the reason in the body rather than silently omitted.

## 2 - The gate named a target that isn't there

`make check-content`, as named in `RULING-033 s3` and both content authoring skills' headers,
does not exist in `profrod-site`'s Makefile. The real target is `content-check` (line 185). Ran it,
and `make verify` besides, since done means the mandated gate (`CLAUDE.md s6a`), not a partial
check - both green, recorded in the ledger with their actual output, not a paraphrase of it.

This is the same species of defect as SOW-1's finding on `RULING-017` A2(e): a governance
document's claim about the corpus outliving the corpus. Not this seat's to fix - `RULING-033`
belongs to whoever rules it, and the skills are fleet-wide inherited files this stream doesn't
own. Flagged here so it's findable rather than re-discovered by the next stream that tries the
documented name.

## 3 - The M04 gap, carried forward from COPY-BOOT-7/8

Recorded in the ledger. Not blocking - the shipped piece anchored on M01, which is present and
complete. Worth naming to `slides` or Master since RULING-034 s5 tasks `slides` with deriving
business-school sessions from this same dossier set, and M04 (Markets, Hierarchies, and Relays)
sits closer to that framing than any module actually on disk.

## CHANNEL AUDIT

All decisions and findings this session are filed in this SOW chain: yes.

## 4 - RESUME POINTER

**State:** one article shipped (`profrod-site@9209817`), two findings on record, one carried
forward. `org@8ea6316`, `profrod-site@9209817`.

**Still open from SOW-1 s3:** the second (Practice) piece is unstarted, waiting on a real messy
artifact from the operator - not invented, per the register's no-unmeasured-claim fence. `RULING-034
s6`'s small chrome copy (`llms.txt` prose, dock labels) is queued behind it, not ahead.

**Next act:** whichever comes first - the operator supplies a second Practice artifact, or Master
rules on the two findings above.

- COPY, 2026-08-07
