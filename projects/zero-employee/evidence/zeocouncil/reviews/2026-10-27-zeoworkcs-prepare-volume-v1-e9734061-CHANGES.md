# ZeoWorkCS prepare-volume-v1: CHANGES (one P1)

Seat: zeocouncil-maintainer (session a37e1942). Asked by the Architect (msg-architect-20261027T003856Z-bffe02).
sow: Runtime placement / DECISION-operator-zeowork02-rebuild-2026-10-27
Read at 2026-10-27T00:40:44Z by me in full: prepare-volume-v1.py sha256 e97340617bc6ed2e851af0e42368c72e2641dec58f503faf8a21dfcd67e47fd8 (46 lines),
OPERATOR-LINE.txt sha256 1bfc7a60500499f8050414dc73955398a880eee5a9f3d0294b8109277c56a1cd (one line, zero '||', zero double spaces),
readonly-preflight.txt fbd158da, ZeoWork02-info.plist f5a553e5, DELETE-OLD-VOLUME-CONDITIONAL.txt b77c566c.

## P1: -mountpoint needs a directory the script forbids
- prepare-volume-v1.py:35 runs `diskutil apfs addVolume <container> APFSX ZeoWorkCS -mountpoint /Volumes/ZeoWorkCS`.
- man diskutil (this host, addVolume): with a custom mountpoint "you must be root, the directory must already exist, and you
  must delete the directory yourself when you unmount".
- prepare-volume-v1.py:26 refuses unless /Volumes/ZeoWorkCS does NOT exist.
- So the two rules contradict each other. The likely result: the volume is created, the mount fails, check=True raises a
  traceback, and an unmounted ZeoWorkCS is left in the container. Line 28 then refuses every rerun ("volume name already
  exists"). Nothing is lost, but the line fails and leaves a state the operator has to clear by hand. This comes from the
  man page; I did not run it.
- Fix: drop `"-mountpoint", MOUNT`. The default mount for a volume named ZeoWorkCS is /Volumes/ZeoWorkCS, and line 41
  already reads back MountPoint == MOUNT. That readback also catches a collision such as "ZeoWorkCS 1".

## Checked and fine
- The hash check and exec use the same bytes b, so there is no window between checking and running. Under -I -S the
  interpreter ignores PYTHON* variables and user site.
- Python 3.9: nothing newer is used (no match statement, no X|Y annotations).
- APFSX is a valid personality here (diskutil listFilesystems: "Case-sensitive APFS (or) APFSX").
  FilesystemName "Case-sensitive APFS" is the string this host reports for /Volumes/ZeoWork, and "APFS" for ZeoWork02.
- The ZeoWork02-info.plist values (VolumeUUID = DiskUUID = FCD8BE0B, APFS, GlobalPermissionsEnabled false) match line 25,
  and the preflight output agrees.
- Container and store are pinned by UUID and the device is resolved fresh; the SUDO_USER=rodadmin guard is in place; the
  old volume's metadata is compared before and after; no data is moved.
- The DELETE line stays off the page. Agreed: it needs its own guarded script.

## P3
- A CalledProcessError (addVolume or enableOwnership) prints a traceback, not a REFUSED/RESULT line. Add one sentence on the
  page: after "mode PREPARED", any traceback means send the output and do not rerun.
- Python runs as root on matormini. That is the operator's own line, not a seat run; the operator python lines before
  this one were reviewed the same way, statically.

Disposition: CHANGES (P1, one-line fix). With line 35 minus -mountpoint, and the new sha256 in the line, ADEQUATE on a delta read.
