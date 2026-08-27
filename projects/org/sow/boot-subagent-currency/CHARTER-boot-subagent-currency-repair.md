# CHARTER - boot-subagent-currency-repair

> Created: 2026-08-27 · Status: PROPOSED · Authority when cut: Master
> Requested by: session-handover-2026-08-27-governance#2 (ledger FINDING
> "three-mechanical-gaps-found-in-the-currency-enforcement-layer":
> BOOT-SUBAGENT.md has both currency alarms off), carried into the successor
> Master's spawn as a named charter debt and re-verified live 2026-08-27:
> the header reads `Teaches GEMINI.md / CLAUDE.md Rev 17` (the matcher
> expects the `Teaches CLAUDE.md Rev N` form) and its own tripwire line is
> calibrated `If canonical ... is past Rev 13` while claiming Rev 17.
> Governs: restoring both currency alarms on the boot doc EVERY STREAM SEAT
> reads, and measuring how many other docs the matcher bug silently exempts.
> work_repo when spawned: same-as-sow_repo (org - this is doc + measurement
> work; any matcher CODE fix routes to the sparring-cosign-grader stream in
> zero-employee, cited both ways).

## WHY

`roles/BOOT-SUBAGENT.md` is the boot document for the entire executing tier.
Its two staleness defenses are both dead: the linter's header matcher rejects
its `GEMINI.md / CLAUDE.md` form so the automatic currency grading
(governance-docs-first, the check every run does FIRST) silently skips it,
and its human-facing tripwire ("if canonical is past Rev 13 and this line has
not moved, treat as STALE") is self-defeating - the line HAS moved (it claims
Rev 17), so the condition as written can never fire correctly again. A doc
whose staleness alarms are both off is exactly the s13 disease, hiding in the
doc that teaches every stream s13. And the matcher bug is generic: ANY doc
using that header form is silently exempt, so the blast radius is unmeasured.

## THE JOB

1. **Falsify the cause first** (charter-cause-is-an-instrument): confirm
   against the live matcher bytes (zero_employee package - read, do not
   patch) exactly which header forms grade and which skip. The handover's
   diagnosis is a hypothesis until the regex/parse is read.
2. **Measure the blast radius:** enumerate every doc under `roles/`,
   `authoring/`, `claude-md/` (and project-level boot/skill docs) whose
   header the matcher skips. Report the full list - this is the finding the
   charter exists to surface, not just the one known instance.
3. **Fix the org-side halves:** (a) bring BOOT-SUBAGENT.md's header to a form
   the matcher grades - decide WITH Master whether the `GEMINI.md` mention
   survives in a second line rather than inside the matched phrase; (b)
   recalibrate the tripwire sentence so it references the Rev the header
   actually teaches ("past Rev 17 and this line has not moved"), the same
   self-consistent shape BOOT-MASTER.md uses; (c) same repair for every doc
   found in step 2 that lives in org. In-place edits are correct here -
   fixed-name index docs, s5 exception - with the change recorded in each
   header's own history line.
4. **If the matcher itself is defective** (rejects a form the corpus
   legitimately uses and Master rules the form should grade), hand the
   verified defect + fixture to the sparring-cosign-grader stream
   (zero-employee is its work_repo); do not fix linter code from this
   stream - one work_repo per SOW.
5. **Prove the alarm fires:** after the fix, `sow-lint` on the corpus grades
   BOOT-SUBAGENT.md's currency (visible in the governance-docs-first
   preamble), and a deliberate scratch-copy corruption of its Rev number is
   CAUGHT. Behavioral proof, not presence.

## NOT THIS

- Do not resync or rewrite BOOT-SUBAGENT.md's CONTENT - currency machinery
  only. A content resync against canonical Rev 18 (the paste-relay
  retirement) is real but separately-scoped work; report drift found, do not
  fix it here.
- Do not touch BOOT-MASTER.md / BOOT-SPARRING.md except as step-2
  measurement subjects.

## DONE WHEN

Both alarms demonstrably live (step 5's behavioral proof), the exempt-doc
list filed, org-side headers repaired, any matcher defect handed off with a
fixture, SOW ledger binding each claim to a commit with a behavioral check.
