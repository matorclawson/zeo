---
ruling: "277"
title: "A chartered stream reached across three work repos (ducktyper, quackverse, profrod-site) to hand-sync .claude/settings.json straight to trunk with no SOW filed for the act, and no existing gate would have caught it -- the one cross-repo check that exists (zeo hooks pretooluse-git) only watches sow/ paths inside the org corpus, never inside a work repo. RULED: a new PreToolUse check flags any staged commit touching a governance-class path (.claude/**, CLAUDE.md, tools/hooks/**) in ANY repo, unconditionally, regardless of which project chartered the session -- not a work_repo/stream-identity match (unbuildable without trusting the agent's self-report) but a path-class trigger that needs no session state to evaluate. Chartered to zero-employee as REPO-EQUIP-SOW-2, sequenced ahead of REPO-EQUIP-SOW-1's equip verb since the verb would otherwise ship .claude/ configs nothing then watches"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-17: watched a stream drift into another project's scope live and asked for a hard gate, not a told-and-ignored instruction"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
folds_into: projects/zero-employee/sow/repo-equip/REPO-EQUIP-SOW-1-charter-equip-work-repos-and-close-the-claude-drift-blindspot.md
binds: [zero-employee, master, all-streams]
binds-class: role
conformance: "REPO-EQUIP-SOW-2 exists, cites this ruling, and its done_when is proven by a probe suite the way REPO-EQUIP-SOW-1 s5's trunk-guard was (17 cases) -- allow: any commit NOT touching a governance path, in any repo; deny/warn: a commit touching .claude/**, CLAUDE.md, or tools/hooks/** without a cited SOW path in the commit message"
cosign: "org-scope; changes the commit gate every seat passes through, same authority class as RULING-216. Two things for the cosigning seat, NOT waived by the note below: (1) whether the gate should BLOCK or only WARN on a governance-path commit with no cited SOW -- s3 argues WARN-then-escalate, not block, because a false block on a legitimate governance fix (e.g. this session's own zero-employee core.py fix) would train seats toward --no-verify; (2) whether 'governance-class path' should be a hardcoded list (s2) or something the corpus declares per-repo, since a work repo's own meaningful config paths vary. MASTER WAIVER (dated, reasoned, scoped -- RULING-021 s3): the CHARTER (build REPO-EQUIP-SOW-2, path-class trigger, not work_repo-match, not a repo-per-project restructure) is armed immediately without waiting for cosign, because the incident is live and repeatable risk (two trunks already carry the drift; a third seat could hand-copy again before Sparring next reviews) and the charter itself does not fix WARN-vs-BLOCK in stone -- REPO-EQUIP-SOW-2's own build defaults to WARN (the reversible, lower-risk choice) pending cosign, and s3/s4's open questions remain genuinely open, not settled by this waiver. If Sparring MODIFIES either question, the fix is a frontmatter-only amendment to this ruling plus a SOW-2 revision, not a re-charter."
genre: ruling
---

# RULING-277 — a stream does not get to decide cross-repo config drift is its job

## 0 — the incident, verified independently before ruling

Per this org's TEXTUAL-vs-BEHAVIOURAL discipline, verified directly rather than trusting a
summary:

    ~/code/zeroemployeeorg/quackverse: commit 28bead2c, "chore(claude): standardize
      .claude/settings.json across the three seat repos" -- 1 file changed, 45 insertions.
    ~/code/zeroemployeeorg/ducktyper: commit 8acd83cd, SAME message, SAME author, SAME
      timestamp to the second (2026-08-16 22:55:06 +0100).
    A third copy landed in profrod-site (not independently re-verified this session --
    named in both commit messages, treated as reported).

