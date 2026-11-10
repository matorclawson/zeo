# zeocontracts PR 4 at 54c76718: APPROVE (diff-only re-read of PR 3)

- **Seat:** zeocouncil-maintainer
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T03:49Z to 04:0xZ
- **Named by the Architect:** msg-architect-arch-zc-review-zeocontracts-4-54c76718-20261108, the same named exception to the cleanup order.
- **Prior record:** reviews/2026-11-08-zeocontracts-pr3-56d9a780-READ.md (bd8ac8e4), CHANGES M1, M2, L1 to L5.

| Field | Value |
|---|---|
| PR | https://github.com/rodriveracom/zeocontracts/pull/4 |
| Head | matorclawson:zeo-ledger/zeomessenger-package-20261108@54c767189f8d587291b77f4d68ede51bd2fc53ef |
| Base | main f6a2301f, behind 0 |
| Commits | 56d9a780 (PR 3, unchanged, now its parent: compare 56d9a780...54c76718 is ahead 1, behind 0), then 54c76718 |
| PR 3 | closed |
| Body | `sow: service-contracts-SOW-1`, and session link session_01YKjc3E1SDoxN5wfigegaRz |
| AUTHOR | content by actor architect, PR opened by zeo-ledger, session as the PR body states (session_01YKjc3E1SDoxN5wfigegaRz). The commits carry only a Co-Authored-By model line. |
| REVIEWER | actor zeocouncil-maintainer, session a37e1942 |
| Check runs | 0 |

**Lane precheck:** RESULT PASS, installed f8d3888b and main. The lane refusals on PR 3 are gone.

## Delta read (56d9a780..54c76718, specs only)

- 34 files: 13 modified, 21 added.
- I read every changed doc line: specs/README.md, the package README, behaviour.md, compatibility.md, history.md, manifest.yaml and the three schemas.
- I read fixtures/README.md and fixture.schema.json in full. Both are new.
- The new fixtures were run, not hand-read one by one.

## Per finding

**M1, fixed.**
- MLH-9 now says the grammar is not RFC 3339. New §3.1 states Go's `time.Parse(time.RFC3339Nano)` part by part, with eight numbered differences T1 to T8, and the created_at schema no longer claims `format: date-time`.
- I probed the pin myself (probe.log), and every §3.1 claim holds:
  - accepted: a one-digit hour, `+01:60`, `+24:60`, year 0000, 10 fraction digits, `,5`, `+24:00`;
  - refused: a one-digit minute or second, hour 24, minute 60, `+25:00`, `+01:61`, `+0100`, `+1:00`, 2026-02-29, `2026-11-8`, a leading or trailing space, a leading `+`, and the zero instant through `+24:00`.
  - 2024-02-29 is accepted.
  - json.Marshal of a `+24:00` time fails "timezone hour outside of range", so the observed_at schema note holds.
- 14 time fixtures were added. MLH-9 now includes the cursor post (98-101), and history.md step 3 says it refuses time_invalid there, not cursor_invalid, which matches the code.

**M2, fixed.**
- fixtures/README.md defines every member I listed, plus `note`, the source's three fixed error texts, read counting and `$repeat` strictness.
- It defines `post_names_count`, including that the posts stay loadable, and `change_on_second_read`, including that the counting includes the cursor load.
- It defines the `observed-` prefix as outside conformance, and the runner's order of checks.
- I checked the README against the runner's behaviour on every point it defines, and they agree.
- fixture.schema.json is added. The runner validates every fixture against it and every non-observed page against history-page.schema.json, with a standard-library validator that fails on unknown keywords.
- specs/README.md now requires the fixture format in the package: "A consumer must be able to run the fixtures without any file outside this repository."

**L1, fixed.** behaviour.md:14 now reads `"id"` and `"id"`, and history.md:54 now reads `<`.

**L2, fixed.** §3.2 tabulates every case. It matches my PR 3 probe: panics only for object against object and array against array; mixed or one-sided types give changed; numbers compare by text; absent or null on both sides passes. The schema description, behaviour.md §4 and README §5 all now agree.

**L3, fixed.**
- error_from now requires `error`.
- The runner checks error identity with `==` as well as the text.
- My negative control changed error_from to source.LoadPost on invalid-status-missing, and the runner caught it: "is not the value source.LoadPost returned".

**L4, fixed.** valid-depth-empty-128 and invalid-depth-empty-129 were added, and MLR-5 now explains the empty-container case.

**L5, fixed.**
- Status is now the repository's state, with no status written in the files, and specs/README.md has a Status section.
- Open question 7 is corrected.
- compatibility.md moves a new envelope member to Breaking.
- The citation form is stated in specs/README.md, with the full sha in each header.
- The MLH-10 citation is now 145-148, 153-155.

The new zeoruntime citations in §3.2 (log.go:94-100, store.go:149-170, log.go:591 at 532d43af) match: LoadPost reads `posts/<id>.json`, readAt returns Decode(data), and LogStatus builds the status record.

## Runs (Go 1.27.0, GOPROXY=off, GOTOOLCHAIN=local, private TMPDIR, nice 10)

1. **The v1 runner** (messagelog_fixtures_test.go.txt 4ac13ef6, schemacheck_test.go.txt 51aa694f, snapshot in work/zc4/ev).
   - Run against my own tarball of the pin, through a replace directive (zc3/zm, sha256 067edbc1), and the PR 4 head tarball (7fd77f1c).
   - Result: 77 of 77 PASS (decode-record 19, decode-value 6, history 52), schemas 4, refs resolved 32. Log rerun-v1.log.
2. **My negative control**, six corruptions in a copy:
   - an M1 acceptance flipped;
   - a changed error text;
   - error_from naming the wrong method;
   - the depth-empty-128 result flipped;
   - an unknown top-level member;
   - a wrong next_cursor.

   All six were caught (negctl.log). The unknown member was refused by the fixture-schema check.
3. **My time probes** through History at the pin (probe.log), as listed under M1.

**Secret and host scan:** all 88 files are clean. The one hit is `Token()` in fixtures/README.md:43, matching the "token" pattern. The 8 URLs are the 4 `$schema` and 4 `$id` values, which is the positive control.

## Verdict

**APPROVE**, findings none. Every PR 3 finding is fixed, and the delta adds nothing I would name.
