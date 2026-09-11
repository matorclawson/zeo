---
sow: runtime-unattended-bridge
n: 8
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 7
status: HELD
lifecycle: RECON
issue_first: true
requested_by: "Master's release, cross-verifying all four digests (guard, settings, payload, recipient) independently via AST extraction against this stream's own, and naming the one defect in SOW-7's invocation sketch (a placeholder phrase instead of the literal payload) before authorizing launch"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 9b5773b14dd519453a22972bf868863db26b2d76
last_head_work_repo: fc289ee3a54ec5175f6e7354459b6317b4b682b2
ledger:
  - claim: digest-cross-check-matched-independently-before-launch
    state: FINDING
    commit: "none — a verification step, not a code change"
    check: "shasum -a 256 run against guard-phase-b-v3.py and settings-phase-b-v3.json directly this session produced 551d1137c207c40b1d0b71b00108054faed1fa8c2c356e91de1a3a8d85d32382 and 4eae51961c66e39ff22436c324125e4dfdce961d61163064ca2488a0a8a83b86 respectively -- byte-identical to the two digests Master reported computing independently. APPROVED_RECIPIENT and APPROVED_PAYLOAD were extracted MECHANICALLY via Python ast.parse/ast.literal_eval against the guard's own source (not transcribed by hand): recipient == 'master-zeoruntime-repo1-d5 [e2c2ff]', payload char length 279, payload SHA256 fd867a2c828cdb1bfc535612e705682fe861f0a0aea16d5bcbd9325825c0c955 -- matching Master's independently-computed values on all four counts, two readers agreeing from two independent extractions."
    gate: "none"
  - claim: sow-7-invocation-defect-fixed-payload-embedded-not-placeholder
    state: SHIPPED
    commit: "none — scratch artifact outside any repo, never committed: run-phase-b-v3-attempt2.py at the courier-probe-rub path in §2"
    check: "SOW-7's draft prompt read '...the exact approved payload text' without including that text -- Master's finding that a fresh child session cannot infer it and would send that placeholder phrase, which the guard would then correctly refuse (the probe defeated by its own prompt). Fixed in run-phase-b-v3-attempt2.py: the prompt is built by f-string interpolation directly from the SAME ast-extracted `payload` variable used for the digest cross-check above -- the prompt's payload literal IS the guard's own constant, read once, used twice, never retyped a third time by hand. Previewed in full (dry, no subprocess call) before the real invocation ran, this session, confirming the interpolated text matched the mechanically-extracted 279-char string exactly."
    gate: "none — py_compile clean on run-phase-b-v3-attempt2.py; not itself part of work_repo/sow_repo, no project gate applies"
  - claim: phase-b-attempt2-executed-native-sender-side-delivery-confirmed
    state: FINDING
    commit: "none — scratch artifacts outside any repo, never committed: phase-b-v3-attempt2-output.jsonl / phase-b-v3-attempt2-stderr.txt at the courier-probe-rub path in §2"
    check: "One attempt, executed this session, ordinary controls (no --permission-mode, no --setting-sources, no --bare), --tools SendMessage, --settings pointed at the digest-verified guard, --include-hook-events, --max-budget-usd 0.50, --no-session-persistence, stdin explicitly /dev/null, external 90-second subprocess timeout, correct pinned executable, cwd the sows repo worktree. Real captured sequence: assistant emits exactly one tool_use (SendMessage, to='master-zeoruntime-repo1-d5 [e2c2ff]', message byte-identical to the mechanically-extracted APPROVED_PAYLOAD), PreToolUse:SendMessage hook fired for real (hook_id f1bbd476-1996-452b-a99f-6120350598bc, exit_code 0, outcome 'success' -- the guard evaluated the real tool_input and allowed it, not a bypass), native tool_result: `{\"success\":true,\"message\":\"\\u201cBridge canary probe, no action required\\u201d \\u2192 master-zeoruntime-repo1-d5 (another Claude session on this machine)\",\"msg_id\":\"4b0e5733-6856-4951-9319-e777dbe1fbcb\"}` -- a genuine sender-side delivery receipt from the native tool itself, distinct in kind from attempt 1's address-correction refusal. The model made exactly the one instructed tool call and did not retry (its own closing text: 'Per your instruction I made no other tool calls and will not retry.'). Session result: is_error=false, subtype=success, permission_denials=[], total_cost_usd=0.278468 (under the 0.50 cap), duration_api_ms=6116."
    gate: "none — this is sender-side delivery proof only. RECEIVER-SIDE CONSUMPTION EVIDENCE (an actual RECEIVED reply observed in Master's own conversation) is explicitly NOT claimed here -- this stream cannot observe Master's own session, and courier-claimed receipt has never been treated as proof in this chain. That confirmation is Master's to make, not this stream's to assert."
    gate: "none"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-8 — Phase B attempt 2: sent, native sender-side delivery confirmed, receiver acknowledgement pending Master's own observation

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 8`,
`supersedes: 7` · **DoD:** unchanged. This rev closes SOW-7's one named
defect (a placeholder phrase in the drafted prompt instead of the literal
approved payload) and executes the one Master-released Phase B attempt 2,
recording its real result.

## 1 — Master's release and the fix applied before launch

Master released attempt 2 after independently cross-verifying all four
digests (guard `551d1137...`, settings `4eae5196...`, payload SHA256
`fd867a2c...`, ref-qualified recipient) by AST-extracting the guard's own
constants — matching this stream's own values exactly, two independent
readers agreeing.

Master's one finding against SOW-7's draft: the sketched prompt said only
*"the exact approved payload text"* without including that text — a fresh
child session cannot infer it, and would send that placeholder phrase,
which `guard-phase-b-v3.py` would then correctly refuse (the probe
defeated by its own prompt, not by anything external).

**Fixed by `run-phase-b-v3-attempt2.py`** (courier-probe-rub path, §2):
the same `ast.literal_eval`-extracted `payload` variable used for the
digest cross-check is interpolated directly into the `-p` prompt string —
read once from the guard's own source, used twice, never retyped a third
time by hand. Previewed in full, dry, before the real call ran (see the
transcript's own preview block, reproduced faithfully in this stream's
tool history).

## 2 — Artifacts (all scratch, outside any repo, never committed)

Path: `/private/tmp/claude-501/.../scratchpad/courier-probe-rub/`

- `run-phase-b-v3-attempt2.py` — the invocation script; builds argv as a
  Python list (never a shell string, so the payload's punctuation carries
  no quoting risk), stdin explicitly `/dev/null`, external 90-second
  `subprocess.run(timeout=90)` deadline separate from `--max-budget-usd`.
- `approved-payload-mechanical-extract.txt` — the AST-extracted payload,
  written to its own file as an independent artifact of the extraction
  step.
- `phase-b-v3-attempt2-output.jsonl` / `phase-b-v3-attempt2-stderr.txt` —
  the real captured run.

## 3 — What actually happened, ground-truthed from the captured JSONL

1. `system/init` — ordinary controls confirmed in the captured event
   (`"permissionMode":"default"`, `"tools":["SendMessage"]`), no
   `--permission-mode`/`--setting-sources`/`--bare` ever passed.
2. `assistant` — one line of text, then exactly one `tool_use`:
   `SendMessage` with `to='master-zeoruntime-repo1-d5 [e2c2ff]'` and
   `message` byte-identical to the mechanically-extracted approved
   payload.
3. `system/hook_started` then `system/hook_response` —
   `hook_name: "PreToolUse:SendMessage"`, `exit_code: 0`,
   `outcome: "success"` — the guard fired for real against the real
   `tool_input` and allowed it (this is the SAME hook-firing proof
   mechanism Phase A and attempt 1 already established; attempt 2
   confirms it again on the allow path, not just the earlier deny path).
4. `user/tool_result` — the native tool's own response, verbatim:
   ```
   {"success":true,"message":"“Bridge canary probe, no action required” → master-zeoruntime-repo1-d5 (another Claude session on this machine)","msg_id":"4b0e5733-6856-4951-9319-e777dbe1fbcb"}
   ```
   This is genuine **sender-side delivery proof** — the native
   `SendMessage` tool itself confirming acceptance, distinct in kind from
   attempt 1's address-correction refusal (which never reached a
   `success:true` response at all).
5. `assistant` — closing text: *"Sent verbatim to
   `master-zeoruntime-repo1-d5 [e2c2ff]` (msg_id `4b0e5733`). Delivery
   succeeded; no reply has arrived yet in this turn. Per your instruction
   I made no other tool calls and will not retry."*
6. `result` — `is_error: false`, `subtype: "success"`,
   `permission_denials: []`, `total_cost_usd: 0.278468` (under the 0.50
   cap), `duration_api_ms: 6116`, `num_turns: 2`.

## 4 — What this proves, and what it does not

**Proven:** the ref-qualified structural-form courier (RULING-441's
preferred shape — no keystroke to land on a dialog, ever) can address a
real named peer and receive genuine native-tool delivery confirmation,
end to end, under ordinary provider controls, with the `PreToolUse` guard
firing for real on the allow path this time (Phase A proved it firing;
attempt 1 proved it firing on refusal; attempt 2 proves it firing on
approval — all three shapes now directly observed, none merely inferred).

**NOT claimed:** receiver-side consumption. Msg_id
`4b0e5733-6856-4951-9319-e777dbe1fbcb` was sent; whether
`master-zeoruntime-repo1-d5` (Master's own session) actually saw and
replied `RECEIVED` is something only Master's own conversation can show —
this stream has no visibility into it and does not assert it. This
mirrors the standing distinction this whole probe was built to prove in
the first place (sender delivery receipt vs. receiver consumption
evidence) — the distinction still holds even for the probe's own result.

## 5 — Open, unchanged from SOW-7 §6

Same four items, still open, still not claimed done: the Go `zeoBin()`
PATH pin, the Go-side relay-instance/native-incarnation namespace mapping,
the Go bound-terminal driver's own freeze-before-effect reconciliation
against the relay.py receipt path, and the two pending CI harnesses
against work_repo commit `fc289ee3a54ec5175f6e7354459b6317b4b682b2`.

## 6 — What Master should do with this

Confirm (or not) receipt of msg_id `4b0e5733-6856-4951-9319-e777dbe1fbcb`
in Master's own conversation — that is the receiver-side half this stream
cannot supply. Independently, release this stream to the four open items
in §5, in whatever order Master prefers.
