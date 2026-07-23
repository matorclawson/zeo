---
ruling: "077"
title: "The enforcement checks specced for build - the operator's approval of the hook-not-database path recorded, sow-lint gains --standdown-check and --delta and --incarnation with their exact contracts, the pre-commit hook calls them on staged SOWs, the work lands at queue position three WITHOUT displacing --migrate and the reason is stated, the four self-justifying causes are explicitly exempt from any floor so a legitimate stand-down is never blocked, and the five RULING-075 fields are folded into the authoring skill as RULING-059 required in the same commit"
authority: master
scope: stream:ds-6
status: ACTIVE
supersedes:
requested_by: ruling/RULING-075-standdown-discipline.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "not required: stream-scope build assignment, Master-final (sovereignagents/RULING-021 s1). The s6 skill fold discharges a duty RULING-059 imposed on this seat and RULING-075 skipped."
binds: [ds-6, master, all-streams]
genre: ruling
---
# RULING-077 - the checks, precise enough to build without asking

## 1 - THE DECISION RECORDED
The operator asked whether a sqlite store should give sow-lint a session concept and an
enforcement surface; RULING-076 answered NO with its ground (a store does not solve
session detection, and breaks derived-never-maintained on a two-desktop seven-actor
trunk), and named the hook as the enforcement mechanism that already exists. THE
OPERATOR APPROVED THAT PATH. This ruling turns the approval into a buildable spec.

## 2 - THE CLI SURFACE (three flags, exact contracts)
**`sow-lint --incarnation`** -> prints a short id (7 hex chars is sufficient; derived
however the toolsmith prefers, uniqueness is the only requirement) and exits 0. No
arguments, no side effects, no state written anywhere (RULING-076 s1).
**`sow-lint --delta <stream-dir> [--since <sha>]`** -> prints, and exits 0:
```
commits=<n> sow_advance=<n> claim_bearing=<n> since=<sha|first-commit>
```
where `claim_bearing` counts ledger entries at state SHIPPED or FINDING carrying a
NON-EMPTY check, added within the range. All three are computed from git and the files;
nothing is stored. `--since` defaults to the first commit mentioning the stream's current
`incarnation:` value, or the stream dir's first commit when no incarnation is declared.
**`sow-lint --standdown-check <sow-file>`** -> exit 0 (pass), 1 (fail), 2 (cannot-grade),
printing the verdict and its ground. IT APPLIES ONLY IF the file's `lifecycle:` is
HANDOVER, or its `status:` is CLOSEOUT with no relieving ruling cited in the body.
When it applies:
- `standdown_cause:` present and in the enum -> else FAIL, naming the missing field.
- `standdown_ground:` non-empty -> else FAIL.
- `next_three_acts:` a list of >= 3 non-empty strings -> else FAIL.
- IF cause is `CONTEXT-DEGRADED`: compute `--delta`; **claim_bearing == 0 -> FAIL** with
  the delta printed in the verdict. Any other cause: NO floor, NO delta required.
- IF `incarnation:` is absent: WARN, never FAIL, until `--incarnation` has shipped and
  one full sprint has passed - a check cannot demand a field the fleet has no tool to
  produce.

## 3 - THE HOOK WIRING
`tools/hooks/pre-commit` calls `--standdown-check` on every STAGED file under a `sow/`
path, and blocks the commit on exit 1. Exit 2 (cannot-grade) blocks in the schema era and
SKIPs for pre-schema files, per sovereignagents/RULING-028. The bypass stays priced as it
already is (RULING-029 s4: `--no-verify` is a filed dated deviation, never a second door).

## 4 - QUEUE POSITION THREE, and why NOT higher
This work sits at DS-6 queue position 3, behind (1) `--migrate` and (2) `--triage` +
board-echo. IT IS THE CHEAPEST OF THE THREE and the temptation is to land it first;
that temptation is REFUSED. `--migrate` is the org's empty center and the operator's
stated headline (RULING-055 s3: their two priorities are unreachable without it), and
reordering a landed queue because a later item is easy is the substrate reflex choosing
the comfortable task. THE ONE EXCEPTION, stated so it needs no round-trip: if `--migrate`
BLOCKS on something outside DS-6's hand, this item is the correct thing to build while
blocked - an open gate fences one direction, it does not idle a stream. Note also that
these are TWO work_repos (the hook lives in the org repo, the flags in sow-lint), so they
are TWO SOWs by the one-work_repo rule, never one.

## 5 - WHAT THE CHECKS MUST NOT DO (the failure mode that would be worse)
A check that blocks a LEGITIMATE stand-down is worse than today's absence of checks: it
would force a degraded or genuinely-blocked Claude to keep mutating files, buying
corrupted anchors and half-written frontmatter. So, binding on the implementation:
- The four self-justifying causes (RELIEVED, DOD-MET, GATE-CLOSED, BLOCKED-EXTERNAL)
  NEVER touch the delta. A stream blocked at boot with zero commits stands down clean.
- The floor exists on ONE cause because it is the only one whose truth is unobservable
  from outside, and a non-zero claim_bearing with named tells passes immediately.
- No check ever demands a field the tooling cannot produce (s2's incarnation WARN).
- Every FAIL prints WHICH field or number failed and its measured value - a refusal that
  does not name its ground is an instrument telling a Claude to guess.

## 6 - THE SKILL FOLD RULING-075 OWED (discharged here)
sovereignagents/RULING-059 s0 rules that a schema-touching clause folds into
`authoring/sow-authoring-SKILL.md` IN THE SAME COMMIT or it is not canon. RULING-075
introduced five fields and folded NONE - this seat's own rule, broken by this seat one
ruling later, exactly the rule-owner-is-least-checked pattern the corpus keeps paying
for. The fold lands in this commit: `incarnation:`, `resume_cost:`, `standdown_cause:`,
`standdown_ground:`, `next_three_acts:` enter the skill's frontmatter example and its
before-you-file list, with the enum and the one-cause floor named.

## 7 - RECEPTION
DS-6: cite this ruling on the SOWs that build s2 and s3 (two SOWs, two work_repos).
All streams: the fields are in the skill as of this commit - read them there, not here.
This seat: bound first, as RULING-075 s6 already states.

- GOVERNANCE Master, 2026-07-23
