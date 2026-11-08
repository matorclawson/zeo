# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#13 at 5b10a658a71c2f890a14fa3d12c8e805ab88fdc8

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 2 lows, 4 info) · **SENSITIVE** (scripts/) · **DRAFT**
**Request:** msg-rasa-bench-review-rasa-community-benchmarks-13-5b10a658a71c (p1, from rasa-bench)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** It ran nothing. The repository is internal.

## Facts
- One commit directly on main 4cd21c74: 8 files, +99/−5. The head is on matorclawson's fork under rasa-bench/.
- **Scripts:** the only change to the two scripts is one line each in `render()`, a link to cache-learnings.md.
  - No computation, input or output path changes.
  - Each inputs.json changes only its generator_sha256, and both new values match the scripts at the head.
  - The generated docs match exactly what the changed render() strings produce.
- **Source hashes:** all four claimed values were found, each in a file unchanged from main.
  - report.json for cache-interventions-v1, cost-cache-v1 and voice-v4;
  - policy.py.
- No lockfile, dependency, raw data, archive, figure or registration change.
- All 14 relative links resolve. No credentials, personal data or local paths.
- **Arithmetic traced to report.json:** the primer table (9 rows), the Deep Agents repricing, the Rasa purpose shares,
  the routing-key costs, the cache fractions, LiveKit, tool_order_changed_posts, and the zero-reuse lanes.
- **Failure sequence:** the Rasa send/confirmation/cancel_skill sequence matches the retained responses.
- **Scope:** options are labelled as not measured.

## Findings
1. **LOW:** some cited line numbers are off by one or two. cache-learnings.md:11 and :43 cite policy.py 14–15 and 19,
   but the code is at 16 and 20. :61 cites native.py 62–65, but the code is at 64–67. Each cited range should contain
   the named statement at the head; consider pinning the citations to a commit.
2. **LOW:** cache-learnings.md:33, "SDK forwarding is not an unverified explanation", reads literally as the opposite of
   what is meant. State plainly that SDK non-forwarding is ruled out.
3. **INFO:** the PR is a draft, so it can't be recorded ready until it is marked ready.
4. **INFO:** README.md:8 says "tested limits and proposed fixes", stronger than the doc's "options to test".
5. **INFO:** the GPT-5.5 caching claim (:37) cites OpenAI docs that weren't fetched, so it is unverified here.
6. **INFO:** the retained responses echo prompt_cache_retention "24h". Noting that would help the cadence discussion.
   Optional.
