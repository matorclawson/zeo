---
sow: zeocreator
n: 22
rev: c
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-12
updated: 2026-10-12
requested_by: "operator, 2026-10-12 about 12:12 UTC, relayed by the Architect (msg-architect-20261012T121920Z-12955c): make every product agent-first; audit against the agentic experience standard v1, SOW record_ref by 16:00 UTC"
cites: "STANDARD-agentic-experience-v1-2026-10-12 (rodriveracom/org-zeroemployeeorg@36cd21b9:projects/zero-employee/design/); ZEOCREATOR-SOW-21 rev f"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 4   # (1) AX PR 1: help --json and schema ids, (2) doctor next steps and actionable errors, (3) AGENTS.md as the agent's first page, (4) a committed pre-push hook
next_three_acts: ["send the Architect this record_ref", "open AX PR 1 to zeocouncil after the renderer PR", "then one small PR per remaining gap"]
done_when: "an agent with no prior context does zeocreator's main job end to end using only AGENTS.md, zeo-creator help --json and its commands"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: e6e63197
last_head_work_repo: 4a49ac50
role: "producer for pypi:zeocreator"
ledger:
  - claim: agentic-experience-audit
    state: FINDING
    commit: zeocreator@4a49ac50
    check: "on main 4a49ac5: zeo-creator help --json -> {ok:false,outcome:invalid_request} exit 2; zeo-creator doctor -> JSON with checks, no next field, exit 0; contracts export run twice into one dir -> exit 0 both; ls AGENTS.md (12 lines), no .githooks or hooksPath; grep prompt/confirm in src/zeo_creator/cli.py -> none"
---

# ZEOCREATOR-SOW-22: the agentic experience audit, against standard v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-13 (rev c: PR #29 merged, #30 open, rubric PR 1 built) · **Status:** `DESIGN`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-22 rev c` · **Role:** producer (`pypi:zeocreator`) · **DoD:** an agent with no prior context does zeocreator's main job end to end, using only AGENTS.md, `help --json` and its commands.

## 1. What the product's main job is, for an agent
- **zeocreator is a library of 29 pure capabilities plus contracts,** and the CLI is discovery and diagnostics.
- **An agent's end-to-end job:**
  1. check the install (`doctor`);
  2. discover the capabilities and contracts;
  3. get a schema;
  4. invoke a capability on a request;
  5. read a typed result.
- **Steps 1 to 3 are CLI commands today. Step 4 is not.** ADR 0002 deliberately gives Creator no invoke CLI: a runner, or the shared Runtime host, invokes it, or Python calls `invoke_sync` on the registry.
- **So "done" needs either** AGENTS.md documenting that Python path exactly, **or** a pure offline `zeo-creator invoke <capability-id>` (JSON on stdin, result on stdout, no effects). The second reverses ADR 0002's "no invoke CLI", so it's a question for the Architect (§4), not a gap I'll close unasked.

