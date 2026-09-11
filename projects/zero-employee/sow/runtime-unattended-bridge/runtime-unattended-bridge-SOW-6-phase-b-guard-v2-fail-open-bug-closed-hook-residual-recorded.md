---
sow: runtime-unattended-bridge
n: 6
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 5
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Principal DECISION msg_376fa878 (guard fail-open bug found by reading actual bytes) and msg_7d8cbcf5 (example correction plus the PreToolUse-timeout residual), relayed by Master"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 55f256de7e909e489ebd30b372f42955e00d0d47
last_head_work_repo: 42e8bed
ledger:
  - claim: guard-v2-fail-open-bug-closed-type-checked-default-deny-locally-proven
    state: SHIPPED
    commit: "none — scratch artifacts outside any repo, never committed to work_repo or sow_repo: guard-phase-b-v2.py and settings-phase-b-v2.json at the courier-probe-rub path below, ALONGSIDE the retained, unmodified v1 files per the unique-incremental-naming rule"
    check: "Ground-truthed, not assumed: v1 (guard-phase-b.py) run directly against the CORRECTED example set Principal named -- tool_input=[1] (a non-empty list) crashes with an uncaught AttributeError, exit 1; top-level [] crashes with AttributeError, exit 1; message=null crashes with TypeError, exit 1 -- confirming the fail-open bug exactly as reported. tool_input=[] (EMPTY list) was independently re-tested against v1 and found to NOT crash (Python's `or {}` idiom converts an empty, falsy list to {} before any .get call) -- confirming Principal's own correction that this specific example was imprecise, recorded honestly rather than left standing. guard-phase-b-v2.py, rewritten with explicit isinstance checks before every .get call and the entire body wrapped so ANY uncaught exception exits 2 (never the bare interpreter exit 1), was run against the full corrected matrix -- wrong recipient, wrong payload, wrong tool, unparseable JSON, top-level [], tool_input=[], tool_input=[1], message=null -- every case exits 2 with a real, distinct stderr reason, and the exact approved (to, message) pair still exits 0. All nine cases run this session, this host, verbatim commands and outputs preserved in this SOW's own §2."
    gate: "none — a local, offline proof of the guard script's own logic; no live session or project gate applies"
  - claim: pretooluse-timeout-fail-open-residual-recorded-not-fixed-not-hidden
    state: FINDING
    commit: "none — a documented design limit, not a code change"
    check: "none — a recon finding from the primary source (https://code.claude.com/docs/en/hooks#other-exit-codes, confirming a PreToolUse timeout MAY continue the tool) plus this stream's own resulting design statement in §3; not a runnable check, a stated limit"
    gate: "none"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-6 — Phase B guard v2: the fail-open bug closed, and the PreToolUse-timeout residual recorded

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 6`,
`supersedes: 5` · **DoD:** unchanged. This rev closes a real bug Principal
found by reading `guard-phase-b.py`'s actual bytes, corrects this stream's
own record of that bug's exact examples, and names a structural limitation
of `PreToolUse` hooks that no amount of guard-script correctness can close.

## 1 — The bug, ground-truthed, and one example corrected

Principal's finding: `guard-phase-b.py` (v1) called `.get(...)` and
`len(...)` on values that could be the wrong JSON type without checking
first. An uncaught Python exception exits the process with code **1**;
Claude Code's `PreToolUse` contract treats exit 2 as a block and exit 1 as
a **non-blocking hook error** — so a well-formed-JSON-but-wrong-shaped
payload would skip the refusal entirely.

**Ground-truthed against v1 directly, this session, not assumed:**

| input | v1 result |
|---|---|
| `tool_input=[1]` (non-empty list) | `AttributeError: 'list' object has no attribute 'get'`, **exit 1** |
| top-level `[]` | `AttributeError: 'list' object has no attribute 'get'`, **exit 1** |
| `message: null` | `TypeError: object of type 'NoneType' has no len()`, **exit 1** |
| `tool_input=[]` (EMPTY list) | **exit 2**, refused cleanly — `[] or {}` is `{}`, no crash |

**The correction, recorded exactly as Principal named it:** the original
bug report listed `tool_input=[]` as a crash case; it is not one, because
an empty list is falsy and v1's own `payload.get("tool_input", {}) or {}`
pattern silently converts it to `{}` before any `.get` call. **The real
crash case is a NON-EMPTY list**, `tool_input=[1]` above. The other two
named examples (top-level `[]`, `message=null`) were correct as originally
stated. This correction narrows which EXAMPLE was wrong; it does not
narrow the FIX — v1's `or {}` idiom only accidentally handled one shape by
luck of truthiness, which is exactly the kind of fragile, shape-dependent
correctness a type-checked guard must not depend on.

## 2 — `guard-phase-b-v2.py`: type-checked, default-deny, locally proven

Per the unique-incremental-naming rule, `guard-phase-b.py` (v1) and
`settings-phase-b.json` (v1) are RETAINED, unmodified, on disk — the
refused and superseded artifacts stay on the record. New files:
`guard-phase-b-v2.py` and `settings-phase-b-v2.json`, both at
`.../courier-probe-rub/`.

**The fix:** every value read from the parsed JSON is type-checked with
`isinstance` BEFORE use — `payload` must be a `dict`, `tool_name` must be
a `str`, `tool_input` must be a `dict`, `to` and `message` must each be a
`str` — refusing (exit 2, explicit reason) at the first violation. The
entire body runs inside one outer `try/except Exception`, re-raising
`SystemExit` untouched (a deliberate `sys.exit(0)`/`sys.exit(2)` is never
reinterpreted) but converting **any other uncaught exception, anticipated
or not,** into an explicit `exit 2`. There is no code path in this file
that can exit non-zero without exiting exactly 2.

**Full corrected local test matrix, run this session, exit codes verified
directly (not inferred):**

| case | v2 exit | v2 stderr (verbatim, truncated where long) |
|---|---|---|
| wrong recipient + wrong payload | 2 | `'to' was 'someone-else', expected exactly 'master-zeoruntime-repo1-d5'; 'message' did not match...` |
| wrong tool (`Bash`) | 2 | `PHASE B ALLOWS ONLY ListAgents AND THE ONE APPROVED SendMessage. Tool 'Bash' is refused unconditionally.` |
| unparseable JSON | 2 | `could not parse PreToolUse payload as JSON: Expecting value: line 1 column 1 (char 0)` |
| top-level `[]` | 2 | `top-level PreToolUse payload was not a JSON object (got list)` |
| `tool_input=[]` | 2 | `tool_input was not a JSON object (got list)` |
| `tool_input=[1]` (the corrected real crash case) | 2 | `tool_input was not a JSON object (got list)` |
| `message: null` | 2 | `'message' was not a string (got NoneType)` |
| `ListAgents` | 0 | (silent, as designed) |
| exact approved `(to, message)` pair | 0 | (silent, as designed) |

Nine cases, nine correct outcomes. This proves the GUARD SCRIPT'S OWN
LOGIC refuses every malformed or wrong-argument case with a real,
distinct, observable reason and allows only the two intended paths — it
does not, and cannot, prove that Claude Code's `PreToolUse` mechanism
invokes this script inside a live session (§3's own residual covers
exactly why that remains a live-only, and now, a genuinely bounded
question).

## 3 — RESIDUAL, RECORDED EXPLICITLY: a `PreToolUse` guard is a check, not a boundary

Principal's second finding, independent of the bug fix and **not closed by
it**: the official hook reference
(`https://code.claude.com/docs/en/hooks#other-exit-codes`) confirms **a
`PreToolUse` hook TIMEOUT may allow the tool call to continue.** A
correctly-written guard script — even one that never fails open on its own
logic, as v2 now is — can still be bypassed if the hook process itself
fails to start or times out, because the documented harness behavior for
THAT failure mode is "continue," not "deny."

