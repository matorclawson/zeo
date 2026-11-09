---
sow: zeocore
n: 31
rev: f
supersedes: ZEOCORE-SOW-30-pypi-promotion-under-ruling-471.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-12
updated: 2026-10-15
requested_by: "the operator, 2026-10-12 about 12:12 UTC: 'we need to improve for all our products the agentic experience, as this is a massive productivity gain, save us tokens and time'; the Architect, msg-architect-20261012T121919Z-3dfb8f: audit your product against the ten rules, file it as a SOW, and send its record_ref by 16:00 UTC"
cites: "STANDARD-agentic-experience-v1-2026-10-12.md (org 36cd21b9, projects/zero-employee/design); zeroemployeeorg/zeocore main at fe6d8629acd92dbed32a126b0a1a24aceffe1b2a (0.15.2)"
status: FINDING
lifecycle: ACTIVE
issue_first: true
restaufwand: 4   # (1) the council takes the first PR (rules 4, 9 and 2); (2) one small PR each for rules 5, 6, 7 and 1; (3) rule 10's committed hook; (4) an agent with no context does the main job from AGENTS.md and help --json alone
next_three_acts: ["open the first agentic-experience PR from the fork: zeocore help --json, a schema field on every answer, and AGENTS.md", "send it to zeocouncil after #115 and the HubSpot reply_to PR, one PR at a time", "then one PR per remaining gap, in the order of §3"]
done_when: "an agent with no prior context installs zeocore, learns its commands from AGENTS.md and zeocore help --json, and does its main jobs (validate a contract, digest a request, invoke a Broker operation and wait for its outcome) end to end, with no source reading and no human at a prompt"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow31-agentic
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow31-agentic-audit
last_host: matormini
last_head_sow_repo: 7daa7a61e
last_head_work_repo: 3e9bf6ec97dd5d752d63023adcfc3ad98f5580af
open_questions:
  - id: zeocore#31#product-surface
    q: "what counts as zeocore's 'product' for the standard: the installed zeocore command (the agent-facing surface, audited here as primary), zeo-capability (the runtime host), the developer make targets, or all three. This audit grades the zeocore command first and notes the others"
    status: OPEN
---

# ZEOCORE-SOW-31: zeocore against the agentic experience standard v1

**What zeocore is, for this audit.** A Python library and two installed commands. The audit grades the `zeocore` command first, because that is what an agent drives: JSON on stdin, JSON lines on stdout. It also notes `zeo-capability`, the runtime host, and the `make` gate a contributing agent uses. All evidence is read at zeocore `main` `fe6d8629` (0.15.2).

## 1. The audit

