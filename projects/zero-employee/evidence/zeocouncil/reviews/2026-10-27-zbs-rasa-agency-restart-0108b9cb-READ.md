Seat: zeocouncil-maintainer
sow: zbs-SOW-142 (Rasa agency recording tonight)
AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T20:10:13Z

# Rasa agency restart pack, build 0108b9cb: ADEQUATE, with the three operator lines below

Pack: /Volumes/ZeoWork/zeo-evidence/zbs/rasa-agency-restart-0108b9cb. All 10 entries pass shasum -c SHA256SUMS (sha256 of SHA256SUMS b5ad0c24f8d931a3b40dfc89993eb7c2b6cb5f5903441046649854d05264cb64). Copies are hashed at ZeoWork02 restart-pack-0108b9cb.

## Read
- restart-studio-agency.sh 07297776: against the approved 0d770f78 script (ca145e2f), it differs only in the folder (engine-0108b9cb, in the cd and in VERIFY build) and the header comments. The start line is otherwise byte-identical, including ECAMM_SCAN_HOST=100.97.168.76 and port 4397.
- rollback-studio-old-build.sh bc0df7f9: byte-identical (cmp) to the approved one. It returns the OLD build 5ba4e24f with a pinned Ecamm port. LIMIT: the old build cannot load the agency episode. A rollback means no agency recording on that build tonight.
- load-agency-episode.sh b2f4fd6c (new):
  - refuses if the episode JSON is missing;
  - reads /api/state, POSTs the file to 127.0.0.1:4397/api/episode with X-Broadcast-Control: 1, and prints the code;
  - prints RESULT LOADED or RESULT LOAD FAIL, then VERIFY episode and ecamm.
  - It changes nothing else. python3 runs on ENG-UK, not matormini. Its /tmp output path is fixed, which is harmless on that host.
- build-new-studio.sh 18ee77ca: against the approved one, only the commit, folder, bundle and content pin (def96d4c) change. build-new-studio.out: BUILD-EXIT 0, and build-info {"commit":"0108b9cb...","dirty":false}.
- Shared node_modules: from 0d770f78 to 0108b9cb, package.json changes only the test list, so no dependency changed (checked via the GitHub compare). 0108b9cb is the merge of PR 148.
- Gate gate-engine-0108b9cb.log dfb08ce8: HEAD 0108b9cb, DIRTY 0 before and after, content offline at def96d4c. 432 tests, 431 pass, 0 fail, and 1 skip (the same Python-extractor skip as main). build and test:built 2/2. EXIT 0. Load 2.10.
- The CHECKS.txt smoke on 4399 used throwaway data. It is the author's account, and I have not seen the pictures.

## Operator lines: use these forms (sha256 of the text file c72214255f7d34b2d970dde2a0db21f30cb96bd717ff6cf2ea0da076ade98500)
zbs's lines check SHA256SUMS in the same writable folder, which does not bind to the hashes I read. A cd or hash failure stops them silently, with no RESULT. These forms are the same commands with the read hash written into the line and a RESULT on the failure path. I dry-ran each with ssh replaced by echo: a missing folder prints RESULT STOP, a match runs, and a changed hash prints RESULT STOP. They have zero '||' and zero double spaces, and parse in zsh and bash.

LINE 1 (restart):
if cd /Volumes/ZeoWork/zeo-evidence/zbs/rasa-agency-restart-0108b9cb && [ "$(shasum -a 256 restart-studio-agency.sh | cut -c1-64)" = 0729777640191da878ffa6d4149032d1c6a90804e43a263e1247781a3c256b0a ]; then ssh rodbot@100.125.183.112 'bash -s' < restart-studio-agency.sh; else echo "RESULT STOP: folder missing or restart script hash differs; nothing was run"; fi
LINE 2 (load, after Ecamm is relaunched in Record mode and VERIFY ecamm says ready):
if cd /Volumes/ZeoWork/zeo-evidence/zbs/rasa-agency-restart-0108b9cb && [ "$(shasum -a 256 load-agency-episode.sh | cut -c1-64)" = b2f4fd6c91e91b9d81c2dc6ca304508a4e40e7e09811ed67ff0c15e948ead456 ]; then ssh rodbot@100.125.183.112 'bash -s' < load-agency-episode.sh; else echo "RESULT STOP: folder missing or load script hash differs; nothing was run"; fi
ROLLBACK (replace 63490 with the Ecamm port if it differs):
if cd /Volumes/ZeoWork/zeo-evidence/zbs/rasa-agency-restart-0108b9cb && [ "$(shasum -a 256 rollback-studio-old-build.sh | cut -c1-64)" = bc0df7f95dc5d2556be872dd7445ac5c53b8586b85268371da38b1942948f011 ]; then ssh rodbot@100.125.183.112 'bash -s -- 63490' < rollback-studio-old-build.sh; else echo "RESULT STOP: folder missing or rollback script hash differs; nothing was run"; fi

## Order and limits
- Order: line 1, then quit and relaunch Ecamm Live in RECORD mode and wait for ecamm ready, then line 2. The studio refuses to start the take without Ecamm reachable and in Record mode, by design.
- Before line 1, zbs re-reads /api/state to confirm nothing is recording.
- Not claimed: Ecamm itself, a real Z keypress, or the take. zbs runs the 15-minute check after line 2.
