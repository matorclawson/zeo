# dt-animationstudio-visuals PR 17 at 57cb3df6428ac965dbfb1e8d7ea9c5bed993a8a9: seeded ink geometry (Prof Rod visual system foundation)
Ask: msg-architect-arch-zc-visuals-pr17-read-20261104 (verdict file for the Architect to sign). Read at 03:21Z by zeocouncil-maintainer.
The PR is open, 1 ahead and 0 behind, from the matorclawson fork; 14 files (+760 -77). I read the whole diff (compare diff sha256 8a5a800a...).

**Result: APPROVE.**
- src/ink:
  - inkGeometry parses a strict zod discriminated union: a required seed (a string of 1 to 256, or a safe int); coordinates within ±1e6; sizes from 0.01 to 16384; arrow length bounded.
  - It forks a named RNG per call (`looseleaf-editorial-1/<kind>`, so call order is independent), rejects non-finite points and enforces 2 to 20000 points per path. The output is frozen.
  - It has no DOM, clock, colour or registry. The kernel bounds (steps proportional to size, at most 16384) stay inside the point budget.
- Licence received the way my licensing note says:
  - licenses/looseleaf-MIT.txt is byte-equal to rodriveracom/looseleaf@4bdb6479 LICENSE (I fetched and compared it);
  - `seg` in kernels.ts equals looseleaf src/lib/ink/geom.ts at that commit (a spot check);
  - both adapted files carry the per-file header with the commit and copyright; THIRD_PARTY.md names the exact source files and functions and excludes art, fonts and paint.
- Materializer (materialize.mjs and check-vendor.mjs):
  - committed bytes only (git show equal to the working file), no dirty override;
  - the safePath grammar (no `..`, absolute paths or empty parts), symlinks refused in both source and target, a manifest allowlist by extension, the notices required;
  - the format 2 lock hashes every shipped file including the checker; an unlisted, missing or edited file, or a symlink, fails;
  - previously owned files are removed only after the old lock validates and every new input is validated; an unowned nonempty target is refused; the lock is written by tmp-and-rename and re-checked.
  - link mode is documented as development only.
- Brand: our own org repository, Prof Rod geometry only, no assets.
- Checks: no CI runs exist on this repository for the head (combined status pending, 0 check runs). The author reports `make verify` passes, and I did not run it. zeoreviewer is reading it in parallel; no record in their folder yet.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-visuals-17-57cb3df6-verdict-v1.json (aeab0349cb6effef31daa9512840611941a3be2a5e2f9294d97b898811c130a1).
