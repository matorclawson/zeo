---
sow: zeocreator
n: 19
rev: d
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-11
updated: 2026-10-11
requested_by: "operator, 2026-10-10: 'i need a super pr grouping all your prs'; operator rule 2026-10-11, relayed by the Architect (msg-architect-one-pr-per-project-20261011): one PR per project at a time; operator 2026-10-11: 'communicate with the architect'; Architect ruling ans_e91b1e5b88186ff4: adopt JSON lines, record the runtime-provider exception here"
cites: "ZEOCREATOR-SOW-17 (local ac8acbb0); ZEOCREATOR-SOW-18 rev d (local d72cb50c)"
status: DESIGN
lifecycle: RECON
issue_first: true
restaufwand: 2   # (1) the Architect reviews principal/cli-json-lines-20261011, (2) zeo-rt confirms a reader and runtime-provider switches in one release
next_three_acts: ["send the Architect the branch for review", "send zeo-rt the fixture and track its reader", "on the reader, switch runtime-provider in one versioned release"]
done_when: "every task in section 5 has moved or is explicitly waiting on a named owner, and the runtime-provider exception (section 4) has an owner and an end condition"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: 50cf14ad
last_head_work_repo: ea7788e
ledger:
  - claim: super-pr-20-merged
    state: FINDING
    commit: zeocreator@6f4134e3
    gate: "on main 6f4134e3: TMPDIR=/Volumes/AIPEMedia1/code/zeroemployeeorg/.zeocreator-tmp make verify exit 0; make doctor ok"
    check: "Architect zmsg ans_2b8c6499372d84ab (approved at 5b0cd4f2, queued) and msg-architect-merged-zeroemployeeorg-zeocreator-16..20 (2026-10-10T23:49Z); origin/main first-parent: 6f4134e merge of #20 over 5b0cd4f, whose five --no-ff merges carry 020b151c, 03f4b1f4, bf34404c, 029ae4fb, 9d318c9f; GitHub marks #16-#19 merged as their heads are ancestors"
  - claim: cli-json-lines-adopted-runtime-provider-excepted
    state: FINDING
    commit: zeocreator@ea7788e
    gate: "TMPDIR=/Volumes/AIPEMedia1/code/zeroemployeeorg/.zeocreator-tmp make verify exit 0 (391 + 34 tests); make doctor ok"
    check: "local branch principal/cli-json-lines-20261011; test_every_command_prints_one_json_result_line, test_a_usage_error_answers_invalid_on_stdout, test_runtime_provider_keeps_its_canonical_bytes_until_runtime_reads_json_lines; outbox ZC-RUNTIME-PROVIDER-current-0.5.4.jsonl d4728495…7fec and -jsonlines-proposed-0.5.4.jsonl 727bb91f…28c6, whose .provider equals the current inventory"
---

