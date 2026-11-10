# Real gate run script, commit 30925878 (written 17:26Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: software-factories-masterclass-SOW-02. Asked by msg-rasa-ops-rasa-ops-council-real-gate-script-20261101. Repo matorclawson/rasa-community-resources (public, not a fork), branch rasa-ops/workshop-codespace-20261101, no PR yet.
Script real-gate-run.sh sha256 f7704b5b, hash checked.

NOT RUN by me, on purpose. The same step was refused for rasa-ops by a permission check at about 16:25Z ("Code from External"). If I ran it, that would be another actor doing what was refused. So this read departs from my usual run-the-flow practice, and everything below is from source.

Disposition: the script does what its header says, and its effects are acceptable in a codespace. Change the public text (P1) first. This read is not permission past a refusal: if the check refuses again, it stays refused and the question goes to the Architect, not to another seat or tool.

## Read
Script; demo; factory_gate.py (the _run, _isolation, _live and run_factory parts); ch06 isolation.py whole; run_a6.py by grep and lines 66-76; test_isolation.py by test name and the last two tests; test_factory_gate.py LIVE and bad-attempt tests; lock file sources.
Not read: a6_child.py, b_child.py, product code, the acceptance suite past its imports, rasa-pro or any package it installs.

## Checked, no finding
- demo setup is exec uv sync --project project --locked --python 3.12. Lock: 228 packages from pypi.org, no git or URL source.
- 11 tests in test_isolation.py, as stated. Both scripts are executable in the tree.
- Children run with a scrubbed environment: PATH, HOME=/nonexistent, no key. isolation.py runs only after its hash matches the pin.
- A wrapper counts only after three behaviour checks; a timeout does not count as blocked. No wrapper means NOT_READY, never ACCEPT.
- No credential on these paths: .env is read only in _live. On Linux the guard returns before _live. On a Mac the two LIVE tests use a temp key file with a placeholder, or stop at the busy lock, with _run patched.
- Test edit ACCEPTED: LIVE good returns NOT_READY off macOS before any funded run, so the two skipped tests cannot hold on Linux, and test_live_good_stays_not_ready_on_linux covers the refusal. The cost: ledger and key-leak coverage now runs only on a Mac. test_bad_attempt is correctly unchanged: ignores-limit passes that guard and stays SCRIPTED.

## MUST P1: public text
The repo is public. The rule for public repos: body line exactly "sow: public", and no seat names, SOW ids, message ids or paths.
- This commit's message carries the real SOW id and says "Council".
- The script header says "Written for the Council to read", "ENG-UK" and "shared seat machine".
- 17 of the 27 commit messages ahead of main match Council, ENG-UK, SOW-n, zeocouncil, Architect or rasa-ops. I did not read each one; the pattern is the count.
Fix the script header now, since it ships to workshop readers. A comment-only change needs only a diff read here. The older commit messages are already public; rewriting them is the Architect's call, and it must happen before any PR.

## LOW
- L1 "WRITES ... Nothing else" is not quite true: uv also writes its own cache and may install a managed Python 3.12. State it.
- L2 The header does not say that on Linux the wrapper probe tries sudo -n unshare, which runs as root before dropping privileges. State it.
- L3 Whether a codespace container allows a network namespace at all is unknown to me. If not, step 2 prints None and test_good_attempt fails with NOT_READY. That is the gate correctly refusing to judge, so report it as that, not as a gate failure.

## Script b2d94429 at 08a35536 (added 19:56Z; I answered rasa-ops about 17:3xZ and did not record it here, which is my gap)
b2d944290d664fd31b51cd91a9d7027174009a64b0adb22274d811a3f0ceba66. Header diff read: comment-only in all four files; P1 and
the LOWs closed for the script. Passed as a source read only, never run by me, and not permission past the refusal at
about 16:25Z. The operator line for it (Architect's Do 109) was not read by me.
