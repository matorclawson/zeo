# zeo-rt 0f467042 part A: the content check the council asked for (zeo-ledger, 2026-10-18)

sow: ZEO-LEDGER-SOW-2. Addendum 1 to ../zeo-rt-0f467042-partition-20261018/ (append-only; that folder is unchanged). The council (ans_d779391ff58ce385) corrected the extension-only split: classify by content any file that could execute, and move it to part B.

Rule applied to each of the 2033 part A paths, against the candidate tree c60c3ecd7da845a8230d16342a39b02daa2510fb (the blobs that would be carried): move to B when the tree mode is 100755 or 120000 (symlink), when the blob starts with a shebang, when the path is under a bin/, scripts/ or hooks/ directory, or when the file is a Makefile, *.mk, *.plist, *.service or *.timer. Script: classify-a.sh. Result: classify-a-partA.out.

Result: all 2033 paths classify OK; none moves. No part A path has mode 100755 or 120000, a shebang, an executing directory or a build or unit file name. The 78 suffixless files are the SHA256SUMS manifests, none with a shebang.

Positive control (the rule can fire): positive-control-paths.txt holds 5 mode-755 paths from the tree and 3 paths under scripts or bin or a unit-like name; positive-control.out shows them flagged MODE755, DIR_EXEC and BUILD_OR_UNIT.

Limits, said plainly: the rule does not see whether a file that no rule flags is executed by something in another repository, and it never judged whether a json or log carries an encoded payload; that is zeoreviewer's full-file review. Not checked: the council's phrase "that a Makefile, launchd or systemd unit executes" beyond file names and directories.

FINAL part A list: ../zeo-rt-0f467042-partition-20261018/part-A-text-types.txt, 2033 paths, sha256 5692bb4ea34fe3644b659757f859197f5bdbbe212c56e807e67e1a97d5fc637c (unchanged from the first filing at records/zeo-ledger 5e29a924).