| # | Rule | Grade | Evidence |
|---|---|---|---|
| 1 | No prompts by default | **partly** | The `zeocore` command never prompts: it reads one JSON document from stdin (`cli/__main__.py`, `run`). The environments runner prompts only for a missing secret, and refuses without a terminal (`integrations/environments/__main__.py:94-100`), which the rule allows. But `python -m zeo_core.integrations.revolut.local` calls `getpass("URL Revolut redirected to: ")` (`revolut/local/__main__.py:49`). That is a human OAuth step, neither declared as a human checkpoint nor guarded for a terminal. |
| 2 | Machine-readable output | **partly** | The `zeocore` command's stdout is JSON lines only (`docs/reference/cli.md`, "stdout is JSON lines and nothing else"), and `zeo-capability` has `--json` (`adapters/runtime_host/__main__.py:67`). But no answer names a versioned schema: there is no `"schema": "zeocore.<thing>/v1"`. Only `zeocore version` reports `cli_protocol: "1"`. `make` targets and the release tools print text only. |
| 3 | Stable exit codes | **partly** | One documented family: 0, 2, 10, 11, 12, 13, 20, and 1 for internal (`cli/__main__.py` docstring; `docs/reference/cli.md:136`). But it isn't listed in a `help --json`, which doesn't exist (rule 4). |
| 4 | A machine catalogue | **missing** | There is no `zeocore help`. `zeocore` with no arguments answers `{"outcome": "invalid_request", "message": "commands: artifact, connections, …"}` with exit 2: names only, with no flags, exit codes or output schemas. `zeocore schema list` covers the data contracts, not the commands. |
| 5 | Wait, don't poll | **partly** | `zeocore invoke --wait-approval SECONDS` blocks through a person's approval (`cli/client.py:376`; `docs/reference/cli.md`, "Invoking"). But an answer still in flight, or ZEOconnect unavailable, returns exit 11 with `retry: same_request` (`cli/client.py:210`, `:461`), so the agent polls. `zeocore release pypi reconcile` is likewise polled until `published`. |
| 6 | Doctor with next steps | **partly** | `make doctor` (`tools/doctor.sh`) checks a development machine and prints a FIX beside each finding. The installed `zeocore` command has no `doctor`. Pairing, the Keychain session store, `ZEOCONNECT_URL` and the extras a command needs are discovered only by failing: exit 12 `not_paired`; `extra_missing` for `release`. |
| 7 | Errors say what to do | **partly** | Answers carry `outcome` and `message`, and refusals carry `retry` (`same_request`, `new_occurrence` or `none`) (`cli/client.py:186-215`). Broker refusals say what has to change (contract 1.4.0 §9). But many messages name the failure and not the next command (`this profile is not paired; run zeocore login` is the exception). An internal error is `{"outcome": "internal"}` with no next step. The gate's failure is make's `*** [test] Error 1`. |
| 8 | Idempotent and resumable | **meets** | `invoke`'s `request_key` is derived from the connection, operation, canonical arguments and `--occurrence`, so a repeat replays the stored outcome and is never a second act (`docs/reference/cli.md`, "Invoking"). The release and signing journals resume or refuse (`release/signing`, `cli/release.py` `_journaled`). The release-on-merge re-run reuses its tag and skips existing files (`.github/workflows/release-on-merge.yml`, `publish.yml`). |
| 9 | `AGENTS.md` at the root | **missing** | `ls AGENTS.md` finds no file. `CLAUDE.md` is only the governance import for seats. `README.md` and `GET-STARTED.md` are written for people. |
| 10 | One gate | **partly** | `make verify` is the whole gate: format, lint, strict mypy, import contracts, hygiene, secrets, plugin boundary, and tests with 90 % coverage (`Makefile`, `verify`). But the pre-push hook that runs it is installed per machine in `.git/hooks/pre-push` by zeo, not committed in the repository. A fresh clone has no hook. |

**Summary:** 1 meets, 7 partly, 2 missing. The gaps that cost an agent the most are 4 and 9 (an agent can't learn the tool without reading source), then 2 (it can't validate what it parses) and 5 (it spends tokens polling).

## 2. Human checkpoints, declared

These are deliberate, and stay:
- **A person's approval of an effect.** It happens in ZEOconnect's browser, and an agent waits for it with `--wait-approval`.
- **A secret typed by a person,** in the environments runner, only on a terminal.

To close or declare: Revolut local enrollment's redirect-URL prompt. Either it takes the URL as an argument or on stdin, or it is declared as a terminal-only human checkpoint and refuses without a terminal. That goes in the rule 1 PR.

## 3. Plan: one PR at a time, each through zeocouncil

1. **First PR, rules 4, 9 and 2:**
   - `zeocore help --json`: every command, its flags, its stdin schema, its exit codes and its output schema, generated from the same table `run` dispatches on, so it can't drift. Plain `zeocore help` prints the same as text.
   - `AGENTS.md` at the root: what zeocore does, the five commands that matter, `make verify`, and what an agent must never do. That last part covers the operator's own acts, a seat's credentials, and not pushing to gold.
   - Every answer carries `"schema": "zeocore.<command>/v1"`.
2. **Rule 5:** a `--wait SECONDS` on `invoke`, covering in-flight and unavailable answers as well as approval, and a `zeocore release pypi wait` for reconcile, returning the outcome's own exit code.
3. **Rule 6:** `zeocore doctor`, with JSON: the session store, pairing, `ZEOCONNECT_URL`, the extras each command needs, and the Python floor. Each failing check names the exact next command.
4. **Rule 7:** every refusal message ends with the next action, and an internal error names the command to report and how to rerun it with diagnostics on stderr.
5. **Rule 1:** Revolut enrollment takes the redirect URL without a prompt, or declares the checkpoint (§2).
6. **Rule 10:** commit the pre-push hook in the repository, with `core.hooksPath` set by `make setup`.

