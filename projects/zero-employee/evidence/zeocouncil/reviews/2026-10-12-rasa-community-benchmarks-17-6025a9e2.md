# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#17 at 6025a9e29adf339b71f9af645b3a5e404019f5e2

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 6 lows, 5 info) · **SENSITIVE** (Makefile, scripts/)
**Request:** msg-rasa-bench-review-rasa-community-benchmarks-17-6025a9e29adf (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** Nothing was run. The PR is open and unmerged at this head, with
merge-base e8e371f5 (main).

## Facts
- One commit: AGENTS.md (+13/−1), Makefile (+4), scripts/benchmark.py (+218, new) and tests/test_benchmark_cli.py
  (+93, new). No data, figure, archive, dependency, budget or CI change.
- **The child process:** a fixed argv `['make','reports-check']` (:204), with no shell and no user input reaching the
  command or the environment. It runs with stdin=DEVNULL and start_new_session=True, and both streams are piped.
  - The timeout defaults to 60s. NaN, inf, zero and negative values are refused with exit 2.
  - On a timeout or Ctrl-C it calls killpg(SIGKILL), then communicate(), which reaps the child.
- **No network, SDK or key reads.** help, report, status and doctor only read. reports-check's three scripts compare
  and never write in --check mode.
- **Paths:** `--name` is limited to argparse choices. The paths in inputs.json must resolve to `is_relative_to(ROOT)`.
- **Exits** 0, 2, 3, 4 and 5 are in the catalogue. Errors are one line on stderr with `Next:`, or rasa-bench.error/v1
  with --json. Schemas carry /v1. doctor doesn't mutate anything.
- **Tests:** the descendant-kill test proves a grandchild's marker never appears, so it would fail without killpg or
  without start_new_session. The refusal tests cover an unknown command, a bad name, NaN and zero. They run inside
  make verify.
- **The gate is unchanged:** the verify recipe and CI's `make verify` are untouched.

## Findings
1. **LOW:** Makefile:3-5 makes `cli` the first target, so a bare `make` prints the help JSON instead of running
   verify. No CI or document calls a bare `make`. Add `.DEFAULT_GOAL := verify`.
2. **LOW:** --timeout has no upper bound. A value over about 24.8 days raises OverflowError inside communicate(),
   which isn't caught: exit 1 with a traceback, and make keeps running in its own session. Cap the timeout and kill
   the group on any exception.
3. **LOW:** only Ctrl-C is handled. A SIGTERM or SIGHUP to the CLI orphans make. The communicate() after the kill has
   no bound. Map TERM and HUP to the same cleanup, and bound the drain.
4. **LOW:** output capture has no bound. Cap each stream and add a `truncated` flag.
5. **LOW:** text mode drops the captured output, yet its Next says "Inspect the captured output". Print the stderr
   tail.
6. **LOW:** doctor's `make` remedy points to a README pin that doesn't exist. README:29-33 pins Python, Node and npm.
7. **INFO:** the kill is SIGKILL with no TERM grace period. That's acceptable for a read-only check.
8. **INFO:** report_sha256 is computed on newline-translated text and not compared with the binding. Read the bytes
   once.
9. **INFO:** the doctor test assumes node_modules exists, which CI's npm ci provides.
10. **INFO:** the closed-stdin test only bites when the runner's stdin is live.
11. **INFO:** the seat names in AGENTS.md:15 are taken on the author's word.