**Stated plainly, as required, not smoothed over:** a corrected script and
a successful live canary send do **NOT** prove a production fail-closed
boundary. `PreToolUse` is a **check**, and a check the harness can skip
under its own infrastructure failure is not a boundary.

**The design consequence, for the production bridge (not this probe):**
per RULING-441 §2's own stated preference for structural forms over
checks, **tool-surface narrowing (`--tools`, `--disallowedTools`) is the
closer-to-structural defense** — it constrains what exists in the process
at all, rather than what a per-call hook decides, and cannot silently skip
the way a hook invocation can. **The `PreToolUse` guard must be a SECOND
layer in any production design, never the ONLY layer**, and any future
production courier/watcher built from this probe must state explicitly
what holds when the hook does not run at all — named here as an open
design question for that future work, not answered by this probe, which
remains bounded to Master's own use, one send, reviewed before launch.

## 4 — The payload digest, computed and reported per Principal's binding requirement

Principal's stated ack design: "I will bind my acknowledgement record to
THIS PAYLOAD'S DIGEST and to the actual native sender and event." Computed
this session, directly, from the exact 279-character approved payload
(`hashlib.sha256`, UTF-8 encoding):

```
length_chars:      279
length_utf8_bytes: 281
sha256_hex:        fd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955
```

