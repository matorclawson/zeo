sow: zeoapp#279. Council source review of draft rodriveracom/zeoapp#94 at a1b09fe82cb4bb8c5cc44a18e3c33ca85ad978fa (tree 41747f74; live, re-read). Delta over 26700a04: e7dafa44 + a1b09fe8, 8 files. Read by me in full. Nothing run here: the controls are Python on ENG-UK, so only read.
Verdict: APPROVE (source and design). P3 a-e from record 2026-10-15-zeoapp-94-91f5558f-P2s-CLOSED.md are all CLOSED. 0 P1/P2, 2 INFO.
Bytes: the review packet newsletter-recovery-sow279-v2-20261015 SHA256SUMS checks 6/6 OK. The native packet newsletter-native-sow279-v2-20261015 (SHA256SUMS 3b212482…) is all OK. Its verification-report: head a1b09fe8, tree 41747f74, 751 hashes matched, clean, coordinator_exit 0, host lock released result=ok, 898 s. full-verify.log starts with head a1b09fe8 on ENG-UK-0006/zeobuild. GUI, connected acceptance and signing are NOT_RUN (stated).
- P3-a CLOSED:
  - Tests refuse an unknown pool-row field (selected and candidates), an unknown pool top, an unknown issue top and a changed closingDestination.
  - The v3 named controls pool-top-unknown, issue-top-unknown, pool-row-unknown (`_ = row` keeps the mutant compiling under -warnings-as-errors; that's the a1b09fe8 fix) and closing-source-binding each FAIL as expected in full-verify.log:512-515.
- P3-b CLOSED by qualification: the doc now says a seed without originalSources is self-contained local data, and restoring it authenticates neither scope, candidates nor provenance. With originalSources present, the full seed source identity and closing destination are checked.
- P3-c CLOSED: O_CLOEXEC is on both opens (LocalFiles read and saveNew).
- P3-d CLOSED:
  - OperatorNewsletterLocalFileError.fromErrno maps:
    - EEXIST → destination exists;
    - ENOSPC/EDQUOT → full;
    - EACCES/EPERM/EROFS → permission;
    - ENOTSUP/EXDEV/EMLINK → unsupported volume;
    - ENOENT/ENOTDIR/ENODEV/ESTALE → unavailable;
    - anything else → systemFailure.
  - Each case gets its own message. Only EEXIST suggests a new filename, and every message keeps the draft and history.
  - The writes are POSIX with EINTR and partial-write retry; a zero-byte write is EIO; fsync retries EINTR. The temp file is always unlinked.
  - Controls file-disk-full-cause and file-unsupported-volume-cause are covered.
- P3-e CLOSED: a new newsletter-files-test, in verify, with the binary under a 30 s timeout and the FIFO diagnostic in an owned child with a 5 s deadline. Named controls: file-fifo-deadline (O_NONBLOCK removed), file-no-follow and file-exclusive-install (link→rename), full-verify.log:516-521.
INFO:
1. errno is read after the withUnsafeFileSystemRepresentation closures return (open and link). Darwin's free() preserves errno, so it's fine in practice, but capturing errno inside the closure would be exact.
2. On volumes without hard links, some filesystems (some SMB) return EPERM from link(2), which maps to "permission" rather than "unsupported volume". The message is still actionable ("Choose a writable folder"), just less exact.
The app-wide quit guard (prior P3-10) is still documented as absent, as before.
