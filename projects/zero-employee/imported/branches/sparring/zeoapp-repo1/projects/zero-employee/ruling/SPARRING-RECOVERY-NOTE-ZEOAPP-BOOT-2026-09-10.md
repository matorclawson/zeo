# SPARRING RECOVERY NOTE — ZEO Application seat boot — 2026-09-10

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `HANDOVER`
**Seat:** Sparring (ZEO Application) · **Relay instance:** `zeoapp-sparring` · **GitHub subject:** `profrod-sparring`
**Authority:** Operator directive 2026-09-10 (runtime recovery), msg_f7c945fc-fe76-4cc3-a34a-272d27c327fa, corr_runtime-recovery-20260910
**Scope:** native ZEO application (project `zeoapp`, scope `zero-employee`) and its app SOW chains. NOT Runtime, NOT PR109. Project Principal retains deciding authority.

Every claim below carries its ground. This is a boot reconciliation, not a review verdict —
no cosign, no challenge, no commission, no merge was issued this turn.

## 1 — Identity and workspaces (verified, not assumed)

| Fact | Value | Ground |
|---|---|---|
| GitHub identity | `profrod-sparring` | `gh api user --jq .login` this session |
| Relay identity | `zeoapp-sparring seat=sparring` | `zeo relay whoami` this session |
| Peer Master | `zeoapp-master`, status=active | `zeo relay resolve --seat master` |
| Workspace 1 (org corpus) | `sparring-zeoapp-repo1`, branch `sparring/zeoapp-repo1`, HEAD `bcb99dee` | `git rev-parse` |
| Workspace 1 vs assignment | assigned `6594bc6b` is the PARENT of HEAD — one fast-forward recovery-record commit, not divergence | `git rev-parse HEAD^` = `6594bc6b2164…` |
| Workspace 2 (product) | `sparring-zeoapp-repo2`, branch `sparring/zeoapp-repo2`, HEAD `35b7d99f29d065c33f9df055dfa4d5051e94f57b` — EXACT match to bound commit | `git rev-parse HEAD` |
| Both trees | clean | `git status --short` empty |

**Instrument caveat recorded:** an early ancestry probe printed "DIVERGED" because the seat
profile refused `git merge-base` arguments (`tool_arguments_refused`) — the nonzero exit was
the refusal, not git. Re-proved by parent-hash read. A refused probe is not a finding.

## 2 — Seat-profile fences observed this boot (mechanism working, reported not argued)

- `git remote -v`, `git merge-base`, `git branch --contains` — arguments refused.
- `gh pr list` / `gh api repos/…/pulls` — remote action refused. Live PR state could NOT be
  re-fetched this turn; all PR facts below are as-of their cited handover cutoffs and MUST be
  re-fetched before any review verdict.
- Original recovery-source trees (`…/org-worktrees/principal-zeo-app-emdash-recon-20260907`,
  `…/zeroemployeeorg/zero-employee`) — `action_directory_unassigned`. They remain untouched
  evidence; reconciliation of their in-flight branches routes through Master/Principal, not
  through this seat's hands.

## 3 — Recovered state of the ZEO Application program (chain-walked, cited)

Primary sources read to EOF this session:
- `projects/zero-employee/handover/principal-zap3-20260907/orientation.md` (Principal handover, 2026-09-07 cutoff — the freshest project-scope record found)
- `projects/zero-employee/handover/SPARRING-SEAT-MEMORY-zas2-2026-09-03.md` (predecessor Sparring seat memory)
- SOW tails: `zeo-app-ada-2027-SOW-05` (HANDOVER, 2026-09-06), `zeo-operator-dogfood-SOW-07` (FINDING/RECON, 2026-09-07 — one newer than zap3's stated tail SOW-06)
- `projects/zero-employee/recon/runtime-project-recovery-20260910-v1/project-recovery-map-v1.json` (confirms project `zeoapp` → scope `zero-employee`)

Recovered anchors (as-of zap3 cutoff 2026-09-07, re-fetch required):
- **Product PR #83** — governed document submission runtime kernel, exact head
  `612099ed7160c57892434e2397c17bddfd06a88f`, OPEN at cutoff, ZERO reviews. The head commit
  object EXISTS in workspace 2 (`git cat-file -t` = commit). **This is the standing review
  obligation this seat inherits**: independent byte-grounded exact-head review, per zap3
  blocked-decision register item 1.
- **Product main moved past cutoff:** zap3 recorded protected main `8fb65ba8`; workspace 2's
  bound HEAD `35b7d99f` is the merge of runtime PR #107. Green checks from before base/head
  movement are not evidence about the current state (zap3's own rule, adopted).
- Latest product release: `zeo-app-v0.3.0-playtest.5` (2026-09-05) — PREDATES merged PR #76
  Meetings phase; no seat may claim the Meetings shell is in a downloadable build.
- Governing product doctrine inherited: `CONCRETE_JOB_BEFORE_GRAMMAR`; summon→understand→
  decide→vanish; fail-closed unknowns; Zeo-only user-facing persona; must-not-restart list
  (zap3 §9). Level-4 data-flow trace is a GATE for this seat (zas2 §5 — the hollow-app PASS
  scar). No seat grades beauty; only an Operator record closes a taste checkpoint.
- Principal seat: last recorded binding `principal-zeo-app-zap3-20260906-codex`
  (registry `182#5559944913`); its handover packet does not release it. Successor seating is
  an Operator act; registry occupancy re-fetch is owed before anyone claims `zap4`.

## 4 — Recovered queue (for the Master's preparation, this seat's review, Principal's resumption)

1. **PR #83 disposition** — re-fetch head/checks/reviews against the moved main; independent
   exact-head review (this seat's step once Master presents the queue and Principal orders it).
2. **Runtime-connected native review surface + genuine browser-auth continuation** — commissioned
   only AFTER #83 disposition (zap3 §10.3; NOT commissioned this turn).
3. **First live meeting-derived `app/README.md` effect** with matching provider PR + runtime
   receipt (zap3 §7.4).
4. Open debt inherited from zas2 §6 (ZAO-0 R1/R2 amendments; A0-V failure-state tests; A0-S
   crosswalk) — parked is not paid; re-verify status before relying on any of it.
5. `zeo-operator-dogfood` chain rests at SOW-07 FINDING (emdash recon, work_repo
   `rodriveracom/emdash`) — a finding, not a commission; nothing in it authorizes build work.

## 5 — Host-safety constraint adopted

Per the incident evidence (org issue #602, Sep 9 UID-wide pkill from a Runtime native test):
this seat will never execute process-killing or account-mutating guest templates or candidate
test suites on this host; candidate verification goes through Runtime's isolated CI. No
restart/termination/rotation of host actors or VMs.

## 6 — READY

READY. Awaiting the Master-prepared execution queue over relay (`zeoapp-master`, active) for
review, for the project Principal to resume. No duplicate Master/Sparring will be spawned by
this seat — mechanically it cannot (`disallowedTools: Agent`) and doctrinally it will not.

— SPARRING (ZEO Application), instance `zeoapp-sparring`, 2026-09-10