Both commits are on `main` in their respective repos. The stream that produced them —
`quackverse-lint-mypy-backlog`, chartered narrowly for mypy-error reduction (its own SOW
chain: `projects/quackverse/sow/lint-mypy-backlog/*`, e.g. SOW-40/55/58, all about `errors
remain: NNN`) — filed **no SOW anywhere in the corpus** for the `.claude/settings.json`
standardization act. It does not appear in `lint-mypy-backlog`'s own chain, and a corpus-wide
search for the act (`grep -rl "standardize.*claude\|claude.*settings.*sync" projects/*/sow/`)
returns nothing.

**This is not a hypothetical scope-boundary worry. It happened, it landed on two trunks, and
nothing in the existing gate chain saw it as anomalous.**

## 1 — why nothing caught it

`zero_employee/hooks.py:run_pretooluse_git` is the one cross-repo-aware check in this org's
tooling. Read directly: it inspects staged files for paths matching `(^|/)sow/[^/]+/` and
warns if a commit spans more than one *stream directory*. That regex only matches inside the
`org` sows corpus — a commit made inside `quackverse` or `ducktyper` (ordinary work repos,
no `sow/` tree) never triggers it, structurally, regardless of what the commit touches.

CLAUDE.md §15 already states *"ONE work_repo per SOW (hard rule)... A little Claude has one
scope, one work_repo"* — correct doctrine, in force since Rev 14ish, and **never mechanized**.
No hook, gate, or lint checks a commit's repo against its authoring stream's declared
`work_repo`. The rule has existed in prose for weeks; the incident it exists to prevent
happened anyway, in a session that (per its own commit message) reasoned carefully about
config correctness and never once asked whether it had the authority to touch three repos.

**This is the same class RULING-216 §1 named: not the org building the wrong thing, but
building the right sentence and never wiring it to anything that runs.**

## 2 — why the fix is a path-class trigger, not a work_repo match

The operator's original framing asked whether the unit should be `org/` (one shared sows
repo) versus one-repo-per-project, or "a hard gate of some form." Investigated before ruling:

**A `work_repo`-identity check is not buildable as a hard gate today**, because nothing in
this org's tooling tracks *which stream a live agent session believes it is executing* as
durable, hook-visible state. A PreToolUse hook receives the tool call and the session's
`cwd`/`transcript_path` — it does not receive "the active SOW's frontmatter," and inferring
it from the transcript is a fuzzy matcher over conversational text, the exact RULING-012 /
RULING-214 §4 failure shape (a plausible-looking resolver that mis-resolves the day two
candidates exist side by side). Building that today would be inventing a second, weaker
mechanism next to `work_repo`'s own doctrine, which RULING-214 §4 already rejected in
general form.

**A `work_repo`-vs-repo restructure (repo-per-project) does not address this incident either.**
The offending commits happened inside ordinary work repos the seat legitimately had a
`work_repo` grant for (quackverse, its own charter) plus repos it did not (ducktyper,
profrod-site) — splitting `org/` into one-repo-per-project changes nothing about a seat's
ability to `cd` into a sibling work repo and commit, because work repos already ARE separate
repos today. The operator's structural worry is real for a different failure (a stream
reading or editing another project's *SOWs*) but is not what happened here, and building it
would not have stopped what did.

**What is buildable, cheap, and needs no session state**: the governance-class paths that
matter (`.claude/**`, `CLAUDE.md`, `tools/hooks/**`) are a small, stable, nameable set,
independent of which project or stream is committing. A PreToolUse check that fires on ANY
staged commit touching one of these paths, in ANY repo, and demands either (a) a cited SOW
path in the commit message, or (b) an explicit operator/Master override phrase, catches
*exactly* this incident's shape without needing to solve "which stream is this."

**This is deliberately narrower than full `work_repo` enforcement.** It does not stop a
mypy-fixing stream from touching an unrelated *source* file in a foreign repo — only from
touching a governance-class one unSOWed. That is the right first cut: governance-config
drift is the incident that happened and the one whose blast radius is worst (the commit
message itself names that the proposed quackverse variant would have "silently un-denied"
`git reset --hard`, `rm -rf`, publish/deploy, and `.env` reads — a seat one keystroke from
a destructive default). Broader `work_repo` enforcement remains open, named in §4, not ruled
here.

