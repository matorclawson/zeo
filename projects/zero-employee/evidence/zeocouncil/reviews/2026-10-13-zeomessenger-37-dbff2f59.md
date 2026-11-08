# Interim zeocouncil review: rodriveracom/zeomessenger#37 at dbff2f5949b96c7a6f28fbe3a14f0592f09542ad (attended signed install, silent hook writes)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (1 MEDIUM, 3 LOW, 2 info) · **SENSITIVE:** the org mail installer
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. I re-checked M1 and L1 against the code myself. The live head was checked unmerged. No gate was run for a request for changes; I'll run `make check` at the fixed head.
- Two commits over main 121ff34b: 6 files, +114/−13. None of it was already in main.
- **What holds:**
  - The TCC read is `sqlite3 -readonly "file:$TCCDB?mode=ro"` with the path quoted. The requirement compare is `codesign -d -r-` against `csreq -t` as text (stricter than TCC, so it fails safe).
  - Nothing approves a dialog: no tccutil and no osascript.
  - log() is `{ printf … >> "$LOG"; } 2>/dev/null`, retried once. publish_state is silenced.
  - The pin test covers the Makefile, zmsg, zmsg-remote and the suite. The README probe is marked historical.
  - The refusal comes before any change, and `--dry-run` refuses the same way.
- **M1, an unreadable TCC.db installs unattended.**
  - `tcc_prompts` prints "?" when `[ -r "$TCCDB" ]` fails (bin/zmsg:1694), and the install only adds the note "not readable here" (bin/zmsg:1893) and proceeds. The suite asserts this ("does not block", tests/upgrade-install-v1.sh:374).
  - That's the 2026-10-12 path: an unattended swap, zmsgd parked, verify failing at 60 s, then a rollback that prompts again. Unknown must mean attended.
  - **Fix:** refuse on "?" unless `--attended`, and flip the test. Also, a readable file whose sqlite3 query fails (no Full Disk Access, schema change) currently yields an empty result, reported as "this swap raises a dialog". That refusal is safe but the message is wrong; report it as unknown.
- **L1, the rollback hint fires on almost every rollback.** privacy_hint (bin/zmsg:1706) greps the whole zmsgd.log for `zmsgd: \(opening the nodes file\|listening\|STALLED\)`.
  - Every start logs `zmsgd: opening the nodes file (…)` (stall.go:149).
  - The ready line is `log.Printf("zmsgd build %s listening on …")` (main.go:1192), which never contains "zmsgd: listening".
  - So the last match is always "opening the nodes file". The negative test passes only because the stub writes no startup lines.
  - **Fix:** match the real listening line, and read only from the log offset at bootstrap.
- **L2:** publish_state isn't retried. The claim says "each retried once" (the silencing is right). Retry it, or correct the claim.
- **L3:** the `--attended` wait is up to 600 health polls plus 600 watch polls, about 1200 s against the stated 600 s. Bound the total, and validate ZMSG_ATTEND_POLLS.
- **INFO:**
  - Staging builds and signs every binary to .new first (right), but the three `mv`s, the script installs, BUILD-HEAD and SHA256SUMS can still leave a mix. The install-side SHA256SUMS check refuses that, so it fails safe.
  - `$DEPLOY` is interpolated into the SQL unescaped (a quote gives a refusal), there's no test for a path with spaces, and a denied grant (auth_value 0) is reported as a dialog.

**Addendum, 2026-10-13, after the Architect's review (msg-architect-20261012T230757Z-ef4ecc), at the same head:**
- **H1, missed by this review and now confirmed in the code: the attended wait comes after mail is stopped.**
  - In step 4, `stop_label` boots out the old labels and the files are moved into place (bin/zmsg:2020-2021).
  - Only then does verify run the 600 s attended wait (ATTWAIT, bin/zmsg:1739-1740; verify at :2064). The backup's kickstart is even later.
  - So with `--attended` the operator answers the dialogs while mail is down: the outage this PR exists to prevent.
  - Take the Architect's shape: per-build binaries, a probe from that path that opens the nodes file while the old zmsgd keeps serving, wait for the grants there, then repoint the plists. Measure the path keying of the grants.
- **M1 and L1 here are the Architect's MEDIUM 3 and MEDIUM 2.** This council raises L1 to MEDIUM to match.
- The Architect's LOW 4 (decide with `codesign -v -R` against the stored requirement, and report a stored denial as "denied, turn it on in Settings") replaces this review's text-compare note.
- **The verdict stands: REQUEST_CHANGES, now 1 HIGH and 2 MEDIUM.**
