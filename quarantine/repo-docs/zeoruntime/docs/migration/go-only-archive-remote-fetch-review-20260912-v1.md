**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — independent remote bytes accepted; hosting-state readback pending

# Independent archive remote fetch acceptance

After the Principal's explicit upload-complete signal, this reviewer created a
fresh private directory and empty bare repository with system Git and an empty
template directory. It was populated only by an authenticated read-only HTTPS
fetch of the two specified refs from
`https://github.com/profrod-principal/zero-employee-python-archive.git`.
The supplied Principal credential helper was used without authentication
refresh or credential output. No remote mutation was performed.

Independent `ls-remote --refs` returned exactly:

| Ref | Object |
| --- | --- |
| refs/heads/archive-info | a1f04734e569d4eb7aee0ba7049e776003b74bc3 |
| refs/heads/python-final-20260911 | 320291acafd9a8c73c89ebfaa84ee8a842d8f4bf |

## Complete object and landing comparison

Every stored object was read through Git's raw batch interface. Its Git SHA1
identity was independently recomputed from its type, length and body. All 6,969
objects match the separately prepared staging repository byte-for-byte and
type-for-type. All 6,924 historical objects also match the previously
independently accepted received export. The comparison does not rely only on
branch names, object counts, or a candidate-produced manifest.

The complete stored object set equals the complete reachable set. Counts are
749 commits, 2,853 trees and 3,367 blobs, with zero tags. The landing adds exactly
45 objects to the accepted historical closure. There are no unexplained stored
objects, replacement refs, extra refs, shallow boundaries or alternates.

The historical ref contains exactly 748 commits. The landing commit has zero
parents. Its recursive tree has exactly 31 regular blobs, all mode 100644.
Every path and byte equals the independently reviewed landing packet v3,
including all checksum and inventory files. The tree is
`1bb6edce70e29f82172ff1da9b2b0898d3179bbb`.

Strict full Git fsck exits 0. Its only diagnostic is that the newly initialized
local repository's HEAD still names unborn `main`; the explicit two-ref fetch
does not select a local default branch. This expected local initialization
notice is not a remote-default-branch observation. An initial diagnostic
allowlist assumed the system default was master, failed closed, and was
corrected only after direct inspection confirmed main. A Ruby compatibility
failure in summary generation was likewise corrected and the complete data
comparison rerun successfully. Neither retry altered fetched object bytes.

## Disclosure and custody

All actual raw remote object bodies were scanned in memory against the 12
original held groups. Opaque groups have zero matches. O06 has 1,530 incidental
ordinary-text occurrences and O11 has 168, exactly the previously accepted
historical counts plus three O06 explanatory-prose occurrences in the landing.
The landing matches were individually classified in the v3 packet review.
The compressed qualification result file equals the independently decoded and
scanned packet artifact. No original held values or individual held-value hashes
were printed or written, and no credential was probed.

The fresh independent repository and data reports reside under
`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-remote-independent-20260912-v1`.
All inspected paths are ordinary directories or single-link regular files;
there are no symlinks, remotes, alternates, grafts or shallow files. Final local
custody is UID 501/GID 20, directories 0700 and files 0600. The parent directory
was created 0700 before fetch. This is a separate local reconstruction, not
evidence of an independent physical backup.

The private `objects-v1.txt` is a complete sorted object/type/length/raw-SHA256
inventory with SHA256
`3cea636894a86395e5724ff4c92ee845cefec54fcd7195debd9f15642db226aa`.
The raw NUL landing tree inventory `landing-tree-v1.nul` has SHA256
`b95133993ecc5188673dd3a1d2f28e7ab9f55a9d752a408d522485525435278b`.
`verification-v1.json` records the complete result without held values.

## Verdict and remaining boundary

PASS for independent remote preservation of the exact accepted filtered history
and reviewed v3 landing packet. The archive remote contains the expected two
refs and no additional advertised refs at this observation.

Private visibility, Actions disabled, default branch and final archived-state
readback remain separate hosting observations owned by the Principal. This
review does not claim those observations or authorize a changed payload.
No candidate was built, tested or executed on HOST; system Git and bounded
data-only inspection supplied the evidence. The earlier original reconstruction,
filter mapping, actual export, and affected Go fixture qualification remain
separate preserved evidence rather than being replaced by this transport check.
