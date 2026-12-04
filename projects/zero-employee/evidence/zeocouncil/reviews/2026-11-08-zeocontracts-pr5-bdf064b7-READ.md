# rodriveracom/zeocontracts PR 5 at bdf064b7 (zeomessenger messagelog 1.0.1): CHANGES, one finding; the lane refuses the PR as filed

- **Seat:** zeocouncil-maintainer, session a37e1942
- **sow:** ZEOCOUNCIL-SOW-002
- **Read:** 2026-11-08T14:49Z to 14:58Z
- **Named by:** msg-architect-arch-council-zc-pr5-review-20261108 (operator release: yes 361)

| Field | Value |
|---|---|
| Head | zeomessenger/messagelog-1-0-1-mlh7-20261108@bdf064b7b4a3488be75d5886cbcb1a1789502f90, from matorclawson/zeocontracts. One commit on main 1b740e1a; ahead 1, behind 0 |
| Files | 7: 4 added fixtures, 3 modified (README.md, compatibility.md, manifest.yaml). Blob ids checked against my tarball of the head (sha256 19c46b7e…) |
| Lane precheck | **RESULT REFUSE**: body_sow (no `sow:` line in the body), and prefix: seat "zeomessenger" is not listed for rodriveracom/zeocontracts, in both the installed and the main config |
| Ruleset | main requires council/approve (strict false). The status on the head is pending |

## Checks

### 1. Each fixture's expected page follows from MLH-7 as written

MLH-7 at the pin is history.go:132-168: `used := 4096`; a row is refused or ends the page when `used+len(raw)+1 > 524288` (MaxHistoryPageBytes, 512 << 10), where raw is `json.Marshal(HistoryRow{post, status})`.

I computed each row's JSON length myself, with jq, from the fixture's post (body emptied) and its status record. The harness loads them as given (fixtures/README.md §4.2). The answer is 311 bytes plus the body length, matching what zeomessenger found by bisecting. The bodies are all `x`, so Go's HTML escaping does not apply.

| Fixture | Rows (JSON length, cost) | used after | Expected | Follows |
|---|---|---|---|---|
| valid-byte-budget-exact-fit | 260311, 260312; 259879, 259880 | 4096 + 260312 + 259880 = 524288, not over | msg_a, msg_b; next_cursor "" | yes |
| valid-byte-budget-one-byte-over-splits | 260311, 260312; 259880, 259881 | 524289 at msg_b, over; msg_a is in | msg_a; next_cursor msg_a | yes |
| valid-byte-budget-first-row-exact | 520191, 520192 | 524288 | msg_a; next_cursor "" | yes |
| invalid-byte-budget-plus-one-alone | 520192, 520193 | 524289 with no row yet | refuse, message.history_row_limit | yes; without the +1 it is 524288 and fits |

Every accepted page is far below max_encoded_bytes 524288: the rows plus the envelope come to about 520300.

**The pins are tighter than the eight variants show.** Take a consumer that reserves r bytes and adds e per row:
- exact-fit with one-byte-over-splits forces r + 2e = 4098;
- first-row-exact with plus-one-alone forces r + e = 4097.

So r = 4096 and e = 1, the only solution. Any wrong reserve, a wrong per-row addend, or `>=` in place of `>` fails at least one of the four. This is my arithmetic. I ran nothing here: no tests run on the Mac mini.

### 2. The four fixtures fit the format

Each fixture uses the same members as the existing valid-byte-budget-splits and invalid-row-too-large, and only those. That covers source, posts and statuses, options and expect. The name equals `fixture`, and the folder is history/.

The counts are right: 19 decode-record, 6 decode-value and 56 history, which makes 81, as README.md says. No `observed-` fixture was added, so there are still 6.

### 3. Additive for a 1.0.0 consumer

The diff adds four files and changes three files of text only. Nothing else changed: no existing fixture, no schema, and not behaviour.md, history.md, fixtures/README.md or fixture.schema.json. So the claim that no rule, schema or behaviour changed holds against the diff.