## 2. The audit (main `4a49ac5`)
| # | Rule | State | Evidence |
|---|---|---|---|
| 1 | No prompts | **meets** | No prompt or confirm in `src/zeo_creator/cli.py`; every option is a flag; no TTY reads |
| 2 | `--json`, versioned schema | **partly** | Since #21 every command prints one JSON result line with `ok` (cli_protocol 1), but there's no `"schema": "zeocreator.<thing>/v1"` id. `--json` is accepted as a no-op. JSON is the default, not human text: this follows cli_protocol 1 by the Architect's ruling (`ans_e91b1e5b88186ff4`). |
| 3 | Stable exit codes | **partly** | 0, 1, 2 and 20 are fixed (`cli.py:31-38`, `docs/reference/cli.md` "Operating protocol"), but not listed in a machine catalogue |
| 4 | `help --json` catalogue | **missing** | `zeo-creator help --json` gives `{"ok": false, "outcome": "invalid_request"}`, exit 2. Only human `--help` exists. |
| 5 | Wait, don't poll | **meets (n/a)** | No long-running or background work: every command is pure and returns in seconds. No job, so no wait. |
| 6 | Doctor with next steps | **partly** | `doctor` checks Python, the exact zeocore, 29 manifests and 29 projections (`cli.py:131-152`), exit 20 on failure. There's no `next` per failing check, e.g. "uv pip install 'zeocore[runtime-host]==0.15.0'". |
| 7 | Errors say what to do | **partly** | Usage errors answer `{"ok": false, "outcome": "invalid_request"}` with no reason or next action, and an unknown contract gives `"message": "unknown contract"` only. Fixable without echoing input, e.g. `"next": "zeo-creator contracts list"`. Internal errors stay detail-free by protocol. |
| 8 | Idempotent | **meets** | Every command is read-only, except `contracts export`, which rewrites the same files deterministically (run twice into one directory, exit 0 both times) |
| 9 | AGENTS.md | **partly** | AGENTS.md exists, but it's 12 lines of contributor rules. It has no "what it does", no five commands, no Python invoke path, and its "Do not publish, push ... without an explicit operator decision" predates the 2026-10-12 fork workflow. |
| 10 | One gate | **partly** | `make verify` is the whole gate (release-check, check, digest vectors, dist-check: `Makefile:93,108`). There's no committed pre-push hook (no `.githooks`, no `core.hooksPath`). Race tests: n/a, since nothing is concurrent. |

## 3. Plan: one PR at a time, to zeocouncil, after today's renderer PR
1. **AX PR 1** (rules 4, 2 and 3; the biggest token cost): `zeo-creator help --json`, one JSON catalogue of every command, flag, exit code and output schema id. Every result gains `"schema": "zeocreator.<thing>/v1"`. The exit codes are listed in the catalogue.
2. **AX PR 2** (rules 6 and 7): `doctor` gives a `next` per failing check; `invalid_request` carries a `reason` and a `next`, never the input.
3. **AX PR 3** (rule 9): AGENTS.md becomes the agent's first page: what it does, the five commands, the Python invoke path (or `invoke`, if §4 rules so), `make verify`, the never-dos, and the fork workflow.
4. **AX PR 4** (rule 10): a committed `.githooks/pre-push` running `make verify`, enabled by `make setup`.

## 4. Question for the Architect
Should zeocreator get a pure offline `zeo-creator invoke <capability-id>`, with JSON on stdin and the CapabilityResult on stdout, all capabilities being read or pure? That reverses ADR 0002's "no invoke CLI". Without it, step 4 of the main job stays a documented Python call.

