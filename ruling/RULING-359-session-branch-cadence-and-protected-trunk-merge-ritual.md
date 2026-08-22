---
ruling: 359
title: "Master and Sparring's own trunk-merge discipline is updated for a real,
  server-enforced protected trunk that did not exist when RULING-007/the
  original MERGE RITUAL was written: org-zeroemployeeorg, org-ducktyper-ai,
  org-profrodai, and ducktyper all now REQUIRE a pull request plus a passing
  `zeo` (or repo-native) status check to reach `main` - direct
  push/local-merge, the mechanism the canonical zeo-master.md's own MERGE
  RITUAL section describes, is mechanically rejected there now (GH006,
  confirmed live this session, repeatedly). Separately, and by direct
  operator instruction: a session commits repeatedly to ONE branch of its
  own for the working length of the session - no PR needed per commit,
  since `main` cannot be reached without a deliberate PR regardless - and
  opens exactly ONE pull request at the end of the session (or when told to
  wrap), for one human review-and-merge act, not one per filing. This
  ruling codifies both facts as standing doctrine for Master and Sparring,
  across every tool (Claude Code, Codex, Cursor) via each tool's own real
  seat-definition file, not just this session's chat."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-22, live in-session: real branch
  protection landed today on 4 repos (github-workflow-adoption-
  implementation-SOW-1, following RULING-347), which broke the canonical
  zeo-master.md's own local-push MERGE RITUAL for those repos (confirmed
  live, GH006 rejections, multiple times this session); the operator then
  named the actual cadence wanted (one branch per session, commit freely,
  one PR at the end) and asked for it 'codified in their roles... this is
  now a global behavior to always follow' across Claude Code, Codex, and
  Cursor"
created: 2026-08-22
updated: 2026-08-22
landing_commit: self
binds: [master, sparring]
binds-class: roster
conformance: "Master edits roles/agents/zeo-master.md and
  roles/agents/zeo-sparring.md (canonical) plus
  zero-employee/src/zero_employee/scaffold_templates/agents/{zeo-master,
  zeo-sparring}.md and scaffold_templates/codex-agents/{zeo-master,
  zeo-sparring}.toml (the shipped copies every future `zeo scaffold
  --claude/--codex` install pulls from) with this ruling's own §2/§3 text,
  cited by this ruling's own number. Already-installed copies in the 3
  corpus roots and ducktyper get the same edit applied directly and
  pushed, same session, since 'global... always follow' names present
  seats, not only future ones. Cursor carries no separate Master/Sparring
  persona file (`.cursorrules`/`000-governance.mdc` defer to CLAUDE.md) -
  this ruling's own text, once in CLAUDE.md's own governing doctrine via
  the seat files, is Cursor's copy too by the same @import chain; no
  fourth file to edit."
genre: ruling
---

# RULING-359 — session-branch cadence, and the protected-trunk merge ritual update

## 0 — what changed, and why the old ritual is now wrong for four repos

The canonical `zeo-master.md`'s own "THE MERGE RITUAL" section (written
2026-08-05, per its own text) describes a **local** mechanism: rebase onto
`origin/main`, gate on the branch, `--no-ff` merge from a main-holding tree,
gate again, push. That mechanism assumed `git push origin main` was always
possible for Master. It no longer is, for four repos, confirmed live and
repeatedly this session:

```
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: - Changes must be made through a pull request.
remote: - Required status check "zeo" is expected.
```

`rodriveracom/org-zeroemployeeorg`, `rodriveracom/org-ducktyper-ai`,
`rodriveracom/org-profrodai`, and `rodriveracom/ducktyper` all now require a
real GitHub pull request plus a passing status check (`zeo`, or the repo's
own native CI where required) before any commit reaches `main` — enforced
server-side, not locally, and `enforce_admins: true` means this holds for
Master's own push too, no bypass. This followed directly from
`codex-concurrent-seating-SOW-1`'s own live finding (Codex's `workspace-write`
sandbox does not block a force-push reaching a remote) and
`github-workflow-adoption-implementation`'s build of the branch protection
`RULING-347` had already decided but never chartered.

## 1 — the old ritual is not repealed, it is scoped

