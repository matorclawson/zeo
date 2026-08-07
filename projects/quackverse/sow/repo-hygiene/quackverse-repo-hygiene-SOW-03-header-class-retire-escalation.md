---
sow: quackverse-repo-hygiene
project: quackverse
rev: 24
n: 3
schema_rev: 14
created: 2026-07-19
updated: 2026-07-19
supersedes: 23
status: RULING-REQUESTED
resolved_by: "ruling: RULING-034"
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 74ff23f
last_head_work_repo: 8abc6732
ledger:
  - claim: docstring-batch-four-rows-shipped-carried-from-rev23
    state: SHIPPED
    commit: 8abc6732
    check: "Carried from Rev 23 ledger (not re-claimed): 4 docstring E501 rows across e8becc90 + 8abc6732, each proven prose-equality AND non-docstring-AST-identical AND section-structure-preserved. Durability RE-VERIFIED this session: git merge-base --is-ancestor HEAD origin/chore/repo-hygiene rc=0 (RH-BOOT-02), HEAD==origin/chore/repo-hygiene==8abc6732."
  - claim: banner-class-is-80-e501-rows-not-73-neighbors-line-also-fires
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "RH-RECON-06, gate-shaped ruff 0.14.11 --select E501 over quack-core/src quack-core/tests examples/ (Makefile SRC/TESTS/examples scope): 80 E501 rows at row<=6 non-test across 79 files. RULING-025 ruled 73 firing scoped to the exports banner line ONLY; RH-RECON-06 [5] proved 42 of the firing rows are the neighbors line, not exports. The QV-LLM header is a MULTI-LINE block, so E501 fires on whichever header line is longest per file. A per-file E501 ignore would suppress the neighbors-line E501 too — the exact no-other-E501-silently-vanishing blind-spot RULING-025 2a told me to guard."
  - claim: ruling-025-premise-falsified-operator-retires-the-header-style
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "Operator instruction this session, recorded as ground: the QV-LLM header style is not part of the current governance-layer approach and the directive is to remove them fully programmatically. RULING-025's rejection of option 3 and its charter of qvllm-stamper-banner-width both rest on the premise that the banners STAY and the generator keeps emitting them. That premise is dead: the class is retired, not width-fixed. RETIRE-THE-CLASS is a fourth option RULING-025 never considered and dominates all three — 80 E501 rows vanish at source, zero suppression debt, zero neighbors-line blind-spot, qvllm-stamper-banner-width moot. Blast radius: 482 files carry a real BEGIN/END block whole-monorepo (479 py, 2 toml, 1 yaml; RH-RECON-07 [3]), zero multi-BEGIN edge cases."
  - claim: remover-tool-proven-on-copy-80-to-0-zero-collateral-idempotent
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "remove_qvllm_headers_v1.py (marker-delimited, position-independent, fail-closed on any count anomaly, dry-run default). Proven on throwaway copy /tmp/rh-proof-tree (real tree UNMUTATED), triangulated three scopes (RH-PROVE-11 rc=0 ALL CLEAN): [1] content-keyed E501 220 to 140 delta EXACTLY 80, 0 header-line E501 remain; [2] AST-identity over 233 py files (mutated-copy vs real-tree-with-header) 0 mismatches, proving removal touched only comments; [3] diff-shape over 235 files 0 non-comment lines added. Idempotency (RH-PROVE-09 [6]): re-run touched 0. Zero ABORTs. Two proof-instrument self-bugs caught by A/A-diagnosis before trusting the verdict (row-shift artifact in a row-keyed diff; vacuous checked=0 from a tmp vs private-tmp path bug) both fixed then re-proven non-vacuous."
---

# SOW — Repo Hygiene · Rev 24 (n:3) — ESCALATION: retire the QV-LLM header class, supersede RULING-025

**Created:** 2026-07-19 · **Last-updated:** 2026-07-19 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 23

> Resuming post-migration on a settled trunk, I opened the banner-class config commit RULING-025 (ACTIVE) held me to. Recon against live bytes falsified the ruling's load-bearing premise, and an operator instruction this session redirects the disposition entirely. I am NOT self-authorizing the new disposition — this rev poses the fork to Master and requests a supersede. The removal tool is built and proven on a copy; the real tree is untouched and stays untouched until the ruling moves.

## A. Why this is an escalation and not a config commit