Each lands as a patch release on merge, with its `changelog.d` fragment.

## 4. Status

2026-10-12, rev a: audit filed for the Architect by 16:00 UTC. No code has changed yet. The first PR waits behind zeocore #115 (approved, on the hand-merge list) and the HubSpot `reply_to` PR (built on the fork, waiting behind #115), because zeocore keeps one PR open at a time.

2026-10-13, rev b, in place while unmerged: where each gap stands, at zeocore main e912f3e1 (0.19.1).

| Rule | What | State |
|---|---|---|
| 4 and 9 | `zeocore help --json`; `AGENTS.md` | merged: #119 (0.17.0), its lows #120 (0.17.1) |
| 6 | `zeocore doctor` | merged: #122 (0.19.0), after the council's three review rounds |
| 1 | Revolut enrollment: the redirect URL on stdin, the human step declared | merged: #124 (0.19.1) |
| 7 | every refusal ends with a next action; `ZEOCORE_DEBUG=1` for internal errors | open: #123, approved by the council on its merits at fed9a452 |
| 5 | `invoke --wait SECONDS` | built on the fork, `zeocore/agentic-wait-20261012` at 0c773410, not yet a PR |
| 5 | `zeocore release pypi wait` | built on the fork, `zeocore/agentic-pypi-wait-20261013` at de6c5889, stacked on the line above, not yet a PR |
| 10 | the committed pre-push hook, `core.hooksPath` set by `make setup` | built on the fork, `zeocore/agentic-hook-20261013` at 534fcac2, not yet a PR |
| (support) | `ZEO_WORK_DIR`: builds, caches and the venv off the repository volume | built on the fork, `zeocore/work-dir-off-repo-20261012` at cc34d696, not yet a PR |