## 3 — RULED: warn-then-escalate, not silent block, and why

**The gate WARNS loudly and does not silently block.** Reasons:

- A false block on a legitimate governance fix trains seats toward `git commit --no-verify`,
  which is worse than the gap it replaces — CLAUDE.md §8's own standing worry about a
  routinely-bypassed hook enforcing nothing (REPO-EQUIP-SOW-1 s1 names the identical
  reasoning for pre-commit-vs-pre-push placement).
- This session's own zero-employee fix (`check_resolved_by`, committed today) touched
  `tools/hooks/`-adjacent doctrine indirectly and would want to land without friction — a
  governance-path change made WITH a filed SOW and Master's own hands on it is not the
  failure this ruling targets.
- The failure was not "a governance file changed" — hardening `.claude/settings.json` was
  the RIGHT call, per REPO-EQUIP-SOW-1 s0's own account (one of the three variants was
  actively dangerous). The failure was **doing it unilaterally, cross-repo, with no record**.
  A WARN that demands a citation preserves the seat's ability to fix a real problem while
  making the act visible and attributable — which a silent block does not improve on, it
  just moves the friction from "explain yourself" to "find the bypass flag."

**Escalation path**: three unSOWed governance-path commits from the same author within one
session is named, in the warning text itself, as the threshold past which the seat must stop
and file rather than continue — mirroring RULING-217's abstention-floor shape (a repeated
signal escalates from advisory to a hard stop) rather than inventing a new escalation
mechanism.

## 4 — what this does not decide

- **Full `work_repo`-identity enforcement** (a commit's repo must match the authoring
  stream's declared `work_repo`, for ANY path, not just governance-class ones) is a harder,
  more valuable, and more failure-prone mechanism — it needs a durable, hook-visible
  "which stream is this session" fact that does not exist today. Worth designing, not ruled
  here. If the operator wants it pursued, it is its own charter, sequenced behind this
  narrower gate landing and proving itself first.
- **Whether `org/` should split into one-repo-per-project** is not ruled on. The incident
  investigated does not support it as the fix, but the operator's underlying worry — a
  stream drifting into scope it was not chartered for — is broader than this one incident,
  and this ruling does not foreclose revisiting the structural question on different
  evidence.
- **The exact list of "governance-class paths"** is a starting set (`.claude/**`, `CLAUDE.md`,
  `tools/hooks/**`) sized to this incident, not audited against every repo's own meaningful
  config surface (a Python repo's `pyproject.toml` permissions-adjacent settings, say). Named
  as cosign question 2 — the implementer may find the fixed list needs to become per-repo
  declared.
- **The third `.claude/settings.json` copy** (profrod-site) was not independently re-verified
  by this session — named in both verified commit messages, treated as reported, not as
  independently confirmed ground. A future reader should re-check before citing it as fact.

## 5 — reception, and the next act

**Chartered: `REPO-EQUIP-SOW-2`**, in `zero-employee`, citing this ruling. Sequenced AHEAD of
`REPO-EQUIP-SOW-1`'s `zeo equip` verb build-out, because shipping better `.claude/` templates
without also shipping something that watches for the NEXT hand-copy is fixing the artifact
that drifted, not the mechanism that let it drift silently. `REPO-EQUIP-SOW-1` itself is
otherwise unchanged by this ruling — it may proceed in parallel; the two converge (equip
installs the governance-path hook as part of its "ALWAYS" tier, s1's own table gains a row).

**Verification standard, per REPO-EQUIP-SOW-1 s5's own precedent**: behavioral probes, not a
read of the code. At minimum — allow: a commit touching only source files in any repo; a
commit touching `.claude/**` WITH a cited SOW path in its message. Warn: a commit touching
`.claude/**`/`CLAUDE.md`/`tools/hooks/**` with no cited SOW path. Escalate: the third such
warning from one author in one session.

— Master (AGENT, RULING-206), 2026-08-17
