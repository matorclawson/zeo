Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-734
INNER482 narrow delta, records d99482ccf724d4c6871d628664dec829ba43135e (parent 07a7dd4b): GO (source-only), appended to the same review, 08:37Z. Council read it itself.
- The worker is now 22152 B, sha256 2a33aa5a81f1c207288c960c926ed71e58784415b841d630d84bf8582fa432cb. v4-qualification-guards-response.PROPOSED.patch (bd903446) applied to b17c5cbb reproduces it byte for byte, and SHA256SUMS agrees.
- P3-1 MET: both os.walk calls raise on error. Every name in dirs is now checked against the manifest (the duplicate check was dropped, which is harmless because observed is a set). Final equality of observed against expected_members is unchanged.
- P3-2 MET: the manifest is read ONCE, bounded at 4 MiB, from the exact bytes whose sha was checked, parsed once, and reused before the build and after conformance. There is no later re-read by path.
- P3-3 MET: required_mutations_before_actual_qualification is restored, with 16 entries covering every GOROOT guard (missing, extra or unreadable, walk onerror, mode, type, sha and size, symlink dir, post-check, manifest-bytes custody) and the build-setting guards.
- P3-4 MET: extra -ldflags, -tags and -gcflags are refused.
- P3-5 (the outer predicate, and the jq library closure) stays with the outer packet's review.
NOT RUN: the worker, any Python, the candidate mutants and every native step.