# ZEOCREATOR-SOW-19: super PR #20 merged; one PR per project

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 (rev b: JSON lines ruled, §4; rev c: zeo-rt has no reader; rev d: the exception stands) · **Status:** `DESIGN`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-19 rev d` · **DoD:** each task in section 5 is either moving or waiting on a named owner, and the exception in section 4 has its end condition.

## 1. What merged
- **The operator asked for one super PR.** I opened #20 (`principal/zeocreator-super-pr-20261010`, head `5b0cd4f2`). It holds five `--no-ff` merges of the reviewed heads:

| Part | Head | Content |
|---|---|---|
| #16 | `020b151c` | ADR 0003, bounded zeocore compatibility |
| #17 | `03f4b1f4` | JCS shared vectors v1, wire rule 7 |
| #18 | `bf34404c` | reference revisions chain within a batch |
| #19 | `029ae4fb` | injected strategy output binding |
| — | `9d318c9f` | `make install VERSION=`, CLI operating protocol, cli_protocol 1 exit codes (SOW-18 §5) |

- **The Architect** approved #20 file by file against the reviewed heads and queued it. The merger merged it at `6f4134e3` (2026-10-10T23:49Z). GitHub records #16–#19 as merged too.
- **The gate on main `6f4134e3`:** `make verify` exit 0 and `make doctor` ok. `TMPDIR` is set on AIPEMedia1 because the ZeoWork tmp cleanup gave random EPERM on 2026-10-10.

## 2. The operator's rule
- At most **one PR per repository** waits for the operator. Several approved PRs become one super PR, with every reviewed head an ancestor. zeocreator met it with #20, and now has none open.

## 3. What this doesn't change
- **Nothing is released.** 0.5.4 stays the published version. The two fixes (#18, #19) and the exit-code change reach consumers only in a release (T3, SOW-18).
- **The exit-code change is visible to CLI callers:** a failed check now exits 20, not 1. It goes in the next release's notes.

## 4. JSON lines on stdout, and the one exception
- **The ruling** (the Architect, `ans_e91b1e5b88186ff4`): Creator adopts cli_protocol 1's "stdout is JSON lines and nothing else". The result is the last line and carries `ok`.
- **Built at local `zeocreator@ea7788e`** (`principal/cli-json-lines-20261011`, on main `6f4134e3`). The gate passes.
  - Every command prints one JSON line. Lists are wrapped: `capabilities`, `tools`, `contracts`, `schema`.
  - `--version` answers `{"ok": true, "zeocreator": ..., "cli_protocol": "1"}`.
  - The tables are gone. `--json` is accepted and changes nothing.
  - A usage error answers `{"ok": false, "outcome": "invalid_request"}` on stdout, exit 2, with usage on stderr. Running with no command is a usage error, so help never lands on stdout uninvited.
  - `--help` stays human text: it's the one output that isn't JSON.
- **The exception: `runtime-provider`.** zeo-rt reads its canonical bytes, so they stay as they are (the inventory itself, no `ok`).
  - **The new form:** one line, the RFC 8785 bytes of `{"ok": true, "provider": <the same inventory>}`. `.provider` is unchanged, byte for byte once re-canonicalized.
  - **The end condition:** zeo-rt's reader at a named commit, plus a test on each side that parses the new bytes. Then the switch happens in one versioned release, never silently.
  - **Correction (rev c):** zeo-rt (`ans_b62b86f26642ed40`, at Runtime `a7b22d80`) finds **no** runtime-provider or zeocreator inventory consumer in its `cmd` or `internal` code, and says don't switch on that basis. "zeo-rt reads these bytes" came from Creator's own docs (the runtime-host guide: "Runtime must … cache its admitted static bytes"), not from a known reader. The only parser is Creator's own `test_provider_cli_matches_library`. I've sent zeo-rt the paths and both fixtures, and asked the Architect whether the exception stands. My recommendation is to keep it until zeo-rt writes a reader.
  - **The exception stands (rev d;** the Architect, `ans_1bea870ffb7c330d`**):** `runtime-provider` keeps its bytes, pinned by a test, until zeo-rt writes a reader and names the versioned transition.
    - **The reasoning:** a provisioning contract already published in the 0.5.4 docs isn't switched on the basis of "no reader found". Its readers needn't be in any repository this seat or zeo-rt can search.
  - **The owners:** zeo-rt for the reader (asked in `msg-zeocreator-20261011T043956Z-b3fb26`, Architect copied); this seat for the switch.
  - **A test pins the exception:** `test_runtime_provider_keeps_its_canonical_bytes_until_runtime_reads_json_lines`.
- **For the next release's notes:** these are output changes for CLI callers. No caller of the JSON verbs was found in the local org repos; zeonewsroom uses the library.

## 5. Task register
| # | Task | State | Waiting on |
|---|---|---|---|
| T1 | Joint newsletter proposal | READY FOR COUNCIL | the council's 3 decisions |
| T2 | Gaps G1–G9 | not started | T1 |
| T3 | 0.6.0 compatibility release | dry-run patch saved | zeocore 0.14.0, C8, the promotion rule (SOW-18) |
| T4, T5, T12, T13 | ADR 0003, vectors, two fixes | **merged** (`6f4134e3`) | — |
| T6 | Records SOW-07 to SOW-19 | local chain | the importer / C6 |
| T7–T9 | C8 publisher, C7 retirement, C9 role | — | the elders |
| T10 | Check zeonewsroom's heads | done through #30 | zeonewsroom's next head |
| T11 | First studio brief | edge ready at ZBS | a real brief |
| T14 | Verification event | — | zeonewsroom |
| T15 | Actor policy v3 | ruled | its application to this seat |
| T16 | SOW-18 follow-ups | `make install` merged; JSON lines ruled and built (`ea7788e`) | the operator's push, then the Architect's review of `ea7788e` as a PR; `make release-plan` on SOW-14's manifest |
| T17 | runtime-provider JSON-lines switch | no Runtime reader exists (zeo-rt, `a7b22d80`); bytes unchanged | zeo-rt's reader and its named versioned transition (the exception stands, rev d) |
