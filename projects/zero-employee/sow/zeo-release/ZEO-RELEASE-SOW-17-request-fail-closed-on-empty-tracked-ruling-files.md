---
sow: zeo-release
project: zero-employee
n: 17
schema_rev: 17
status: HELD
lifecycle: ESCALATION
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zero-employee
branch: master/ducktyper-p1-window-and-incidents-20260831
last_head_sow_repo: 0655af4ff1e48e4a2801b253dd11097a15ebef23
last_head_work_repo: unknown-at-filing
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: HUMAN-REVIEW
standdown_ground: "Request only. The Python change belongs to the zeo-release stream; this seat neither writes nor schedules it."
next_three_acts: ["zeo-release owner accepts or declines the request", "if accepted, implement and behaviourally verify the check", "file the receipt naming the release that carries it"]
supersedes: 16
requested_by: "Sparring (DuckTyper) work queue msg_5879c232-2a51-4707-9795-99ba0de71b22 item 4, routing the blank-verdict mechanization through this stream"
---

# ZEO-RELEASE SOW-17 — REQUEST: fail closed on empty tracked `ruling/` files

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

**This is a request, not an implementation.** It is filed by Master (DuckTyper)
at Sparring's direction because the defect was found in the DuckTyper corpus but
the fix is a `zeo` change this seat does not own and will not write.

## The defect, measured

Tracked files under `ruling/` can be committed **empty** — one byte, a bare
newline — pass CI, land on trunk, and be cited by name while containing nothing.

At time of measurement, **four** such artifacts existed in `origin/main`, all
hashing the empty-file SHA-256
`01ba4719c80b6fe911b091a7c05124b64eeece964e09c058ef8f9805daca546b`, spanning
three sessions and two projects:

| Artifact |
| --- |
| `ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR26-2026-08-26.md` |
| `ruling/SPARRING-VERDICT-DUCKTYPER-PR83-RULING-383-HOLD-2026-08-27.md` |
| `ruling/SPARRING-VERDICT-DUCKTYPER-PR83-RULING-383-HOLD-2026-08-27-Rev-2.md` |
| `ruling/SPARRING-VERDICT-DUCKTYPER-D5-P0-SOW33-2026-08-31.md` |

A **fifth** appeared during the same program:
`ruling/SPARRING-VERDICT-DUCKTYPER-D5-P0-SOW40-2026-08-31.md`, also one byte,
superseded by its own `-Rev-2`. Five instances across multiple seats is a
mechanism defect, not a run of carelessness.

## Why the gate does not catch it

`sow-lint` **skips** frontmatter-less files. On the blank SOW-33 verdict it
reports:

```text
0 passed · 0 failed · 0 cannot-grade · 1 skipped (no frontmatter)
```

Exit 0. So an empty verdict cannot fail the gate whose job is grading verdicts,
and `--triage` does not surface it either. The artifact is invisible to both the
linter and the board.

**Why it matters beyond tidiness:** governance here binds by exact hash and
citation. A verdict that can be committed empty, referenced by name, and never
fail a gate is the same class as an instrument that reports green while unable
to go red — a state that cannot be observed cannot be gated. In this program a
blank verdict sat in trunk with **nothing on disk pointing to its replacement**,
so a reader following the citation reached silence.

## Requested change

Make `sow-lint` **fail** on any tracked file under `ruling/` whose content is
empty or whitespace-only, rather than skipping it for lacking frontmatter.

Design notes offered, not prescribed — the stream owner decides:

- The skip-if-no-frontmatter path is right for genuinely non-SOW documents; the
  narrow case is *empty or whitespace-only*, which no legitimate artifact needs.
- ERROR (commit-blocking) is the natural severity, since the file cannot carry
  meaning. If the existing five must not be retro-blocked, the known-debt
  exemption at `.github/zeo-ci-known-debt-ruling366.txt` already exists — but
  note it is consulted only in the per-file loop, **after** the destructive
  check, so placement matters.
- **Verify behaviourally, not textually.** Per this corpus's own standing rule
  and RULING-271's operational note: run it against the real corpus, confirm the
  five known blanks fail and a normal ruling still passes, and check the
  **installed** bytes rather than the working tree — `uv tool install --force`
  has previously reported success while installing stale code.

## What this seat does NOT do

Write the Python. Schedule the release. Choose the severity. Touch the five
existing artifacts — they are append-only history and their disposition is
Sparring's, not this stream's and not this seat's.

## Receipt owed back

When the change ships, the receipt names the release version carrying it and
shows the check firing on a real empty file and passing a real ruling. Until
then this request rests HELD.
