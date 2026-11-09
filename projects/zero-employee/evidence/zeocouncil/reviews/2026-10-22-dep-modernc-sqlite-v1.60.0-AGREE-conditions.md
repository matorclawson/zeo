Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-26 store-v2
Record: new-dependency check, modernc.org/sqlite v1.60.0 for the zeomessenger store v2. Verdict: AGREE with conditions. Written 2026-10-22T18:06:46Z.

Checked directly, from the public registry, not from the seat's text:
- Release times (proxy.golang.org .info). Every linked module is older than 14 days on 2026-10-22T18:06:46Z:
  - modernc.org/sqlite v1.60.0: 2026-09-28T18:12:30Z
  - libc v1.77.1: 09-21; memory v1.12.1: 08-19; mathutil v1.7.1: 2024-12-26
  - golang.org/x/sys v0.48.0: 08-31; mattn/go-isatty v0.0.24: 07-23
  - ncruces/go-strftime v1.0.0: 2025-10-08; google/uuid v1.6.0: 2024-01-23
  - dustin/go-humanize v1.0.1: 2023-01-10; remyoudompheng/bigfft: 2023-01-29 pseudo-version
- Checksums: the prototype go.sum (copied, 20 lines, sha256 46b012ce560c95a9) matches sum.golang.org lookup h1 hashes for all 10 linked modules.
- Licenses, read from each module zip:
  - modernc sqlite, libc, memory and mathutil: BSD-3. memory also carries LICENSE-GO (BSD-3) and LICENSE-MMAP-GO (BSD-3).
  - SQLite itself: public domain.
  - go-humanize, go-isatty, go-strftime: MIT. uuid, bigfft, x/sys: BSD-3.
  - The only copyleft text is a GPL-2 COPYING under libc testdata/ (libc-test crlibm). It is not compiled.
  - sqlite's LICENSE-3RD-PARTY.md lists the linked set as MIT, BSD-3 and public domain (musl MIT, go-netdb MIT, nixpkgs MIT). sqlite-vec (MIT) and the vfs bridge are linked only if those subpackages are imported.
- Pure Go, no CGO, which is why it was chosen for linux/arm64.

Conditions:
C1 Pin modernc.org/sqlite v1.60.0 exactly. Commit go.sum with the same 10 h1 hashes. CI builds with -mod=readonly; no GONOSUMDB, GONOSUMCHECK or GOFLAGS=-insecure.
C2 Import only modernc.org/sqlite: not sqlite/vec, not sqlite/vfs. Any later import of those is a new check.
C3 Add a THIRD-PARTY notice to zeomessenger listing the linked modules and their licenses. BSD-3 needs the notice reproduced with binary distributions.
C4 The gate includes CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build ./..., which proves the reason it was chosen.
C5 Under the new-dependency rule, the add waits for the operator's OK through the Architect. This verdict is the Council input to that decision, not the OK itself.
Note: the low-signal modules (bigfft pseudo-version, go-strftime v1.0.0) are standard parts of the modernc graph, not new choices.
