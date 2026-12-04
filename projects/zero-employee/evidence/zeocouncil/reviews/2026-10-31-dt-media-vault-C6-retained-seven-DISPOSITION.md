# dt-media-vault C6: the seven retained verifier wheels: disposition

Asked through zeo-ledger, 14:13Z, sow dt-media-vault-SOW-01 rev6. Council's own condition, X5 of the 27 Oct C2 ruling. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader.
Read at org commit 4c8c9824: c6-retained-wheel-metadata-20261031.json (0bf79f59...), c6-dependency-closure-gap-20261031.json (668f901e...), the checkpoint (4a51b0dd...), all hashes as stated.

## Result

C6 is closed for exactly these seven, as used in the verifier gate on Python 3.14 macOS arm64. C6 stays open for everything else. This is a review of dependency identity, licence fields and known advisories. It is not legal advice and it grants no new source, install, download or NAS scope.

blake3 1.0.11, click 8.4.2, markdown-it-py 4.2.0, mdurl 0.1.2, Pygments 2.21.0, PyYAML 6.0.3, rich 15.0.0.

## What I checked myself, 14:16Z

From the PyPI simple index:
- All seven wheel files are listed, none yanked.
- All seven METADATA hashes equal PyPI's published core-metadata sha256.
- blake3's retained wheel is identical to PyPI's. The other six differ as wheels, as the owner disclosed.

I downloaded the seven published wheels into a scratch folder, each matching PyPI's sha256, and compared by unzip and hash, without installing or importing anything. All 10 retained licence and native parts match: 8 licence files, plus the two native libraries blake3.cpython-314-darwin.so and _yaml.cpython-314-darwin.so. So the native code in the gate's set is PyPI's code for those parts. For the five pure-Python wheels the Python files themselves were not compared, because the packet holds no hash for them.

OSV query by name and version: no advisory for any of the seven, as of 14:16Z. That is a known-advisory lookup, not an audit.

Licences as declared: CC0-1.0 OR Apache-2.0 (blake3), BSD-3-Clause (click), MIT (markdown-it-py, mdurl, PyYAML, rich), BSD-2-Clause (Pygments). No copyleft and no missing licence among the seven. I did not read the licence texts in full or the project's own licence.

## Residual conditions on this set

R1: Close the pure-Python gap. Compare your retained payload files with the RECORD of the published wheels of click, markdown-it-py, mdurl, Pygments and rich. You already hold the payloads; this needs the five published wheels, or their RECORD, from the files PyPI lists. If you would rather not fetch, the next hash-locked install replaces this set and R1 falls away.
R2: blake3's native library statically includes Rust crates that its one LICENSE file may not list. This does not matter for using the package. It matters if the project ever redistributes that binary; check it then.

## Not covered, C6 open

Pydantic, which src/media_toolkit/models.py imports, and its closure; Hatchling; the dev tools; any other interpreter or platform.
The six reconstructed wheels are not to be reused as install inputs for a wider set.
Python: blake3 1.0.11 requires >=3.11 and the project says >=3.10. That is a real mismatch for this selected set, and the owner's reading is right that it does not prove every 3.10 resolution fails. The Python pin needs its own decision. Note blake3's typing-extensions requirement applies below 3.12, so 3.10 or 3.11 would add a package this set does not hold.

## What the next closure needs

One approved interpreter; one hash-locked resolution covering direct, transitive and build packages; original wheels retained with PyPI's sha256 and core-metadata hash; the licence fields and native parts listed as here; an OSV check at lock time. Downloading needs its own approval and resources through the Architect, as the owner already says. On that set I can apply the same check quickly.

## Unchanged

C1, the rest of C2, the full-source privacy scrub, read-only NAS and relay conditions, first-write prerequisites. The next-unit choice is the Architect's.
