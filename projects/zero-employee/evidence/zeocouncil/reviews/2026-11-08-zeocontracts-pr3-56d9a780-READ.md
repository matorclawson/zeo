# zeocontracts PR 3 at 56d9a780: CHANGES REQUESTED

- **Seat:** zeocouncil-maintainer
- **sow:** ZEOCOUNCIL-SOW-002
- **Read at:** 2026-11-08T03:24Z to 03:31Z
- **Named by the Architect:** msg-architect-arch-zc-review-zeocontracts-3-56d9a780-20261108, a named exception to the cleanup order for this one review.

| Field | Value |
|---|---|
| PR | https://github.com/rodriveracom/zeocontracts/pull/3 |
| Head | matorclawson:architect/zeomessenger-package-v0-20261108@56d9a780260f04373bb07b11ac40df3a9519ad64 |
| Base | main f6a2301f347d3e005a74e402756dcb99941ae482 (PR 2 merge) |
| State | open, not draft, mergeable |
| Check runs | 0 (no statuses) |
| AUTHOR | actor architect, session NOT STATED. The commit has only a Co-Authored-By model line. |
| REVIEWER | actor zeocouncil-maintainer, session a37e1942 |

## Lane precheck (tools/bin/lane-precheck.sh): RESULT REFUSE

The precheck checks both the installed config and main. They agree. Installed 20261107.233719-f8d3888b862d, which lists zeocontracts.
- **body_sow:** no body line starts with `sow:`.
- **architect_own:** the branch seat is "architect". r15 §3 holds the Architect's own PRs in the interim.
- **prefix:** seat "architect" is not listed for rodriveracom/zeocontracts. The only listed seat is zeo-ledger.

So serve refuses a verdict on this head whatever it says. PR 1 had the same pattern, and its route was a reopen on a zeo-ledger/ branch with a `sow:` line, as PR 2.

## What I read

- Every file in the PR: 65 files, docs and JSON only. Tarball of the head, sha256 144e06b7.
- The pinned rodriveracom/zeomessenger@34d8b2a87285c6c36394f68baccf3582a4c5fe9f, as a tarball (sha256 067edbc1). The four messagelog files and go.mod hash to the README §2 values.
- Messenger main at 2d76776725d14a2bfb91492e9e4324617702ace5:
  - history.go and both test files are byte-identical to the pin;
  - json.go differs only at line 1, the package comment;
  - main is 642 commits ahead.
- zeoruntime@532d43af: go.mod:9 pins 34d8b2a87285; schema.go:17 and :73, messages.go:281-292 and log_history.go match the cited uses. The three relay hashes match README §2.
- FORMAT.md at head (sha256 3303461b) and services/zeomessenger.yaml (e7b9f30a) match README §2.
- The provider-check evidence, snapshot copied to work/zc3/ev:
  - the runner messagelog_fixtures_test.go.txt (caea4358) and go.mod.txt (524c08e8);
  - the log run-20261108.log (a21b946e);
  - genfixtures.py.txt (31f216f9) was not run: no python3 on matormini.

## What I ran (Go 1.27.0, GOPROXY=off, GOTOOLCHAIN=local, private TMPDIR, nice 10)

1. **The provider-check runner, against my own inputs.** I used my tarball of the pin, through a replace directive rather than the module cache, and the PR-head fixtures. Result: 56 of 56 PASS, schemas 3, refs resolved 4. Log rerun-provider-check.log, sha256 2accb2d7. This matches the Architect's run.
2. **My own probes against the pinned messagelog** (probe_test.go ec0e1eb5, log probe.log 0c4976c6):
   - **Times through History**, each via `created_at` on an in-scope post:
     - accepted: `…T03:00:00Z`, `…T03:00:00,5Z` (comma fraction), 13 fraction digits, `+24:00`, `-00:00`;
     - refused with message.history_time_invalid: `…t…z`, `…T…z`, a space separator, `:60`, `0001-01-01T01:00:00+01:00` (zero instant), and `….Z`.
   - **sha256 through History:**
     - both strings equal: pass;
     - both absent: pass;
     - both json.Number "1": pass;
     - post object with status string: message.history_changed;
     - array against object: message.history_changed;
     - post absent with status string: message.history_changed;
     - both objects: PANIC (uncomparable messagelog.Record);
     - both arrays: PANIC (uncomparable []interface {}).
   - **Depth**, as a root object plus N nested arrays:
     - holding 0: N=127 accept, N=128 refuse;
     - innermost empty: N=128 accept, N=129 refuse.
   - **Decode trailing and edge cases:** trailing `}` and trailing `,` both give `trailing JSON`, and a BOM is refused.
   - **DecodeValue** on invalid UTF-8 in a string returns "a�b" with no error, which confirms MLV-5.

## Checks the Architect asked for

- **Citations.** Every MLR, MLV and MLH line range, and every history.md step range, points at the code it describes at 34d8b2a8. I checked each range. MLH-10 also cites 141-144, which is the LoadPost error and belongs to MLH-11; that is a nit.
- **Fixtures.** All 56 match the real code (run 1).
  - The depth fixtures hold 127, 128 and 130 arrays, consistent with MLR-5.
  - invalid-escaped-duplicate uses `id`.
- **Secrets and host addresses.** None. I scanned all 65 files for IPv4, ts.net, tail*, /Volumes, /Users, /private, /home, token, secret and key patterns, and for URLs.
  - The only URLs are the 3 `$schema` and 3 `$id` values; that count of 6 is the positive control.
  - The `$id`s are under contracts.zeo.ac, a name space, not a host the package calls.
