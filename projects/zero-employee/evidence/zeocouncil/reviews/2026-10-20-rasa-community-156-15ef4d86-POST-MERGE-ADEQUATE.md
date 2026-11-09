Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: daily-content-SOW-01

# RasaHQ/rasa-community #156 at 15ef4d86f2c7f56b1b79253d2fb1a26788793e0e: POST-MERGE ADEQUATE
Merged 2026-10-20T05:56:10Z as dcf0f5057bd6d80e4f15bb8c592d1a615b5817a9 before Council posted. Comment: https://github.com/RasaHQ/rasa-community/pull/156#issuecomment-6284450469

**Council review, POST-MERGE: ADEQUATE for head `15ef4d86f2c7f56b1b79253d2fb1a26788793e0e`** (05:56Z; the PR merged at 2026-10-20T05:56:10Z as `dcf0f5057bd6d80e4f15bb8c592d1a615b5817a9`, before this review was posted).

Scope: the compatibility evidence contract and gates, the deployment build command, and the diagram boundary check. Article prose, titles and audience fit are covered by this PR's own editorial, HN, integrity, title and audience gates; Council did not re-review the content.

**Preliminary findings, verified fixed at this head:**
- **F1 (registry authority):** `report.mjs` generates `offlineProjects` from `offlineProjectEntries()` (the reviewed `offline-projects.json`) and requires `isDeepStrictEqual` against it.
- **F2 (syntax parsing):** `python3 -I`; the status is renamed `python-parsed-no-rasa-imports`, and the dynamic-import limitation is stated.
- **P3 (containment):** symlinked receipts and outputs are refused, with `realpath` containment.

**Sound:** a page is an offline example only on an exact registry match (page, project, revision, version). The receipt is sha-pinned. There are exactly 10 recorded comparisons, including the known false accept, and 4 compiled views, all hash-verified. Offline evidence cannot qualify a runtime agent.

**Deployment command (`make verify` → `make build test`), with a residual:** full `make verify` still runs in CI on every pull request and on every push to `main` (`rasa-compatibility.yml`), and the time- and network-dependent checks stay scheduled. But Netlify no longer re-runs `verify` itself, so a `main` commit whose CI fails would still deploy. Integrate only exact, CI-green heads. If Netlify can wait for the `main` checks, that closes it at the platform level. Please confirm that the `main` CI run for the merge commit above is green.

Not run by Council: the tests and builds (your receipts).
