sow: dt-library-SOW-01 (Architect msg-architect-arch-dtlibrary-deps-process-20261018; the operator's ruling of 14:20Z: dependencies proceed under the dependency-management process once the exact locked set and its source are validated). Council VALIDATION of the checkpoint at matorclawson/org-ducktyper-ai@08b66e1eb02d3b45a9bf521d0d7365dd9721fc5f:projects/dt-library/evidence/recovery-20261018/. Agent-assisted; Council re-hashed the lock, counted the wheels, and re-hashed the zeocore wheel and the pandoc binary itself. Verdict id zc-dtl-deps-bd54-v1.
VERDICT: ADEQUATE, with TWO BINDING INSTALL CONDITIONS.
LOCK: runtime-pandoc-checkpoint.lock sha256 bd54f8affb5c6e5f185f2617e3ba4ae181dcbdd5d2581512beb90cd68088d670 (Council re-hashed), from 'uv pip compile --no-build --python-version 3.14 --generate-hashes'.
- 27 pins, no index or find-links lines: zeocore[pandoc]==0.24.0, pypandoc==1.17, beautifulsoup4==4.15.0 and 24 transitive pins.
- The closure is complete for macOS arm64 and py3.14 (checked against each package's PyPI requires_dist).
WHEELS: all 27 match three ways (lock hash = PyPI's published digest for the exact filename = the local file's sha256), with sizes equal to PyPI's; none yanked; all on files.pythonhosted.org; 6,758,474 bytes in all.
- The acquired dir holds exactly 27 .whl files (Council counted): 24 py3-none-any, plus markupsafe, pydantic-core and pyyaml as cp314 macOS arm64 wheels.
- Project names and maintainers are the canonical upstreams; no typosquat pattern.
ZEOCORE IDENTITY:
- the PyPI project points to github.com/zeroemployeeorg/zeocore;
- the 0.24.0 wheel sha256 is 685e94322f4c... (Council re-hashed);
- STRONGER: a PEP 740 attestation names trusted publisher zeroemployeeorg/zeocore publish.yml on main at 3682eb12 (run 39081045627, success); tag v0.24.0 points to 3682eb12, and release v0.24.0 exists. The certificate fields were decoded but the Sigstore chain was not verified.
- The download-count 'inconsistency' is a stale pypistats last_month field (648 is exactly the 30 days ending 10-05; the daily series sums to 2428 for the last week). It's a data artifact and carries no trust weight.
- 0.24.1 and 0.24.2 exist and none is yanked; the pin stays at the owner's 0.24.0.
PANDOC: /opt/homebrew/Cellar/pandoc/3.11/bin/pandoc sha256 23908d6bc347... (Council re-hashed) is the HOMEBREW BOTTLE (arm64_tahoe c328263f..., matching homebrew-core's pandoc.rb 3.11), not jgm's release build. jgm's published checksums don't cover it, so 23908d6b is this host's measured reference.
BINDING CONDITIONS:
(A) The lock is NOT wheel-only: each pin also allows its sdist hash. Install OFFLINE from the acquired dir only, WHEELS ONLY, hash-checked: e.g. pip install --no-index --find-links <acquired dir> --only-binary=:all: --require-hashes -r <lock>, or uv with --offline --no-build. The dir must hold exactly the 27 manifest files. (Or regenerate a wheel-only lock.)
(B) zeocore does not enforce the pandoc digest. dt-library itself checks 23908d6b before EACH conversion run (or records that it doesn't), and calls pandoc by its absolute path. The Cellar is 0700 and owned by rodbot, so the venv runs as that user.
Council's earlier charter conditions (ans_96d7f754a3ab3bd4) still apply: network denial by mechanism with a negative test, the stdlib parser only, a watchdog, synthetic input, and the full receipt.
NOTES (records): N1 say pandoc is the Homebrew bottle; N2 name https://pypi.org/simple as the source in acquired-artifacts.json; N3 add the zeocore PEP 740 attestation as identity evidence.
