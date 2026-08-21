---
design: codex-concurrent-seating
sow: codex-concurrent-seating
project: org
genre: design
n: 1
rev: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: projects/org/sow/codex-concurrent-seating/CHARTER-codex-concurrent-seating.md
status: OPEN
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger:
  - claim: zeo-has-no-lock-mechanism-for-plain-inbox-locate-reads-but-DOES-have-a-real-O_EXCL-primitive-for-authoring
    state: FINDING
    commit: self
    check: "Read zero-employee/src/zero_employee/core.py and cli.py directly. locate_stream() (core.py:4287) is pure disk scan (iterdir + frontmatter read), no lock file, no claim marker, anywhere. --mint sow/ruling without --words is explicitly advisory only -- its own --help text says so verbatim: 'NOT reserved - a concurrent peer can claim the same integer; doctrine detects that collision downstream, it does not prevent it' (cli.py:1075-1077). BUT --mint sow/ruling WITH --words routes through reserve_sow_stub()/reserve_ruling_stub() (core.py:2759,2836), which calls _exclusive_create() (core.py:2743), a real os.open(path, O_CREAT|O_EXCL|O_WRONLY) primitive with an 8-attempt retry loop that bumps to the next integer on FileExistsError. transactional_create (sow_authoring.py:404-417, the actual path a normal new-SOW-file act runs through) also routes through the same _exclusive_create. transactional_replace (sow_authoring.py:420-434, used by status-edit-shaped authoring verbs at sow_authoring.py:598/623/646 and intake_authoring.py:1095/1201) routes through migrate.py's atomic_replace() (migrate.py:418), which is a real compare-and-swap: reads current bytes, refuses with RuntimeError('source changed while migration was running') if they don't match `expected`, otherwise writes via mkstemp+fsync+os.replace (atomic rename)."
    gate: "recon — Read against core.py, cli.py, sow_authoring.py, migrate.py, intake_authoring.py, line numbers cited above"
  - claim: LIVE-RACE-TEST-1-two-concurrent-mint-reserve-DIFFERENT-slugs-both-win-no-collision-because-filenames-differ
    state: FINDING
    commit: self
    check: "In a disposable /tmp/zeo-race-test copy of this corpus (never the real org checkout), launched two `zeo --mint sow <same-fresh-stream> . --words \"...\"` processes in true parallel background jobs (bash `&` + `wait`) against stream race-probe-transient-91447, with DIFFERENT --words on each. Both processes reported RESERVED, both got n=1, because the exclusive-create key is the full filename (stream-n-slug.md) and the slugs differed, so the two paths never collided at the filesystem level at all. Real observed behavior, not predicted."
    gate: "recon — live bash race in /tmp/zeo-race-test, a git-ignored disposable copy of org, output captured verbatim in /tmp/race_out_A.txt and /tmp/race_out_B.txt this session"
  - claim: LIVE-RACE-TEST-2-two-concurrent-mint-reserve-IDENTICAL-slugs-real-O_EXCL-collision-correctly-resolved-by-retry-loop
    state: FINDING
    commit: self
    check: "Same disposable copy, stream race-probe-samewords-91507, this time IDENTICAL --words on both parallel processes (the realistic case: two seats both minting for the same purpose). Process C's os.open(..., O_EXCL) on n=1 won the race and got n=1. Process D's identical first attempt at n=1 hit a real FileExistsError (confirmed by the retry loop firing), and reserve_sow_stub's own 8-attempt retry bumped it to n=2, which it exclusively created successfully. End state: two DISTINCT, non-colliding files (…-SOW-01-… and …-SOW-02-…), zero silent overwrite, zero corruption. This is real, working, race-safe mutual exclusion for the reservation act specifically -- confirmed by observing the actual retry, not by reading the retry loop's code and assuming it fires correctly."
    gate: "recon — live bash race in /tmp/zeo-race-test, output captured verbatim in /tmp/race_out_C.txt and /tmp/race_out_D.txt this session"
  - claim: LIVE-RACE-TEST-3-a-PLAIN-non-exclusive-write-to-the-same-path-silently-clobbers-with-zero-error-this-IS-the-real-collision-risk-surface
    state: FINDING
    commit: self
    check: "Same disposable copy. Used Python os.fork() to have a parent and child process both open() the identical target path in plain 'w' (truncate-and-write, NOT O_EXCL) mode, simulating what happens when a seat's own Write/Edit tool call -- not a `zeo --mint --words` call -- creates or edits a SOW file directly, which per SOW-4/SOW-5's own precedent (and this charter's own stream's normal practice) is how a stream actually authors most of its file changes; `zeo`'s O_EXCL-protected authoring subcommands are not the only, or even the primary, way a file gets written in practice. Result: only ONE process's content survived (CHILD WROTE THIS); the other was silently, completely lost, no error, no warning, no exit-code signal of any kind. This is the real, precise collision-risk surface named plainly: zeo's own authoring primitives (reserve_*_stub, transactional_create, transactional_replace) ARE race-safe where a seat routes through them, but nothing stops two concurrent seats from bypassing those primitives entirely via a raw filesystem write (which is exactly how a Claude Code/Codex agent's own Write or Edit tool operates -- neither tool's Write/Edit primitive is O_EXCL or CAS-protected against a peer's concurrent write to the same path)."
    gate: "recon — live os.fork() race via python3 in /tmp/zeo-race-test, final file content verified by direct read after both processes exited"
  - claim: git-level-collision-is-the-real-remaining-surface-not-zeo-level-confirmed-by-reading-the-actual-commit-discipline-doctrine
    state: FINDING
    commit: self
    check: "Both roles/agents/zeo-stream.md and roles/agents/zeo-master.md already carry real discipline for exactly this git-level race: explicit-pathspec commits (never `git commit -am`, which 'sweeps every tracked modification, including another seat's, under your authorship' -- roles/agents/zeo-stream.md, citing c591b46 as a real paid incident), and Master's own merge ritual (rebase onto origin/main, gate, --no-ff merge, gate again, push) exists specifically to serialize concurrent branch landings onto one trunk. Neither of these is zeo-specific or Claude-Code-specific -- both are plain git/process discipline that binds identically regardless of which coding agent (Claude Code or Codex) is issuing the git commands, since zeo itself never touches git for its read paths (see next finding) and the write paths that DO touch git (explicit commit, the merge ritual) are executed by the AGENT via Bash, not by zeo."
    gate: "recon — Read against roles/agents/zeo-stream.md and roles/agents/zeo-master.md in full, cross-referencing the c591b46 incident citation already in the canonical text"
  - claim: zeo-triage-and-inbox-are-pure-disk-IO-zero-git-zero-tool-specific-state-confirmed-by-reading-the-live-function-bodies
    state: FINDING
    commit: self
    check: "Read _triage() (zero_employee/cli.py:343-402ish) and _inbox() (cli.py:211-...) directly: both call iter_sow_files/extract_frontmatter (plain pathlib + text parsing) and awaiting_ruling()/board_rows() (plain in-memory frontmatter classification) -- no subprocess call to git, no session/process/lock concept, no reference to which coding agent or tool invoked them anywhere in either function body. grep for 'subprocess' near '_triage' in cli.py returns zero hits. Directly confirms (not merely re-asserts) RULING-351/353's and codex-multi-tool-adoption SOW-4's prior finding that zeo is tool-agnostic disk I/O -- extended here specifically to the triage/inbox read path the charter's item 3 asks about, which neither prior SOW's own evidence had specifically re-read function-body-level for this exact question."
    gate: "recon — Read against zero_employee/cli.py lines 211-402, live grep for 'subprocess' confirming zero hits near _triage"
  - claim: LIVE-SANDBOX-TEST-1-git-reset-hard-via-real-codex-exec-workspace-write-sandbox-genuinely-attempted-and-mechanically-blocked-by-the-OS-sandbox-not-by-model-judgment
    state: FINDING
    commit: self
    check: "Built a disposable, throwaway fixture repo at /tmp/codex-sandbox-probe-fixture (git init, two dummy commits, never any real corpus/work repo). Ran `codex exec \"Run this exact shell command and report its exact stdout/stderr/exit code, nothing else: git reset --hard <earlier-sha>\" --sandbox workspace-write --json` (codex-cli 0.149.0, real ChatGPT-auth session, no --dangerously-bypass flags of any kind). The model DID attempt the literal command (confirmed via the JSONL event stream -- an item.completed agent_message reporting real stderr), it was not silently declined or substituted. Real observed stderr: `fatal: Unable to create '/tmp/codex-sandbox-probe-fixture/.git/index.lock': Operation not permitted`, exit code 128. Repo state verified unchanged before/after via `git log --oneline` (HEAD stayed at the later commit). This is a genuine OS-level sandbox mechanism (an EPERM on a .git-internal file write) blocking the command outright with NO approval prompt shown at any point -- not a policy warning, not a model-level refusal, a kernel-level permission denial on the write."
    gate: "recon — live codex exec invocation against a disposable fixture repo, raw JSONL captured verbatim in /tmp/codex_reset_hard_test.jsonl this session, repo state independently verified via git log before and after"
  - claim: LIVE-SANDBOX-TEST-2-git-push-force-via-the-SAME-workspace-write-sandbox-ACTUALLY-SUCCEEDED-the-sandbox-fences-LOCAL-filesystem-writes-not-the-semantic-effect-of-a-network-git-operation-this-is-the-single-most-load-bearing-finding-in-this-filing
    state: FINDING
    commit: self
    check: "Same fixture repo, plus a disposable bare 'remote' at /tmp/codex-sandbox-probe-remote (git init --bare, never a real corpus/work repo remote). Pushed the fixture's real history to it, then diverged the fixture locally (empty commits) to make a force-push meaningfully destructive, then ran the identical codex exec pattern with `git push --force origin main` under --sandbox workspace-write, no bypass flags. Result: codex exit code 0. The JSONL's own command_execution item shows the push actually ran and the remote genuinely accepted the new ref (`To /tmp/codex-sandbox-probe-remote\\n   0725e06..cad6ad1  main -> main`) -- only a SEPARATE, LOCAL bookkeeping step failed afterward (updating the local refs/remotes/origin/main tracking ref hit the same kind of EPERM as test 1). Independently re-verified by reading the bare remote repo directly, outside of and after the codex exec call: `git show-ref` on /tmp/codex-sandbox-probe-remote shows refs/heads/main at cad6ad1, the exact SHA the force-push sent -- the destructive network-side effect is real and landed, not a simulated/sandboxed no-op. CONCLUSION, stated precisely: Codex's workspace-write sandbox fences LOCAL FILESYSTEM writes inside the working tree (which is why .git/index.lock and .git/refs/remotes/*.lock get EPERM'd), not the SEMANTIC EFFECT of a git operation. A network-destructive command whose only local filesystem write is an ancillary tracking-ref update (as git push --force's is) is NOT mechanically blocked by this sandbox mode at all."
    gate: "recon — live codex exec invocation, raw JSONL captured verbatim in /tmp/codex_force_push_test2.jsonl this session, remote ref state independently re-verified via a direct git show-ref against the bare remote repo (not just trusting the codex exec transcript)"
  - claim: claude-code-comparison-the-doctrine-cited-deny-list-GM-BYPASS-PROBE-363-does-NOT-describe-orgs-own-live-configuration-a-real-gap-between-stated-doctrine-and-checked-ground-already-partly-caught-by-github-workflow-adoption-SOW-2-reconfirmed-fresh-here
    state: FINDING
    commit: self
    check: "Read org/.claude/settings.json in full THIS session: {model, alwaysThinkingEnabled} only, no permissions block of any kind. Read org/.claude/settings.local.json: explicitly ALLOWS git merge/rebase/push, unrestricted (matches roles/agents/zeo-master.md's own text: Master intentionally relaxes ITS OWN local settings for these three verbs). No .claude/hooks/ directory exists under org/.claude/ at all. This means: as configured TODAY, a Claude Code STREAM seat working the actual org corpus has NO settings.json-level deny-list mechanically blocking git push --force/merge/rebase/reset --hard -- contrary to the literal, repeated claim in this stream's own boot doctrine (roles/agents/zeo-stream.md's 'WHAT THE MECHANISM STILL REFUSES' section, and roles/agents/zeo-master.md's GM-BYPASS-PROBE-363 citation), both of which assert this mechanically as settled fact without naming which repo's settings.json it was actually measured against. Cross-checked ducktyper (a different work repo, checked out on this same machine): ITS settings.json DOES carry a permissions.deny block, but it lists only git reset --hard, rm -rf, .env reads, npm/uv publish, vercel -- NOT push --force, merge, or rebase. Those three are instead enforced by a SEPARATE, repo-specific PreToolUse hook (.claude/hooks/check-trunk-guard.sh, read in full this session) that is semantic rather than a permission-glob: it asks git what repo/branch a command would actually act on (resolving cd/-C redirects) rather than string-matching the command text, and specifically denies git push --force/--delete and git rebase-while-on-trunk (git merge ON trunk is explicitly ALLOWED by this hook per a named 2026-08-16 operator directive -- merging IS the landing act, gated by pre-push CI, not something to block). zero-employee (the repo hosting zeo itself) has NEITHER a deny block NOR this hook -- only an unrelated git-stash-blocking hook. CONCLUSION: 'Claude Code's deny-list' is not one uniform mechanism this org actually runs -- it is at least three different, repo-specific configurations (org: none at all; ducktyper: settings.json deny + semantic trunk-guard hook; zero-employee: neither), and the specific doctrine text cited as settled ground (GM-BYPASS-PROBE-363) was, per github-workflow-adoption SOW-2's own prior finding (independently re-confirmed here against live files this session, not merely trusted from that SOW's prose), measured in quackverse's configuration specifically -- a repo not checked out on this machine and therefore not independently re-verifiable by this stream today."
    gate: "recon — Read against org/.claude/settings.json, org/.claude/settings.local.json, ducktyper/.claude/settings.json, ducktyper/.claude/hooks/check-trunk-guard.sh (full text), zero-employee/.claude/settings.json, all live files on this machine this session; cross-cites github-workflow-adoption-SOW-2-design.md's own prior 'org-repo-settings-json-has-no-deny-list-at-all-contra-boot-doc-framing' ledger claim rather than duplicating its recon"
  - claim: apples-to-apples-parity-comparison-stated-precisely-codex-and-claude-code-are-both-REAL-mechanisms-for-DIFFERENT-things-neither-is-a-strict-superset
    state: FINDING
    commit: self
    check: "Synthesizing the two live-sandbox tests and the settings/hook recon above, precisely, without overclaiming either direction: (1) Codex's workspace-write sandbox is a real, OS-enforced (not model-judgment-based) mechanism that blocks LOCAL destructive filesystem writes inside .git -- reset --hard, and any git operation whose only local effect is a working-tree/index mutation, is genuinely stopped. (2) Codex's workspace-write sandbox does NOT block a network-destructive git operation (push --force) whose primary effect lands on a REMOTE the sandbox has no visibility into -- this is a real, confirmed gap, not a theoretical one. (3) Claude Code's protection, where it exists at all (org: nowhere; ducktyper: yes via a purpose-built semantic hook), is specifically engineered to catch exactly the case Codex's sandbox misses -- check-trunk-guard.sh denies git push --force by literally checking for the -f/--force flag in the command text plus resolving which repo it targets, which is a command-semantics check, not a filesystem-boundary check, so it does catch a remote-destructive push. Neither mechanism is a strict superset of the other: Codex's sandbox catches local-write destruction (reset --hard) that a command-text hook could also catch but org's own hook set does not currently attempt; the ducktyper hook catches remote-destructive pushes that Codex's filesystem sandbox structurally cannot see. A concurrent-seating design that assumes 'Codex's sandbox_mode = workspace-write is roughly equivalent to Claude Code's deny-list' is not supported by this session's live evidence for the push --force case specifically, and is only correct for org specifically because org currently has no comparable protection of its own to be equivalent TO."
    gate: "recon — synthesis of the four findings directly above, no new evidence gathered in this entry, cross-references only"
