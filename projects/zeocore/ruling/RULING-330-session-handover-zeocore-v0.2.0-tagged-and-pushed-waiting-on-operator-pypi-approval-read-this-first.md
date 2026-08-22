---
ruling: "330"
title: "Session handover: zeocore v0.2.0 is tagged, pushed, verify+build both green on real CI, and is now paused at the pypi GitHub environment's required-reviewer gate -- waiting on the operator (rodriveracom) to approve the pending deployment, not on anything a successor session can or should do instead. RULING-323 (read in full, three amendments) is the substantive record of everything that shipped this session; this ruling is the orientation artifact for whoever picks up next."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator-requested session continuation -- the operator ended this session and asked for a handover SOW/ruling plus everything needed for a successor to continue, following this corpus's own standing convention for session-end handovers (RULING-268 et al.)"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [zeocore-mcp-server, zeocore-legibility-fixes, zeocore-anthropic-client-fix, zeocore-notion-integration, zeocore-jupytext-integration, zeocore-database-research, zeocore-ffmpeg-integration]
genre: ruling
conformance: "the next session's first act reads this ruling in full, then RULING-323 in full (all three amendments), before touching zeocore or the pending release"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-330 — session handover: zeocore v0.2.0 is one operator click from being live, READ THIS FIRST

## 0 — do not trust a single number in this file without re-checking it yourself