## 5. Task register (additions)
| # | Task | State | Waiting on |
|---|---|---|---|
| T27 | AX PR 1: help --json, schema ids, exit codes in the catalogue | **PR #29** open (`dab85bea`, diff `a1de59d8`, green 403 + 34); REVIEW sent to zeocouncil | zeocouncil (its session is restarting); zeomerger |
| T31 | zeocore releases on every merge (0.15.3 is out; the library is unchanged since 0.15.2) | noted | ADR 0003's bounded range becomes worth deciding, since an exact pin now churns per merge |
| T28 | AX PR 2: doctor next, actionable errors | built at local `a9992b0` (stacked on #29). `doctor` gives a `next` per failing check, and `invalid_request` gives a fixed `reason` and `next`, never input. | #29 merged |
| T33b | Builds off the checkout (the operator's ZeoWork rule) | built at local `ee76f34`: `DIST_DIR` and `SITE_DIR`, plus `scripts/build_paths.py` (`ZEOCREATOR_DIST_DIR`), with defaults unchanged. With `env.sh`, `make verify` leaves the checkout clean. Plus `e92ce0d`, the council's EmailLink-level backslash test. The gate passes (407 + 34). | AX PR 2 merged |
| T29 | AX PR 3: AGENTS.md | planned | T28; §4 |
| T30 | AX PR 4: pre-push hook | planned | T29 |

## 6. Rev c: 2026-10-13
- **#29 merged** (`8636a94`). **#30 open** (`b6692c88`: doctor and error next steps, plus #29's review notes), with zeocouncil. It's a new branch name (`ax-next-steps-v2-20261013`) because the rebase would have needed a force-push, which the repo's hook blocks.
- **Rubric PR 1 is built** (the Architect, `ans_38c15a07b8d422ce`: start now, open the PR once the combined note is accepted, deadline 2026-10-14 12:00 UTC). It's at `0e6eb051` on `zeocreator/rubric-pr1-20261013`, pushed to the fork. `make verify` exits 0 (429 + 34).
  - **Contracts** (`contracts/rubric.py`): `ReviewRubric` (scored and must_pass criteria with integer points, floor and weight; languages; aggregate floor under one rounding; `base_rubric_ref`; declared weight changes), `RubricScorecard` (scored or unknown scores, typed evidence, a human re-scoring by `overrides_ref`), and `RubricEvaluation`.
  - **Engine** (`services/rubric.py`) and **`creator.evaluate_rubric@1.0.0`**: pure and fail-closed. Floors and must-pass rules are checked on raw points; weights only move the exact total.
  - **The seven base refusals** each have a failing test, plus the heavy-weight test, the missing-input cases, the producer-backed-criterion rule and the human-failure-stands rule.
  - **Counts:** 29 to 30 capabilities (doctor keys `thirty_*`, the registry, the installed-wheel smoke test). No released schema or digest changed. Three new contract schemas are added.
  - **Left alone:** the user-guide mentions of 29 describe the published 0.5.4 and change at release prep.
- **Not built, by plan:** `NormalizedDocument` (PR 1b) and `validate_delivery` taking evaluations (PR 2).

## 7. Task register (additions)
| # | Task | State | Waiting on |
|---|---|---|---|
| T19 | Rubric PR 1 | built, `0e6eb051`, green | the combined note's acceptance (deadline 2026-10-14 12:00 UTC); then open the PR |
| T28 | AX PR 2 | PR #30 open | zeocouncil, zeomerger |
| T33b | Build-dirs PR | built `9825a94` | #30 merged |

## 8. AX PR 3 (rule 9), built 2026-10-13
- `AGENTS.md` is now an agent's first page: what the library does, the five commands that matter, the main job end to end as a **runnable** snippet (there's deliberately no invoke command, ADR 0002; I ran the snippet and the commands before writing them down), how to verify, what never to do and how work lands. It's neutral for a public repository: no internal paths, seat names or channels.
- Built at local `ax-agents-md-20261013` (stacked after #30 and the build-dirs and #30-notes commits; `make verify` exits 0, 416 + 34). It opens after #30 merges, then the build-dirs PR, in that order.
- **Rule 10 remains** (a committed pre-push hook).
| T29 | AX PR 3: AGENTS.md | built, green | #30, then the build-dirs PR merged |

## 9. AX PR 4 (rule 10), built 2026-10-13
- A committed `.githooks/pre-push` runs `make verify` before any push that creates or updates a branch. A push that only deletes branches isn't gated. `make setup` enables it with `core.hooksPath`, and AGENTS.md says so.
- It's tested with a stand-in `make` (it runs the gate, a failing gate blocks the push, a deletion isn't gated, setup enables it), so the test never runs the real gate. Race tests are not applicable: nothing here is concurrent.
- Built at local `ax-pre-push-20261013` (`make verify` exits 0, 421 + 34), stacked after AGENTS.md. **All ten rules now have a PR built or merged**; the remaining step is landing them one at a time.
- Landing order, one PR at a time: #30 (open, approved) -> build-dirs -> AGENTS.md -> pre-push hook -> rubric PR 1 (also waits on the combined note).
| T30 | AX PR 4: pre-push hook | built, green | #30, build-dirs and AGENTS.md merged |
