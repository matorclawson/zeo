---
sow: llmals-shared-episode-world-bubble-contract
n: 45
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: ESCALATION
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring work queue msg_5879c232-2a51-4707-9795-99ba0de71b22 items 1 and 2"
branch: master/ducktyper-p1-window-and-incidents-20260831
last_head_sow_repo: 0655af4ff1e48e4a2801b253dd11097a15ebef23
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "P1 item 1 requires the production Remotion browser, absent because the mandated scriptless hydration skipped its download. Obtaining it is an install act this seat will not self-authorize. Separately, the canonical checkout holds a 491-file staged index, filed here as an incident under the decided touch-nothing policy."
next_three_acts: ["Sparring rules on the Remotion browser prerequisite", "Sparring or operator disposes the canonical-checkout staged index", "on clearance, spawn the P1 packet stream against SOW-44 scope plus the structural-literals ruling"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-44-d5p1-scope-binding-resting-successor-2026-08-31.md
sow_worktree: /private/tmp/org-master-ducktyper-p1-20260831
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-successor-20260831
---

# SOW-45 — P1 window opened; prerequisite block; core.bare incident

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** BLOCKED

Executes items 1 and 2 of Sparring work queue
`msg_5879c232-2a51-4707-9795-99ba0de71b22`. Two findings stop P1 short of the
packet spawn, both escalated rather than worked around.

## Item 1a — SOW-44 re-verified on trunk

| Check | Result |
| --- | --- |
| SOW-44 bytes on `origin/main` | `f8caace0d48c5058245ce33d3d144cb595d38a773c3de02c700315b0853c6450` — matches as filed |
| SOW-43 on trunk | `d84afff1fae127b25815aaeff725990124f11dcf6579ba0924706b840472dbf6` |
| both SOW-40s untouched | `14eedf824a0c1e81…` and `9836da16aaec8b1c…`, neither renamed nor edited |
| DuckTyper HEAD and `origin/main` | `5bf36ac204880237426de6ecf52be8637cb9df60` |
| DuckTyper `git status --porcelain` | empty |
| `package-lock.json` | `45df37ec5f659ff23d96cfd35d40a072bc3a3dfc6a8e4a5de4e3254d5d5d793c` |

The starting head matches SOW-44's bound table exactly. Trunk has advanced past
the queue's bound head to `0655af4ff1e48e4a2801b253dd11097a15ebef23`; the SOW-44
bytes are unaffected, so this is movement, not mismatch.

## Item 1b — RULING-398 active window DECLARED

**The D5-P1 active window opened at `2026-08-31T19:08:21Z`**, read from
`date -u`, at the first P1 execution act (verifying the production browser
path). No clock carried across the reseat.

## Item 1c — the structural-literals ruling, incorporated

`projects/ducktyper/ruling/SPARRING-RULING-STRUCTURAL-LITERALS-CONTRACT-SOURCED-2026-08-31.md`,
SHA-256 `e1a045c4f71ef0fefb2e565c11f7b4d19c0ba51d180f37b54835378cfd3b2e99`, read
to EOF at commit `d5af9afdc8571cb6e42b16241d6930ef1fccf986`. Binding on P1:

- **Inline domain counts are PROHIBITED in instruments.** A count is a fact
  exactly as a name is; the no-truth-table rule does not distinguish
  `"BoomerangBanner"` from `1`.
- Every structural expectation, counts included, is authored into the **blind
  contract** by its blind author and read by the grader **by field name**. The
  grader carries no domain value inline, numeric or string. Reporting fields
  derive, never hardcode.
- Grader/contract mismatch **fails closed** with a distinct diagnostic, proven
  by injection with a control.
- Reviving any v1-v5 path containing an inline count requires converting it to
  contract-sourced form first; the literal is not grandfathered.

D5-P0 is untouched by that ruling and stays terminal per SOW-43.

## BLOCKER — the production Remotion browser is absent

P1 item 1 is the production Remotion browser path, and item 2 is raw RGBA
support evidence. Both require the production Chromium. It is **not present**
in the work worktree: no `.remotion` directory and no `chrome-headless-shell`
under
`/private/tmp/ducktyper-master-renderer-grounded-containment-p0-successor-20260831`.

**Cause, and it is ours:** the hydration Sparring authorized in
`msg_f7a0d8b5-5f72-480f-aa1c-be987c0dda1a` was deliberately
`npm ci --ignore-scripts`, which suppressed lifecycle scripts — including the
browser download. That was the correct call for a Node-24 AST packet, and it
leaves P1's browser path unprovisioned. The D5-P0 renderer probe in SOW-33 used
`packages/comic-episodes/node_modules/.remotion/chrome-headless-shell/mac-arm64/…`
in the PRIOR worktree, which was provisioned with scripts and has since been
reconciled away.

A Playwright browser cache does exist at `~/Library/Caches/ms-playwright`
(`chromium-1234`, `chromium_headless_shell-1234`, `ffmpeg-1011`). Whether that
binary is the production Remotion path or merely a lookalike is exactly the kind
of substitution this program exists to refuse, so this seat does not assume it.

**Escalated, not self-authorized.** Obtaining the browser is an install act, and
the last install act on this ground required explicit clearance with a modified
command. This seat will not run a browser download, will not repoint the
production path at a cache binary, and will not proceed on a substitute. The
question for Sparring: which exact binary is the production Remotion browser
path for P1, and by what authorized command does it reach this worktree without
disturbing the Node-24 evidence ground.

## INCIDENT — the canonical checkout holds a 491-file staged index

Per the decided policy — diagnosis first, read-only, flip only on a byte-clean
diff, drift is an INCIDENT — the diagnosis was run **without changing any
config**, using `--git-dir` and `--work-tree` overrides. `core.bare` remains
`true`; nothing was touched.

**The diff is not clean.** `/Users/rodbot/code/zeroemployeeorg/ducktyper` at
HEAD `5bf36ac204880237426de6ecf52be8637cb9df60`:

- **491 files staged in the index** against HEAD — 264 modified, 226 deleted,
  1 added — totalling **2,378 insertions and 152,772 deletions**.
- 1 further unstaged modification; 0 untracked.
- **`package.json` and `package-lock.json` are among the staged
  modifications** — the exact files whose hashes anchor the D5 Node-24 evidence
  ground.
- **Fixture 994 artifacts are staged for DELETION**, including
  `.episode-cache/994-fixture-llmals-semantic-composition.{actions,ir}.json`,
  `content/episodes/994-fixture-llmals-semantic-composition.md`, and the
  packaged asset copy. RULING-397 keeps Fixture 994 *rejected*; deleting its
  artifacts is a different act, and no ruling authorizes it.

Receipt at `/tmp/ducktyper-corebare-incident-20260831/`: `status.porcelain`
SHA-256 `677ef0ba325d1680595359123b272535ec9826059c3edca4a68f3f65f4a4c7de`,
`staged.stat` SHA-256
`e8f0afeee0228a07d643aaeaf9a3eb8224c37695364a14b3743260d9f4c70fa2`.

**`core.bare` was NOT flipped.** The policy says flip only on a byte-clean diff;
this is the opposite. Flipping it now would make a staged mass deletion live and
one careless command from execution.

**The D5 evidence ground is NOT affected**, and this was checked rather than
assumed: the P1 work worktree is a separate `git worktree` with its own index,
reports `git status --porcelain` empty, and its `package-lock.json` still hashes
`45df37ec…`. The staged change sits in the main repository index only.

**Why it stayed invisible:** `core.bare=true` makes `git status` impossible in
that checkout, so no gate, hook, or human passing through could see a
491-file staged change. That is the same defect class as the blank verdicts and
the false-green runner — a state that cannot be observed cannot be gated.

## A third false green in this seat's own tooling

While characterizing the drift, a re-check assigned the git invocation to a
shell variable and ran `$G status`. zsh does not word-split unquoted parameter
expansions, so it executed one literal command name, failed, and printed **zero
changes for all counts** — appearing to refute the 492-line finding. Caught by
the contradiction with the prior run and re-run with explicit commands.

That is the **third** zsh word-splitting false green from this seat today, after
the truth-table test and the artifact-immutability check. All three had the same
shape: a broken instrument reporting the reassuring answer. Recorded because
three occurrences is a pattern, not an accident, and the pattern is that this
seat's shell idioms are not trustworthy without a control.

## Holds, unchanged

RULING-383 first. RULING-397 keeps Fixture 994 rejected. RULING-400 keeps A4
permanently stopped. One bounded P1 packet is authorized and remains unstarted
beyond the verification acts recorded here. P2, P3, rerenders, baseline,
checkpoint B, D6, Episode 004, product advancement and perceptual acceptance
remain prohibited. No DuckTyper byte was written by this seat.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
