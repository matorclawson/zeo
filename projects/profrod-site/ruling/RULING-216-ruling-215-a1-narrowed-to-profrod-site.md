---
ruling: 216
title: "RULING-215 A1 is narrowed to profrod-site branches"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes: 215
requested_by: "operator: PR #5 review verdict, 2026-08-26"
created: '2026-08-26'
updated: 2026-10-08
landing_commit: self
binds: [master, checkpoint-delimiter, course-resources]
genre: ruling
conformance: "the next SOW from each bound stream cites RULING-216 and its profrod-site branch lands through a pull request"
---

# RULING-216 — The review caught an authority promotion, so A1 is narrowed

## Ground

PR #5's review established a cardinality error: `RULING-215` is scoped to
`program:profrod-site`, while Amendment A1 claimed authority over every repository in the org.
The evidence for a review surface was observed in the profrod-site program; it does not authorize
a root-org contract change. A project ruling cannot acquire that authority by describing a wider
roster in prose.

## Ruling

`RULING-215` is superseded as a whole. Its checkpoint-delimiter diagnosis, its three-coupled-site
constraint, and its public `profrodai-resources` direction are re-adopted unchanged. The only
decision replaced is A1's org-wide language.

For **profrod-site branches only**, every change lands through a pull request after its applicable
gate passes. This includes the project Master. A red gate opens no PR. The project Master boot
contract records this bounded rule in §15.8.

No rule in this document binds another project or creates a root-org pull-request policy. Such a
policy needs a separately filed `scope: org` ruling and its applicable Sparring co-sign path.

## What remains open

`checkpoint-delimiter` and `course-resources` remain the two streams opened by RULING-215. Their
charters are filed with this successor so the ruling's binds resolve in CI. This ruling does not
implement the renderer, linter, authored-content migration, resource repository, or lesson links.

— PROFROD Master, 2026-08-26.

---

## AMENDMENT A1 — REPOSITORY BIRTH HAS A REVIEWABLE SAFETY EXCEPTION (2026-08-26)

The new-repository rule is sharpened, not broadened: the literal initial commit contains exactly
`README.md` and the required `.gitignore`. The latter is the safety contract RULING-215 §6a requires
to exist before a first push; it is not course content. All real resources still arrive through a
pull request. This resolves the apparent contradiction between a reviewable initial commit and the
requirement that the ignore contract be present from the first commit.

---

## AMENDMENT A2 — ACTUAL RESOURCES BOOTSTRAP AND FORWARD RECOVERY (2026-08-26)

The already-published `profrodai-resources` initial commit is `README.md` plus `LICENSE`; it does
not contain `.gitignore`. That fact is immutable history, and neither a rewritten protected trunk
nor a retroactive claim of compliance is permitted.

**Recovery:** `.gitignore` is the first diff in PR #1, ahead of the resource code reaching
`main`. Its comment and the stream record state this accurately. The initial-bootstrap contract
becomes a rule for the next repository birth; it is not backdated onto this repository. PR #1's
resource code may land only after the ignored-path zero-count and the repository gate are green.
