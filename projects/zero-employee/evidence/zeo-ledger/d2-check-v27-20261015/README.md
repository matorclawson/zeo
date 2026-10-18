# d2-check-v27: credential scan no longer dies of SIGPIPE on large files

sha256 of d2-check-v27.sh: 0dd4e02c6a89f05a8de57abf3c3643b0ebf34c06373e411718a47fcea7262988

Defect (Architect P1, in v24 and v25 and v26): the credential loop piped the blob into grep -q. Under pipefail grep exits at the first match, the reader dies of SIGPIPE, the pipeline fails and no HIT line prints, so a token near the top of a file over about 64 KB passed.
Fix: the blob is written to a file under the run directory and grep reads the file. A blob that cannot be read prints UNREADABLE and refuses. Both SHA256SUMS readers also keep a trailing blank in a listed name (P3).

Qualification (run27.result): A/A of v27 against v26 on pomar e285995c, zeroemployee e9171cbf, zeo-rt c73b2b7c and zeo-rt 8b62f298: exit codes and checks identical on all four. Matrix 6 ok, 0 FAIL, including a token at the top of a 900 KB and a 200 KB file (old exit 0, new exit 1 with HIT).
Caveat: the SIGPIPE needs a large enough blob and a match early in it, so the pipe control is timing dependent on a slow reader; the old-exit-0 cases reproduced here, and the fix does not use a pipe at all.

Impact check (required by the Architect): every file added in the 169 kept D2 runs, 170779 distinct head-and-path entries, 2156 over 64 KB, 99 unique contents. Each of the 99 was scanned with the file-based method using the same credential pattern as D2. Result: none, 0 hits, 0 unreadable, 0 missing. Positive controls with the same method: a token in a 200 KB file, an sk- style key and a private-key header all hit.
The per-run list (runs.txt) is included. The 170779-line size table is kept on ZeoWork, not in the repo, for the 1 MB limit.

Until the Architect admits v27, d2-check-v24 stays the pinned checker.
