---
sow: zeo-rt
rev: bi
n: 61
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bh
requested_by: "operator, 2026-09-26 ~20:00Z: 'the elders have spoken' (R-40 amendment 1, #729 comment 5849372288)"
status: RULING-REQUESTED
done_when: "the verify-publish PR is merged green; the elders have read the new plan template and ZEO-RT's gates use it; the DuckTyper design SOW (R-40a1 §2) is filed"
restaufwand: "elders: read the template step (§2); operator: merge the verify-publish PR on green; ZEO-RT: switch its gates after the read, then the DuckTyper design SOW"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: d7d5bf7b
last_head_work_repo: 52469099
issue_first: true
next_three_acts:
  - "elders: read the template step (§2): ci-publish-template-v1, sha256 74cf1efa…cb81"
  - "operator: merge the verify-publish PR once it is green on its head"
  - "ZEO-RT: the DuckTyper design SOW (R-40a1 §2) from live reads"
ledger:
  - claim: r40a1-recorded
    state: FINDING
    commit: zero-employee@52469099
    check: "R-40-amendment-1-as-received.txt sha256 e716ee41…7920 (#729 5849372288); elders-note-r13-as-posted-5849206795.txt 2d7cfdb1…75ec, identical to SOW-59's relayed copy apart from trailing spaces"
  - claim: verify-publish-target
    state: PROGRESS
    commit: zero-employee@63bcc551
    check: "make verify-publish RELEASE_BASE=origin/main: GREEN in 5 s (Makefile-only change); against dcf34b28 (cmd/zeo, internal/delivery, internal/hostcheck changed): GREEN in 58 s locally"
---

# ZEO-RT-SOW-61: R-40 amendment 1, the publish receipt's gate (`make verify-publish`)

**Verbatim:**
- R-40 amendment 1: `R-40-amendment-1-as-received.txt`, sha256 `e716ee418b092538d2e7b453f092b60240a91d5094841c49afe7b605ba3d7920`;
- note r13 as posted on #729 (5849206795): `elders-note-r13-as-posted-5849206795.txt`. It is identical to the copy relayed in chat (SOW-59) apart from trailing spaces.

## 1. `make verify-publish` (R-40a1 §1.1), branch `principal/verify-publish-20260926`, `63bcc551`

**The target** (text in `verify-publish-makefile-fragment.mk.txt`) runs:
- **every content gate RULING-437 names:**
  - `verify-projects`, `verify-release-fragment`, `check-test-host-safety`, `verify-no-python` and `verify-large-files`;
  - a new `verify-changed-secrets`: `zeo check secrets` on every file the change adds, modifies or renames (#171's scanner, which exits 1 on a finding);
- **then:**
  - the format check;
  - `go build ./...` and `go vet ./...`;
  - `go test -race` of the Go packages the change touches (the directories of its changed `.go` files).

**Measured here:**
- **5 s** for a Makefile-only change;
- **58 s** with three packages changed (`cmd/zeo`, `internal/delivery`, `internal/hostcheck`, against `dcf34b28`).

This PR's own gate also runs it inside the gate VM, so the VM's time is measured before anything relies on it.

## 2. The plan step, for the elders' read (R-40a1 §1.4)

**There is no separately installed policy for the local gate.** ZEO-RT builds each PR's plan from one standing template, and installs it for that PR (`ci local install`). `zeo publish` then requires that plan's ID and digest.

**So the re-install R-40a1 names is a change of that template:**
- **today:** `ci-review-48ca68e9-v1`, the R-31 binding plan;
- **new:** `ci-publish-template-v1`, file `verify-publish-plan-template.json`, sha256 `74cf1efadd17b40bd9638c9c5a0c6e2cd6caf0fce52b3013470bb15cb09bcb81`.

**`plan-template-diff.txt` shows the only differences:** the ID, and the third command, which becomes

    su -s /bin/bash nobody -c 'set -euo pipefail; export HOME=… GOMAXPROCS=2; test $(id -u) -ne 0;
      make verify-publish RELEASE_BASE=<base>; test -z "$(git status --porcelain)"'

**Dropped from the receipt's gate:**
- `make verify` (the full suite, now the server's verdict);
- the race runs of named packages;
- the macOS cross-builds into `/tmp/zeo-publication`. They are left over from the R-31 binding plan's qualification role: `retire` and `publish` take only the receipt, and ZEO-RT has never used those files for a PR.

**Kept, unchanged:**
- the isolated worker, with the same image, profile, worker binary and `colima`;
- running as `nobody`, and the clean-tree check;
- the signed receipt, `zeo publish`, and the pre-push hook;
- the server CI's policy: its pinned pipeline file doesn't change.

**Order:**
1. the elders read this step;
2. the PR merges green;
3. ZEO-RT's next gate uses the new template.

Nothing changes before the read.

## 3. Next

- **R-40a1 §2:** the DuckTyper design SOW, from live reads of its CI configuration and jobs (read only, the runtime's side). It is SOW-62.
- **R-40a1 §3:** all nine revision-2 finals in full, with their sha256s, before 20:00 London tomorrow. D-8's `HC_*` are filled then.

## Update, 20:30Z: the target fixed by the gate VM; published

- **The gate VM caught a bug the Mac didn't.** With no Go file changed, GNU `xargs` still runs `dirname` once, and fails (`make` Error 123). The target now lists packages with a `read` loop, and the loop's status is explicit under `pipefail`. The current text is `verify-publish-makefile-fragment-2.mk.txt`; the first file stays as it was.
- **One earlier gate run failed on a flaky seat test,** not on the change (SOW-60).
- **The gate on `f2aa3c49` passed and is published.** Inside it, `make verify-publish` took 10 s for this Makefile-only change, with a warm build cache. The cold figure comes with the first gate that uses the new template.
- **The template in §2 is unchanged:** `74cf1efa…cb81`.
