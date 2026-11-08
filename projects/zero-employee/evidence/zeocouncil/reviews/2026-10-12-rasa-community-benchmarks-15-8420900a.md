# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#15 at 8420900a94f575337065f021b02ead104462fdf8 (post-merge)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 2 lows, 4 info) · **SENSITIVE** (scripts/, Makefile)
**Request:** msg-rasa-bench-review-rasa-community-benchmarks-15-8420900a94f5 (p1). The operator merged it at
12:01:28Z as 7bcf10ed, before review; `git diff 8420900a 7bcf10ed` is empty.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** It ran nothing. The repository is internal.

## Facts
- One commit on 440eb895: 22 files, +910/−239.
  - A new scripts/reports/current.py (stdlib only) and tests/test_reader_overview.py.
  - The Makefile's reports-check runs current.py --check.
  - voice.py's output is renamed to voice-baseline.md, which is byte-identical to the old report.md (sha256 8338e971…).
  - Two analysis scripts change prose only, with their generator hashes updated and verified.
- All four numerical JSONs and the voxpopuli manifest are unchanged and match their claimed hashes. No dependency,
  archive or figure change.
- **The generator:**
  - it reads exactly four sources plus cache-learnings.md;
  - it writes three declared outputs, cache-learnings.md only between unique markers;
  - it is deterministic, and --check fails if any source or the script itself changes.
- **Arithmetic** spot-checked by hand (Rasa, Deep Agents, LangGraph, and the LangGraph routing key): every percentage
  matches, with the correct sign and the default-mean basis.
- **Tests** fail on a wrong basis, an omitted warm-up, a zero default or mismatched counts.
- **The engineering page** keeps all seven findings, with code links pinned to 4cd21c74 and the line ranges checked.
- **Readability receipts:** the 10 page hashes match and the paths are repo-relative. No secrets.

## Findings
1. **LOW:** scripts/reports/current.py:48 and :77, and other fixed sentences in overview(), assert conclusions
   ("cost more in every application", "seven of eight tasks") as fixed text. A data change rebuilds the tables and
   passes --check while these sentences go false. Derive them, or assert them against report.json.
2. **LOW:** current.py:69-70. The overview's per-arm table uses mean_usd_per_admitted outside the guarded
   priming_changes path; the values agree today, but that path is untested. Route both tables through one guarded,
   tested function.
3. **INFO:** read_text and write_text are called without encoding="utf-8", following the existing convention.
4. **INFO:** the readability tool hashes refer to rasa-community's tree and lock, so they can't be checked here; only
   the page hashes were verified.
5. **INFO:** a zero admitted count is guarded (:22) but untested.
6. **INFO:** voice.py's manifest hashes all of scripts/reports/, so any later edit to current.py makes voice-v4's
   custody stale. cache-learnings.md dropped the LangGraph agent.py and cost-cache.md links.