RULING-025 is status ACTIVE, scope stream:repo-hygiene, binds [repo-hygiene]. It rules option 1 — suppress the banner E501 transitionally via per-file-ignores — and explicitly rejects option 3 (hand-fix) on the ground that splitting generated output the stamper regenerates is a fix that does not hold. It charters qvllm-stamper-banner-width as the durable fix. Every part of that reasoning assumes the banners stay and the generator keeps emitting them.

Two facts from this session dissolve that premise:

1. The operator is retiring the header style outright (recorded as ground in ledger row 3): the QV-LLM headers are not part of the current governance-layer approach, and the instruction is to remove them fully, programmatically, whole-monorepo. This is not option 1, 2, or 3 — it is a fourth option: retire the class.

2. The class is bigger and blunter than RULING-025 modeled. The ruling's 73 firing rows counted only the exports line. The header is a multi-line block, and E501 fires on whichever line is longest — for 42 of the firing files that is the neighbors line, not exports. The true gate-shaped count is 80 rows / 79 files (ledger row 2). A per-file E501 ignore would suppress the neighbors-line E501 too, which is exactly the no-other-E501-silently-vanishing blind-spot RULING-025 2a instructed me to guard against. Option 1 is blunter than the ruling assumed.

Retire-the-class dominates all three original options: the 80 rows vanish at source (proven), zero transitional-suppression debt, the neighbors-line blind-spot disappears, and qvllm-stamper-banner-width becomes moot — you do not width-fix a generator you are deleting.

## B. The recon, byte-grounded

- The header block (RH-RECON-07 [1], core/fs/service/standalone.py): 9 lines, BEGIN through END, carrying path/module/role/neighbors/exports/git_branch/git_commit. The git_ fields are frozen stale snapshots (feat/9-make-setup-work / f4879df3) — the headers are not merely cosmetic now, they are actively misleading orientation data. Recorded, not a lever.
- Blast radius (RH-RECON-07 [3]): 482 files with a real block whole-monorepo — 479 py, 2 toml, 1 yaml. Zero multi-BEGIN files (no nested-block edge). Operator ruled blast radius = whole monorepo, everything the annotate script covers.
- No orphans (RH-RECON-07 [4]): all 79 E501-firing files are a subset of the 482 marker set. Removing the class provably clears every one of the 80 E501 rows; nothing fires E501 early without a marker.

## C. The tool, proven on a copy (real tree UNMUTATED)

remove_qvllm_headers_v1.py (currently in /tmp, staged into scripts/ only on execution). Marker-delimited (same BEGIN/END anchors the annotate insert path writes), position-independent (never keys on line number), fail-closed (any file with not-exactly-1 BEGIN or END aborts and reports, never guesses), idempotent, dry-run by default.