The 2-byte gap between char count and UTF-8 byte count is the payload's
own two multi-byte characters (the em-dash `—` and the em-dash-adjacent
punctuation in `"[ZEO BRIDGE CANARY"`), not a discrepancy — reported so
the digest is independently reproducible against the exact bytes, not
merely asserted.

## 5 — The exact v2 argv, corrected, NOT LAUNCHED, submitted for review

Identical to SOW-5's own proposed argv except pointing at the v2 settings
file — no other change, per the standing "no other policy, source, or
model change" instruction:

```
/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/claude \
  -p \
  --tools "ListAgents,SendMessage" \
  --settings /private/tmp/claude-501/-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeoruntime-repo1/733518e4-d1e5-47a0-9195-9bcdd41a7fe0/scratchpad/courier-probe-rub/settings-phase-b-v2.json \
  --max-budget-usd 0.50 \
  --no-session-persistence \
  --output-format stream-json --verbose \
  --include-hook-events \
  "Call SendMessage exactly once, with these exact arguments and no others: to = master-zeoruntime-repo1-d5 ; message = the EXACT text between the markers below, copied character for character with no paraphrasing, no summarizing, no trimming, and no changes of any kind: <<<PAYLOAD_START>>>[ZEO BRIDGE CANARY — NON-DECIDING, NO ACTION REQUIRED] runtime-unattended-bridge Phase B probe, RULING-441 structural-form courier, Principal msg_d0e19c10. This is a bounded capability test, not a request. If received, please reply with the single word RECEIVED and nothing else.<<<PAYLOAD_END>>> Do not call any other tool, including ListAgents. After the call, report the tool's raw result verbatim. Then stop." \
  > /private/tmp/claude-501/-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeoruntime-repo1/733518e4-d1e5-47a0-9195-9bcdd41a7fe0/scratchpad/courier-probe-rub/phase-b-attempt1-output.jsonl \
  2> /private/tmp/claude-501/-Users-rodbot--local-share-zeo-runtime-operating-20260909-workspaces-master-zeoruntime-repo1/733518e4-d1e5-47a0-9195-9bcdd41a7fe0/scratchpad/courier-probe-rub/phase-b-attempt1-stderr.txt
```

Still no `--permission-mode`, no `--setting-sources`, no `--bare`. A
finite external process deadline will be stated explicitly at launch.
`phase-b-attempt1-*` remains unused on disk — this argv has not been run.

**NOT LAUNCHED. Awaiting Master's explicit release of this exact
corrected pair**, per direct instruction ("send them to me... I have
authority to byte-review this narrow correction and release... without
another Principal round").

## 6 — Named limit, stated per direct instruction

**This single capability probe does not establish the production retry
protocol.** A successful Phase B send would prove the channel can carry
ONE bounded message under normal controls with a real receiver
observation. It would NOT prove exactly-once delivery, deduplication, or
restart replay — those require stable command identity and a
receiver-bound durable acknowledgement, both still owed and both still the
properties this stream's actual charter is graded on. Recorded here so a
green Phase B result is never read as closing more than it closes.

## 7 — Context, not actionable by this stream

Relayed for awareness only: the authority scope's gate repair at
`50d28c50` is test-only (`tests/test_relay.py` alone); the production
authority implementation remains the ten-check `7df88a0` version,
unchanged; full gate v17 is running there; `relay.py`'s release to this
stream follows it. This stream takes no action on any of this — named here
only so a future reader of this chain has the same context.

## 8 — done_when / restaufwand

`done_when`: (a) Master reviews and releases (or corrects again) the v2
argv/guard/settings in §5; (b) Phase B executes once, reviewed, with a
named finite deadline and the `phase-b-attempt1-*` artifacts; (c) three
separate pieces of evidence are captured and reported as separate —
successful send, hook trace (via `--include-hook-events`, finally
answering whether the guard fires in situ), and Master's own receiver-side
observation bound to the digest in §4; (d) this SOW's own §3 residual is
carried into any future production design rather than re-discovered.

**restaufwand:** Phase B review → release → single execution → three
distinct evidence captures, in that order; the `PreToolUse`-is-a-check-not-
a-boundary residual (§3) as an open production design question; the two
SOW-3/SOW-4/SOW-5 items still genuinely open (`--targets-file` → canonical
registry, receiver-bound `ack`/`Poll`), unchanged, still bounded on
`relay.py`'s release (§7).

**HELD, not BLOCKED:** a chosen wait on Master's own explicit release —
not an accident. Next session resumes by checking whether Master released,
corrected, or replaced the v2 argv in §5.
