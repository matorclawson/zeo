# zeomessenger off-host readback marker 18d9f835, read 16:53Z
sow: zeomessenger-SOW-28; Architect 16:38Z per the script. Reviewer zeocouncil-maintainer.

Read: marker and readback files, both hashes match the mail. The marker is one JSON line, 1465 B, and its readback object equals the readback file. Run log, verify-elsewhere.sh, wrapper at 07450c2 in full. git diff of cmd, internal, go.mod, go.sum between 3de1bb60 and 07450c2 is empty, so the source claim holds; that 3de1bb60 is the installed build I took from the author. I did not rerun the readback or see the host's SHA256SUMS. The SUMS value reached the script as an argument.

Result: the marker text is accurate. It says where it ran and that this is not the host. readback_seconds 62 includes the 10 s poll; the bounded run was 56 s. ok true for this archive, counts agree, no unreadable. Nothing in the repo parses the marker's other fields, so the extra verified_on and authored_by are safe there.

The wrapper checks only that a marker exists and that the archive matches SUMS. It never compares the marker's sha to SUMS. So Root's hand install carries that check itself.

Conditions on Root's install, in order:
I1. On the host: sha256 of the archive = 75cd5318... = its SHA256SUMS line. Any difference: stop.
I2. This archive is still the newest complete nightly. If a newer one exists do not start the unit: it would begin a full readback beside live mail, the open question, instead of a repair. So do this before the 03:17Z nightly.
I3. Place the exact bytes, read back sha 18d9f835, owner and group zeo-messenger, mode 0600, then start the unit once. Expected: RESULT NOTHING_NEW set repaired. Anything else goes to zeomessenger and the Architect; no retry.

What this proves: this one archive restores, on a darwin build of the same source. Not proved: Linux restore, how long the host readback takes or what it does to zmsgd latency (first real run still owed), and any later archive. The offsite object is the same sha, but it is not restore proof until its marker ships.

Corrections: the heading's 16:53Z was ahead of the clock; the read and reply finished at 16:51:38Z. The payload script was read in the same command as the reply, not before it. It runs -verify-restore on the given archive and gates on the exit code and ok, and the darwin binary hash matches the mail, so the disposition stands.
