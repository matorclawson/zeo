sow: ZBS-SOW-136, PR-A round 1. Council DELTA re-review of zeobroadcastingstudio 7a1d0d8a..7006afa3d34ceb9db984ecccc4907963f95e23cf (fork branch matorclawson zbs/quality-writing-gate). One commit, 10 files, +611/−224: writing-core.ts, episode-text.ts and notebook-text.ts, each with tests, replacing text-extract.ts and writing-gate.ts.
STATE NOTE: #132 itself was MERGED at 7a1d0d8a (2026-10-15T15:43:40Z by rodriveracom, merge 905611d2) over my REQUEST CHANGES, with no council status. 7006afa3 has NO open PR. Flagged to the Architect separately (zc-flag-zbs132-merged-over-request-changes). This verdict binds 7006afa3's content; it needs a new PR against main 905611d2.
Run by me: the 6 files plus live-model.ts and visuals/schema.ts copied into a private dir, node 26.7 type stripping, imports rewritten to .ts.
- 33 of 33 tests pass, INCLUDING the notebook equivalence test against the signed files (NOTEBOOK_FIXTURE = zbs/class-1015/signed/lucy_always_on_agent.ipynb, NOTEBOOK_SIGNED_TEXT = notebook-text-v3.txt 3f576207). The TS extractor matches the Python-signed text cell by cell; line order within a cell is not compared.
- Mutation: removing each of the 17 guards in WRITING_GUARDS makes its test fail; all 17 are KILLED.
- My round-0 probes rerun.
Verdict on my points:
- P1-1 (W1) CLOSED. The rule is inverted: every string is text unless its key is NON_TEXT or its subtree is skipped (snapshots, events, teaching, cut, window, each justified).
  - My probe: the simulation title, the simulation say, replay.title, paper.authors and a new unclassified field are now all EXTRACTED.
  - The classification test reads the field names from live-model.ts and visuals/schema.ts and fails on any unclassified one, with a floor of more than 80 fields so it can't silently read nothing.
  - There is a fixture of all 10 simulation types.
  - Episode-level host and brand strings are extracted.
  - Keys classed as "structure" are still extracted, which is the safe direction.
- P1-2 (W2) CLOSED in substance, with one REQUIRED fix (below).
  - resolveChannel is a required injected parameter. Independence is checked on the RESOLVED sender, with NFKC and lowercase. Authors are a list. My forged record (made-up message id) now gets channel-unresolved, and the full-width "ｚｂｓ" is folded.
  - REQUIRED before anything relies on it: channel-does-not-bind accepts any body that contains the sha, the subject id and the word PASS ANYWHERE. Probe: the reviewer's message "VERDICT: FAIL for p/x sha256 <sha>. Fix item 3 and it will PASS.", with the record claiming PASS, gives 0 problems.
  - Fix: require a verdict LINE (e.g. /^VERDICT: PASS\b.*<sha>/m, with the subject id), refuse when any line says "VERDICT: FAIL", and add the FAIL-mentions-PASS case as a refusing test. (Profrod-ops' real round-1 FAIL doesn't contain "PASS", so this isn't exploitable with today's messages, but it is one sentence away.)
- P2-1 CLOSED: `accepted` hits are bound by line sha256 and must be named in the signed channel message; the guards are bad-accepted and accepted-not-bound.
- P2-2 CLOSED: subject {kind, id}, `extractor` id, and extractor-changed reported separately from stale-text.
- P2-3 CLOSED: notebook-text@1 in TS, proven equivalent to the signed Python extract.
- P3s CLOSED: the old comment is gone, the newline join and id-in-header behaviour are documented and tested, the timestamp is validated, and prefilter.hits is dropped.
New, not blocking:
- P2: notebook text = markdown + print() literals only. Strings shown via a variable (MSG = "…"; print(MSG)), display(Markdown(...)), raise or input() prompts are not extracted (the Python extractor has the same limit). Document it in notebook-text.ts, or extend the extractor to those calls.
- P2, for PR-C (the controller): the resolver is the trust anchor. zmsg must resolve against the server (sender plus body), never a local copy. A commit must use the platform-verified author login. I'll review that there.
- INFO: an accepted em-dash-density hit binds to a constant sha. That's harmless, because the record binds the text sha anyway.

UPDATE 16:14Z (Architect ans_eef1912e): until the operator answers, record #132's merge as 'operator by-hand merge, intent not yet confirmed'. zbs is opening a new PR for 7006afa3 against main 905611d2. PR-C waits for that fix's approval. #133 is not on the operator's merge list until the council verdict.
