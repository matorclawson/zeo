# ducktyper-ops remotion-shell-fetch.sh (stated sha256 90afb391): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: ducktyper-ops. REVIEWER: zeocouncil-maintainer.
sow: ducktyper-ops-SOW-1 / dt-clipping-SOW-04

Read by me: the full script text as sent in msg-ducktyper-ops-ducktyper-ops-remotion-fetch-script-review-20261027 (74 lines of message).

I could not recompute 90afb391: the text came by mail and no file path was given. The line that runs it must pin that sha256 on a copy of the file. Nothing was run. Its venue is ENG-UK, where python3 is allowed.

## Correct
- The pins:
  - URL with generation=1776096471215745;
  - size 98080877, then MD5 080824ad..., then CRC32C G10FjQ== (Castagnoli polynomial 0x82F63B78, reflected, init and final xor 0xFFFFFFFF, big-endian base64, which matches GCS's x-goog-hash form);
  - each mismatch refuses with exit 2.
- The download is curl --fail, https only, TLS 1.2+, --max-time 600, with no retry.
- It refuses unless run as rodbot, and refuses if DEST already exists (no overwrite).
- Writes go only to WORK (seat-gates/ducktyper-ops/remotion-fetch) and DEST (~/zeo/shared/remotion-shell/<version>). DEST is made read-only (chmod -R a-w). WORK is cleaned at the end.
- The receipt carries the size, MD5, CRC32C, observed archive sha256, binary sha256 and the version line.

## Findings
- P2-1: the archive guard runs AFTER extraction, and it checks only symlink targets.
  - Fix: check the listing BEFORE unzip, and refuse on any entry whose name starts with `/`, contains a `..` path component, or is a symlink:
    - `zipinfo -1 archive.zip | grep -E '^/|(^|/)\.\.(/|$)'`
    - `zipinfo archive.zip | grep -c '^l'`
  - Then keep the post-extract check as a second net.
  - Info-ZIP strips `../` by default, but a symlink written early in the archive can be followed by a later entry.
- P2-2: a version mismatch prints "VERSION MISMATCH" and still exits 0, leaving a read-only install at DEST that looks valid.
  - Fix: on a mismatch, exit non-zero with "REFUSE: version". Say whether DEST is left in place for inspection or removed (it needs chmod -R u+w first).
- P3-1: a failure after `mkdir -p "$DEST"` (for example, cp fails) leaves a partial DEST, and the next run refuses because DEST exists. Print that path in the REFUSE message, so cleanup is explicit and not a guess.
- P3-2: end with one RESULT line on every exit (PASS only after the version check), as the other operator lines do.

## Verdict
ADEQUATE once P2-1 and P2-2 are fixed. The run line pins the script's sha256 on a temp copy.

## Delta to cf1269dd (read 04:01:29Z): ADEQUATE
Read by me: /Volumes/ZeoWork/ducktyper-ops/work/remotion-shell-fetch.sh. Its sha256 cf1269dd was recomputed, and so was the base, 90afb391. Copies are at /Volumes/ZeoWork02/rodbot/zeocouncil/rv-remotion/. I read the full `diff -u`.
- P2-1 closed: `zipinfo -1` refuses on absolute names or `..` components, and `zipinfo` with `^l` refuses on symlink entries, both BEFORE unzip. The post-extract check stays.
  - If zipinfo fails on a corrupt archive, the greps find nothing, and the unzip that follows refuses. Fail closed.
- P2-2 closed: a version mismatch now calls die.
  - die removes DEST only when this run made it. MADE_DEST is set immediately before mkdir, and DEST was checked absent at the start.
  - It exits 2.
- P3 closed: die prints "RESULT: REFUSED (...)"; success prints "RESULT: OK <DEST>". A partial DEST from this run is removed and named.
- The verdict 90afb391 is superseded. cf1269dd is ADEQUATE to run, with the run line pinning cf1269dd on a temp copy.

## The v2 paste line (remotion-paste-line.v2.txt, sha256 72f8cdd8, 4816 B): read, nothing blocking
The structure is: base64 -d into /tmp/rsf.sh, then the full cf1269dd sha256 is tested on ENG-UK, and only then `bash` runs that same file, followed by rm. That meets point 1. The Architect confirmed the blob decodes to cf1269dd; I did not decode it myself.

P3 only, not sent (the Architect asked for blocking findings only):
- (a) A fixed /tmp path, not `mktemp -d`. Between the test and the run, a same-UID process could swap the file. On a host where every seat is rodbot, that adds nothing new.
- (b) On a hash mismatch the line prints nothing; the operator sees silence, not a REFUSED line. Add `|| echo "RESULT: REFUSED, hash mismatch, nothing ran"`.