As of this ruling, EVERY repo this org's Master/Sparring seats actively
operate in has real branch protection — not just the four named above.
`zero-employee`, `zeocore`, `ffmpeg-zeo`, `homework-pub-booking`, and
`profrod-site` were also protected today, in the same session, per
`github-workflow-adoption-implementation-SOW-1` and this session's own
fleet-consistency pass (all nine repos audited directly via
`gh api .../branches/main/protection` and a real write-probe, not assumed).
For any repo this ruling's own scope does not cover — a future repo, not
yet protected — the original local rebase/gate/merge/gate/push ritual still
applies unchanged; protection is the trigger for the new ritual below, not
a blanket replacement.

## 2 — the new ritual for a protected trunk

1. **Cut one branch per working session**, at the start, once. Name it
   however the seat's own convention already does (e.g. `<seat>/<topic>`,
   `codex/<topic>-<date>`) — this ruling does not mint a new naming rule.
2. **Commit every real act to that same branch, as many times as the
   session needs**, without opening a PR per commit and without waiting for
   review after each one. This is always safe regardless of volume:
   protection means NOTHING on that branch can reach `main` without a
   deliberate, separate act — there is no path from "committed to my own
   branch" to "landed on trunk" that skips the PR.
3. **At the end of the session** (or when explicitly told to wrap up),
   rebase the branch onto current `origin/main` (same "check the merge-base
   before you rule/report" discipline `zeo-master.md` already names,
   applied here to avoid a stale-branch PR), push, and open exactly ONE
   pull request covering everything the session did.
4. **Do not merge it yourself.** A human reviews and merges once per
   session — this is the operator's own named tradeoff: a real second pair
   of eyes is worth having, but at end-of-day cadence, not on every
   individual filing. `required_pull_request_reviews.required_approving_
   review_count: 1` enforces this mechanically; it is not merely asked.
5. If the PR's required check (`zeo`, or the repo's own CI) fails, fix it
   on the SAME branch and push again — the check re-runs automatically.
   Do not open a second PR for the same session's work.

## 3 — this applies to Master and Sparring, not Stream

Stream seats already push their own branch and never touch `main` directly
(`WORK-REPO.md`'s own "a seat pushes its OWN branch" rule, RULING-007's
standing clearance) — that discipline is unchanged and this ruling does not
touch it. This ruling's own scope is Master and Sparring specifically,
since those are the seats that land work onto a trunk, and per this session's
own real evidence (a Sparring session committing and pushing
`SPARRING-DIRECTIVE-...` filings, a Master session doing the same for
`MASTER-TO-SPARRING-...` rounds and SOW backfills) Sparring genuinely does
commit/push today, not only Master.

## 4 — cross-tool, named plainly

Per the operator's own instruction, this is not a Claude-Code-only rule.
Codex sessions hit the identical GH006 rejection this session, on the
identical repos, running the identical git commands — the mechanism does
not distinguish which tool issued `git push`. Cursor carries no separate
Master/Sparring seat file of its own (`.cursor/rules/000-governance.mdc`
and `.cursorrules` both defer to `CLAUDE.md` rather than forking a persona),
so this ruling's own text, once folded into the canonical seat files below,
reaches Cursor by the same doctrine chain every other Claude Code/Codex rule
already does — no fourth edit needed, named here so a future reader does not
go looking for one.

## 5 — reception

Owed by Master, this session: edit `roles/agents/zeo-master.md` and
`roles/agents/zeo-sparring.md` (canonical), the matching
`zero-employee` scaffold templates (`scaffold_templates/agents/*.md`,
`scaffold_templates/codex-agents/*.toml`) so every future scaffold install
carries this, AND the four already-installed copies
(`org-zeroemployeeorg`, `org-ducktyper-ai`, `org-profrodai`, `ducktyper`)
directly, since live seats read the installed copy, not the template.
Cite this ruling's number at each edit site per this org's own
`derived:`/`zeo --resync-check` drift-prevention convention — an
uncited edit is exactly the "23 copies still teaching the retired
sow-lint verb" failure this corpus already measured once and does not
want to repeat.

## CHANNEL AUDIT

Ruled directly against live, repeated GH006 rejections this session (not
assumed from documentation), the operator's own explicit cadence
instruction (quoted in `requested_by:` above, not paraphrased), and this
session's own confirmed fleet-protection state (all 9 actively-used repos,
audited directly via `gh api .../branches/main/protection` and behavioral
write-probes earlier this session). Filed in the ruling chain, not chat.

— GOVERNANCE Master, 2026-08-22