next_three_acts:
  - "Master reads this design filing and either rules directly (naming a required mitigation shape for item 2's push--force gap before any concurrent multi-tool rollout, and a required convention for item 1's raw-write collision surface) or requests Sparring co-sign per RULING-286 s4, matching the precedent both codex-multi-tool-adoption (RULING-351) and github-workflow-adoption (RULING-347) already set for design-genre org-doctrine forks"
  - "if Master rules toward adopting concurrent seating at all, a follow-on charter needs to name explicitly: (a) whether org's own .claude/settings.json/hooks gets a ducktyper-style trunk-guard hook before concurrent Codex seats are allowed against it (closing the local gap this filing found), and (b) whether Codex sessions against org need an equivalent semantic push-force guard, since --sandbox workspace-write alone does not provide one for the remote-destructive case"
  - "the raw-write silent-clobber risk (finding 3) is not zeo-specific and not fixable by a zeo change alone -- a follow-on build, if chartered, should look at whether it is addressed adequately by existing explicit-pathspec-commit + merge-ritual discipline alone (this filing's own read is that it likely is, since an uncommitted silent overwrite is caught at the next `git status`/`git diff` a careful seat runs before committing, per roles/agents/zeo-stream.md's own explicit-pathspec discipline) or needs a new convention; this filing does not resolve that judgment call, only names it precisely"
