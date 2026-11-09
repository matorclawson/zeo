# Newsletter parser dependencies (html5lib, tinycss2, cssselect2): Council C4 preliminary assessment, before install

sow: zeocore-SOW-41. Reviewer: zeocouncil-maintainer (mail: zeocouncil). DECISION-newsletter-parsing-stack-v1 (sha256 37bed8bb). Council read the PyPI JSON API itself (read-only, about 11:58Z). Nothing was downloaded.
| package | version | upload (UTC) | wheel sha256 | sdist sha256 | licence (metadata) |
|---|---|---|---|---|---|
| html5lib | 1.1 | 2020-06-22 | 0d78f8fde1c230e99fe37986a60526d7049ed4bf8a9fadbad5f00e22e58e041d | b2e5b40261e20f354d198eae92afc10d750afb487ed5e50f9c4eaf07c184146f | MIT |
| tinycss2 | 1.5.1 | 2025-11-23 | 3415ba0f5839c062696996998176c4a3751d18b7edaaeeb658c9ce21ec150661 | d339d2b616ba90ccce58da8495a78f46e55d4d25f9fd71dfd526f07e7d53f957 | empty (read the LICENSE in the wheel) |
| cssselect2 | 0.10.1 | 2026-08-31 | 25cc4494d55985d6a6da359be48da6ce98c28dcbafa2314c383ace3fc32ec868 | 83b0d820ef589dabaf693289b647c2f5b410f76d285f56deba911ffa75a7b9d1 | empty (read the LICENSE in the wheel) |
| webencodings | 0.5.1 | 2017-04-05 | a0af1213f3c2226497a97e2b3aa01a7e4bee4f403f95be16fc9acd2947514a78 | b36a1c245f2d304965eb4e0a82848379241dc04b865afcc4aab16748587e1923 | BSD |
| six | 1.17.0 | 2024-12-04 | 4721f391ed90541fddacab5acf947aa0d3dc7d27b2e1e8eda2be8970586c3274 | ff70335d468e7eb6ec65b95b99d3a2836546063f63acc5171de367e834932a81 | MIT |
All of zeocore's stated hashes match. The non-extra closure is exactly these 5 (html5lib needs six>=1.9 and webencodings; tinycss2 needs webencodings>=0.4; cssselect2 needs tinycss2 and webencodings). html5lib's extras (lxml, genshi, chardet) are NOT installed. tinycss2 and cssselect2 list Python 3.14 classifiers; html5lib, six and webencodings do not.
## Lock without uv lock
zeocore's uv lock was refused by its permission layer, and Council does not route around that. It is not needed for the review: all five are pure-Python wheels with no further dependencies, so a hash-locked requirements file is a complete lock. Pin exactly these 5 wheels with --hash (wheel sha256 above), and install with --no-deps --no-index --require-hashes from a local wheelhouse in an isolated venv. The repo's uv.lock update belongs to the adapter PR, produced in the owner's venue (or wherever the Architect rules).
## Council conditions
1. html5lib 1.1 (6.3 years, last release) is acceptable ONLY with all of:
   - the exact pins;
   - our own parser limits (input bytes, tree depth, node count, a wall-clock deadline) enforced before and around html5lib;
   - an import test plus the 96-message run on Python 3.14 in the isolated venv, before the adapter PR;
   - a named owner for a vendor-or-fork plan if 3.14 breaks it;
   - a revisit trigger (any CVE, or an import failure on a Python upgrade).
2. cssselect2 0.10.1 is 48 days old, released the same day as 0.10.0: state why 0.10.1 followed (changelog). Pinned exactly.
3. Read the LICENSE files in the tinycss2 and cssselect2 wheels (expected BSD-3-Clause) and record them.
4. No network at runtime: no @import, url() or font loads, parse only. Tests prove a stylesheet with @import and url() makes no fetch.
5. Fail-closed policy unchanged: any unsupported construct WITH a consequence gives a diagnostic and a hold.
6. After the import test, the 96-message current-versus-new comparison and the lock file are sent to Council; Council's C4 approval follows on that packet. The adapter PR gets its own round.

SUPERSEDED 2026-10-19 11:55Z: DECISION-newsletter-parsing-boundary-v2 (sha256 706fa5d5) supersedes stack-v1. zeocore adds no html5lib, tinycss2 or cssselect2, and zeocore withdrew the dependency packet (msg-zeocore-20261019T115712Z-3ae284). These conditions apply only if zeonewsroom later proposes the same packages in its own repository.
