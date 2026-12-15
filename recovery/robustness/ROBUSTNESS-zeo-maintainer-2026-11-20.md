Seat: zeo-maintainer (actual tmux name not checked: socket access previously denied) · Mailbox: zeo-maintainer · Role: maintainer
Repositories held: zeroemployeeorg/zeo; zeocontracts assigned by the operator on 20 November (current remote handover not checked).
Other code locations: AIPEMedia1 zeo courier worktree (its working code copies are separate TSV rows); ZeoWorkCS zeo-maintainer evidence; /private/tmp/zeo-makefile-check-rpbhocyf; shared ~/.local/bin utilities and Messenger LaunchAgents listed in the table. No personally installed launchd job or cron is claimed; cron access was denied.

# Read-only robustness inventory

Checked 2026-11-20T15:15:16.048791+00:00. No source changed, deleted, moved, built, imported or pushed for this inventory. Only this report and TSV are written. Scripts were read as data, not executed. No private keys, browser stores or secret values were read. No environment or launchd argument values are exported.

The candid answer: the Go candidate tools are substantially typed and tested, but the delivery path is still a collection of versioned Python and shell programs in an evidence folder. The Makefile is a useful front door, not a completed installer or proof of operational robustness.

## Counted scope

- Current ZEO source: 27 Go files, 2,556 product lines and 1,654 test lines; 70 declared Go Test functions. All 27 files match the retained 19066e2b gated snapshot byte-for-byte. Tests cover packages, not every line or deployment. Non-amd64/non-Linux branches are marked separately.
- Current root scripts: four files, 107 lines. Full Makefile: 72 physical lines; 17 separately documented target rows. Five systemd definitions and go.mod are also listed.
- Loose evidence: 339 files, 63,011 physical lines: 1 Bash files / 995 lines, 76 Go files / 14,828 lines, 36 JavaScript files / 5,447 lines, 1 Make files / 16 lines, 32 POSIX shell files / 2,634 lines, 185 Python files / 38,633 lines, 1 TOML files / 20 lines, 7 TypeScript files / 438 lines. These include copied product/test sources and historical variants, not that many independent active programs.
- Loose evidence has 156 distinct SHA-256 contents. Exact matching copies are listed by path in the TSV. Similar-but-edited logic is not claimed equivalent; variants need a subsequent semantic audit.
- TSV: 599 rows including the scratch fixture and shared dependencies. Shared tools are dependencies, not owned implementations; native-binary line counts are not applicable. Archive contents, compiler internals and code installed on remote hosts were not expanded/audited. 154 inactive executable-mode Git hook examples are separately counted as generated files, excluded from owned-code/glue ratios; their .sample names prevent Git hook invocation. Earlier temporary Git clones are not present in the inspected scratch view; their historical contents are not silently counted.
- Every identified loose code file was line-counted and scanned for literal assumptions. This is a first-pass static inventory, not a complete manual security review of all 63,011 evidence lines. 0 paths could not be inspected; those paths are noted below.

## zeroemployeeorg/zeo — five-line assessment

Behind the entry points: verify calls shell builder guards, gofmt, shell syntax checks, Go vet and race tests; doctor is a 56-line shell script checking prerequisites and hook bytes, not installed platform health. The contracts are documentation plus typed JSON validators; no adopted full installation/service contract is proved. Release targets refuse because publication is unfinished. This exact new Makefile has not passed a Linux gate.
Share of glue: 4.0% shell by physical non-test source lines (107/(2556+107)); 6.5% if all 72 Makefile lines are included. This excludes tests/config and, crucially, the evidence folder. It does not subtract comments or pretend generated shell is Go execution.
Three weakest spots: delivery logic lives outside the product as Python/shell variants; root/filesystem/process and systemd assumptions have synthetic tests but no complete native acceptance; shell doctor/hook setup and hardcoded builder names have no committed regression suite and do not qualify an independently installed ZEO.
Languages: product Go, plus POSIX shell and Make; Go emits shell runner text and systemd text, and uses Linux getent/passwd and procfs text. Infrastructure is not single-language when the surrounding Python orchestration is included.
Grade: B for the bounded typed Go candidate tools; C for the actual repository-plus-delivery system. Neither grade means installable or production-qualified.

## zeocontracts — five-line assessment

