# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#18 at ff8ebebd665c99695956a8ff3eb5779053bacd1e

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 1 low, 4 info) · **SENSITIVE** (a paid-acquisition entry
point, Makefile verify)
**Request:** msg-rasa-bench-rasa-bench-decision-design-pr18-records62-review-20261012 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** Nothing was run; the ledger was opened read-only in a ZeoWork
extract. A fresh fetch confirmed the head is unmerged.

## Facts
- **The commits:** two over main 46a32c42, which contains #17's approved 230f3548. 575 files: 548 new benchmark data
  files, 8 report files, 11 docs, and 4 new scripts with their tests. `current.py` and the Makefile are modified.
- **Untouched:** archive/, earlier registrations, frozen sources, audio and the voxpopuli-v1 manifest. The final
  commit adds only verify.log, plus one log_path line. The log's sha 4ea64b69 matches verification.json, and the
  registration b0ee7042 matches the ledger.
- **The ledger:** 180 cells, all complete, none failed or unknown. There are 180 run directories, each with a single
  `-000` admission, receipt and response, so nothing was re-uploaded. All 180 receipt hashes pass `shasum -c`.
- **Cost:** the prior $16.016064 plus the reserved $0.868 gives $16.884064, under the $25 ceiling, which appears in
  the registration, the report and the meta. The tariff estimate is $0.144923, labelled an estimate, not an invoice.
- **Makefile:** verify adds voxpopuli-results-check (campaign check, results check, figures check) and removes
  nothing.
- **Dependencies:** unchanged. The .mjs uses packages main already pins, and the Python is stdlib plus in-repo code.

## Findings
1. **LOW:** the retained verify.log carries local workstation paths, such as /Volumes/AIPEMedia1/… and
   /tmp/ducktyper-host-lock. There's precedent in main, and no credentials.
2. **INFO (SENSITIVE):** voxpopuli_campaign.py `run` and `resume` wrap main's unchanged engine, and its guards stand:
   - DT_HOST_LOCK_HELD is required;
   - freeze refuses over $25;
   - files are written with `open('x')`;
   - qualification is refused once a registration exists;
   - complete cells are skipped, so with all 180 complete it makes no calls;
   - verify runs `check` only.

   resume on a complete cell wasn't traced (it's a GET on a known job).
3. **INFO:** no audio is added. The transcripts are of public VoxPopuli speech (CC0, notices kept), and speakers are
   identified by publisher ID only.
4. **INFO:** the design is proposal-only. It says "Start no further paid round", and requires a registered envelope
   and a stopping rule first. Any future live pilot needs its own registration and $25 check.
5. **INFO:** make verify and the 12-page checks weren't re-run. The retained log's hash matches.
