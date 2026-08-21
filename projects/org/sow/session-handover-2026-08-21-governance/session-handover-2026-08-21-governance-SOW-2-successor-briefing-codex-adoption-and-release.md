---
sow: session-handover-2026-08-21-governance
project: org
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: multiple — see body, one section per repo touched
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
requested_by: "operator, live in-session 2026-08-21: 'let's prepare a
  handover sow for your successor'"
resolved_by: null
done_when: "N/A — this filing's own job is to exist as the successor's
  entry point, not to close a work item."
restaufwand: 3
next_three_acts:
  - "Item #2 from SOW-1's own handover (land the _resolved_by_cites
     comma-parsing fix) is DONE — landed and shipped this session
     (zero-employee@b873514/c996c04, live in v0.5.0). Do not re-do it."
  - "Item #3 from SOW-1 (prevent_self_review: false on the pypi gate) is
     STILL OPEN — untouched this session, still the operator's/yours to
     decide, not something to change unilaterally."
  - "If the operator wants Codex adoption to continue: the one remaining
     untested item across the whole codex-multi-tool-adoption chain is a
     human at a REAL interactive terminal running `codex` (not `codex
     exec`) and invoking zeo-stream by name — this environment has no
     live terminal to test that path, named honestly as the last open
     gap, not silently assumed to work because everything else did."
ledger:
  - claim: session-shipped-a-full-codex-adoption-chain-plus-a-pypi-release-plus-one-ruling-fix
    state: SHIPPED
    commit: "see per-repo sections below — every commit independently
      re-verified by Master before landing or relaying, not accepted on
      any stream's or the operator's own report alone"
    check: "make verify -> 886 passed in zero-employee at session end
      (up from 878 at the start of this handover chain — 8 new tests
      from the --codex bridge); live PyPI confirmed at 0.5.0 by direct
      curl, not trusted from any report; codex exec confirmed running a
      real zeo --triage . command end-to-end with matching output,
      independently re-run by Master, not trusted from the stream's
      report alone."
    gate: "make verify, re-run through the session; zeo --commit-check on
      every filed SOW/ruling before landing; independent gh run
      view/curl/codex exec re-runs before treating any operator-reported
      or stream-reported state as ground"
---

# SOW-2 — Successor briefing: Codex adoption shipped end-to-end, v0.5.0 released, one prior handover item closed

> This is REV 2 of this session's own handover chain — SOW-1
> (`session-handover-2026-08-21-governance-SOW-1`) was filed earlier the
> same day by a prior boot of this seat, before the work below happened.
> Read SOW-1 first if you haven't (it's short and still has real open
> items, named again in §5 below) — this rev does not repeat its content,
> it continues the story.

## 0 — THE ONE-PARAGRAPH VERSION

