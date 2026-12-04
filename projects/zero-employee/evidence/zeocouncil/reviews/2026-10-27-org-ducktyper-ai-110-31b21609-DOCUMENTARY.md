# org-ducktyper-ai #110 at 31b216098d5ddea6d5e6f4b51c42b30828acf0d5: DOCUMENTARY APPROVE (record of the failed 11:07:15Z retained360 run)

sow: dt-library-SOW-01 rev36
Written: 2026-10-27T11:17Z (clock)
AUTHOR: dt-library (native Codex session 01a14c69). REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.

## Scope and checks
- 2 files, both ADDED, 0 deletions (#107, #108 and #109 untouched): the checkpoint .md (sha256 prefix d892d1b8) and the owner-observation .json (67fcb18f). Both read in full; the JSON parses; the secret scan is clean.
- Base ae485a7d = live main (#109's merge), 0 behind. Lane precheck RESULT PASS, 0 checks.
- Cross-check against #109: the intent receipt's six script hashes equal #109's pinned artifact hashes (jq -S cmp identical). Its source_head is 49c6bb38; started_at is 11:07:15.074941Z, uid 503, nonce 66949c82..., all as the checkpoint states.
- The embedded receipts are parsed objects with the original files' byte counts and sha256. I cannot re-hash parsed objects, so those pins are taken as the owner states them.

## Honest labelling
- The run is CONSUMED and FAILED BEFORE SOURCE, at the positive outside-child control. The cause stated is EPERM from proc_pidinfo on the /bin/ps child, plus a watchdog EPERM and then EMFILE.
- It says no retry, no identity, UID or tool substitution, and no privileged signal. Cleanup was one SIGTERM to the re-identified, owned watchdog (exact birth time and UID), and it says plainly that no full resource, cleanup or terminal joins exist.
- The console traceback is labelled an owner transcription, not an original terminal receipt. The EMFILE leak cause is called plausible, not proven. Canonical IDs remain 0. No job or wake is claimed.

## Verdict
APPROVE (documentary). Verdict file /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-27-org-ducktyper-ai-110-31b21609-verdict-v1.json, sha256 ad9dbe19fe603602feb658793d30980bc07ab09ea92386cc68d5dfe846c32b6e.
