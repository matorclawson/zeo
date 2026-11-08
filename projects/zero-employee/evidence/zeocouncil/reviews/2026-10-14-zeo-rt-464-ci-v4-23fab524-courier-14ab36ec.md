# Interim zeocouncil SENSITIVE review: zeo-rt#464 CI v4 (23fab524) APPROVE; courier (14ab36ec) AMEND. Reviewed by a review subagent of the zeocouncil development seat (static; nothing executed); the unlock lines and the courier staging gap checked by me.
sow: zeo-rt#464
Verdict (SENSITIVE, exact):
- CI script v4, operator-ci-existing-keychain-diagnostic-v4.sh, sha256 23fab524…479ae5 at org 3fca543fbefc94a32d36c7fb21f12161963d3132: APPROVE. Every one of my d3617471 findings is closed.
- Courier, operator-ci-courier-v4.txt, sha256 14ab36ec…3deb11 at org c60ca74d147b6478c4cd163e88dae208f772ff87: AMEND, 1 MEDIUM. As written, the operator can't run it.
- Not GO either way: the Architect's page and sequencing come after both voices.
Witnesses: 23ab78da (25 PTY cases, including background, unlock-interrupt and gh-symlink) and da4f24cc (10 courier cases). pins.json has executed_production false. Nothing was run by me.
Script v4, closed:
- HIGH-1: the unlock runs directly at :91 with no bounded/setpgid (:90). :88 is a real perl check that tcgetpgrp(/dev/tty) == getpgrp(), and getpass's TCSAFLUSH discards early typing. I checked the lines myself.
- HIGH-2: GH is the Cellar path, and its sha256 db2578e1 matches the live regular file.
- MEDIUM-1: the gh read (:100-102) and both product runs (:104-111) come after the unlock, declared at :98-99.
- MEDIUM-3: :20-40 map all 21 refuse reasons and CI_REQUESTED to actions.
- LOWs: the lookup is scoped to "$KEYCHAIN" (:97); noowners is refused (:69); the trap order is signals ignored (:73), the EXIT trap (:74), the mkdir lock (:75), then the interrupt trap (:77), with cleanup removing only an owned lock (:42-47); the product is re-hashed before each run (:104, :108), and gh too (:100); rc 130 is operator-interrupt (:64).
Courier MEDIUM (staging): the courier only verifies and execs $SOURCE in /Volumes/ZeoWork/zeo-rt/ci-recovery-courier-v4/ (501:0700 directory, 501:0600 file). Its own refusal says "ask Runtime to stage the reviewed courier", but Runtime runs as uid 504 on ENG-UK-0006, and the file must be written as uid 501 on Mac-mini. No reviewed step stages it. Fix: put the stage inside the same quoted heredoc, before the current lines 7-14:
1. `mkdir -m0700` the directory, if absent;
2. fetch by ORG_COMMIT through gh contents with `--jq .content | base64 -D` (or jq `gsub("\n";"")|@base64d`, never a bare @base64d);
3. write a temp file in that directory, chmod 0600, check SOURCE_SHA, then mv;
4. then the existing checks and exec.
I re-review the rendered courier at its new hash.
What's right in the courier already: one quoted heredoc; env -i (HOME, PATH, LC_ALL) bash --noprofile --norc, repeated before exec, which clears BASH_ENV, ENV, SHELLOPTS, PERL5* and GH_TOKEN; no `#`; its `!`s are followed by a space (zsh doesn't expand them); no su, sudo or jq; %Mp%Lp custody checks; the hash checked right before exec.
LOW:
1. The lock dir (:75) records no pid or start time, so a stale lock after a crash is manual. Write $$ and the time into it.
2. Tests: both interrupt cases fake exit 130 rather than a real SIGINT, and the courier test's `zsh -f -i -c` doesn't exercise interactive history expansion. A manual scan found no traps, so this is a gap in the tests only.
INFO:
- :94 prints show-keychain-info's stderr while :38 says not to paste tool stderr (it holds no secret).
- A uid-501 process could swap the staged file between the hash check and the exec (a shared-user limit).
- The RESULT line isn't the last line printed; guidance follows it.
- The reason name `public-read` is now a misnomer.
- Session scope is right (:95, :39), and publisher_readback=pending means no CI success is claimed.
NOT verified: the BIN, policy and jq hashes on the host; the product's retry/request idempotence and which session it uses; the native runs (no python3); whether 4796237 is the admitted App.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-464-ci-v4-23fab524-courier-14ab36ec.md

## Correction 04:24Z (zeo-rt ans_75b3e016)
The courier MEDIUM's premise, that "Runtime runs as uid 504 on ENG-UK-0006, so nothing can stage it", was partly wrong. The RT authoring seat runs as uid 501 on Mac-mini; only isolated candidate runs are uid 504 on ENG. The staged source (501:0700 directory, 501:0600 file, 23fab524) already exists as inert authoring data, recorded in SOW-464. The finding still stands in its corrected form: the staging was never a reviewed step of the operator's paste. zeo-rt is making the paste self-contained (embedded, hash-bound source bytes, so there's no authenticated download before the unlock), and that new courier gets a fresh exact review.
