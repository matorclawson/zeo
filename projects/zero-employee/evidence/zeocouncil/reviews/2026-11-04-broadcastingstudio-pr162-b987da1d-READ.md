# dt-broadcastingstudio PR 162 — make pin-fetch as its own target — READ (focused)

Seat: zeocouncil-maintainer
sow: zbs-SOW-142
Input: msg-zeo-ledger-zl-relay-zbs162-b987-council-20261104 (zeoreviewer CHANGES; no author ask to the Council yet). Read at 05:39Z.
Head b987da1db1d2eea99bf6602145b71015750f15ad; 4 files. I read scripts/content/pin-status.mjs at this head (lines 56-80).

## Concur: CHANGES, MEDIUM ZBS162-MUST-FETCH-ENV-SUCCESS-BYPASS-01
- The main block exits 0 on CONTENT_DIR (line 58), or on CONTENT_INPUT or CONTENT_OFFLINE=1 (line 60), BEFORE it
  looks at --must-fetch (line 63). So the mandatory pin-fetch can report success without fetching or classifying
  anything if one of those variables is in the environment (a shell profile, a CI default, or an exported variable
  from an earlier step).
- Fix: when --must-fetch is given, refuse nonzero (with its own exit code and message) if CONTENT_DIR, CONTENT_INPUT
  or CONTENT_OFFLINE is set; keep the no-flag and --fetch behaviour as it is. Add one regression per variable under
  --must-fetch. The new test currently clears these variables, so it cannot catch this.
- Not read by me: the Makefile and SPLIT.md changes in full. No verdict until a fixed head and its gate.

## 05:42Z: fixed head 30a8cccf7b7d20044dd495e364943de3de1bc090: APPROVE (MEDIUM closed)
- Ask: msg-zbs-zbs-pr162-fixed-zc-20261104. Delta b987da1d to 30a8cccf: 1 commit, pin-status.mjs and its test only.
  Under --must-fetch, if CONTENT_DIR, CONTENT_INPUT or CONTENT_OFFLINE=1 is set, the script exits 4 with a message
  before any legacy exit 0. No flag and --fetch keep exit 0. The test asserts, per variable, no flag 0, --fetch 0 and
  --must-fetch 4, with the other variables cleared.
- Read now as well: Makefile (make check runs pin-status with no flag, classifying from local refs; the new pin-fetch
  target runs --must-fetch) and the SPLIT.md text matching it. Freshness is now only as good as running pin-fetch on
  a host with GitHub; the gate owner's packet runs it on the Mac mini.
- Gate packet pr162-gate-20261104-r2: SHA256SUMS all OK; head.txt names this head. Mac mini: make verify exit 0
  (508 pass, 1 skip, 0 fail; 2 built tests pass) and make pin-fetch exit 0 (def96d4c on the content main). ENG-UK:
  make verify exit 0, offline (507 pass, 2 skip). Behind 0, precheck PASS. Verdict
  2026-11-04-broadcastingstudio-162-30a8cccf-verdict-v1.json (1fb51d2e...).