Picked up from SOW-1's own handover. Closed SOW-1's item #2
(`_resolved_by_cites` comma-parsing bug) — it landed and shipped, live now.
Ran a full `github-workflow-adoption` investigation end to end: chartered,
a stream produced a `design/` filing (RULING-286's fifth genre) comparing
GitHub branch protection / Issues / Wiki approaches, ruled (**RULING-347**),
sent to Sparring for review, landed 2 amendments by append. Then, on direct
operator instruction, ran a much larger **Codex multi-tool-adoption** chain:
shipped a mechanical `AGENTS.md` bridge (`--codex` flag, mirrors
`--cursor`/`--gemini`), then investigated full behavioral parity for
Master/Stream/Sparring seats on Codex, ruled it (**RULING-351**, Sparring
co-signed with 3 amendments), found and root-caused a real local
environment gap blocking Codex's own shell-exec path, and — after the
operator installed and authorized a real Codex CLI, then fixed the install
method (brew → the official standalone installer) — **behaviorally proved
both remaining gaps closed**, not just designed: `codex exec` running a
real `zeo --triage .` command end-to-end, and a `.codex/agents/zeo-stream.toml`
persona genuinely loading its real content under delegation (verified with
a verbatim-quote canary, not a plausibility check). Then shipped
**v0.5.0** to real PyPI (the `--codex` bridge + the citation-fix + a
template resync), fully following `docs/releasing.md`'s own checklist,
stopping correctly at the `pypi` environment's required-reviewer gate for
operator approval, then independently re-verified the approved publish and
the local clean-machine reinstall against real bytes. **One prior-session
tool bug closed, one clean release shipped and verified live, one large new
capability (Codex) built, tested, and ruled on, with Sparring's independent
review obtained at every doctrine-level decision point.**

## 1 — WHERE EVERY REPO STANDS RIGHT NOW, VERIFY THIS YOURSELF FIRST

Don't trust this table — re-run these yourself as your own first act:

```
zeroemployeeorg/org           main @64215ee, clean (own work), pushed, current with origin
zeroemployeeorg/zero-employee main @13a265a (tag v0.5.0), clean, pushed, current with origin
                               886 tests passing (`make verify`)
zeroemployeeorg/ducktyper     NOT TOUCHED this session — a concurrent peer
                               session landed real work there (RULING-354,
                               SA_Media restructure) while this session ran;
                               that work is not this handover's to describe
zeroemployeeorg/zeocore       equipped with .claude/{agents,settings.json,
                               hooks} this session (it had NONE before —
                               a real gap, found when the operator tried to
                               launch a Master session there and couldn't).
                               A large `projects/zeocore/` untracked tree
                               sits in `org`'s own working copy — that is a
                               DIFFERENT, foreign, concurrent session's
                               in-flight work, not this session's, left
                               untouched per "explicit pathspec only, never
                               sweep in a foreign file."
```

**`org`'s own `git status` will also show a few other untracked files that
are NOT this session's issue**: `dep-lint/DEP-LINT-SOW-04-*`,
`llmals/llmals-hud-SOW-60-*` (both pre-existing orphans, flagged by
Sparring's own RULING-347 cosign, not yet claimed by anyone), and
`sa-media-restructure/SOW-4-*` (the concurrent ducktyper peer session's own
in-flight filing). Left alone, correctly.

Live PyPI, confirmed by direct `curl https://pypi.org/pypi/zero-employee/json`,
not trusted from any workflow-run status or the operator's own report:
**`0.5.0`.**

Local install on this machine, confirmed by a real `uv tool uninstall` +
reinstall + the full documented DoD checklist: also **`0.5.0`**, genuinely
matching.

## 2 — THE FULL RULING/DESIGN LEDGER THIS SESSION (chronological)

| Artifact | What it did | Status |
|---|---|---|
| RULING-344 | Agent-alignment SOW-7's Finding 1 (stale shipped `zeo-stream.md` in ducktyper) was a GHOST — already fixed by `agent-copy-resync SOW-01`, verified by direct diff and by confirming the resync commit is a real ancestor of `origin/main`. Finding 2 (this Master's own in-process Agent-tool dispatch matching RULING-314 §2's untested case) was REAL — `zeo-stream.md` gained a standing self-check instruction. Along the way, found and fixed an unrelated real `sow-lint` gate failure: a `RULING-001..340` number collision between `projects/quackverse/ruling/` and `projects/zeocore/ruling/` — 68 byte-identical duplicate files, leftover from `zeocore`'s founding out of quackverse (RULING-279). Removed the fully-redundant `quackverse/ruling/` dir. | Landed, `org@25e92a3` onward |
| `github-workflow-adoption` chain (SOW-1→SOW-2, RULING-347) | Investigated GitHub-native branch protection / Issues / Wiki adoption. Design filing found 2 real corrections to the charter's own recon (44 real dormant issues, not 0; `zero-employee` has `has_wiki: true`, not false). Ruled: adopt branch protection (with a chartered CI-first prerequisite for `org`/`quackverse`), don't adopt Issues going forward (clean up the dormant backlog instead), don't adopt Wiki. Sparring co-signed with 2 amendments (a corrected `intake/` coverage claim, a per-issue-disposition requirement on the cleanup) — both landed by append. **No follow-on charter written yet for the actual branch-protection build** — this ruling names the direction, does not implement it. | Ruled, Sparring-reviewed, **implementation not yet chartered** |
| `codex-multi-tool-adoption` chain (SOW-1→SOW-8 across two charters, RULING-351/353) | Full chain, see §3 below for the detailed shape — this is the largest single piece of work this session did. | Ruled, Sparring-reviewed, **built AND behaviorally verified**, not just designed |
| `zero-employee` v0.5.0 release (`ZEO-RELEASE-SOW-13`/`SOW-14`) | `--codex` bridge, 3 real bug fixes, 1 template resync. Full `docs/releasing.md` checklist followed, TestPyPI DoD passed, production publish correctly stopped at the operator gate, approved by the operator, independently re-verified live. | Shipped, live on real PyPI, local install confirmed current |
| `zeocore` equip | `zeo equip` had never been run there — no `.claude/` at all, which is why `claude --agent zeo-master` failed for the operator. Ran `zeo equip --diff` first, then for real: `.claude/{settings.json,hooks/check-trunk-guard.sh,agents/{zeo-master,zeo-stream,zeo-sparring}.md}` plus a root `CLAUDE.md`. Diffed the new `zeo-master.md` against canonical — clean, no drift. | Done, unblocks the operator's own `zeocore` Master launch |

## 3 — THE CODEX CHAIN IN DETAIL (the largest piece of work this session)

Operator asked (in stages, across the session): make Codex work smoothly
alongside Claude Code and Cursor; then, more ambitiously, make it fully
behaviorally replicate Claude Code's own Master/Stream/Sparring pattern, so
work can smoothly swap to Codex if Claude Code hits capacity limits.

**Phase 1 (SOW-2, shipped in v0.5.0):** a mechanical `AGENTS.md` bridge —
`zeo bridges/init/scaffold --codex` writes a single `AGENTS.md → CLAUDE.md`
symlink, mirroring `--gemini`'s exact shape. Grounded in Codex's own real
docs (`developers.openai.com/codex/guides/agents-md`), not guessed from
Cursor's shape.

**Phase 2 (SOW-3/4, RULING-351, Sparring co-signed):** investigated full
behavioral parity. Central finding: Codex subagents are
**explicit-request-spawned**, not always-on — no documented mode at any
tier (including Ultra) keeps a session resident and self-dispatching the
way Master does. **Rejected** a direct architectural TOML port as a claim
the evidence doesn't support. **Adopted, together, not as alternatives**:
approach B (`codex exec`/GitHub Action, scheduled/scriptable, no persona
selection) for unattended upkeep, and approach C (human-in-the-loop
`.codex/agents/*.toml` personas) for the actual operator-triggered swap
scenario. Gated any real build on the operator provisioning a Codex
credential first — named as a hard precondition, not a footnote. Sparring's
review caught and fixed a real bug (a phantom `zeo --locate` verb that
doesn't exist, inherited unverified from the charter's own wording into a
roster-binding ruling) and required routing the credential ask to the
operator, which happened live in the same conversation.

**Phase 3 (SOW-5, RULING-353):** operator provisioned the credential
(ChatGPT interactive auth). This Master found a `codex app-server daemon`
surface in the real installed CLI's own `--help` (undocumented in the
public web docs SOW-4 relied on) and — rather than guess whether it changed
the picture — dispatched a stream to investigate it BEHAVIORALLY. Confirmed:
connection/session-multiplexing infrastructure (the shape of `tmux
attach`), not an autonomous dispatcher — does not reopen RULING-351. The
same stream then built and tested B+C for real: `codex exec`'s core
mechanism worked, but actual shell-command execution failed with a
"timed out negotiating with the code-mode host" error — a real, local,
machine-specific gap, root-caused precisely (a companion binary present on
disk but not wired up as a running service). The `.codex/agents/zeo-stream.toml`
persona was built and — this is the single most valuable finding in the
whole chain — **caught, by actually invoking it, silently NOT loading its
real content under `codex exec`**: the parent model fabricated a plausible
but nonexistent `zeo prime` command instead of reading the file's real
`zeo --triage .` instruction. Exactly the "looks equivalent but isn't"
risk this whole chain had been guarding against, caught for real instead
of shipped blind.

**Phase 4 (SOW-7/SOW-8, this session, unfiled-as-ruling since nothing new
was decided, just verified):** operator ran a symlink fix
(`ln -sfn ~/.codex/packages/standalone/...`) — verified it was dangling
(pointed at a path that didn't exist, since Codex was still brew-installed
at the time). Operator then said: uninstall brew, install via the official
standalone installer instead. Master did this directly (uninstall confirmed
no dependents, ran the real installer, confirmed auth survived unchanged).
**Re-ran the exact shell-exec test that had failed twice — it now works
end-to-end**, real subprocess, real output, verified against the actual
`zeo --triage .` target command, not just a synthetic echo. **Also
re-tested the persona-loading gap out of caution — it's ALSO fixed**,
confirmed with a harder verbatim-quote canary probe (not just a
plausible-answer check) that matched the real file's text exactly,
including its own ruling citation.

**What this means, stated as honestly as every finding along the way was:**
Codex has no autonomous always-on daemon mode — that finding is unchanged
and confirmed multiple times independently. What DOES now genuinely work,
proven not assumed: scriptable/scheduled dispatch via `codex exec` running
real `zeo` verbs, and human-in-the-loop sessions where a real
`zeo-stream`-shaped persona genuinely loads. **The one thing left
completely untested across this entire chain**: a human at a real
interactive Codex TUI session (not `codex exec`) actually invoking
`zeo-stream` by name — this environment has never had a live terminal to
try that path. Named honestly, not silently assumed to work because
everything else did.

## 4 — PATTERNS WORTH KNOWING, NOT JUST THE INSTANCES

**Verify before ruling, verify again before relaying — this was tested
hard this session and held.** Concrete instances: caught my own commit
staging mistakes twice mid-session (an empty no-op commit from a bad
`git add` sequence, later cleaned up by a correctly-staged follow-up) rather
than assume `git commit` succeeded because the shell returned 0. Verified
a stream's "335 files deleted" panic before restoring them — turned out to
be a real, unresolved `RULING-001..340` number collision between two
projects, not accidental data loss, and restoring first would have been
the WRONG act (it re-introduced a real corpus-wide gate failure); the
correct fix was a mechanical dedup once the real cause was understood, not
the first plausible-looking recovery action. Independently re-ran `gh run
view`/`curl pypi.org`/`codex exec` myself before relaying ANY stream's or
the operator's own report as settled fact, multiple times across this
session — caught nothing wrong in the end, but the discipline held every
single time it was applied, not just when convenient.

**Sparring review, obtained proactively, not just when asked.** Every
design-genre decision this session (`github-workflow-adoption`,
`codex-multi-tool-adoption`'s parity ruling) went through a real
`MASTER-TO-SPARRING` round before being treated as settled, per RULING-286
§4's own standard. Sparring caught real, load-bearing issues both times —
not rubber-stamping. This is worth keeping up, not treating as a one-time
formality now that the pattern exists.

## 5 — CARRIED FORWARD FROM SOW-1, STILL OPEN

- **`prevent_self_review: false` on the `pypi` GitHub Environment**
  (SOW-1 §5). Still untouched. A real tightening decision, still the
  operator's/yours to make.
- **The eleven ducktyper-scope NEEDS MASTER items SOW-1 named** — check
  `zeo --triage .` fresh, this list will have changed (a concurrent
  ducktyper peer session was actively landing real work, RULING-354,
  while this session ran).
- **The Sparring-per-project org-scope-cosign sub-question** (SOW-1 §7) —
  not touched this session, still open if it comes up.

## 6 — NEW ITEMS THIS SESSION LEAVES OPEN

- **`github-workflow-adoption`'s branch-protection direction is ruled but
  not chartered.** RULING-347 says adopt it, with a CI-first prerequisite
  for `org`/`quackverse` — nobody has written the actual implementation
  charter yet.
- **The Codex chain's one untested path**: a human at a real interactive
  terminal, per §3's Phase 4 close.
- **Two small flagged-not-fixed items from Sparring's RULING-347 cosign**:
  the dormant-issue cleanup needs per-issue disposition (not a blanket
  close), and `ducktyper#60`/`#61` specifically need a look before closing.

## 7 — HOW TO VERIFY THIS HANDOVER RATHER THAN TRUST IT

Per §4's own discipline, applied to this document: don't take this SOW's
word for anything load-bearing. `zeo --triage .` in `org` for the current
open-question list (will differ from anything written above by the time
you read it). `curl https://pypi.org/pypi/zero-employee/json` for the real
live version. `ruling/RULING-347`, `RULING-351`, `RULING-353` for the
Codex/GitHub-workflow reasoning in full, not this summary. `git log
--oneline` in `org` and `zero-employee` for the exact commit sequence.

## Channel audit

All rulings, releases, and decisions this session made are filed in the
corpus, cited above by artifact — none exist only in chat. This handover
itself is the final filing, continuing SOW-1's own chain rather than
starting a competing one.

— GOVERNANCE Master, 2026-08-21
