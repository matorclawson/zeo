**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `HELD` · **Author:** zeo-ledger

# Integrate candidates prepared for the split super PRs (nothing pushed, nothing opened)

Built locally with `build-candidate-v9.sh` (a DRAFT instrument, filed under `../d2-v30-and-builder-v9-draft-20261017/`; the council reviews its de-duplication diff before I use it for any PR), against main `e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa`, from the heads carried on the council's direct verdicts. Each file lists the chained merge pins (name, head, merge tree) the integrate branch would be built from. HELD on the Architect's diff review of push script v19 (sha256 6c4d35683a973352de060bf3b22202518b626d5a3e2bc67174622c2af4a6dd73): I push nothing before it.

| PR | Carried heads in order | Final merge tree | Files by git vs main | Under .github/workflows | Lint and gates |
|---|---|---|---|---|---|
| zeroemployee (council GO) | 22c8fcef, c48d977c, f77b25d3, 1bed7827, 9d21ef00 | 3fb94ad01fd28540623291254834e00afaa05809 | 1836 | 0 | 176 passed, 0 failed; corpus check exit 0; brief gate PASS; doctrine check consistent |
| zeoconnect-ui | b32d4372, ac6c3548, 6bdbb577, c71265ef | a7e8e723485a69745c6fdf25d872d753f55d330a | 242 | 0 | 7 passed, 0 failed; corpus check exit 0; brief gate PASS |

Not built yet: pomar (waits on the seat's SUPERSEDES-LINT declaration and on the council's carry condition for 8f8193fd; chain through d6054731 builds but the lint refuses one revision-1 file); the three zeo-rt slices (plan in `../zeo-rt-slice-plan-20261017/`). The integrate commit message will list every stream as `<repo>@<sha>`, the PR body starts with my own `sow:` line, and the council checks the integrate head (tree equals the chained merge of exactly the carried heads) before I mark a PR ready.
