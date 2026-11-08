---
sow: sow-schema-rev18
project: org
genre: sow
n: 1
rev: 1
schema_rev: 17
created: 2026-11-07
updated: 2026-11-07
status: DESIGN
lifecycle: DESIGN-MEMO
seat: architect
requested_by: "operator direction 2026-11-07 22:30Z, 22:40Z, 22:55Z and 23:00Z, recorded in evidence/DIRECTION-operator-sow-rev18-2026-11-07.md"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoruntime
done_when: "Five things are true. (1) The operator has approved the Rev 18 proposal, v2 or a later revision (Decide 329). (2) The external council for zeoruntime has the onboarding pack, and its return implements the linter fix of section 3 part A, with zeo doctor, zeo --commit-check and zeo sow new sharing one validator and Rev 17 SOWs graded by Rev 17 rules. (3) The Rev 18 validator and the work registry of section 3 parts B and C have passed the receiving review. (4) The CLAUDE.md header, its changelog and the authoring skill are bumped to Rev 18 after the code ships. (5) The reconciliation list of section 4 has a recorded decision per case."
restaufwand: 5
abweichung: "none - first revision"
ledger:
  - claim: rev17-schema-as-enforced-extracted
    state: FINDING
    commit: self
    check: "evidence/SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md, every field cited to zeoruntime 532d43af internal/corpus and internal/authoring file:line and to org main 6f118c74 CLAUDE.md and authoring/sow-authoring-SKILL.md; sha256 fbb9468f"
    gate: "recon - read-only extraction from code and doctrine, no code gate applies"
  - claim: corpus-survey-two-valid-definitions-and-unsafe-numbering
    state: FINDING
    commit: self
    check: "evidence/SOW-CORPUS-SURVEY-2026-11-07.md, every count names its command: 4792 SOW files; ValidateSOW 2629 pass and 2163 fail; lint 4289 pass, 134 fail, 369 skip; zeo --commit-check-corpus exit 1 with 7 n-collision and 4 ruling-collision; 106 duplicate groups over 443 files; sha256 6e3ae619"
    gate: "recon - read-only survey with zeo 532d43af and its own frontmatter parser"
open_questions:
  - id: Q1
    claim: "Lastenheft as its own REQUEST SOW, or inline in the Pflichtenheft by default. Proposal: both allowed, inline the default, standalone when several Pflichtenhefte answer one request."
    status: OPEN
  - id: Q2
    claim: "restaufwand unit per stream or one org unit. Proposal: per stream, declared in the stream's first SOW."
    status: OPEN
  - id: Q3
    claim: "Requirement and commitment text in English only. Proposal: yes, in plain language."
    status: OPEN
  - id: Q4
    claim: "Interface specs for every interface between our services, or only new and changed ones. Proposal: new and changed ones from Rev 18 on; existing ones as their zeocontracts entries are next touched."
    status: OPEN
next_three_acts:
  - "Operator: approve the Rev 18 proposal v2, or name changes, and answer Q1 to Q4 (Decide 329)."
  - "Operator: send the onboarding and R6 answer pack to the external council for zeoruntime."
  - "Architect: receive the council's return and verify it with the same receiving review as R4 to R6; then bump the doctrine."
---

# sow-schema-rev18 SOW-1: the SOW format Rev 18, the linter fix, and the external council's onboarding

## 1. Why this exists

On 7 Nov 2026 the operator asked:
- who owns the SOW schema;
- where version 17 lives;
- that we think about version 18.

He then asked that Rev 18 carry a Lastenheft (what was wanted) and a Pflichtenheft (what is committed), as optional modules checked by linters. He asked that a Lastenheft request interfaces, specified and simulated with OpenAPI, Arazzo or similar before they are built. He asked that the external council for zeoruntime, which is building the work registry, gets all of this, with a clear onboarding into the SOW format. And he asked that someone fixes the linter, and that these proposals are kept as a SOW in the org. This is that SOW.

**Who owns what:**
- **The doctrine** (CLAUDE.md §5, §13, §14, §15 and authoring/sow-authoring-SKILL.md) is written by the Architect and approved by the operator.
- **The enforcement** is zeoruntime's (RULING-227 folded sow-lint into `zeo`). It lives in internal/corpus and internal/authoring, with SchemaRev = 17 and MaxSchemaRev = 18 at internal/authoring/sow.go:27-28.

## 2. What was found

The details are in the two evidence files, cited in the ledger:
- **The code and the doctrine disagree.**
  - Doctrine-required fields are not read by the code: rev, supersedes, issue_first and the six identity fields.
  - Code-required fields are absent from doctrine: project, genre, and restaufwand on working SOWs.
  - Seven doctrine promises have no code, among them the terminal-state check and era grading.