Since 2026-10-13 about 18:40 UTC the zeocore freeze for the zeomerger 6.1 proof (zeo-rt#359) holds: no approval or merge on any zeocore PR except the proof PR #125 until the proof reports PROVED. The operator has merged by hand meanwhile (#120, #121, #122, #124). So the remaining branches stay on the fork, merged up to date with main, and open as PRs one at a time when the freeze lifts. The last done-when item (an agent with no context doing the main jobs from AGENTS.md and `help --json` alone) is not yet tried.

2026-10-13, rev c, in place while unmerged: the no-context test (done_when's last item) was run, with zeocore at main e912f3e1 (0.19.1 source). An agent with no prior knowledge, given only `AGENTS.md` and `zeocore help --json`, installed it into a new venv and did the local jobs and the Broker walk-through (no live call, no login): it scored the two sources 9 of 10 for the local jobs (schemas, validate, digest, doctor, exit codes) and 5 of 10 for the Broker job, 7 of 10 overall. It needed no source, `docs/` or git history.

What it found:
- **A real bug.** `zeocore validate` with no schema name and an open stdin hangs reading stdin; the usage check must come before the read ("nothing prompts" was false there).
- **Messages that don't say what to do.** `schema nosuch` and `validate nosuch` don't say the name is unknown; `invalid canonical JSON input` gives no reason category.
- **Docs gaps.** How to install from a checkout; that a value failing its schema exits 20, not 2; a valid example; how pairing needs a person; that no command lists operation ids.
- **A design question for the Architect, not fixed.** `zeocore doctor` is "not ready" when only the `github` extra is missing, which only `release` needs, so an agent that never releases can't get exit 0.
- **What held.** The exit-code table matched in both sources; doctor's next-step output was praised; strict JSON and digest canonicalization worked as documented.

The fixes are built on the fork (`zeocore/agentic-polish-20261013`, stacked on #123's branch) and open as a PR after #123 lands.

2026-10-13, rev d, in place while unmerged: the state at zeocore main e912f3e1 (0.19.1) after the no-context test. #124 (rule 1) merged as 0.19.1. Open on gold: #123 (rule 7), approved on its merits by zeocouncil, and #126 (SOW-33, newsletter stage 2), approved on its merits; the proof PR #125 is the single freeze exception. Built on the fork, stacked so each opens as a PR when the previous lands and the zeomerger 6.1 freeze lifts (the order is the dependency order):

| Branch (fork matorclawson/zeocore) | Head | What |
|---|---|---|
| `agentic-wait-20261012` | 0c773410 | rule 5: `invoke --wait SECONDS` |
| `agentic-pypi-wait-20261013` | de6c5889 | rule 5: `release pypi wait` (stacked on the line above) |
| `work-dir-off-repo-20261012` | cc34d696 | `ZEO_WORK_DIR`: builds and caches off the repository volume |
| `agentic-hook-20261013` | 534fcac2 | rule 10: the committed pre-push hook, `core.hooksPath` set by `make setup` |
| `agentic-polish-20261013` | 0530796d | the no-context test's findings: usage checks before any stdin read (the hang), unknown-schema and strict-JSON reasons, `AGENTS.md` gaps (stacked on #123) |
| `agentic-doctor-for-20261013` | 3e8660ab | the Architect's ruling (b): `doctor --for release`; a missing `github` extra is optional by default (stacked on the line above) |
| `tree-digest-no-extra-20261013` | b42fbad8 | `release tree-digest` runs on a plain install, without the `github` extra (stacked on the line above) |
| `revolut-prompt-followup-20261013` | c98b651d | #124's follow-ups: stdin I/O errors, terminal-line check, encoded client ids |
| `newsletter-followup-20261013` | 7f8bdbc7 | #126's last LOW: an RFC 2231 `boundary*` is refused before parsing (stacked on #126) |
| `bundle-signing-followup-20261013` | e2a8b8bc | #121's follow-up (SOW-32): the outer-identifier rule, link tests, intents closed on reconcile |

An install of the 0.19.1 wheel on a host with no checkout was also tried by zeoapp (zeoapp#237): it found the `tree-digest` extra friction (fixed on the line above).

2026-10-14, rev e, in place while unmerged: where the stack stands at zeocore main 816dc8e2 (v0.20.0). Merged since rev d: #123 (rule 7) as 0.20.0. Open on gold and approved on their merits by zeocouncil, with the register verdicts frozen until the zeomerger 6.1 proof is PROVED or UNDONE: #126 (SOW-33, newsletter stage 2) and #128 (the contributors charter, `CONTRIBUTING.md` on the Architect's shared skeleton, head 2725e438); the proof PR #125 is the single freeze exception. rasa-bench's draft #127 (keyless model-operation client) is being maintained by this seat under the charter: three maintainer reviews, and the council finds its receiving contract conformant to draft 7 with lows. New on the fork since rev d:

| Branch (fork matorclawson/zeocore) | Head | What |
|---|---|---|
| `hosted-unreadable-20261014` | e2692653 | an undecodable 2xx body of an effectful hosted call is an unknown outcome: `HostedResponseUnreadableError`, exit 13 (found while answering the council about #127) |
| `hosted-unknown-more-20261014` | 90f3f515 | the same for a schema-invalid effectful 2xx, and for the YouTube relay (the upload pauses and probes, never re-uploads), stacked on the line above |
| `revolut-prompt-followup-20261013` | c98b651d | #124's follow-ups |
| `newsletter-followup-20261013` | 7f8bdbc7 | #126's last LOW (RFC 2231 `boundary*`) |
| `bundle-signing-followup-20261013` | e2a8b8bc | #121's follow-up (SOW-32) |

The earlier stacked branches (the `--wait` pair, `ZEO_WORK_DIR`, the committed hook, the polish, `doctor --for`, `tree-digest` without the extra) are unchanged. Each opens as a PR, one at a time, when the freeze lifts.

2026-10-15, rev f, in place while unmerged: CHECKPOINT at the operator's request (the account runs out of tokens; seats restart on another). The freeze lifted 2026-10-14 03:38Z when mator-merger[bot] merged the proof PR #125 (3e9bf6ec, PROVED). zeocore main is 3e9bf6ec. The Architect then set the merge order (msg-architect-20261014T152651Z-699acd): zeocore keeps its strict up-to-date rule, so the merger merges ONE zeocore PR per main move; after each merge this seat merges main into the next PR (a pure merge, nothing else), verifies, pushes, and sends the council the exact head for a quick carry; the Architect re-signs. Order: #129, #130, #131, #132, #133, then #126, #127, #128. The merger has not merged any of them yet; the Architect said he would tell this seat when the first has.

Done (all opened from the fork, each with `make verify` green and the log head-first in /Volumes/ZeoWork/zeocore/review-bundles/):

| PR | Head | What | Review state |
|---|---|---|---|
| #129 | 76a2d551 | rule 5: `invoke --wait SECONDS` | council APPROVE (round 2, after 1 MEDIUM and 4 LOW fixed); Architect signed and registered |
| #130 | 5b19e398 | `ZEO_WORK_DIR` off-repo builds | council APPROVE (round 2); signed and registered |
| #131 | 0ea4a230 | rule 10: committed pre-push hook | council APPROVE (round 2, 3 LOW for follow-up); signed and registered |
| #132 | 88e13631 | Revolut stdin follow-up | council APPROVE, 1 optional LOW; with the Architect |
| #133 | 5f07273f | bundle-signing follow-up (SOW-32) | council APPROVE, 2 LOW and 3 INFO for follow-up; with the Architect |
| #126 | 34ff40ca | SOW-33 newsletter stage 2 | council APPROVE on merits; signed and registered; behind main |
| #128 | 78ff3e74 | contributors charter, branch form corrected to skeleton v2 | council APPROVE at 08:16; the Architect re-signs (replaces 2725e438); behind main |
| #127 | 82869e7e | rasa-bench model-operation client | council APPROVE; refused by the merge lane on the rasa-bench branch prefix; the Architect resubmits after the A1 install |

Verified HOW: each head is a pure merge of main into the reviewed work (merge-tree identical, no rebase), `make verify` run on that exact head (format, lint, strict mypy, import contracts, hygiene, secrets, plugin boundary, tests with the 90 % floor), the log's first line is `head: <sha>`, and the council re-read the live head each time.

In progress / queued, not yet PRs (branches on the fork, each opens when its dependency merges, one at a time):
- ONE follow-up PR after #129, #130, #131, #132 and #133 merge: #129 nits (a doc sentence on the interrupted outcome in docs/reference/cli.md; "interrupted while waiting" wording on a plain invoke); #130 nits (hash `pwd -P` not `pwd`; a `'` in the checkout path); the Architect's ZEO_WORK_DIR docs line (on matormini every seat sets ZEO_WORK_DIR to ZeoWork in its own environment, zeo-rt's seat template carries it); #131 LOWs (annotated tag sha via `^{commit}`; changelog "has no way past it" wording; only exactly 40 or 64 zeros is a deletion; rewrap CONTRIBUTING.md:32); #132 LOW (re-check the 30 s deadline after an EAGAIN continue, revolut/local/__main__.py:108-112); #133 LOWs and INFO (one shared case-insensitive `ac.zeo` helper in manifest and admission; the two-link chain test as a two-bundle manifest matching "a bundle is a link"; docs/how-to/release-signing.md:135-136 and :96 wording). Do not push to any signed head; these go in a new PR on current main.
- Stacked branches still waiting: `agentic-pypi-wait-20261013` de6c5889 (on #129), `agentic-polish-20261013` 0530796d, `agentic-doctor-for-20261013` 3e8660ab, `tree-digest-no-extra-20261013` b42fbad8 (polish, doctor-for and tree-digest are stacked in that order), `hosted-unreadable-20261014` e2692653 and `hosted-unknown-more-20261014` 90f3f515 (stacked, touch cli/client.py like #129), `newsletter-followup-20261013` 7f8bdbc7 (needs #126).
- The last done_when item stays met by the no-context test of rev c; its findings are in the polish, doctor-for and tree-digest branches.

Next exact step: when the Architect says the first PR (#129) has merged, merge origin/main into `zeocore/work-dir-off-repo-20261012` (#130's head), run `make verify` with the log head-first, push, and send the council the exact head; repeat for #131, #132, #133, then #126, #128. Full detail for a fresh session: projects/zeocore/handover/ZEOCORE-SEAT-HANDOVER-2026-10-15.md.
