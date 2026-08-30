---
sow: llmals-shared-episode-world-bubble-contract
n: 32
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-30 relaying Sparring verdict msg_8397fa93-8e1f-4d7b-a953-448b59b6d8e4"
branch: master/ducktyper-renderer-grounded-containment-p0-20260830
last_head_sow_repo: 08826f8d96b610b02c1ead2f75d6f7dc8cc5b849
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 2
standdown_cause: GATE-CLOSED
standdown_ground: "Executable P0 instruments and their receipts are filed; P1 remains prohibited pending exact-byte Sparring acceptance."
next_three_acts: ["request Sparring exact-byte review", "incorporate verdict", "hold P1 absent acceptance"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-31-d5p0-self-contained-census-and-renderer-probe-2026-08-30.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-20260830
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830
---

# SOW-32 — D5-P0 executable instruments and reachability

**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** HELD

This evidence-only successor incorporates verdict `msg_8397fa93-8e1f-4d7b-a953-448b59b6d8e4`. SOW-30's accepted renders are preserved; no rerender or DuckTyper mutation occurred.

Master-owned receipt root: `/tmp/ducktyper-d5p0-sow32/`.

| Artifact | SHA-256 | result |
| --- | --- | --- |
| `episode001.props.json` | `458252f3198b645ae9d6c5a7e0c45530554ed042507bc5326423fe390783818c` | self-owned two-field input |
| `renderer-probe.mjs` | `e36578b55a990d330674011dbe27aed10200dd97cf2270b7389ef4a7dcb8f21c` | complete locked-Playwright probe source |
| `renderer-probe-command.txt` | `263649e8d5f75e1df84a67702d77e4e22f7d2a15db65ef602608bd62c885a48e` | Node 24 execution, exit 0 |
| `renderer-probe.json` | `45298fd00e10f4d2057fc376d2008280c0de1e9a71a40fb920196629cccbce96` | DPR, media-query gamut, CSS syntax, OS-profile UNKNOWN |
| `producer-census.mjs` | `20f814b6c3823713832448e37965314cc73a20e6bfd50baa070db8c2c8bc75e9` | complete TypeScript-parser census source |
| `producer-census-command.txt` | `1504b9220bbb0ca7c3442940110cc457b5de8cb672bbe0e5ee6d780e56fd46a0` | Node 24 execution, exit 0 |
| `producer-reachability.json` | `9286976318a9f072582f1496dacee7a3205d73fc953faeb57910870e671e2a28` | typed/render switch set-diff and family rows |

Both stderr files are empty. Full-log nonzero enumeration: the first external-module-resolution attempt exited 1 and is preserved as a diagnostic; the final locked-root probe and census exits are both 0.

`renderer-probe.mjs` launches the exact Chromium path named in the accepted production Remotion log with `headless:true` and viewport 1080×1920, then separately records `window.devicePixelRatio`, three `color-gamut` media-query results, CSS `display-p3` syntax support, and the unavailable OS display profile. `producer-census.mjs` uses the locked TypeScript parser to extract the `PropKind` union and renderer switch, records input source hashes and empty set differences, and names all required producer families. It reports family reachability and the typed/renderable-but-recipe-unreachable set as **UNKNOWN**, not empty: static AST cannot evaluate the dynamic recipe/RNG domain, and finite seed sampling is not an exhaustive proof.

RULING-383 remains first. Fixture 994 remains rejected. P1/P2/P3, baseline generation, checkpoint B, D6, Fixture 994, Episode 004, PR work and perceptual acceptance remain prohibited until fresh Sparring acceptance.
