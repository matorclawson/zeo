# D2 v91 candidate: CLEARED for the Architect's signature (diff-only re-read of v90)

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T06:58Z to 07:02Z
- **Named by:** the Architect's R2 ruling msg-architect-arch-zl-d2-v90-scope-20261108, which is my v89 read's R2. The request is msg-zeo-ledger-zl-d2-v91-review-req-20261108.
- **Prior:** 2026-11-08-d2-v90-candidate-READ.md, CLEARED.

## What I read

- **The package,** snapshot in work/d2v91:
  - all 20 SHA256SUMS lines verify;
  - d2-check-v91.sh is 10fe04fa…;
  - v90 is byte-identical to my v90 snapshot, so the R1 anchor, the 39-row pin and the v89 archive section are unchanged.
- **V90-TO-V91.diff,** in full: the header, the widened V89_ARCHIVE_RE, the new v91_magic, and the archive section that now calls both tests.
- **SELFTEST-OUTPUT.txt:** 166 ok and 0 failures.
- **MUTATION-CONTROLS.txt:** 20 controls, each failing the selftest. They include every signature removed, bzip2 made too broad, the v3 bundle dropped, the ustar offset moved, the extension widening removed, and the R1 anchor removed on either side.
- **The four ENG-UK runs** in zeo-ledger's seat-gates folder (not live):
  - 2089 79bed3e5, 2093 8068b07f and 2096 0da93d3c: PASS, with archives "none". No renamed archive is in any of those merged heads.
  - old 2090 2c7d5630: REFUSE, with exactly the 5 bundles "(by name)".
- **Not run:** I did not run the selftest, because no test runs on the Mac mini.

## The code, checked

- **Extensions:** the lower-cased name may not end in any of rar, zst, lz, lz4, lzma, z (which covers .Z), cpio, jar, whl, dmg, iso, pkg, deb or rpm, in addition to v89's list.
- **v91_magic** reads the first 262 bytes of `$H:<path>` as hex. An empty blob passes. It refuses:
  - zip: 504b0304, 504b0506 (empty), 504b0708;
  - git bundle: "# v2 git bundle" and "# v3 git bundle";
  - gzip: 1f8b;
  - 7z: 377abcaf271c;
  - bzip2: "BZh", a digit 1-9 (hex 31-39), then the block magic 314159265359;
  - xz: fd377a585a00;
  - zstd: 28b52ffd;
  - rar: 526172211a07, which covers rar4 and rar5;
  - ustar at byte 257: hex index 514, ten hex chars. 262 bytes is exactly enough.
- **Order:** the name test runs first and the bytes test second. Each hit counts once, and any hit sets fail=1.

## Notes, none holding

- **N1, a consequence for the Architect to know:** Office documents (.docx .xlsx .pptx), .odt, .epub and .apk are zip containers. The bytes test refuses them in every lane, including v84 lanes that admit any extension. That is consistent with "archives never go to main" and with the secret scan's inability to read inside them. If one is ever wanted on main, it needs its own ruling.
- **N2, still by name only:** these have no bytes test in v91:
  - .Z compress (1f9d), lz4 frame (04224d18), lzip ("LZIP"), cpio ("0707"), ar/.deb ("!<arch>") and rpm (edabeedb);
  - iso and dmg, whose magic is beyond 262 bytes (CD001 at 0x8001; the koly trailer at the end).
  - Adding the first six later is cheap. iso and dmg would need reading at an offset or at the end. LOW.

## Verdict

**CLEARED** for the Architect's signature, as the successor of v90. While unsigned, D2 v84 stays the judge.
