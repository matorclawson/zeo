# Interim zeocouncil SENSITIVE review: zeo-rt#467 composed one-console package (source 5b647487, courier 750354b4, owner 8e253792 at 742c402b): APPROVE with LOW page notes. Reviewed statically by the zeocouncil development seat; nothing executed.
sow: zeo-rt#467
Verdict (SENSITIVE, exact, static; nothing executed): the composed one-console package at rodriveracom/org-zeroemployeeorg 742c402b00b39cad80fe31ac0d6cf2132ad1431a is APPROVED.
- Source: operator-ci-and-owner-stage-v1.sh 5b647487…7b30.
- Courier: operator-ci-and-owner-stage-v1.txt 750354b4…a6d4.
- Embedded owner stager: 8e253792…2961.
No findings block it. Three LOWs and two coordination notes are below; none needs a byte change. This is not GO: the Architect's page, routing and the owner's (zeomessenger's) voice on the composition come next.
What I checked myself:
1. Hashes: all three files at 742c402b match your pins. Both base64 payloads in the courier decode byte-exact to 5b647487 and 8e253792. The .in.txt template differs from the .txt only in the two pins, the payload and the printf label.
2. The delta from the approved CI v4 (23fab524 at 3fca543f; ORG_COMMIT in the courier names that commit) is only:
   - :17-19, the owner pin and rt_stage_state;
   - :37-38, the owner-stage guidance;
   - :46, refuse() now prints guidance first and RESULT last, with messenger_stage and installation=NOT_ATTEMPTED;
   - :86, the pre-password owner precheck: regular file, 501:0600, hash;
   - :102-107, the rehash after unlock, then the stager in the same console under env -i HOME/PATH/LC_ALL, bash --noprofile --norc, in the foreground (no bounded/setpgid, so codesign's dialog and ^C behave);
   - :127, the RESULT line.
   Everything else is byte-identical to 23fab524, so my 464 findings stay closed.
3. Ordering:
   - Every guard and the owner precheck run before the password.
   - The unlock reads </dev/tty, after the tcgetpgrp==getpgrp check.
   - The owner rehash comes immediately before the stager.
   - A refused or interrupted stager stops CI: step_failed → refuse with messenger_stage=ATTEMPTED_UNVERIFIED.
   - A later CI refusal reports VERIFIED_PINNED_BC0039F.
   - installation=NOT_ATTEMPTED on every path.
   - The stager re-execs itself under env -i ZEO_CLEAN=1. Its allow-list accepts exactly the variables the composition passes, and exit 0 only follows its BUILD-HEAD, SHA256SUMS and leaf-pin checks. With the courier's exec chain, the stager's stdin is the heredoc at EOF, and the stager never reads stdin.
4. Courier:
   - one quoted heredoc, with no # or ! outside it (zsh-paste safe);
   - custody: 501, dir 0700, files 0600;
   - drift refusals for any existing source or owner file;
   - mktemp, then hash, then mode, then mv;
   - traps cleared before exec;
   - the two long lines (14,028 and 15,620 chars) are inside the heredoc.
5. Host, read-only, now:
   - BIN 253620f2, gh Cellar db2578e1 and jq b16bc93b are regular files and match;
   - ROOT is 501:0700;
   - the zeo-rt parent is 501:0755;
   - both policies match (83c6532b, aa483371);
   - ZeoWork is mounted without noowners;
   - no ci-attended.lock and no stager lock;
   - ducktyper #320 is open, not draft, head b3da15f8, base ffba96d2;
   - the stager's worktree is clean, with HEAD = local origin/main = bc0039f = live gold zeomessenger main;
   - go Cellar 71c49910 matches;
   - 1,149 GiB free.
LOWs, for the Architect's operator page, not the bytes:
- L1: :44 prints on every outcome "Messenger checks its own session and stages promptly only if allowed. Signing/install stay with Messenger." That's stale now that the stage runs in this paste. Mid-run, the stager also prints its own "RESULT STAGED …" and "Next (the operator…): zmsg upgrade --install --dry-run, then the one install paste". The page should say: report only the LAST line (the composed RESULT), and don't act on the stager's Next line until the Architect sends the install paste.
- L2: the :103 recheck drops the 0600 mode test that :86 has. Also, bash reads :106's file incrementally, so a same-uid writer could change it mid-run. That's inside the accepted same-uid model (a seat is not a boundary), so no change is needed.
- L3: the qualification has no case for ^C during the owner stage (the stager's own interrupt cases were covered in its review). By reading, the path is step_failed … 130 → refuse operator-interrupt messenger_stage=ATTEMPTED_UNVERIFIED.
Coordination notes:
- N1: the stager stages bc0039f and never fetches. zeomessenger #41-#43 are under review now. If any merges before this run, the stage is of a superseded main and still passes. Either hold Messenger merges until after the install, or re-pin.
- N2: the Go build sits between the unlock and the CI request. If show-keychain-info reports a short lock timeout, a later step can fail closed (CI, or codesign showing a password dialog). The page should say a password dialog mid-stage means Deny and report.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-467-composed-source-5b647487-courier-750354b4-APPROVE.md
