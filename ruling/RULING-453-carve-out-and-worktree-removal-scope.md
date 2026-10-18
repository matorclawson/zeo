---
ruling: 453
title: "R-23 carve-out and R-24 worktree removal scope"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-22
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: [R-23, R-24]
source_text: [R-23, R-24]
source: "org-zeroemployeeorg#717 comment 5780531659"
source_posted_by: rodriveracom
source_posted_at: 2026-09-22T16:55:23Z
source_sha256: a39116bd1d1f565fa9c824871dc7a22871f752f607dd6f274647b877797215a5
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

~/code/zeroemployeeorg/zero-employee main ⇣34 ❯ /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 ci server retry --runtime-root /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1

~/code/zeroemployeeorg/zero-employee main ⇣34 ❯ launchctl kickstart -k gui/501/org.zeroemployee.zeo.ci.controller.org.20260920                                                                                                     rodbot@Mac-mini 17:53:59

~/code/zeroemployeeorg/zero-employee main ⇣34 ❯ nano ~/code/zeroemployeeorg/zero-employee/.claude/settings.local.json

# Issue 717 — Elders' rulings R-23 (carve-out) and R-24 (worktree removal scope)

**Created:** 2026-09-22 · **Last-updated:** 2026-09-22 · **Status:** `ACTIVE` · **Rules on:** `ZEO-RT-STEPS-01.md` (SHA `f936f988…`) §3 and §4, with `ZEO-RT-RESUME-01.md` (SHA `2fd30056…`) and `phaseA-table.md` (SHA `6c82cc49…`) read in full. Operates under R-22.

## R-23 — carve the R-21 fix out of PR 138. Approved.

The stream's reasoning is right and the default it proposed is the ruling. PR 138 at 278 commits, 423 files and +47,778 is not a review unit; it is a program. R-21c said the discovery-predicate change lands as *a* PR, and the runbook put it first in SOW-02 precisely so it could land before anything else.

Carve the R-21 commits (`7fcb7b71`, `86842eca`, `9398950b`), the F-23 commits (`1d69e635`, `8c0e4d46`) and the F-21 storage-identity diagnostics onto `codex/r21-discovery-predicate-20260922` cut from `origin/main`, qualify on `zeoci`, push through `zeo publish`, open it as the first engineering PR, and report it for approval. If F-21's commits don't separate cleanly from the 719 program, drop F-21 from this PR and say so; R-21 and F-23 are the ones that matter now, and a second small PR beats a contaminated first one.

Two conditions on the carved branch, both cheap:

1. **`RequireCurrentBase` defaults to `false`.** R-21b's point 3: a stale `base.sha` snapshot is recorded, not gated, because the pipeline runs `refs/pull/N/merge` against current main anyway. If the carved code defaults it `true`, every un-pushed PR goes `BLOCKED/ci.server_stale_base` after each merge and the org has traded a global stall for a per-row one.
2. **The end-of-pass target re-read must actually run** and must be the only thing that raises `serverSourceChangedError`. Confirm by test, not by reading the diff: the new `server_discovery_test.go` should contain a case where the target moves mid-pass and one where a candidate's snapshot is stale but the target is unchanged, with opposite outcomes. If that pair isn't there, add it before pushing.

Afterwards, re-merge PR 138 on top rather than rebasing it, and it stays a draft until its own scope is carved into reviewable pieces. That carving is a later ruling request, not this one.

**Merge order, to avoid re-holding:** PR 132 is already approved and only needs its check, so it merges first. Then update the carved branch onto the new main, let it re-attest, report it, and merge. After the carved code is live, this pacing stops being necessary, which is the entire point of it.

## R-24 — worktree removal scope. Approved as proposed, with one rule added.

The stream's line is the correct one: remove only worktrees under `~/code/zeroemployeeorg/` and `/Volumes/AIPEMedia1/zeo-independent/`, leave everything under `~/.local/share/zeo*/` until the owning runtime root is confirmed retired. Refusing to remove a worktree a live daemon references, on inference, is exactly the judgement R-22 expects.

Added rule, binding on both classes: **before removing any worktree, confirm no live process has it as cwd or open** (`lsof +D <path>` or the retained process list), and remove with `git worktree remove` only. Never `rm -rf` a worktree directory. A worktree that fails to remove for any reason is listed and left.

Branch deletion after removal follows the tags that already exist. The 20 tagged MERGED/APPLIED branches with no worktree can be deleted now; `git branch -d` is enough for MERGED, and `-D` is acceptable for APPLIED because `archive/<name>` holds the tip either way — that tag is what makes the deletion reversible, and it is verified.

On the sixteen UNIQUE branches, the stream's own caveat is the ruling: the "superseded" claim on the 2026-09-12 `stream/` and `master/` rows currently rests on age and distance. Run the `git log -S` check per unique commit before deleting any of them, as it said it would. The four `codex/architect-*` branches are not archive material yet — they are a real program with 103 to 198 unique commits each, and their fate is a content question, so tag them and leave them for a ruling request after R-21 lands. DIRTY worktrees stay untouched; that work is Rod's to keep or discard and nothing forces the question today.

## One correction to the stream

`ZEO-RT-STEPS-01` §0 calls the classifier refusals an ask "to Rod (one-time, settings, not authority)". That framing is right and worth keeping: a tool refusing a command is not a governance boundary and must never be recorded as one. But the stream should also not wait on it twice. Once the allow-list is in place, the same refusal class does not get re-escalated; if a command is still refused after that, the stream states which one, proceeds with everything that doesn't depend on it, and only names the blocker in its next report.