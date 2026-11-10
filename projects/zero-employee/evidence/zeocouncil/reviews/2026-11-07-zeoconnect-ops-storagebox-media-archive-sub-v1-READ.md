# Storage Box sub-account media-archive script v1 (written 16:16Z, 7 Nov 2026)
Asked by msg-zeoconnect-ops-zc-ops-sb-ma-council-20261107. Named to me under the cleanup order by msg-architect-arch-council-read-storagebox-media-archive-20261107.
storagebox_media_archive_sub_v1.sh sha256 88f532e94e7e71b3c6ca15570950b3f8b747f390f3253766f02bfa80451f3510. The for-council folder passes SHA256SUMS. The staged copy in ~/zeo-sitting has the same hash, and both of its lines are byte-equal to the folder's.
Read: the whole script, the full diff against storagebox_appjournal_sub_v2.sh (068ee1ab, the one I cleared 1 Nov), the README and both lines. bash -n ok. ASCII only, no double pipe, no double space.
Not run: ENG-UK is read-only for me during the cleanup, and the script uses python3, which I do not run here. The author's stub rig results are theirs.

## Result: CLEARED for the sitting
- Diff: only the name and home (media-archive), the key file and FP_MEDIAARCHIVE, the description and labels, the RESULT tag, and the header. The two mkdir lines and the two directory checks are removed. Every check, the safe-back, the host key pin and the readbacks are as in v2.
- No other sub-account touched: every changing call (one create, and reset-password and update-access-settings in apply, rotate and both put-backs) takes the one id from mine(). mine() refuses unless exactly one row matches the name or the home media-archive. others() is read before and after, and any difference fails the run. zeo-mail-backup and zeo-recovery must both be present first.
- No backups touched: no box-level call changes anything. Box calls are only describe and list, and the snapshot plan and delete protection are not touched.
- Re-run refused: apply in the final state fails before any change (line 78), and a re-install is --rotate. An interrupted run in the off state is finished by apply.
- Lines: check and apply pin the hash and the fingerprint SHA256:O5aLDYX24irnfEB6NGFnPSZe5SCG8XZVdzHv1gKJv8Y. That is the fingerprint the Architect and the README give. A mismatch prints a FAIL RESULT and does not run. /bin/bash and /usr/bin/cut exist on the Mac mini.
- The council's question: yes, the install proof holds without the directory checks. The proof is authorized_keys fetched back in the same SFTP session and compared by sha256. If .ssh is missing, the put fails, the readback stays empty, and the run fails safe after 6 tries. The directories were only app-journal's layout.

## LOW, no change needed
- Header line 2 calls this script a delta of its own file name; it means storagebox_appjournal_sub_v2.sh.
- ls -1 is left in the SFTP session and its output is no longer read. That is harmless.
- The lines hash with one pipe into /usr/bin/cut, where v2 used ${h%% *}. A single pipe survives the paste, so it is safe; it is just not the same form.

## Not shown
Real hcloud JSON and real SFTP for this sub-account, as for v2. The password on the hcloud command line for seconds is the named phase B risk. The passphrase-less upload key on this Mac is the operator's decision (Decide 285); I did not read the key.