Every fact below was true at write time (2026-08-20, this session's final act). Re-verify the
live ones — PyPI's actual index, the GitHub Actions run's actual job status, `origin/main`'s
actual tip — before acting on anything here. The commands to re-check each are given inline.

## 1 — THE ONE THING THAT MATTERS: A PENDING RELEASE IS WAITING ON THE OPERATOR, NOT A SUCCESSOR SESSION

`zeocore` tag `v0.2.0` was cut and pushed this session, pointing at commit `3336adeb` on
`origin/main`. The `Publish` GitHub Actions workflow it triggered (run **32371440558**,
https://github.com/zeroemployeeorg/zeocore/actions/runs/32371440558) has:

- `verify before publish`: **completed / success** (full doctrine gate, real CI, clean)
- `build sdist + wheel`: **completed / success** (artifacts uploaded, `dist/zeocore-0.2.0-*`)
- `publish to PyPI (trusted publishing)`: **waiting / null** — paused on the `pypi` GitHub
  environment's `required_reviewers` protection rule, reviewer = **rodriveracom** (the
  operator, confirmed via `gh api repos/zeroemployeeorg/zeocore/environments/pypi`). This is a
  deliberate, credentialed gate — not a bug, not something CI or any agent can push through.
- `publish to TestPyPI`: completed / skipped (correct — this run was a tag push, not a
  `workflow_dispatch` requesting testpypi).

**Re-check before acting:**
```
gh api repos/zeroemployeeorg/zeocore/actions/runs/32371440558/jobs \
  --jq '.jobs[] | "\(.name): \(.status)/\(.conclusion)"'
curl -s https://pypi.org/pypi/zeocore/json | python3 -c \
  "import json,sys; print(json.load(sys.stdin)['info']['version'])"
```
If PyPI's `info.version` already reads `0.2.0`, **the operator has approved it and the release
is done** — nothing left to do on this front except the verification in §4. If the run shows
`publish to PyPI` still `waiting`, it is still waiting on the operator's approval at the URL
above. **A successor session cannot approve this deployment and should not try to route around
it** (re-triggering the workflow, publishing manually with a token, etc. — all of that would be
building an end-run around a gate the operator put there on purpose).

## 2 — EVERYTHING ELSE THAT SHIPPED THIS SESSION (the substance lives in RULING-323, read it)

RULING-323 (`ruling/RULING-323-...md`, three amendments, all dated 2026-08-20) is the complete,
independently-verified record of this session's actual work on zeocore:

- **Seven parallel build/research streams** (original filing): MCP server (dual-angle, one
  mechanism — any `BaseZeoTool` becomes MCP-callable for free), Anthropic client currency
  (request-side tool-use, prompt caching), six agent-legibility fixes, real read+write Notion
  integration, script↔notebook jupytext integration, an ffmpeg-zeo wrapper, and a decisive
  database-scope verdict (drop BigQuery, hold Supabase, SQLite not urgent — **not built**).
- **Amendment A**: the order-dependent logging test defect named in the original filing was
  root-caused (an `lru_cache` filesystem-service singleton leaking a stale cwd across tests) and
  FIXED — not papered over. The Python floor was bumped `>=3.10` → `>=3.13` per operator
  directive (3.10: security-only since Oct 2023, full EOL Oct 2026, independently verified
  against a real source). A CI-breaking gap this seat found itself (`make install-all` missing
  the `mcp`/`mcp-dev` extras) was fixed directly, same day. Docs and two tutorials landed.
- **Amendment B** (if present — check the file; this handover was written assuming it may not
  yet exist depending on exact session-end timing) or the tail of Amendment A: this release
  (v0.2.0) itself — version bump, CHANGELOG finalized, RELEASE_NOTES.md added, three hardcoded
  `"0.1.0"` version-string call sites in `adapters/mcp/server.py` and `adapters/http/app.py`
  fixed to source from `zeo_core.__version__` instead (so this exact drift can't recur next
  release), tag cut and pushed.

**One known, real, un-fixed gap, named in the docs themselves** (GET-STARTED.md, llms.txt): the
Anthropic client's tool-use support is request-only — `LLMResult.tool_calls` is a real field but
`clients/anthropic.py`'s response parsing never populates it from Anthropic's actual `tool_use`
response blocks. A caller can send tool definitions through zeocore's LLM integration but cannot
receive a tool call back through the same path. Not a blocker on anything shipped; a real,
scoped follow-up whenever anyone wants it.

**One open decision, not yet made by the operator**: 6 of 9 surveyed consumer
repos/apps (`zeocore-examples` ×3 variants, `quackresearch`, `quackvideo`, `quackdistro`)
declare a Python floor below 3.13 and will not resolve against `zeocore>=0.2.0`. Reported, not
fixed, not decided. `quackdistro` and `quackslides` migrations are explicitly the operator's own
separate streams per their own direction this session — do not charter work against them without
being asked.

## 3 — REPO STATE AT HANDOVER (verify fresh, this will have moved)

Both repos were clean and fully pushed at session end:

- `zeocore`: `origin/main` at `3336adeb` ("release: bump version to 0.2.0..."), tag `v0.2.0`
  pushed pointing at the same commit. No open worktrees, no uncommitted changes (`uv.lock`
  untracked is a standing, pre-existing condition across this entire session, not new — leave
  it as-is unless a future session has a specific reason to address it).
- `org`: `origin/main` was at `1757922` (this seat's last commit, RULING-323 Amendment A) at
  last touch, but had already moved to `9aeafe1` (a different, unrelated stream's work —
  `chiptune-real-fixes-2026-08-20`) by the time this handover was written. That commit is not
  this seat's concern; a successor should simply `git fetch` and read the real current tip.
- No live background agents remained from this session (all spawned streams completed and were
  merged by this seat directly).

## 4 — WHAT A SUCCESSOR SHOULD ACTUALLY DO, IN ORDER

1. Re-run the two commands in §1. If PyPI shows `0.2.0`, the release is live — do the sanity
   check below, then move on to whatever the operator asks next.
   ```
   pip index versions zeocore   # or: pip install zeocore==0.2.0 --dry-run
   ```
   Confirm the installed/resolved version is genuinely `0.2.0`, and that
   `pip install "zeocore[mcp,notion,jupytext,ffmpeg]"` resolves without error on a fresh 3.13
   environment — this seat verified the build artifact's metadata directly but did NOT verify
   a real `pip install zeocore` from the live index (that only became possible once
   published, i.e. after this session ended).
2. If PyPI still shows `0.1.0` and the workflow is still `waiting`, do nothing to force it.
   Surface the pending approval link to the operator if they haven't seen it:
   https://github.com/zeroemployeeorg/zeocore/actions/runs/32371440558
3. Only after the release question is resolved one way or the other: pick up the two open items
   named in §2 (the six-app Python-floor compat break, the Anthropic tool-use response-parsing
   gap) if and when the operator asks for them. Neither is chartered yet.
4. Per this corpus's own MASTER doctrine: spawn `zeo-stream` seats for any further zeocore work
   rather than editing zeocore source directly in a Master session — this session made a
   deliberate, narrow exception for two small, urgent, already-fully-understood fixes (the
   `install-all` extras gap and the three version-string call sites), each verified against
   real CI/real gates before landing, not as a general practice to continue by default.

## 5 — WHAT THIS RULING DOES NOT DO

- Does not approve, force, or attempt to route around the pending PyPI deployment gate.
- Does not re-litigate or restate RULING-323's substantive findings — read that ruling for the
  actual technical record; this one is navigation, not evidence.
- Does not charter new work. The two open items in §2 are named, not assigned.
- Does not claim the `org` repo's `9aeafe1` tip commit is this seat's work or responsibility —
  named only so a successor isn't confused about why `origin/main` moved past this seat's own
  last commit.

- MASTER (quackverse), 2026-08-20
