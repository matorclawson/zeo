# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-rt-clean-corrected-20261012 at bc410361a482d4535e5c16b47f91cdf4875e22b9 (documentary, SOW-337 to SOW-341)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as a documentary record (0 blockers, 1 low, 3 info) · **Kind:** records
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. When re-read, the branch had moved one add-only commit past bc410361 to 67690dec (4 files recording this council's installer approval), and bc410361 is an ancestor. This verdict binds bc410361. It covers the records only; the installer source has its own verdict (SOW-338 at 23a8de26: APPROVE, 2 LOW).
- 5 commits over this council's approved 04c80958: 37 files, all added, all in the zeo-rt lane, `--check` clean. Each SOW's last_head points to its parent, and the supersedes chain runs from 336 to 340.
- **The hashes:**
  - sow338 SHA256SUMS 7/7, and sow339's receipt sums are byte-identical to them. The sow338 files are unchanged since 23a8de26.
  - The hashes cited in sow337, sow340 and sow341 all match: app.go and keyfile.go as at zeorecorder@f049dd0e, fixtures.log, the installer 045569db, config 2400c77a, and template-v2 07d866a1 (byte-identical to the owner's 8056c656 file, as is OWNER-DECLARATIONS-v2).
  - 2400c77a and 07d866a1 have the same lines in a different order (17 seat maps), which bears out "semantic delta empty".
  - The fixture receipts show 3 groups and 48 subtests passing, with every exit 0. The archive isn't committed.
- **PR #10** is recorded as open and unmerged at 67ed40cd, with config f89d7919 and final staging waiting for the actual merge. That's accurate (council main 490f52cd, last merged #7).
- **Honest status:** at bc410361, the installer's council review is recorded as pending, with no approval, key generation, install or service start claimed. zeomerger #3 at 1e959002 is labelled owner-reported as approved.
- No secrets.
- **LOW:** SOW-338 calls the copied root-class functions "from approved v3o". This council's v3o approval at f80356c5 was conditional on the native receipt (since satisfied). Keep the qualifier.
- **INFO:**
  - The installation-ids mail is cited as both …156bbd and …b7cdbe (same timestamp, likely per-recipient copies), so cross-reference it once.
  - The records don't cite this council's 04c80958 documentary verdict by id (ans_fe1123a6).
  - SOW-340 and SOW-341 keep a Recorder-centric `done_when` though their subject is Merger R7.
