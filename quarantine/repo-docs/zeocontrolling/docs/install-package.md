# Installation package for zeoctl (prepared, not installed)

sow: zeocontrolling-SOW-01. Status: PREPARED. Nothing here is installed, granted or scheduled. It answers the council's pre-deploy conditions C1 and C2 and separates two things that were being treated as one.

## Two installs, not one

| | A. CLI for authorized manual use | B. Unattended scheduled reporting |
|---|---|---|
| What | `zeoctl` binary at a pinned digest, runnable by authorized seats | the wrapper `deploy/run-report.sh` run by Runtime's maintained route at 07:00Z and 16:00Z |
| Depends on Runtime 741/742? | **No.** It is a file install plus a digest record. It needs the receiver below and the credential decision (C1) | **Yes**, on Runtime's managed-install layer: authenticated policy binding, finite 600 s adapter, registry-root durability, admitted gates, trusted publication, and a real no-seat S1 run (zeo-rt) |
| Credential | the invoking seat's own login | a named non-seat credential (see C1) |
| Proposed first checkpoint | install digest recorded; one manual run by the receiver | S1 run with `--run-mode unattended` recorded and `zeoctl report slot` reading it back |

The LaunchAgent file `deploy/ac.zeo.zeocontrolling.report.plist` is **not** the proposed route and must not be loaded: scheduling and persistence belong to Runtime's managed route (RULING-476, no second scheduler).

## What to install (C2: only from a merged commit)

- Source: `rodriveracom/zeocontrolling` at the merge commit of the last of PR 9 (`report slot`, run mode and occurrence) and the install-package PR. Until then `main` is `badf20d6da7feeccfafeb4625f9da4b4cc517a8a`, which lacks the flags the wrapper now passes. The installer records the exact commit and the sha256 of the built binary; it does not build from a branch.
- Build: `go build -trimpath -o zeoctl ./cmd/zeoctl` in a clean checkout of that commit (Go from `go.mod`). `zeoctl version` prints the commit.
- Files (A): `<install-dir>/zeoctl` (read-only, mode 0555) and a digest line in the installer's own record. (B adds) `deploy/run-report.sh` and `deploy/mirror-inputs.sh` as read-only data.

## Inputs, outputs and paths

| Item | Value |
|---|---|
| Reads | GitHub PR lists and the compare API (GET only); `zmsg export` today, `zmsg changes` when Messenger PR 70 is installed and the grant exists; the hand-kept register, Messenger install results, deploy receipts, Scheduler records (files under `/Volumes/ZeoWork`, or their mirror under `$ZEOCTL_HOME/inputs` via `deploy/mirror-inputs.sh`, which must run where the volume is readable) |
| Writes | only `$ZEOCTL_HOME` (default `$HOME/.local/share/zeoctl`): `snapshots/` (immutable snapshots), `snapshots/reports/` (immutable report records), `reports/` (rendered Markdown), `occurrences/`, `job.log`. Manual seat runs use the evidence store `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/zeoctl/snapshots` |
| Environment | `ZMAIL_INSTANCE=zeocontrolling`; `ZEOCTL_HOME`; `ZEOCTL_STORE` (set by the wrapper); `ZEOCTL_INPUT_ROOT` (mirror); `GH_CONFIG_DIR`; PATH `/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:<home>/.local/bin` |
| Bounds | **output cap (proposal for the managed-job spec): `output_bytes` 262144 (256 KiB)**, about five times the largest rendered report so far (48,023 bytes); the job returns the exit code only; whole run 600 s (`ZEOCTL_BUDGET_SECONDS`), each source read 60 s (GitHub 180 s), job log 1 MiB; no automatic retry within an occurrence; a failed full mail export is not repeated for 24 h (`--mail-retry-after`, PR 8) |
| Result readback | exit status, `job.log`, and `zeoctl report slot --slot <UTC>` (exit 20 = store unreadable/unknown) |
| Side effects | none outside `$ZEOCTL_HOME`; no mail sent, no secret read, no authoritative store written |

## C1: the credential, named

- **What the job uses today (identified 2026-10-23 from `gh auth status`; the secret is not shown or copied):** GitHub account `matorclawson` on this host, `GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson` (the wrapper's default), SSH git protocol. This is the seat maintainer's fork-owner login, used for pushing branches and opening PRs.
- **Scopes it carries:** `admin:public_key`, `gist`, `read:org`, `repo`, `workflow`. The report job needs only read access to pull-request lists and the compare API on 12 repositories. **The credential is far broader than the job; the comment in `deploy/run-report.sh` ("not scoped read-only") is accurate and stays.**
- **What the job does with it:** GET requests only (`gh pr list`, compare API). It never pushes, comments, merges or changes settings.
- **Proposal, not a grant:** do not run the scheduled job under the `matorclawson` login. Either (1) the owning authority issues a read-only credential for the job (a fine-grained read token or a GitHub App installation limited to Pull requests: Read and Contents: Read on the 12 repositories listed in the report's `github` source note), bound to the installing user's `GH_CONFIG_DIR`, or (2) for the interim manual CLI (install A), each authorized seat uses its own login. Who issues it is the owner of the GitHub organisation credentials (Architect to name); this tool grants nothing.
- **ZEOconnect's answer (2026-10-23, zeoconnect-seat-SOW-17, `ans_9a1fe1e0c20220f4`):** ZEOconnect has no GitHub connector or token-minting operation today, so there is no grant shape yet. Proposed by ZEOconnect (not decided): an org-owned GitHub App installed read-only on exactly the 12 repositories (Pull requests: Read, Contents: Read, Metadata: Read); the App key stays in ZEOconnect custody; the job asks the Broker for a short-lived installation token per run (GitHub caps it at 1 hour) and receives it as an environment variable, not a persisted `GH_CONFIG_DIR` token. Prerequisites outside this tool: an org admin creates and installs the App; the operator/Architect ruling that widens the Broker allowlist; a council-reviewed ZEOconnect source PR; a unit routed to SOW-17/18 naming the 12 repositories. ZEOconnect will not offer the `matorclawson` login as a stopgap, and neither will this package.
- Open: who supplies the credential and how it is bound to the Runtime job (Root). **Install B has no credential today; install A (manual, each seat's own login) does not need one.**

## Pins and fixtures

No merged binary digest and no collector descriptor digest exist yet: both are produced by the installer from the merged commit and are not stated anywhere in this package. Any S1 fixture that needs them (for example the registry controls) must use explicitly synthetic values and say so; no operational pin is invented here.

## Open items before B

1. Receiver of install A (Architect to name) and of install B (Runtime installer).
2. Credential per C1.
3. Runtime S1 items above (Root).
4. Council review of the wrapper change in this PR (`deploy/` surface).