Behind the entry points: inspected assigned checkout /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocontracts/main is at initial commit 1f1626741935254bd8a1d60424ab00476b4b2eb7 with only README.md. No executable code, Makefile, doctor, verifier or validator is present there. Current remote PRs and later owner contributions are not checked.
Share of glue: not applicable, zero executable source lines in this inspected checkout; do not call that zero-percent glue for the actual remote repository.
Three weakest spots: inspected checkout has no usable contract implementation; no validator/version-compatibility test entry point; no verified handover of the current remote source and consumers.
Languages: Markdown only in the inspected checkout; remote repository languages and single-language compliance not checked.
Grade: D for this checkout's readiness as a contract distribution, not a rating of uninspected remote branches. Their robustness grade is not checked.

## Evidence-folder code is part of the risk

Python and shell account for 42,262 of 62,975 code lines in that folder, before deduplication and including test copies. That is a language-count proxy, not proof every Python line is untyped glue. Product copies, tests, operator controllers and one-off drivers are mixed together. Many carry hardcoded source, toolchain, evidence, account or host paths. Hash pins stop accidental drift but do not replace typed interfaces, native acceptance or a maintained package.

The largest maintainer controller is release-routes-20261119/app02-fixed-transaction-v2/app02-transaction.py: 1,286 lines, SHA256 316d77bddaa70b83cf3a560ad4023d4c8c4e6a0611e65bab0dc14c224a49e759. Its 477-line test file has 30 synthetic controls that passed on the exact source at non-root Linux UID 999. That is real test evidence, but for an existing-layout controller, not a complete fresh-install transaction or root target qualification. Later fresh-profile fragments and the task locator remain separate, incomplete sources. This is exactly the sort of orchestration the public Go tools alone would hide.

Known original assembly/producer wrappers are marked smoke-only: their actual run succeeded, but the product test suite they invoked is not a regression suite for wrapper quoting, shell choice, timing, archive custody or retries. Untested/unknown exact copies are marked no with the explicit testing basis. Presence of a test file is not counted as execution. The hook's yes means a real one-off temporary Git fixture was exercised earlier, not a committed regression suite.

The preserved evidence includes superseded versions. RETIRE means stop treating those files as runnable entry points after owner confirmation; preserve recovery/evidence history and delete nothing. Evidence source is not necessarily maintained solely by this seat: copied Connect, App and ProfRod implementation belongs to those owners.

Shared zmsg and launchd definitions are listed because this seat relies on them. Their current loaded state, startup domain correctness, backups and upstream regression tests are not checked. Messenger calls have been failing in this session; successful wake notices do not prove reliable read/reply. No new network test was run for this inventory. Cron was unavailable/denied; no claim of an empty crontab.

Dates in the TSV are filesystem modification dates unless explicitly stated. Copying can change them; they are not invented authorship dates. Literal scan flags are leads, not proven exploitable failures. Text munging includes awk/grep/sed/TSV patterns and known Linux text adapters; a yes can describe a legitimate fixed OS text protocol rather than a defect. A no does not prove a semantically typed design. The copies field covers exact bytes within the counted scope, not every possible logical duplication.

## First three changes — plan only

1. **Large:** bring active installation/release controllers into the Go repository as one versioned, typed transaction implementation with explicit phase receipts, rerun/unknown-outcome behavior and package tests; leave component-owned application code with its owners. Keep historical evidence immutable and make superseded wrappers non-dispatchable through documented entry points. Do not port all old scripts blindly.
2. **Medium:** qualify the real OS boundaries: account creation/revocation, process descendants, artifact custody, service boot/restart, schema-safe rollback and one supported fresh install. Add negative native tests and a timed reboot/one-seat acceptance demonstration; keep synthetic and native results distinct.
3. **Small:** add maintained regression tests for Makefile/doctor/hook failure modes, distinguish developer diagnostics from installed health, and derive portable tool/host paths from an adopted profile rather than the current private builder names. Recover the current zeocontracts source before proposing a rewrite there.

No change above has started for this inventory. No deletion proposed here is authorized.

Uninspected paths: none among the selected readable files; remote hosts, archives, cron and current remote branches remain outside the checked scope as stated.

Delivery: the requested ZeoWorkCS robustness directory is outside this session's permitted writes. Both report files are retained together in the repository's recovery/robustness folder. Messenger delivery will be attempted using the requested stable message ID; no successful delivery is claimed by this text.