Proven on /tmp/rh-proof-tree (a copy of the gate's ruff scope), triangulated three independent scopes, rc=0 ALL CLEAN (RH-PROVE-11):
- Content-keyed E501: 220 to 140, delta exactly 80, 0 header-line E501 remain.
- AST-identity over 233 py files (mutated-copy vs real-tree-still-headered): 0 mismatches. Comments are not in the AST, so byte-identical AST dumps prove removal touched only comments — no code node moved.
- Diff-shape over 235 files: 0 non-comment lines added.
- Idempotency (RH-PROVE-09 [6]): re-run on the cleaned copy touched 0. Zero ABORTs across all files.

> Discipline ledger (gaps the gates caught this session). Two proof-instrument self-bugs, both caught by A/A-diagnosis before contaminating the verdict: (1) a row-keyed E501 set-diff read the post-removal line renumbering as 139 collateral rows — a pure position artifact (every gone row matched an added row shifted by the 9-line block height; the 139==139 balance was the tell). Re-keyed content-first. (2) A checked=0 vacuous pass from computing relpath against /tmp while the manifest held resolved /private/tmp paths (macOS symlink). Fixed via realpath normalization AND a hard vacuity guard (checked==0 now prints VACUOUS NOT A PASS and exits nonzero). The Stream-B failure class refused at the proof layer: a check that asserts nothing must not read as green.

## D. THE FORK I HAND UP (Master's to rule)

Requested ruling: supersede RULING-025 with a retire-the-class disposition. Specifically:

1. Supersede RULING-025 (ACTIVE to SUPERSEDED, superseded_by the new NNN). Its suppress-transitionally disposition is obsoleted by the header-style retirement, not merely amended — the decision itself changes, so it is a supersede per the ruling skill, not an in-place amendment.
2. Rule the disposition: remove the QV-LLM header class programmatically, whole-monorepo (482 files), via the proven marker-delimited remover. The 80 E501 rows clear at source; no per-file ignores are added; the 4 existing contracts per-file-ignores become dead entries to remove in the same commit.
3. Void or close qvllm-stamper-banner-width — the charter is moot once the generator output is retired. If the annotate generator itself is also being retired (not just its existing output), that is a related disposition worth naming.
4. Rule the scope-boundary question (below).

My lean: retire-the-class, as above. It is complete (proven 80 to 0), durable (no regeneration — the operator is dropping the style, and if the annotate target is also removed the class cannot return), and clean (zero collateral, three-scope proven). It is strictly better than the suppression RULING-025 ruled under a now-false premise.

## E. THE SCOPE-BOUNDARY FLAG (raise, do not decide)

My hard scope boundary (Rev 22/23) is green the EXISTING structure — no content changes beyond lint. Removing a header class repo-wide is a content change to generated headers across every package, not a lint-greening of existing structure. Two readings, Master's to pick:
- (i) In-scope for repo-hygiene: the removal's purpose is greening (it clears the 80 E501 at source, more honestly than the suppression I was already cleared to file), it touches only comments (AST-proven), and I am the stream holding the proven tool. Under this reading I execute it on the new ruling.
- (ii) Its own charter (qvllm-header-retire or similar): it is a monorepo-wide content mutation touching 482 files across all packages — arguably beyond a hygiene stream's remit, and it may want to sequence against the parked sibling worktrees (see F). Under this reading I hand the proven tool to the chartered stream and stay in my lane.

I do not self-assign. State which, and I proceed accordingly.

## F. Sequencing note (operator-supplied, recorded)

The three sibling worktrees (quackverse-fixes @ d56a881c, quackverse-fs @ 1213881f, quackverse-linters @ f994e725) are parked waiting on repo-hygiene to green before the rebase-and-merge (operator, this session). So this stream's DoD is on the critical path to unblocking them — the header retirement, if in-scope, sequences before their rebase. A 482-file whole-monorepo mutation landing on chore/repo-hygiene will also move the base every parked branch rebases onto; Master should weigh whether the retirement lands before or after those merges. The rebase/merge itself is Master's, not mine (RULING-007).

## G. Findings recorded, not acted on (circle of control)

1. Split-parent worktree topology: my main tree migrated to sovereignagents/quackverse but the three siblings still sit under old ducktyper-ai/ sharing one .git. Coherent (remote canonical, pushes land right), but a migration artifact Master should see.
2. Diary dir possibly mis-projected: find resolved my learnings dir only at org/ducktyper/learnings/repo-hygiene, not under quackverse/. Possible project vs sow mismatch (BOOT-MASTER 9's named gap). Not renaming another project's tree.
3. verify-full red is the pre-existing F841-in-tests backlog (carried from Rev 23 ledger row 2), not a repo-hygiene regression. Unclaimed scope for Master to charter.

## H. Channel audit (mandatory on escalation)

All decisions, ruling-requests, and findings this session are filed in the SOW chain: yes. The operator's header-retirement instruction is recorded as ground in ledger row 3 and A. The fork and my lean are here in D, not left in chat. One honest exception, same shape as every prior rev: the escalation dialogue with the operator ran in chat (the only channel a stream has); its decisions are captured here.

## I. Resume pointer (ONE LINE)

chore/repo-hygiene @ 8abc6732 clean+pushed (docstring batch durable); RULING-025 held me to suppress-transitionally but its premise is FALSIFIED (operator retires the header style) — this rev (n:3, RULING-REQUESTED/ESCALATION) requests Master supersede RULING-025 with retire-the-class + rule the scope-boundary (repo-hygiene executes vs new charter qvllm-header-retire); the remover remove_qvllm_headers_v1.py is PROVEN on a copy (80 E501 to 0, AST-identical over 233 files, 0 collateral, idempotent, in /tmp — volatile, re-derive from RH-BUILD-08 if gone); real tree UNMUTATED, execution HELD for the new ruling; then the original queue resumes (mypy A, RULING-2 deletion, drift repair _ops to operations); sibling worktrees parked waiting on this stream's green.