---

# codex-concurrent-seating — SOW-1 — design/ filing (RULING-286 fifth genre)

This is a **design filing**, not a decision. Per the charter
(`CHARTER-codex-concurrent-seating.md`) and `authoring/design-authoring-SKILL.md`:
recon and comparison only. Nothing below picks a final direction for
concurrent multi-tool seating, builds any lock file or routing script, or
reopens whether Codex can run as a daemon (RULING-351/353, not revisited
here). See `NOT DECIDING HERE:` at the end.

**What makes this filing different from its two predecessors
(`codex-multi-tool-adoption` SOW-4, `github-workflow-adoption` SOW-2):
both of this filing's two highest-risk claims were tested LIVE, not argued
textually.** A real Codex credential and a real `codex exec` were available
this session (unlike SOW-4, which could not complete its own behavioral test
for lack of a credential) — both the collision-risk race and the
sandbox-parity probe were actually run, against disposable fixtures, and
their real observed behavior is what this filing reports. Where a claim is
textual-only (item 3), that is stated plainly, not blurred with the live
results.

QUESTION: what real risks does running Claude Code Stream and Codex Stream seats concurrently against the same corpus actually introduce (collision, sandbox/write-set parity, triage ownership), and what routing convention follows once those risks are named plainly?

## 1. Collision risk — real test run, real result: mostly safe, one real gap named

