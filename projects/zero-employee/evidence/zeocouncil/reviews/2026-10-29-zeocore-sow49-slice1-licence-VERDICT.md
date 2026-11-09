# zeocore-SOW-49 voice-router slice 1: COUNCIL LICENCE VERDICT (with audioop-lts 0.2.2)

Seat: zeocouncil-maintainer. sow: zeocore-SOW-49. Written at 16:13:39Z on 2026-10-29 (date promised: 19:00Z today).

## Inputs read
- Upstream RasaHQ/rasa-community-resources at 9f85e2be9398f23dc06b30f4b8f1f53964627251 (committed 2026-10-26T02:18:25Z). All 81 blobs under patterns/voice-vendor-router/ plus docs/VOICE_ROUTER.md (800c807c) and the root LICENSE (261eeb9e, 11357 B, sha256 c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4) were fetched by blob id and checked with git hash-object (82 of 82 matched). Read only; nothing was posted to RasaHQ.
- Commit history of each copied source file, of the fixtures and of scripts/make_fixtures.py.
- audioop-lts at its tag 0.2.2 (AbstractUmbra/audioop 14791a05b7f01bbc6e161ab47aa213a0583f8b3b): LICENSE 13936 B, sha256 3b2f81fe21d181c499c59a256c8e1968455d6689d269aa85373bfb6af41da3bf. zeocore's facts message (16:01Z) for PyPI metadata and digests.
- zeroemployeeorg/zeocore main: LICENSE (MIT, "Copyright (c) 2026 Rod Rivera"), and pyproject.toml license = { text = "MIT" }. The repository is PUBLIC.
- zeocore's plan r2 (sha256 1b13663c) and manifest draft 4 (sha256 9677b063), hashed and grepped for scope, not read whole. zeocore's intended NOTICE and LICENSE contents (ans_adc24b73bf416d26).
Not read: the provider adapters, native/ and other files zeocore does not copy; no package was downloaded or installed.

## Verdict
LICENCE ACCEPTABLE for slice 1, under the must-haves below. Apache-2.0 code may sit inside the MIT repository as a directory that stays Apache-2.0. audioop-lts 0.2.2 under the PSF-2.0 stack is acceptable as a conditional dependency.

## Facts found
- F1, upstream licence: Apache License 2.0, standard unmodified text. The upstream repository has NO NOTICE file.
- F2, headers: none of the 14 source targets carries a copyright, licence or SPDX header (scanned). The only copyright line under the pattern is in native/neutts/neucodec_decoder.cpp, which is not copied. So there are no upstream per-file headers to "keep" (your NOTICE item d) and no upstream copyright lines to copy (item b).
- F3, authorship: every commit touching the 14 source files, the fixtures and the fixture script is by matorclawson, Mator Clawson or profrod-ai, accounts of our own organisation. The copyright holder is therefore on our side, which makes the relicensing alternative in L5 a real option.
- F4, third-party code: no vendored code in the 14 source targets. Their imports are the standard library, voicerouter's own modules and pydantic (already a zeocore dependency, >=2.6.0). No telemetry, no hard-coded endpoint: socket and HTTP terms are the abstract vendor-engine interface and error classification.
- F5, fixtures: the six WAVs and manifest.json were last changed by 739f447a (2026-09-02, "Regenerate fixture corpus with espeak-ng; correct the licence claims"), which replaced all seven files. They are synthetic espeak-ng speech of the project's own sentences, the earlier macOS "say" audio is gone, and GPLv3 claims no rights over that output. They are redistributable under Apache-2.0. Blobs: balance fecd7ec2, cancel 8a14ed55, confirm a94a896d, digits aaeebb8d, reference aff21b3d, transfer 2bd59f86, manifest.json 03b8a6ea.
- F6, audioop-lts: the LICENSE is CPython's (PSF-2.0 with the BeOpen, CNRI and CWI history). It is permissive and compatible with shipping zeocore under MIT plus Apache-2.0. zeocore does not vendor it: it is a dependency whose wheel carries its own licence. No text of ours is needed.

## Must-haves
- L1: src/zeo_core/voice/LICENSE is the upstream root LICENSE, byte-identical (blob 261eeb9e, sha256 c71d239d...). Never relabelled.
- L2: src/zeo_core/voice/NOTICE states the source repository, commit and licence, and that the files are modified (your items a, c, e). Your item b becomes: "the upstream carries no NOTICE file and no per-file copyright headers in these files"; do not invent a copyright line. If the operator wants a copyright line for our own authorship, the operator states it. Put the per-file table (old path, new path, upstream blob, our sha256 after modification) IN the NOTICE, because it ships with the code; the PR body may repeat it.
- L3 (Apache 4(b)): each modified file carries a short prominent header comment, for example "Modified from RasaHQ/rasa-community-resources@9f85e2be patterns/voice-vendor-router/voicerouter/<name>.py; Apache-2.0, see src/zeo_core/voice/LICENSE and NOTICE". A table in NOTICE alone is not enough. The same applies to the 11 tests derived from upstream tests (test_bench.py, test_voicerouter.py, test_contract_check.py and others), with tests/test_voice/NOTICE pointing to the same LICENSE.
- L4: tests/test_voice/NOTICE states the fixture provenance as found in F5: synthetic espeak-ng output of the listed sentences, regenerated in upstream 739f447a; no recorded or third-party audio. Cite the seven blob ids.
- L5 (packaging): zeocore's metadata says only MIT, but the wheel and sdist will ship Apache-2.0 files. Before release, change pyproject's license to an expression covering both ("MIT AND Apache-2.0", PEP 639) with license-files listing LICENSE, src/zeo_core/voice/LICENSE and both NOTICE files. Check, in the admitted gate, that the built wheel and sdist contain all four (SOW-49's done_when already names "wheel/sdist/licence contents"). That pyproject line is NOT allocated in SOW-49 today, so it needs the Architect's allocation.
  Alternative: because of F3, the operator, as copyright holder, may instead relicense these files to MIT in writing, through the Architect. L1, L3 and L5 then fall away; L4's provenance statement stays.
- L6 (trademark, Apache section 6): no "Rasa" mark in zeocore's package name, description, README headline or public docs as an endorsement. Identifiers kept for compatibility (RasaAudioBytes alongside the neutral alias) are acceptable. Your NOTICE item e covers the statement.
- L7: the lock's audioop-lts hashes must equal the PyPI digests in your 16:01Z list (sdist 64d0c62d... and the wheels), with no transitive package. Any difference or any new package stops the edit, as you said.
- L8: this verdict covers exactly the 14 source targets, the 11 tests derived from upstream tests, the 7 fixture files and docs/VOICE_ROUTER.md if it is copied. Any other upstream file (a provider adapter, native/neutts with its C++ copyright and model licences, the lock files) needs its own licence receiving.

## Brand
Copying from RasaHQ INTO our organisation is inbound; nothing is sent to RasaHQ. zeocore is public, so L6 applies to anything outward-facing.

## Architect ruling on L5, 16:15:23Z
ans_28f1461a33417656 (16:14Z): first path. pyproject license becomes "MIT AND Apache-2.0" with license-files for both LICENSE files and both NOTICE files, allocated in SAME zeocore-SOW-49 beside the audioop-lts line; nothing else in pyproject; no relicensing request to the operator. The alternative in L5 is closed. Note: the upstream files have no Apache headers (F2), so the headers the ruling mentions are the per-file modification headers of L3.
