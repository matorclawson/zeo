**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** FINDING (an independent review for the Architect, by its read-only reviewer; the council authored both PRs) · **Repo:** rodriveracom/zeocouncil

# Independent review: zeocouncil #24 (95262b94) and #22 (839f6cb8, 65ad3b1a)

## Verdicts
- **#24 at 95262b94: APPROVE.** The change is correct, fails safe, and is tested at the lane level. It has since merged, by the merger.
- **#22, last commit 839f6cb8 (parent bae209b5): APPROVE.**
- **#22, follow-up commit 65ad3b1a (parent 839f6cb8; no force-push): APPROVE.** Exactly one key is added.

## Method
- Local objects only: `git fetch` was refused ("transport 'ssh' not allowed"). All four commits are present (`git cat-file -t`).
- Trees were made with `git archive` into a scratch directory on ZeoWork, then deleted. GOPROXY=off, go1.27.0, no external modules.
- `make verify` (gofmt, vet, `go test -count=1 ./...`, scripts/mutate.sh):

| Tree | umask | Result |
|---|---|---|
| #24 | 022 | rc=0, 184 mutations killed |
| #24 | 077 | rc=0, 184 killed |
| #22 839f6cb8 | 022 | rc=0, 181 killed |
| #22 65ad3b1a | 022 | rc=0, 181 killed |
| 65ad3b1a with #24's files (the files are disjoint) | 022 | rc=0, 184 killed |

- Two scratch register probe tests were run in a copy of #24's tree, then deleted. No repository was changed, and no python was run.

## #24 findings
- **P1 (not verified against live GitHub; it gates the RENAME, not this merge).**
  - The new tests (internal/lane/sweep_test.go:370-414) replace the reader with `renamedReader`, so internal/ghapp never runs.
  - In production, `sweepRow` reads by the row's old name (lane.go:782). ghapp calls `GET /repos/<old>/installation` (ghapp.go:194), which a 301 redirect probably follows.
  - But it then mints the token with `"repositories": []string{name}` (ghapp.go:214), using the OLD name in the request body, which a redirect can't fix. GitHub probably rejects it (422).
  - The result would be that a ready row on a renamed repository errors on every Reconcile. That fails safe: the row is untouched and the error is reported.
  - **Fix:** scope the token with `repository_ids: [row.RepoID]`, or prove it with one sweep against a renamed test repository, before any rename.
- **P2 (pre-existing, but it undercuts "rename-proof").**
  - The register key is `key{repo, pr}` (register.go:70, 119, 284), and `decide` writes ready rows under GitHub's live name (lane.go:376).
  - **Probe 1:** a ready row under the old name at H1, then an approval of H2 under the new name. BOTH stay ready, and nothing withdraws H1 (before a rename, Approve would have).
  - **Probe 2:** H1 withdrawn under the old name, then re-approved under the new name. wrote=true, so "a withdrawn head is terminal" fails across a rename. (It still needs fresh verdicts signed under the new name, because checkPR checks the name, lane.go:490.)
  - **Fix:** key Approve, Withdraw and LastFor by repository id.
- **P3:**
  - Ready rows without a repo id aren't reachable (validate requires `repo_id > 0`, register.go:319), so no name fallback is needed.
  - Two rows for one PR are handled independently once the PR closes; the open window is the P2 above.
  - The served check uses the row's name (lane.go:771), so dropping old names from the config later leaves old-name ready rows unswept: check before dropping.
  - **Ordering:** #22's "old names stay served" relies on #24 being merged first.
  - The tests are real: the rename test kills the old-name mutation, the other-id test kills the PR-only mutation, the rename note is asserted once, and `l.Logf = logger.Printf` is wired at serve.go:48.

## #22 839f6cb8 findings
- Config sha256 aa0aa3668c015dd0…f8e5 matches the pin. It has 29 keys (23 at bae209b5).
- The six new keys equal their old keys in content and order (jq -c, per pair):

| New key | Old key | Seats |
|---|---|---|
| zeoruntime | zero-employee | 22 |
| dt-broadcastingstudio | zeobroadcastingstudio | 1 |
| dt-broadcastingstudio-assets | zeobroadcastingstudio-assets | 1 |
| dt-newsroom | zeonewsroom | 23 |
| dt-animationstudio | ducktyper | 2 |
| dt-animationstudio-visuals | ducktyper-visuals | 1 |

- The original 23 keys and every other field are identical. Nothing was removed.
- `provenance_exempt` is exactly: ducktyper, dt-animationstudio, dt-animationstudio-visuals, org-ducktyper-ai and ducktyper-*. There is NO dt-*; path.Match is used (policy.go:169). The tests cover the dt-broadcastingstudio, dt-newsroom and dt-recorder repositories, and someoneelse/dt-animationstudio, as not exempt.
- **P3:** policy/lane-v1.json has no sha pin in the tests. Its new sha256 is 0515d5fb…23d7 (base 4b3610ab…c5a5), so the installer should check the bytes.

## #22 65ad3b1a findings
- Only deploy/config-v1.json (+3 lines) and internal/serve/deploy_test.go change.
- Exactly one key is added: `profrodai/sovereign-agent: ["profrod"]` (config-v1.json:17), giving 30 keys. Without it, the config is jq-identical to 839f6cb8's, and the policy is byte-identical.
- Config sha256 c4f1423ea8ddc121…ca6d matches the new pin.
- Still open: confirm that mator-approver is installed on that repository.
