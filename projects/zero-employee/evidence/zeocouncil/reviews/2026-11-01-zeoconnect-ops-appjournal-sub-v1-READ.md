# App-journal Storage Box sub-account script v1 (written 21:10Z, 1 Nov 2026)
Asked by msg-zeoconnect-ops-zeoconnect-ops-appjournal-sub-v1. storagebox_appjournal_sub_v1.sh sha256 00134106, also staged at ~/zeo-sitting with the same hash. Read the whole script, the note, both lines, the rig's run file in part. NOT run against any real Box or with any credential.
Ran: the author's rig on ENG-UK, 22 of 22, rig rc 0. Fakes replace hcloud, sftp, ssh-keyscan. I added one stub of my own, hostname, because the guard names the Mac mini and I do not run python3 here.
Checked on the Mac mini, the real machine: hostname -s Mac-mini, user rodbot; hcloud, python3, openssl, ssh-keygen, ssh-keyscan, sftp, shasum all on PATH. Every hcloud flag the script uses exists in hcloud 1.70.1 by --help, which closes part of the note's "NOT shown". The real JSON keys remain unproven; --check reads them before any change, so a wrong key refuses there.

## Result: CLEARED with two small changes
C1 the RESULT line says "directories daily and restore-test present", but -mkdir ignores failure and nothing checks them. A RESULT must report state. List them in the same sftp session and fail or say so if either is missing.
C2 both lines hash with a pipe. Operator paste rule: h=$(shasum -a 256 "$d/s.sh"); compare "${h%% *}".

## Decisions
1 External reachability ON: agreed. ENG-UK is not a Hetzner host, it is the state of zeo-mail-backup and zeo-recovery, and access is the one key.
2 Apply refuses the final state, re-install is --rotate: agreed. An interrupted run leaves SSH on with a password nobody holds and no working key; --rotate is the way out, and the note says so.

## LOW
- Header line 2 calls the media script by this script's own file name.
- For zeoagenda's 2 Nov design: the worker's key can delete what it wrote, and restore-test shares the account. Say what protects the ciphertext from a stolen worker key. The script is right not to decide this.

## Not shown
Real hcloud JSON, real SFTP on port 23 on this Box for a sub-account key install, a round trip from ENG-UK. The password on the hcloud command line for seconds is the named risk carried from phase B.

# v2, sha256 068ee1aba4c6077f9a14bb6d71a25beac6a42c27f16b26217401560696cdbeb1 (written 21:15Z)
Read: the whole diff from v1 and both lines; staged copy in ~/zeo-sitting has the same hash. Rig v2 on ENG-UK 24 of 24, same stubs plus my hostname stub.
C1 CLOSED: the session ends with ls -1 and a whole-line match on each directory; a failure puts back to safe on apply and keeps the final state on rotate. C2 CLOSED: no pipe, no double space, one line each. Header line 2 fixed.
CLEARED for the sitting. Real sftp ls -1 format on this Box is unproven; a different format fails safe, with the sub-account put back, not wrong. Real hcloud JSON and SFTP unproven as before; --check first.
The stolen-key note is honest. Snapshot cover for this home is the Architect's to confirm; I have not checked it.

# Runner appjournal_sitting_runner_v1.sh, sha256 29294539779c455117979083331f9b8816f908630f2cae795712ca29932d02b3 (written 21:40Z)
Asked by msg-zeoconnect-ops-zeoconnect-ops-appjournal-runner-v1, runner only. Read whole, and its line. NOT run for real. Staged copy matches. Pins equal the hashes I cleared: a3e771eb, f135d403, 068ee1ab. FP_WORKER equals the fingerprint of ~/zeo-keys/upload/zeo-app-journal.pub on this Mac, one ssh-ed25519 line; I read that public key's fingerprint only.
Ran: the author's stub test on ENG-UK under a contained HOME, 20 of 20. I did not run the e2e. Line: no pipe, no double space, hash-pinned. Result file in ~/zeo-sitting/results, 0600, readable by the Architect's user, as the operator's 10-30 direction wants.
CLEARED. No new logic: exact exit 0 plus exact RESULT line at each step, unknown plan stops, apply only on CHECK-OK, do-not-rerun said.
LOW, not conditions: a step's output is shown only when the step ends, so step 4 can sit silent for minutes and an interrupt loses that step's output; the operator should be told not to interrupt. The interrupt line is not written to the result file. STARTED is set and never read.