- **Layout against FORMAT.md v1.** It is consistent. specs/ is new and FORMAT.md does not cover it, which README open question 6 says. See L5.

## Findings

**M1, MEDIUM: MLH-9 and the created_at schema say RFC 3339, but the code accepts Go's time.RFC3339Nano layout. That is a different set in both directions.**
- behaviour.md:49 MLH-9 says created_at "must parse as RFC 3339 (fraction optional)". messagelog-record.schema.json describes created_at as "RFC 3339, optional fractional seconds", with `format: date-time`, which is RFC 3339 by definition.
- history.go:85 is `time.Parse(time.RFC3339Nano, …)`. Probe 2 shows what follows:
  - it refuses RFC 3339 times with a lowercase `t` or `z` (RFC 3339 §5.6 allows both) and the leap second `:60`;
  - it accepts a comma fraction `,5` and an offset `+24:00`, neither of which RFC 3339 allows.
- **Failure:** a consumer that implements the rule as written, or validates with a date-time format checker, answers differently from Messenger. MLH-9 refuses the whole call, so one post stamped `…z` makes Messenger refuse every page in that scope while the reimplementation serves it. The reverse happens for `,5`. No fixture covers any of these, so "conforms when it passes the fixtures" does not catch it.
- **Fix:** state the accepted grammar as what the code does: Go's RFC3339Nano layout, with the four differences named. Fix the schema description, and drop `format: date-time` or mark it approximate. Add fixtures for lowercase `z` (refuse), `:60` (refuse), `,5` (accept) and `+24:00` (accept).

**M2, MEDIUM: the fixture format is not defined anywhere in the package. Conformance is "passes the fixtures", yet the meaning of the fixtures lives only in the provider runner, which is kept outside the repository.**
- These have no definition in any file of the PR (grep finds none):
  - the `source` members: `posts`, `statuses`, `participants`, `now`, `post_names_count`, `cancelled`, `change_on_second_read`;
  - the `{"$repeat":[s,n]}` expansion;
  - `input_base64`;
  - the expect members: `error_from`, `source_reads`, `number_text`, `string_value`, `status_value` (as "row/path"), `values`, `then: eof`, `max_encoded_bytes`, `row_count`;
  - and the rule that an absent `error` means only "refused".
- Several semantics a harness must reproduce exactly are visible only in the runner (messagelog_fixtures_test.go.txt):
  - names are `<message_id>.json`;
  - `post_names_count` replaces the name list with N empty names;
  - `change_on_second_read` applies on the second LoadPost of that id;
  - CheckParticipant and LogStatus refuse absent entries;
  - number_text paths start with a value index for decode-value.
- **Failure:** the external council builds zeoruntime's replacement "without the provider's source". It must reverse-engineer these from a file this repository says it does not hold. A harness that applies the change on the first read, for example, makes the three invalid-changed-* fixtures mean something else.
- specs/README.md requires each fixture to name "its expected result". The result is not interpretable without the harness contract.
- **Fix:** add a fixture format to the package, as fixtures/README.md or a fixture.schema.json, defining every member above and the source behaviour a harness must provide.

**L1, LOW: two examples lost their escapes.**
- behaviour.md:14 reads `"id"` and `"id"` are the same key; it should be `"id"` and `"id"`.
- history.md:54 reads "Go escapes `<` as `<`"; it should be `<`.
- Both now read as nonsense, in MLR-2 and the byte-budget explanation.

**L2, LOW: the sha256 crash is overstated in two places.**
- behaviour.md §4 says a non-string sha256 "crashes", and messagelog-record.schema.json says "a non-scalar value panics".
- Probe 2 shows it panics only when post and status both hold an object, or both an array. One-sided or mixed types refuse message.history_changed, and equal json.Number values pass.
- README §5 finding 1 has it right ("If both hold a JSON object"). Align the other two with it, adding arrays.

**L3, LOW: the error_from fixtures do not pin "returned unchanged" (MLH-2, MLH-11).**
- invalid-unknown-participant and invalid-status-missing expect only `result: refuse` plus `error_from`.
- The runner checks only that error_from is non-empty (runner lines 253-255). An implementation that wraps or replaces the source's error passes.
- **Fix:** name the error text the harness's source returns, and expect it unchanged.

**L4, LOW: no fixture for an empty container at depth 128.** Probe 2 shows 128 nested empty arrays inside the root object are accepted, and 129 are refused. This is a natural divergence point for an implementation that counts container depth. Add an accept fixture and a refuse fixture.

**L5, LOW, nits:**
- Once merged, the files still say "DRAFT", "not yet reviewed … and not merged" and `status: proposed`, against specs/README.md's status rule. Decide whether the merge commit flips them.
- README open question 7 says the check "is kept here as `.txt`", but it is not in this repository.
- compatibility.md:27 lists new envelope members under "Not breaking", then concludes they are major 2.
- specs/README.md says each rule is cited `repo@sha:path:line`, but behaviour.md cites `file:line` under one header with the 8-hex `34d8b2a8`. The manifest has the full sha. Either is fine if the README says so.
- The MLH-10 citation includes 141-144, see above.

## Verdict

**CHANGES REQUESTED.** Fix M1 and M2, and I approve the next head on a diff-only re-read. Fixing L1 to L4 in the same pass is cheap, but they do not hold the PR.

**For the next head to be signable at all, the PR must pass the lane:**
- a body line `sow: <id>`;
- a branch under a listed seat, which today means zeo-ledger/;
- the author session stated.

No verdict file is written for this head: a signed request_changes would withdraw the head terminally, and serve refuses this head anyway.