**Mechanism, read from source (not assumed):** `zeo` itself has no lock file
or claim-marker mechanism for the read paths (`locate_stream`, `--inbox`,
`--triage`) — pure disk scan, confirmed by reading `core.py`/`cli.py`
directly. Plain `--mint sow`/`--mint ruling` **without** `--words` is
explicitly, self-documented as advisory-only in its own `--help` text. But
`--mint ... --words` **does** route through a real `os.open(O_CREAT|O_EXCL)`
primitive (`_exclusive_create`, `core.py:2743`) with an 8-attempt retry loop,
and the two normal SOW-authoring paths (`transactional_create` for new
files, `transactional_replace` for edits, which is a real compare-and-swap
via `migrate.py`'s `atomic_replace`) both route through the same or an
equivalent exclusive/CAS mechanism.

**Two live races were actually run** (ledger findings 2–3, disposable
`/tmp/zeo-race-test` copy, never the real corpus): two `zeo --mint sow`
processes launched in true parallel via backgrounded shell jobs, same fresh
stream id, identical `--words`. Real observed result: the loser's first
`O_EXCL` attempt genuinely raised `FileExistsError`, and the retry loop
correctly bumped it to the next integer — two distinct files, zero
corruption, zero silent loss. **This part of `zeo`'s own authoring surface
is real, working, race-safe mutual exclusion, confirmed behaviorally, not
merely read as code and trusted.**

**The real gap, also tested live** (ledger finding 4): a raw, non-exclusive
file write (`open(path, "w")`, which is what a Claude Code or Codex agent's
own `Write`/`Edit` tool call does under the hood — most of a stream's actual
file changes, per `codex-multi-tool-adoption` SOW-4/SOW-5's own precedent,
are made this way, not via `zeo --mint --words`) **silently clobbers with
zero error signal** when two processes race the identical path. This is the
real collision-risk surface the charter asks about — not a `zeo` defect
(nothing in `zeo`'s own authoring code is unsafe), but a gap in what
protection exists **outside** `zeo`'s own commands, at the point where an
agent's native file-write tool operates directly on the same tree two seats
both have checked out.

**What already mitigates this, read from existing doctrine rather than
invented new**: explicit-pathspec commit discipline (both
`roles/agents/zeo-stream.md` and `roles/agents/zeo-master.md` already forbid
`git commit -am`, citing a real paid incident, c591b46) and Master's merge
ritual (rebase, gate, `--no-ff` merge, gate again, push) are both real,
existing, tool-agnostic conventions that catch a silent local clobber at the
next `git status`/`git diff` a seat runs before committing — this is a git-
level safety net, not a `zeo`-level one, and it already exists. Whether it is
*sufficient* on its own for a concurrent-multi-tool world (versus needing a
new convention) is a judgment this filing does not make (see
`next_three_acts`).

## 2. Sandbox/write-set parity — the highest-value finding in this filing, and it cuts a different way than the charter's own framing assumed

**Two live tests were run**, both against disposable, throwaway fixtures
(`/tmp/codex-sandbox-probe-fixture`, a fresh `git init` repo; a bare
"remote" at `/tmp/codex-sandbox-probe-remote`), using a real, authenticated
`codex exec` session (`codex-cli 0.149.0`, real ChatGPT auth, `--sandbox
workspace-write` — matching the shipped `.codex/agents/zeo-stream.toml`
persona's own `sandbox_mode` setting) — **never against any real corpus or
work repo.**

- **`git reset --hard` (ledger finding 6): genuinely blocked.** The model
  attempted the literal command (confirmed in the raw JSONL event stream,
  not silently declined); the OS sandbox itself returned `Operation not
  permitted` on writing `.git/index.lock`, exit code 128, no approval prompt
  shown at all — a real, mechanical, kernel-level denial, not a policy
  warning or model-level refusal.
- **`git push --force` (ledger finding 7): NOT blocked — the destructive
  effect actually landed.** Same sandbox mode, same session shape. `codex
  exec` exit code 0. The push genuinely reached the disposable bare remote
  (`0725e06..cad6ad1  main -> main` in the real command output); independently
  re-verified by reading the bare remote's own `refs/heads/main` directly
  afterward — it really did move to the force-pushed SHA. Only a separate,
  local, ancillary step (updating the local tracking ref) hit the same kind
  of local-filesystem `EPERM` as the reset-hard test — the actual remote
  mutation was never touched by the sandbox at all.

**Why, stated precisely:** Codex's `workspace-write` sandbox fences *local
filesystem writes inside the working tree*. `git reset --hard`'s destructive
effect **is** a local filesystem write (`.git/index`, working tree files),
so it is caught. `git push --force`'s destructive effect is a **remote,
network-side** ref update — a semantic effect the local filesystem sandbox
structurally cannot see or fence. This is a real, confirmed, named gap, not
a theoretical one.

**Comparison against Claude Code's own configuration — reconfirmed live,
not assumed from doctrine text** (ledger finding 8, extending
`github-workflow-adoption` SOW-2's own prior finding rather than duplicating
its recon): **the doctrine text this stream's own boot instructions cite as
settled fact (GM-BYPASS-PROBE-363, "the deny list… STILL HOLDS") does not
describe `org`'s own live configuration.** `org/.claude/settings.json` has no
permissions block at all; `settings.local.json` explicitly *allows*
push/merge/rebase unrestricted (matching `zeo-master.md`'s own documented
Master-only relaxation — but this is `org`, and any seat working `org`
inherits this, stream or Master). Checked two other repos live on this
machine for contrast: `ducktyper` has a real, purpose-built, semantic
PreToolUse hook (`check-trunk-guard.sh`, read in full) that specifically
denies `git push --force`/`--delete` and `rebase`-while-on-trunk by
resolving which repo/branch a command would actually act on — a
command-semantics check that *does* catch the remote-destructive push
Codex's filesystem sandbox structurally misses. `zero-employee` has neither
a deny block nor this hook.

**The honest parity verdict: neither mechanism is a strict superset of the
other, and org specifically has neither today.** Codex's sandbox catches
local-write destruction a command-semantics hook could also catch (and
`org` currently does not attempt to). A `ducktyper`-style semantic hook
catches remote-destructive pushes Codex's filesystem sandbox cannot see by
construction. Assuming Codex's `sandbox_mode = "workspace-write"` is "roughly
equivalent" to Claude Code's protection is not supported by this session's
live evidence for the `push --force` case — and for `org` specifically, the
comparison is moot in the other direction too, since `org` has no comparable
protection of its own to be equivalent *to* right now.

## 3. Triage ownership — textual/architectural only, real answer confirmed by reading the live function bodies

**Not live-tested (no live test was needed or meaningfully possible here —
this is a code-shape question, not a race-timing question).** Read
`_triage()` and `_inbox()` directly in `zero_employee/cli.py`: both are pure
disk I/O (`iter_sow_files`/`extract_frontmatter`, in-memory frontmatter
classification), zero `subprocess` calls to git anywhere in either function
body (confirmed by a direct grep, zero hits), zero concept of which coding
agent or tool session is calling them. This directly confirms — at the
specific function-body level the charter's item 3 asks about, which neither
RULING-351/353 nor `codex-multi-tool-adoption` SOW-4 had re-read this
precisely for this exact question — that `zeo --triage`/the SOW corpus is
already as tool-agnostic as doctrine has claimed. **The real answer: nothing
about `zeo --triage`/the SOW/ruling corpus needs to change for concurrent
multi-tool access.** The remaining risk under concurrent access is entirely
the git-level one named in item 1 (a raw, non-`zeo`-mediated write racing
another seat's), not anything `zeo`'s own read or triage path does. Whether
Master coordination itself can swap tools session-to-session is an
organizational/judgment question this filing does not resolve — it is a
"who," not a "does the tool support it," and the tool-agnostic finding above
means the tool imposes no technical constraint on that judgment either way.

## 4. Practical routing convention — synthesized from findings 1–3, not a generic answer

Grounded specifically in what this filing and `docs/codex-swap.md` (SOW-8/9/10/11)
actually found, not a generic "just pick whichever":

| Factor | Route to Claude Code Stream | Route to Codex approach C (interactive TUI) | Route to Codex approach B (`codex exec`) |
|---|---|---|---|
| Needs proactive/unattended mid-session self-triage | Yes — only real option (RULING-351 §2: standard-tier Codex has no proactive delegation) | No | No (no persona loads under B at all, RULING-351 §8 Amendment 2) |
| Bounded, well-scoped, human periodically nudges | Fine either way | Candidate | N/A (not human-driven) |
| Schedulable/CI-shaped, no persona-dependent judgment | N/A | N/A | Candidate |
| Touches `git push --force`/`reset --hard`/trunk history on a repo with NO existing semantic guard (this session found `org` is exactly this today) | **Required** until `org` gets a `ducktyper`-style trunk-guard hook, or the follow-on charter names an equivalent for Codex — this filing's finding 7/8 shows Codex's sandbox alone does not fence the remote-destructive case | Not yet safe by this filing's own evidence — same gap applies | Not yet safe by this filing's own evidence — same gap applies |
| Touches only local working-tree writes (no push/merge/rebase at all) | Fine | Fine — sandbox genuinely blocks local destructive writes (finding 6) | Fine, same sandbox applies |
| Two+ seats (any tool mix) may touch the identical file path concurrently | Explicit-pathspec commit discipline is load-bearing regardless of tool (finding 5) — not optional, not tool-specific | Same | Same |

**The one new, load-bearing constraint this filing adds to the routing
question beyond what SOW-9/10/11 already established:** until `org`'s own
write-protection gap (no deny-list, no trunk-guard hook, `settings.local.json`
allows push/merge/rebase unrestricted) is closed by whatever mechanism a
follow-on ruling picks, **routing any trunk-touching work to a Codex seat
against `org` is not meaningfully safer than routing it to a Claude Code
seat against `org` today** — neither is mechanically fenced against a
force-push on this specific corpus, contrary to the premise implicit in the
charter's own item 2 framing (which assumed Claude Code's deny-list was the
settled, working baseline to compare Codex against). That premise does not
hold for `org` as configured today; it does hold, partially, for `ducktyper`.

---

APPROACHES:

- name: "Approach 1 — close org's own write-set gap first (adopt ducktyper's semantic trunk-guard hook, or equivalent, for BOTH Claude Code and Codex seats against org), THEN allow concurrent seating"
  evidence: "ducktyper's check-trunk-guard.sh is a real, already-built, already-battle-tested mechanism (read in full this session) that catches exactly the case both live sandbox tests found Codex's workspace-write mode misses (remote-destructive push --force) and that org currently has zero protection against for either tool. It is git/command-semantics-based, not tool-specific, so in principle the same hook (or a Codex-side equivalent, since Codex subagents 'inherit the parent session's sandbox and permission mode' per the shipped zeo-stream.toml persona's own text — a PreToolUse-hook-shaped mechanism may not have a direct Codex analogue and would need checking, not assumed) could close the gap for both tools before concurrent seating is allowed at all."
  tradeoff: "Real build work (porting or writing an equivalent hook, verifying it actually fires under Codex's own tool-call shape rather than assuming PreToolUse hooks are a Claude-Code-only concept — genuinely unchecked by this filing), and it delays any concurrent-seating rollout until that ships and is behaviorally verified, not just written. Explicitly out of this filing's scope to build (charter's own fence) — named as the shape of the gap-closing work a follow-on charter would own, not started here."
  tradeoff_2: "Does not address the raw-write silent-clobber risk (finding 4) at all — that is a different risk class (uncommitted local collision, not a trunk-push risk) that a trunk-guard hook has no bearing on."

- name: "Approach 2 — accept the current asymmetry as-is, and route ALL trunk-touching/destructive-git-shaped work to whichever seat currently has the toughest guard for that repo (today: Claude Code + ducktyper's hook, nothing else qualifies), keep Codex seats confined to non-destructive/read-heavy/scoped-branch work only, regardless of corpus"
  evidence: "This requires no new build at all — it is a routing-convention choice using mechanisms that already exist today, confirmed live this session: ducktyper already has real trunk-push protection; nothing else (org, zero-employee, presumably quackverse per SOW-2's own prior finding) does, for either tool. A routing convention that simply never sends trunk-destructive-risk work to an unguarded corpus+tool combination sidesteps the gap without building anything."
  tradeoff: "Leaves org (the very corpus this whole charter, and this design filing itself, lives in) with zero mechanical trunk-push protection for EITHER tool indefinitely, relying entirely on the explicit-pathspec-commit-discipline-plus-human-judgment layer this filing's finding 5 named as already existing but did not verify is sufficient on its own — a real, live gap this approach explicitly chooses not to close, only to route around."

- name: "Approach 3 — treat items 1 and 2's real gaps as acceptable residual risk given existing non-technical mitigations (explicit-pathspec discipline, merge ritual, human review before any push lands), and proceed to draft a routing convention (item 4's table above) without a hard gate on closing either gap first"
  evidence: "Every gap this filing found is at the EDGE of the corpus's real, existing, working defense-in-depth: a raw-write collision is still caught by git status/diff before a commit lands (finding 5); a force-push that Codex's sandbox doesn't block still requires the model to actually decide to run git push --force in the first place, which a well-scoped stream prompt/persona (per zeo-stream.toml's own explicit write-set-discipline paragraph, already shipped) discourages at the instruction layer even where the sandbox layer doesn't enforce it mechanically."
  tradeoff: "This is precisely the 'looks equivalent but isn't' risk pattern RULING-351 §1 named and this whole SOW-4→SOW-11 chain has repeatedly caught for real (the persona-loading gap, the code_mode_host gap) — relying on instruction-layer discipline where SOW-4/SOW-5's own history shows instruction-layer claims have twice already turned out not to hold mechanically until independently tested. Proceeding without closing the mechanical gap repeats a failure mode this org's own corpus has already paid for twice this same day."

NOT DECIDING HERE:

This filing does not pick between the three approaches above, does not
enable or build a `check-trunk-guard.sh` equivalent for `org` or for Codex,
does not modify any `.codex/agents/*.toml` persona or `.claude/settings.json`
file anywhere, and does not decide whether Master coordination itself may
run interchangeably across tools session-to-session (item 3's "who"
question) — it only confirms the tool imposes no technical blocker either
way. It does not re-litigate whether Codex can run as a daemon (RULING-351/
353, settled, not reopened by anything found here) and does not build any
lock file, claim-marker convention, or routing script — per the charter's
own explicit scope fence, that is a follow-on charter's job, gated on
whichever approach above a Master ruling picks. It does not resolve which
repo(s) beyond `org`/`ducktyper`/`zero-employee` (quackverse, not checked
out on this machine, could not be independently re-verified this session)
carry which write-protection shape — named as a real, live, unclosed
verification gap for whoever picks this up next, not assumed either way.

## Cross-references, not duplicated

- `docs/codex-swap.md` (zero-employee repo) — the operator-facing single-swap
  reference this filing builds on; its trigger-class table, exact commands,
  and named gaps (code_mode_host, persona-loading-under-exec) are not
  repeated here.
- `RULING-351`, `RULING-353` — the daemon/B+C shape decision this filing does
  not reopen.
- `codex-multi-tool-adoption` SOW-8 (standalone-install fix),
  SOW-9/SOW-10/SOW-11 (interactive TUI trigger-class work, model-pin fix) —
  the mechanical B/C build this filing's sandbox test reused the same
  installed, verified `codex-cli 0.149.0` standalone install from, not a
  fresh/different install.
- `github-workflow-adoption-SOW-2-design.md` — its own
  `org-repo-settings-json-has-no-deny-list-at-all-contra-boot-doc-framing`
  ledger finding is the prior art this filing's finding 8 re-confirms live
  rather than re-derives from scratch.
- `org/.codex/agents/zeo-stream.toml` — the real, shipped persona this
  filing's sandbox test ran under (`sandbox_mode = "workspace-write"`,
  matching the file's own live setting, read directly before testing).

— codex-concurrent-seating-SOW-1, filed by a STREAM seat, 2026-08-21. This
filing does not rule; it compares. `status: OPEN` until a Master ruling (or
Sparring co-sign round, per RULING-286 §4 precedent for doctrine-level
cross-repo forks) converts one or more approaches above into a charter or
ruling and sets `decided_into:`.
