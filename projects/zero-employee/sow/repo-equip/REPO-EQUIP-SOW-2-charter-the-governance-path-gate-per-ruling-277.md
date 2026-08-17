---
sow: repo-equip
project: zero-employee
n: 2
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
supersedes: REPO-EQUIP-SOW-1-charter-equip-work-repos-and-close-the-claude-drift-blindspot.md
resolved_by: null
requested_by: "ruling: 277"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: e008707
done_when: |
  1. `zeo hooks pretooluse-git` (the SAME PreToolUse hook already wired into every equipped
     repo's .claude/settings.json) additionally checks staged paths against a governance-path
     list (.claude/**, CLAUDE.md, tools/hooks/**) and, if any match AND the commit message
     carries no SOW-shaped citation (a path under sow/ or a bare "SOW-NN"/"<stream>#<n>"
     token), prints a loud WARN naming exactly which paths triggered it and why -- default
     WARN, not block, per RULING-277 s3 (block-vs-warn is still open for Sparring; WARN is
     the reversible default until cosigned otherwise).
  2. Three such warnings from the same git author within one session escalate the message
     to name RULING-277 explicitly and recommend the seat stop and file rather than continue
     (RULING-277 s3's named threshold, mirroring RULING-217's abstention-floor shape).
  3. Proven by BEHAVIORAL PROBE, not by reading the code, matching REPO-EQUIP-SOW-1 s5's own
     standard (17 cases for the trunk guard). Minimum cases here:
       ALLOW (no warn): a commit touching only source files, any repo; a commit touching
         .claude/settings.json WITH "SOW-NN" or a sow/ path in its message.
       WARN: a commit touching .claude/settings.json with no citation; a commit touching
         CLAUDE.md with no citation; a commit touching tools/hooks/pre-commit with no
         citation; a commit touching a MIX of governance and non-governance paths, no
         citation (still warns -- the mix does not exempt it).
       ESCALATE: the 3rd uncited governance-path commit from one author in one session
         (session = same session log / same invocation of the hook process group; state
         this SOW's own chosen mechanism for "same session" explicitly, since the hook is
         stateless per-invocation today and this needs SOME persistence -- a small state
         file under .git/ is the obvious shape, name it and justify it).
  4. `zeo equip`'s ALWAYS tier (REPO-EQUIP-SOW-1 s1's table) installs this alongside the
     trunk guard -- one more row, not a separate installer.
  5. `make verify` green; a regression test proves the exact RULING-277 s0 incident shape
     (a commit touching only .claude/settings.json, no citation) now warns.
restaufwand: |
  Two cosign questions are explicitly OPEN per RULING-277's own waiver (not settled by this
  charter): whether WARN should ever escalate to BLOCK, and whether the governance-path list
  should become per-repo-declared rather than hardcoded. Build against the hardcoded list
  and WARN-only default named in done_when above; do not preempt Sparring's answer by
  building the harder version speculatively. If Sparring MODIFIES either question before
  this ships, the fix is revising THIS SOW's done_when, not starting over.
ledger:
  - claim: governance-path-list-sized-to-the-actual-incident
    evidence: "RULING-277 s0: the incident commits touched exactly .claude/settings.json,
      nothing else, in both repos verified. CLAUDE.md and tools/hooks/** are named in
      RULING-277 s2 as the natural adjacent set (a hook script is exactly as dangerous to
      hand-copy as the settings file that invokes it) but were not independently observed
      drifting this session -- state plainly in the build SOW whether they were added by
      inference or found drifting too."
---

# REPO-EQUIP-SOW-2 — charter: the governance-path gate, per RULING-277

## s0 — what this closes

`RULING-277` ruled that the fix for the 2026-08-16 `.claude/settings.json` cross-repo
hand-sync incident (three repos, two verified commits, zero SOW filed, landed straight to
trunk in both) is a PreToolUse check on governance-CLASS paths, not a `work_repo`-identity
match (unbuildable today without a fragile transcript-reading resolver) and not a
repo-per-project restructure (would not have stopped this specific incident — the offending
commits happened inside ordinary work repos the seat already had legitimate access to).

Read `RULING-277` in full before building — this SOW summarizes it for the chain, the ruling
is the ground. In particular read s3's WARN-vs-BLOCK reasoning and s4's explicit
non-decisions before assuming either question is settled.

## s1 — why this is SOW-2, not folded into SOW-1

`REPO-EQUIP-SOW-1` charters `zeo equip` broadly: templates, the override layer, `--gates`,
the `--resync-check` blind spot. It is real, already scoped, and untouched by this ruling.
This SOW is narrower and more urgent — a hook behavior, not a new verb — and RULING-277 §5
explicitly sequences it AHEAD of SOW-1's equip-verb build-out: shipping better `.claude/`
templates without also shipping something that watches for the next hand-copy fixes the
artifact that already drifted, not the mechanism that let it drift silently and land on two
trunks unnoticed.

The two SOWs converge at `zeo equip`'s ALWAYS tier (done_when item 4) — implementers of
SOW-1 should read this SOW's shipped hook behavior as one more row in their own s1 table,
not re-derive it.

## s2 — the "same session" state question, named because it is the one real design gap

`run_pretooluse_git` today is stateless — one process, one invocation, no memory of prior
commits in the same Claude Code session. The ESCALATE-at-3 requirement (done_when item 2)
needs SOME persistence to count "how many uncited governance-path commits has this author
made so far." Candidates, not pre-decided here:

- A small counter file under `.git/zeo-governance-warns` (per-repo, resets never — probably
  wrong, a long-lived repo would escalate once and never again meaningfully)
- A file keyed by session/transcript id if the hook payload carries one (check the actual
  PreToolUse JSON shape at build time — `run_stop` already reads `transcript_path` from
  stdin JSON, the same field is likely available here; if so, key the counter by it and it
  naturally resets per session)
- Skip persistence, count within a single git log window instead (e.g. "3rd governance-path
  commit by this author in the last N commits on this branch") — no state file needed, but
  changes the definition of "session" to "recent history," which may over- or under-fire
  compared to what RULING-277 s3 actually intends (a SESSION escalating, not a BRANCH)

**Resolve this by reading the actual hook payload first** (per this org's recon-before-build
discipline), not by picking the cleanest-sounding option. Record the choice and why in this
stream's next SOW revision before writing the escalation logic.

## s3 — what NOT to build (explicit, per RULING-277 s4)

- No `work_repo`-identity matching. Not this charter.
- No repo-per-project restructure of `org/`. Not this charter, and RULING-277 s4 leaves the
  operator's broader structural worry open for separate evidence, not decided against here.
- No BLOCK behavior. WARN only, per the waiver. Do not build a `--strict` flag that blocks
  "for extra safety" — that preempts the exact cosign question RULING-277 left open.
- No per-repo-declared path list. Hardcoded `.claude/**`, `CLAUDE.md`, `tools/hooks/**` only.

## s4 — first three acts for the seat

1. Read `RULING-277` in full, then `zero_employee/hooks.py:run_pretooluse_git` (current
   implementation) and `zero_employee/hooks.py:run_stop` (for the stdin JSON shape reference,
   s2 above).
2. Resolve s2's persistence question by inspecting the actual PreToolUse payload — write a
   throwaway probe hook or check Claude Code's own hook documentation for the JSON fields a
   PreToolUse event actually carries, don't assume.
3. Build the path-match + citation-check logic first, prove it against the four ALLOW/WARN
   cases in done_when item 3 with a real git repo fixture (pytest `tmp_path`, matching this
   package's existing hook-test pattern), THEN add the escalation counter once s2 is
   resolved. Land the simpler half first if the session runs long — a working WARN-only gate
   with no escalation counter is a real, shippable improvement on its own.

— zero-employee Master (AGENT, RULING-206), chartered 2026-08-17
