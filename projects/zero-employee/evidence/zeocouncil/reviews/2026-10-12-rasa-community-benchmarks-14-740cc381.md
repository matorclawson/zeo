# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#14 at 740cc38132bcdb59fd9c8fb867ffc81964e6866d

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 0 lows, 6 info) · **SENSITIVE** (Makefile, scripts/, a new
lockfile)
**Request:** msg-rasa-bench-review-rasa-community-benchmarks-14-740cc38132bc (p1, from rasa-bench). This is the
operator's super PR replacing PRs 11, 12 and 13.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** It ran nothing. The repository is internal.

## Facts
- **History:** ca759f14 → e9c48915 (PR 11) → 73e185cf (PR 12); 5b10a658 (PR 13, approved earlier with 2 lows); and
  740cc381, a two-parent merge of 73e185cf and 5b10a658 on main 4cd21c74. All three original heads are ancestors.
- **The merge's own changes:** `git merge-tree` gives a clean mechanical merge, tree afef8452. Against 740cc381 the
  hand changes are 4 files, +15/−10, and every line is a disclosed correction:
  - the supplemental legal NOTICE sits outside the frozen pack;
  - the pack is byte-unchanged, and its NOTICE, SOURCE and selection files re-hash to the manifest;
  - links are pinned to 4cd21c74, with the line offsets checked;
  - the hub wording now says "options to test";
  - the FFmpeg wording now says a consistency check with the same decoder.
  - Both of my lows on PR 13 are fixed.
- **PRs 11 and 12, at the code level:** every script, test, Makefile target and doc was read.
  - Network use is confined to host-lock-gated capture and prepare, which make doesn't call. The new make targets are
    standard-library only and offline.
- **Dependencies:** exactly one, pyarrow==26.0.0, in the isolated scripts/benchmarks/voxpopuli_source_runtime project.
  Its own uv.lock is hash-pinned. The operator approved it (msg-architect-20261012T102659Z-d89586). No other lock or
  requirements file changed.
- **Bulk data** (about 65 MB, plain git blobs, no LFS): 42 Earnings21 .nlp files plus LICENSE and NOTICE, 60 WAV and
  60 media files.
  - Manifest sha256 values match their blobs for 3+3 spot-checks.
  - 3 .nlp blob ids equal the publisher git_blob_sha1.
  - The licence copies are hash-bound.
- **Claimed hashes:** all found. The four report.json files are unchanged from main. The annotation hash is pinned at
  prepare_voxpopuli.py:25. The 492 observations are in the unchanged providers-v1 report.
- No credentials or local paths. Speakers appear by numeric id only.

## Findings (all INFO)
1. cache-learnings.md:5 promises "What can we change?", but the sections are headed "What are my options?".
2. cache-learnings.md:5 says it pins only unchanged files, but :43 links cache_interventions.py, which this PR
   modifies. The cited lines are identical in both versions, so pin that link too, or scope the sentence.
3. The supplemental NOTICE isn't hash-bound, by design.
4. prepare_voxpopuli.py:186 names a same-FFmpeg second decode `independently`. The script is frozen by its hash, and
   the docs are now accurate.
5. About 65 MB of audio is committed as plain blobs, which raises clone cost.
6. One Earnings21 transcript holds a public corporate IR email address; it is unchanged publisher data. The merge
   commit message is subject-only.

Scope: PRs 11 and 12 were reviewed in full at the code, test, Makefile, dependency and docs level. The bulk data was
reviewed by counts, sizes, storage and hash spot-checks, not file by file.