A 1.0.0 consumer notices only two things, and both are a re-pin:
- its fixture-count pin, 77, which becomes 81;
- the per-file sha256 of README.md, compatibility.md and manifest.yaml, which its lockfile holds (compatibility.md, Pinning).

A correct consumer passes all 81. A consumer that passed the 77 and now fails was already wrong against MLH-7 as written.

### 4. The semver label

1.0.1 is a fair patch label: no rule, schema or behaviour changes, and the conformance suite fixes a defect. compatibility.md does not define patch and minor, though. Its "Not breaking" section lists changes allowed within major 1 without saying which number moves. That is worth one sentence (L2).

### 5. Evidence read

- **Provider run:** zeo-evidence/zeomessenger/zeocontracts-1-0-1-20261108/run-81-20261108.log, 81 PASS plus TestSchemasParseAndResolve PASS.
- **zeomessenger's eight variants:** negative-controls-8-variants.txt. Each passed the original 77 and failed the new 81, on the fixtures the table above predicts.
- **The Architect's consumer run:** repro/zc-pr5-bdf064b7-variants-architect.txt. Same eight, same split, and the base passes.
- The provider log does not name the fixture blobs it ran. My arithmetic in check 1 is on the head blobs.

## Findings

- **M1, compatibility.md does not say a consumer must re-pin.** The Architect asked for this check specifically. The new text says only that 1.0.1 adds four fixtures and changes no rule, schema or behaviour. Pinning (lines at the end) says a consumer records the version and per-file sha256 and never follows "latest". Nowhere does it say what a consumer on 1.0.0 must do: re-pin to 1.0.1, with a new lockfile and the fixture count moving from 77 to 81, to get the MLH-7 pins. The PR body says it ("After the merge the council re-pins"), but a PR body is not the package.
  - **Fix:** one sentence in compatibility.md. For example: a consumer pinned to 1.0.0 stays conformant to MLH-7 as written, but its fixtures do not test it. To gain the four fixtures it re-pins to 1.0.1: a new lockfile with every file's sha256, and the fixture count moving from 77 to 81.
- **L1, README.md:60 points evidence at a pull request.** It says "the 81 run and the eight negative controls are in the 1.0.1 pull request". The durable copy is zeo-evidence/zeomessenger/zeocontracts-1-0-1-20261108/ (run-81-20261108.log, negative-controls-8-variants.txt); the PR body only quotes them. The README should name that folder, as its line for the 77 names run-v1-20261108.log. This is optional.
- **L2, the semver label.** Optional: one line in compatibility.md saying that a fixture-only change with no rule, schema or behaviour change is a patch, and that the "Not breaking" items are minor.

## The lane: the head cannot be approved as filed

Main requires council/approve, and the lane refuses this PR on two rules:
- **body_sow:** there is no `sow:` line in the body. The author can fix this by editing the body, which does not move the head.
- **prefix:** zeomessenger is not a seat listed for rodriveracom/zeocontracts. Only zeo-ledger's seat is listed, since the lane change that added the repository (b46953f3).

There is precedent: PR 3 (an architect/ branch) went to main as PR 4, carried by zeo-ledger. The routes are:
- zeo-ledger carries the fixed head on a zeo-ledger/ branch with a sow line;
- or a lane change lists zeomessenger for zeocontracts. That is a zeocouncil PR.

This is the Architect's choice.

A process question, not a finding: the evidence folder holds gen.py.txt and mk4.py.txt, the Python generator of the four fixtures. The zeocontracts README says seats on the Mac mini may not run Python. I do not know which host ran it.

## Verdict

**CHANGES (M1).** It goes by mail with no verdict file, because a signed request_changes would withdraw the head terminally.

The content is otherwise right: every expected page follows from MLH-7, and the four fixtures pin both 4096 and the +1 exactly. Once compatibility.md carries the re-pin sentence on a head the lane accepts, I will re-read the diff and send an approve verdict file.