- **There are two definitions of valid.**
  - zeo --commit-check passes a SOW that zeo doctor rejects.
  - Of 4,792 SOWs, 2,629 pass doctor and 4,289 pass the CI lint.
  - zeo --commit-check-corpus, part of make verify, fails on main: 7 SOW-number and 4 ruling-number collisions; RULING-472 has two live claimants.
- **Numbering is local.** A number is the highest in the local clone plus one, under a clone-local lock. Two clones can mint the same number.
  - There are 106 duplicate groups over 443 files, of which 81 are clean revision chains.
  - zeoapp-SOW-34 has 9 files.
  - RULING-093 contradicts RULING-214 and RULING-268 on whether revisions share a number.
- **Checks that only test presence.**
  - requested_by passes with the writer's own default, unknown.
  - done_when passes with the writer's filler, "Clear acceptance criteria established".
  - sow_repo has 14 spellings.
- **Rev 18 is half-declared.** The CLAUDE.md header says Rev 17, yet its body carries two Rev 18 rules. A schema_rev 18 SOW fails zeo doctor today.

## 3. What is proposed

The full proposal is in evidence/SOW-SCHEMA-REV18-PROPOSAL-v2-2026-11-07.md. v1 is kept beside it; v2 adds interfaces. In three parts, all for zeoruntime:

**A. The linter fix. This comes first, and it is valid without Rev 18.**
- One validator, called by zeo doctor, zeo --commit-check and the writers zeo sow new and zeo sow set, so CI and local runs cannot disagree.
- Era grading: each SOW is checked by the rules of its own schema_rev. The 4,792 existing SOWs keep passing under the Rev 17 rules as enforced today, or each existing failure is listed.
- The doctrine promises the code lacks get either built or explicitly retired by a ruling, never left in prose. Among them:
  - the terminal-state check;
  - checks on the generated predecessor and corpus fields;
  - the fresh-number check.
- Writers stop emitting values that defeat their own checks: requested_by unknown, and the done_when filler.
- Number allocation becomes remote-aware: fetch and scan the remote refs before allocating, as ruling minting already does. It moves to the registry once that is live.
- The collision key stays project, stream, n and rev. supersedes is read as the previous revision of the same SOW.

**B. The Rev 18 format.**
- A base block, and an explicit list of modules:
  - lastenheft and pflichtenheft;
  - tasks;
  - interfaces: OpenAPI 3.1, AsyncAPI 3.0, Arazzo 1.0 or JSON Schema, homed in zeocontracts, each going proposed, mocked, implemented, verified;
  - ledger;
  - recon, questions, handover and ruling_request.
- A table of which lifecycle needs which modules.
- Lint rules with stable IDs, the same in doctor and in CI, including:
  - coverage: every requirement covered, rejected or deferred;
  - acceptance: every commitment has a runnable or explicitly perceptual check;
  - interface specs: valid, operations exist, no breaking change without a new revision;
  - no task state in documents.

**C. The work registry.**
- Authoritative SQLite behind one zeoruntime service with a single writer.
- Immutable opaque IDs for SOWs, revisions, requirements, commitments, acceptance criteria, tasks, assignments and attempts.
- Today's references kept as aliases.
- Operation IDs and expected-revision updates.
- A read-only, repeatable import of the v17 corpus that flags duplicates and rewrites nothing.
- Built on internal/organization WorkPacket and Attempt and internal/workledger.
- Agenda and ZeoApp read the same task IDs.
- Its own API is the first interface specified, mocked and verified the Rev 18 way.

## 4. The reconciliation list

These cases are listed in the survey and are not renamed or merged by any tool:
- the 25 duplicate groups that are not clean revision chains;
- the 7 SOW-number collisions and 4 ruling-number collisions that fail make verify;
- the second claimant of RULING-472.

Each is settled by its owning seat with a recorded decision. The Architect opens the list as its own SOW once the operator approves this one.

## 5. Order, and what does not happen

1. The operator approves.
2. The council builds A, then B and C, and the Architect verifies.
3. The code ships, and new SOWs are written as Rev 18.
4. The doctrine is bumped. Doctrine never runs ahead of the code again.

Nothing in this SOW rewrites an existing SOW, renames a file, or changes the CLAUDE.md header before the code ships. This SOW is itself written as schema_rev 17, because zeo cannot yet accept 18.

## 6. Evidence in this folder

- evidence/DIRECTION-operator-sow-rev18-2026-11-07.md: the operator's words.
- evidence/SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md
- evidence/SOW-CORPUS-SURVEY-2026-11-07.md
- evidence/SOW-SCHEMA-REV18-PROPOSAL-v1-2026-11-07.md
- evidence/SOW-SCHEMA-REV18-PROPOSAL-v2-2026-11-07.md
- evidence/BRIEF-external-council-zeoruntime-sow-onboarding-and-work-registry-v1-2026-11-07.md: the brief sent with the pack.
