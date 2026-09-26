---
ruling: 454
title: "One ops ledger in git, and the hard lines written as permission rules"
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
legacy_name: R-25
superseded_in_part_by: "461 (R-30b supersedes R-25 section 2)"
source_text: R-25
source: "org-zeroemployeeorg#717 comment 5781043156"
source_posted_by: rodriveracom
source_posted_at: 2026-09-22T17:32:32Z
source_sha256: f81be7ecef0ba1abf75d6596579a3eb7ed1c5fa034ec5cb5814b1a2a6f269701
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# Issue 717 — Elders' ruling R-25: one ops ledger in git, and the hard lines written as permission rules

**Created:** 2026-09-22 · **Last-updated:** 2026-09-22 · **Status:** `ACTIVE` · **Trigger:** operator, 2026-09-22: "we need a robust and reliable way of communication and storing what is going on, and this should be convenient such that I can also share it manually with you." Also `ZEO-RT-STEPS-02` (SHA `81873551…`): the report could not be posted to #717, the act 9 marker could not be written, and zeoci qualification was refused, all by the Claude Code auto-mode classifier. **Amends:** R-22 §2 (adds merge-after-approval and the marker rule), the boot prompt's reporting section.

## 1. What went wrong, from first principles

Two separate problems got tangled.

**The record lived in the wrong place.** State was spread across #717 comments, release assets, local evidence folders, the elder's project and chat. GitHub comments are an external write through an API: the least reliable thing to depend on (rate limits, auth, and now a classifier that treats them as risky), and the hardest thing for Rod to read or forward. Nothing in that set gave anyone a single current page.

**The rules lived in prose the tool can't read.** R-22 tells the stream what it may do. The session's auto-mode classifier doesn't know R-22 exists, so it guesses from the shape of each command. It refused compound commands, shell redirection into files and `colima ssh`, and it will keep guessing differently session to session. The fix is to write R-22's permissions and hard lines as permission rules the tool does read: explicit allows for the work classes, explicit denies for the lines that must never move. The classifier stays on as a safety net for anything neither list covers.

## 2. The ops ledger (the one place for state)

**Location:** the private org repo `rodriveracom/org-zeroemployeeorg`, directory `ops/zeo-runtime/`. Commit to `main` if the seat can push there; otherwise to a long-lived `ops` branch, no PR. Git over SSH is used, not the GitHub API, so posting the record no longer depends on API writes. GitHub renders it; Rod can read it on his phone.

**Layout:**

- `STATE.md` — **the one page.** Fixed name, rewritten after every step (the fixed-name index exception). Under 80 lines. Sections, in this order: *Needs Rod* (normally empty; each item is one copy-paste line or one click), *Running* (worker, controller, agent 4, with state and since-when), *Open PRs* (number, head, check, next act), *In flight*, *Next three acts*, *Open ruling requests*, *Deadlines* (act 9: 2026-10-03T00:00Z; publisher: 2026-10-20), and *Last five log entries* with their file names.
- `log/YYYY-MM-DDTHHMMZ-<block-id>.md` — append-only step reports, one per block, never edited after commit. Each names its evidence files by path and SHA-256.
- `rulings/R-NN-<slug>.md` — elder rulings, committed verbatim. The stream verifies the SHA-256 the elder states against what it commits and refuses to commit a mismatch.
- `evidence/` — small evidence files only (readbacks, JSON under ~200 KB). Large logs stay in `~/.local/share/zeo-independent/` and are referenced by path and hash. No tokens, keys or credential paths' contents, ever.

**Backfill, once:** `log/` gets RESUME-01, STEPS-01 and STEPS-02. `rulings/` gets R-19 through R-25, taken from the #717 comments where Rod posted them (reads are fine) or from Rod's paste, SHA-checked.

**Notifications:** after each commit, the stream may post one line to #717 linking the commit. If that post is refused, the commit is the record and nothing is lost. #717 is a doorbell now, not the filing cabinet.

**How Rod shares with the elder:** upload `STATE.md` here, or the latest `log/` file. That is the whole review packet in the normal case. If the elder needs evidence, the log names the exact files.

**How the elder's rulings reach the stream:** Rod pastes the elder's message. The message states the ruling's SHA-256; the stream commits the text to `rulings/`, checks the hash and proceeds.

## 3. Permissions as the written form of R-22

The stream's settings file (`zero-employee/.claude/settings.local.json`) holds the allow and deny rules. Rules to write, and why:

- **Allow:** the qualified runtime binary; the stream's own Go tools under `~/.local/share/zeo-independent/tools/bin/`; `git`; `gh`; `launchctl`; `colima list|status|ssh`; `go`; `lsof`; `shasum`; `jq`; file edits under `~/.local/share/zeo-independent/` and `~/code/zeroemployeeorg/`.
- **Deny, and these win over any allow:** `gh auth`, `gh secret`, `security` (the Keychain), force pushes, `git clean`, `rm -rf`, `colima start|stop|delete` (R-20: no venue lifecycle), reading any `server-token` or `.pem` file, editing anything under the DuckTyper repo.

Working practice that follows from it: **one mutating act per command.** No `&&` chains or loops around writes, pushes, deletes or posts. Write files with the file tool, not shell redirection. A batch operation over many items (branch deletion, tag creation) becomes a small Go tool under `tools/bin/`, run once, with its output logged.

If a command in an allowed class is still refused, the stream names it once in the next log entry, continues with everything that doesn't depend on it, and puts it in *Needs Rod* only if it blocks a deadline.

## 4. Two delegations added to R-22

**Merge after approval.** When Rod has approved a PR and `ci/zeo/runtime` is green on its exact head, the stream merges it (merge commit, matching the repo's history) and handles the R-21 pacing that follows. Rod's single act per PR is the Approve click. **PR 132 is approved and green, so the stream merges it now.**

**The act 9 marker is generated, not handwritten.** The classifier's refusal of a hand-written `standing-attestation-verified.json` was correct in spirit: a marker whose purpose is to attest the controller is live shouldn't be typed by the party about to use it. The stream writes a Go tool that builds the marker from live reads: the controller's `launchctl` state and pid, the latest `server-ci/reports/` file and its time, and the GitHub check run `106192438470` fetched fresh. The inputs are retained beside the output, and the tool refuses to write the marker if any read disagrees. The tool's source and output go to the log. Then `act9 --check`, `act9 --revoke`, and the ten readbacks. Revocation only removes authority, so this stays inside R-22.