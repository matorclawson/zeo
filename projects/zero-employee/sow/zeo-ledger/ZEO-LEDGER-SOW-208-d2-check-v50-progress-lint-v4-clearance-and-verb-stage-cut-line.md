---
sow: zeo-ledger
n: 208
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-20
updated: 2026-10-20
supersedes: 207
requested_by: "the Architect (progress-class lint assignment) and the council round 2 on the verb (ans_5ad1857ff417b587, the lexical rule 4 became zeo sow ledger-check); ZEO-LEDGER-SOW-207 next_three_acts, third act; the operator execution instruction of 2026-10-20"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 67733459e98c8d7623e368300a65502df5a33168
last_head_work_repo: 67733459e98c8d7623e368300a65502df5a33168
done_when: "the council clears the exact d2-check-v50.sh sha256 for the zeo-ledger carry lane, and the Architect or the council rules whether the ledger-check verb stage ships later as its own D2 version once a pinned zeo binary exists"
restaufwand: "one council clearing of one script; the verb stage is a later version that needs the verb published by zeo-rt and an admitted pinned binary, which is not mine to grant"
open_findings:
  - "The verb stage is NOT in v50: zeo sow ledger-check is not published (publisher admission NOT_GRANTED, zeo-rt) and no pinned binary exists. Until a later D2 version adds it, the D2 gate does not check progress-class references in SHIPPED ledger claims. That is not a regression from the cleared v46, which had no progress-class check at all."
  - "The progress-class lint v4 has rules 1, 2, 3 and 5 only. A dated markdown progress record that passes those rules is allowed, so a plain progress .md is not refused; the negative probe that refuses is a JSON file in a progress directory."
  - "Nine markdown progress records on the records branch have no exact-hash zeoreviewer custody review (progress-manifest-FIVE-PRIOR-REVIEWS says NINE_UNREVIEWED); they are not carried and nothing here changes that."
  - "The D2 caller (file selection, revision range, full hash checks) still needs its own review before the hook relies on the verb; v50 does not touch it."
next_three_acts:
  - "council clearing of d2-check-v50.sh by exact sha256, or its change requests"
  - "a ruling on the cut line: ship v50 now (lint v4 only) and add the verb stage as a separate later D2 version"
  - "when zeo-rt publishes the verb and a pinned binary exists: one D2 version with the verb stage and --fail-on-unparsed, for its own clearing"
ledger:
  - claim: progress-lint-v4-tests-and-mutants
    state: SHIPPED
    commit: "none — local build, scratch files under /Volumes/ZeoWork/tmp/zeo-ledger, copies filed in this commit"
    gate: "none - the tool has no make verify; its own go test and mutate.sh stand in, run by me only"
    check: "go test -count=1 in progress-lint-v4 passes (go-test-summary.txt) and mutate.sh reports mutants=39 killed=39 invalid_or_survived=0 (mutate-run.txt) on my host; no council or independent execution of these"
  - claim: d2-check-v50-probes
    state: FINDING
    commit: "none — local runs, outputs filed in this commit"
    gate: "none - local probe runs of the D2 script, not the project gate"
    check: "the D2 v50 script run on a real carry candidate (zeo-rt lane, org-integrate checkout, main 18530cce) prints progress-lint-v4 verdict PASS and result PASS (probe-positive-zeo-rt-PASS.txt); on a probe commit adding projects/dt-animationstudio/sow/dt-hud/progress/<date>-probe.json it prints FAIL rule 1 and result REFUSE (probe-negative-json-progress-REFUSE.txt); a dated markdown progress file passes by design (probe-md-progress-PASS-note.txt); the probe commits were never pushed"
  - claim: d2-check-v50-council-clearance
    state: PROGRESS
    commit: "none"
    check: "none — the clearing is the council's and has not been given; v50 is not in use"
---

**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** `HELD` · **Lifecycle:** ESCALATION

# ZEO-LEDGER-SOW-208: D2 v50, progress-lint v4, and where the verb stage goes

This SOW supersedes ZEO-LEDGER-SOW-207 as the live pointer for the D2 step. SOW-207 keeps the verb source record; its third next act (one D2 version with progress-lint v4, the pinned zeo binary and secret-path withholding) is split here, and the split is the ruling asked for below.

## What exists

`d2-check-v50.sh` is the cleared `d2-check-v46.sh` plus the progress-class lint step that v49 added, with the binary renamed to progress-lint-v4. The step logic is v49's unchanged: the pinned binary is copied into the run directory, checked by sha256, made read-only, run under `env -i` with `GIT_NO_REPLACE_OBJECTS`, in carry scope where no exception is honored, and the step fails closed unless there is exactly one `## progress-lint-v4 verdict: PASS` line and exit 0. Only the binary name, its path, its pin and the verdict string changed (DIFF-v49-v50.txt). v47, v48 and v49 were never cleared and are not edited.

- Script: sha256 `1df589d507273a0f23072ca59604e4ff8eac110f267aa54f8ea269a96c026d70`, 243 lines.
- Lint binary: sha256 `90093c0f41109f0c06f2d296c86ae6ba92092cf05ab6f872ed121517b66e8511`, 3493938 bytes, built twice with `go build -trimpath -ldflags=-buildid=` and byte-identical (binary-pin.txt). Installed read-only at `~/.local/share/zeo/progress-lint-v4/progress-lint` on this host.
- Sources: `progress-lint-v4-src/` (lint.go, main.go, two test files, go.mod, mutate.sh, exceptions.tsv).
- Evidence directory: `projects/zero-employee/evidence/zeo-ledger/d2-check-v50-20261020/` with a SHA256SUMS over every file.

## What the lint checks and does not check

Rules 1, 2, 3 and 5 (path shape, content and size, secrets, case twins). There is no rule 4 in this binary: the lexical rule 4 was dropped when the council ruled that the check must use the real ledger reader, which became `zeo sow ledger-check`. A dated markdown progress record that satisfies the four rules is allowed, because that is the class's purpose; a JSON file in a progress directory is refused.

## What was run, and what it proves

My own runs only, nothing independent: the unit tests pass; the 39 mutants are all killed; the v50 script passes a real clean carry candidate and refuses the JSON probe. See the ledger for the exact files. None of this is a council result.

## Rulings asked

1. **Clearing.** The council is asked to clear `d2-check-v50.sh` by the exact sha256 above for the zeo-ledger carry lane, or to name its changes. Until then v46 stays the cleared base and no carry uses v50.
2. **Cut line (SPLIT RECOMMENDED).** The verb stage cannot be in v50 because the verb is neither published nor admitted and there is no pinned binary to name. I recommend shipping v50 now and adding the verb stage, with `--fail-on-unparsed`, as its own later D2 version once zeo-rt publishes and a pinned binary exists, each cleared by its own sha256. The cost is that the D2 gate has no check on progress-class references in SHIPPED claims in the meantime. Cutting scope is not mine to decide; the Architect or the council rules.

## Not done and not claimed

No clearance, no use of v50 in any carry, no publication of the verb, no change to the D2 caller, no carry of the nine unreviewed progress records.
