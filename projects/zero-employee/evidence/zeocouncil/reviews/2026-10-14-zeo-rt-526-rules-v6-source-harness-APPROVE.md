sow: zeo-rt#526
Three separate votes at org-zeroemployeeorg@8284b526f2ada7fc520e8cd93b6006455c56ac5a. The SENSITIVE reviews were static, by the same review subagent. I checked items 1, 3 and 6 in controller-v6 myself (sha 9ab82535 confirmed). Nothing was run, no harness case was run, and no sudo or GitHub write was used. No receiving grade comes from a static review.
(A) SOURCE: paste bdd99cc793a6c575abd96bb517c20052e7032f271677aac871c30fc0c77f7734 / controller 9ab825351d546085e8be88d2e5525429c20107144d5a07d81ee43559b3a8a205 / planner 5325cf0b: APPROVE, with 3 P3 notes. All eight of the Architect's v5 items are closed.
- Integrity: the 147 outer SHA256SUMS lines, 7 packet-hashes, 141 qualification-hashes and 142 QUALIFICATION_SHA256SUMS lines all match. The base64 body equals attended-admin-body-v6.sh, the launcher check is 04f647b3, the 5 members are identical, and the only `!` is line 1's. root-observe, manifest and intended are identical to v5.
- 1 token, read by me: tok is cleared, read -s from /dev/tty (ctl:385-386), and never exported. Its only use is GH_TOKEN="$tok" on the gh call inside api() (ctl:48, 50) with a private GH_CONFIG_DIR. There is no token file, and an existing one refuses (ctl:382). xtrace is off (ctl:4). It's unset in finish (ctl:337), and the recovery text says "No PAT was persisted. Revoke its token". The harness proves GH_TOKEN reaches gh's env but not its argv, and the placeholder appears in no evidence file. Residual, documented: a gh child can outlive a SIGKILL by up to 45 s, so the operator revokes the token.
- 2: plan:65-67 refuses any ruleset outside $review_ids, org-level included, that already carries Integration 5279341.
- 3, read by me: the observer bytes are read once, hash-checked, held readonly in memory (ctl:69-75), re-hashed per call, and passed as content to `sudo -n env -i … /bin/bash -c "$BODY"` (ctl:76-81). No rodadmin-writable path is executed as root.
- 4: undo compares with bypass_actors sorted, checks id, source and name, and accepts now == want or now == the saved PUT response (ctl:20, 108, 184-186).
- 5: recover-undo needs the PID absent twice, a typed confirmation and unchanged lock hashes, and sends no signal (ctl:293-311, 372-376). An absent request dir counts as not-created (ctl:129-134). undo_all continues past a failed repo and reports totals (ctl:267-291).
- 6, read by me: finish computes PARTIAL from recorded intents (ctl:320-323), then undoes EVERY recorded repo (ctl:326-333). The result is ROLLED_BACK, or PARTIAL with an UNDO-COMMAND and the remaining repos. Never REFUSED while repos are live.
- 7: 24 new exact-reason refusal cases across both layouts, and all 120 refusals check their exact reason.
- 8: GET-only retry on 429/5xx (3 attempts, 1 s and 2 s), INT ignored during undo, and the user hop is `sudo -u rodadmin env -i … /bin/bash --noprofile --norc`, so no rc files run.
- R3: the record reads parent_policy "bypass-added", rules "unchanged", ci_clone "not-needed (empty set)" (plan:114), and it's asserted.
- The earlier invariants are unchanged: pinned parents required, clones read back before any PUT, rules unchanged, the merger only on the pull_request ruleset, canary #42 with no approvals, and the merged-row proof.
- P3-1: if an APPLIED run then fails only to clean up its lock (ctl:339-347), STATUS becomes PARTIAL and the UNDO-COMMAND is printed (ctl:349). That invites rolling back a successful apply. Use a distinct status, e.g. APPLIED_LOCK_CLEANUP_REQUIRED, with lock-only advice and no undo command.
- P3-2: the rodbot-console path authenticates with rodbot's own sudo rather than rodadmin's password. State that trust change on the operator page.
- P3-3: the observer's SUDO_USER guard is caller-supplied via env -i (ctl:80). Harmless; note it.
- Two rulings must be carried by the OPERATOR PAGE, which isn't in this packet: the copy-not-move CI design in plain words, and the If-Match residual. REVIEW-DELTA names both, but no operator-facing text does yet. I'll check them on the page.
(B) HARNESS: aggregate f8196ca7 / runner aa5de9eb: APPROVE. 177 cases (122 plan, 13 functions, 6 continuation, 10 undo, 13 API, 13 recovery), 11 scripts, 6 ordered stages. Safe by reading: pinned to ENG uid 504, functions-only prefix, all transports stubbed or the fixture gh, no sudo, network, register, journal or real token. P3: there's no refusal case for 'CI clone requires full contexts' (plan:92), identity/admin mismatch (plan:33) or exact18 (plan:119).
(C) RECORDS (documentary), delta 3d06d205..8284b526: APPROVE as additions-only.
- 1 commit, 149 files, ALL added (148 under sow526 and SOW-526).
- sow526 SHA256SUMS: 147 lines, 0 not-OK, full coverage.
- SOW-526: n 526, supersedes 525, schema_rev 17, HELD, SELF-CORRECTION.
- No secrets.
- The branch has since moved to 6ff56beb (SOW-527, the cross-host health draft). That's not covered here.
Next: the Architect's source voice, then one original ENG receiving run, then the separately reviewed operator page.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-526-rules-v6-source-harness-APPROVE.md
