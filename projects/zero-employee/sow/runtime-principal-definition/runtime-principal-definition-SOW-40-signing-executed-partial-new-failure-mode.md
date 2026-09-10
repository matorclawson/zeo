---
sow: runtime-principal-definition
n: 40
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-39-harness-three-corrections.md
requested_by: "Master zeoruntime-master-g5: an actual Allow rule now exists in project-local settings, corrected by root under explicit operator authorization to the exact no-wildcard signing command with an absolute script path. Re-verify every precondition, execute the exact command from the saved rule text with no wrapper, capture the transcript durably, and if the runtime still rejects preserve the reason and stop with no further retry. Root independently validates the resulting signature; this stream must not self-certify."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 9126c153babcf944eeffef41d484fb1bf43e9b84
last_head_work_repo: c1a87337f8fe61828124522cc00bba33709b4d78
issue_first: true
ledger:
  - claim: allow-rule-and-preconditions-independently-verified-before-execution
    state: FINDING
    commit: none
    check: "signing-allow-rule-correction-v1.json independently re-hashed this round: ec4997b1cd379720ce0ee2395c3413d06cf5fd1eeb82a9153880637a2f3e7d37. added_rule field compared character-for-character (repr, length 432) against Master's relayed rule text -- exact match. Script digest 3e847500... exact match, input digest 911c1e89... and size 22272530 exact match, output and record both confirmed absent immediately before the attempt, source HEAD via plain .git/HEAD read confirmed 12d48b311f8c... exact match."
    gate: "n/a -- evidence and precondition re-verification"
  - claim: signing-command-executed-classifier-allowed-script-aborted-new-exit-code
    state: FINDING
    commit: none
    check: "The exact command -- everything inside the saved rule's Bash(...) wrapper, bare, no cd prefix, no output redirection appended, since any wrapper would not match the no-wildcard rule text -- was run as a single Bash tool call. The classifier ALLOWED it: no refusal, the script itself ran. Transcript, durably logged at seat-compatibility-build-12d48b3-v1/signing-execution-transcript-20260910T181911Z.log (SHA256 68cea9d7a9710760e4deaa452fc51cee14ef295622906320c345d909590db351): input preserved and confirmed by the script's own re-hash before signing; codesign applied to the copy; strict verification passed ('valid on disk', 'satisfies its Designated Requirement'); then the script's own certificate-extraction step failed -- 'ABORT: could not extract certificates from the signed output - refusing to trust a signature this script cannot inspect.' -- exit 71, a DIFFERENT and previously undocumented failure branch from the cdhash branch (exit 74) this stream had prepared for. Read directly, scripts/sign-zeo-binary-v2.sh:186-198: exit 71 fires either when `codesign -d --extract-certificates` itself returns nonzero, or when the expected leaf cert file is absent afterward -- the script's own mktemp -d cert directory is removed by its EXIT trap, so the specific sub-cause is not independently inspectable after the fact without re-running, which this stream did not do. Not retried."
    gate: "n/a -- execution occurred under explicit authorization; outcome preserved verbatim, not retried"
  - claim: post-attempt-state-verified-not-self-certified
    state: FINDING
    commit: none
    check: "Checked immediately after, all independently: output file EXISTS at seat-compatibility-build-12d48b3-v1/zeo-signed, 22161360 bytes (input was 22272530 -- a size delta is expected from signature embedding, not asserted as evidence of correctness). signing-record.json ABSENT (the script never reached that step). Input re-hashed unchanged: 911c1e898a8ee12a421da39fc389f9e3294b618f6b5b923e38e4362169caa93b, exact match. Protected processes 89190/93826/24803 independently re-checked alive and unchanged. This stream makes NO claim about whether the signed output's signature is trustworthy or complete -- that determination is explicitly root's, per instruction not to self-certify."
    gate: "n/a -- state verification only, no certification of the signature itself"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-40 — signing executed under the new Allow rule; classifier passed, script hit a new, undocumented abort (supersedes SOW-39)

## 1. What changed and was verified before acting

`signing-allow-rule-correction-v1.json`, independently re-hashed, exact
match. Its `added_rule` field compared character-for-character against
Master's relayed text — identical, 432 characters. All four preconditions
(script digest, input digest+size, source commit, output/record absence)
re-verified fresh, all exact.

## 2. The exact command, and the classifier's outcome

Every earlier attempt had wrapped the script invocation in `cd <dir> &&
... /bin/sh scripts/sign-zeo-binary-v2.sh ... >> log 2>&1` — a different
string than the saved rule, which names the script by its **absolute**
path and nothing else. This round, the Bash tool call's command was set to
**exactly** the text inside the rule's `Bash(...)` wrapper, nothing
prepended, nothing appended:

```
ZEO_SIGNING_IDENTITY="Developer ID Application: Rodrigo Rivera (4CY8NU24K8)" /bin/sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/candidate-12d48b3/scripts/sign-zeo-binary-v2.sh /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-unsigned /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-compatibility-build-12d48b3-v1/zeo-signed
```

**The classifier allowed it — no refusal, for the first time this
session.** Because the command carries no `cd` and the script is invoked by
absolute path, cwd did not need to match anything for this to work;
separately, this session's own working directory does not persist between
Bash tool calls (verified directly beforehand: a `cd` in one call did not
carry into the next), so a wrapped `cd &&` form was never available as an
option consistent with an exact-string match in any case.

## 3. The script itself then aborted — a new, previously undocumented branch

Full transcript durably logged at
`seat-compatibility-build-12d48b3-v1/signing-execution-transcript-20260910T181911Z.log`
(SHA256 `68cea9d7...`). In order: input preserved (script's own re-hash
confirms); `codesign` applied to the copy; **strict verification passed**
(`valid on disk`, `satisfies its Designated Requirement`); then:

```
ABORT: could not extract certificates from the signed output -
refusing to trust a signature this script cannot inspect.
```

**Exit 71 — distinct from the cdhash-failure branch (exit 74) this stream
had specifically prepared for and had never seen documented.** Read
directly from the script (lines 186–198): this fires either when `codesign
-d --extract-certificates` itself returns nonzero, or when the expected
leaf certificate file is absent afterward. The script's own `mktemp -d`
certificate directory is removed by its own `EXIT` trap, so the specific
sub-cause is not independently inspectable after the fact without
re-running the script — **which this stream did not do**, per the standing
no-further-retry instruction.

## 4. State verified after the attempt, nothing self-certified

- Output file **exists**: `zeo-signed`, 22161360 bytes (vs. 22272530 input
  — a size delta from signature embedding is expected, not itself
  evidence of correctness one way or the other).
- `signing-record.json` **absent** — the script never reached that step,
  unlike the cdhash branch, which does write nothing either but for a
  different, already-documented reason.
- Input **independently re-hashed unchanged**: exact match.
- `89190` / `93826` / `24803` independently re-checked alive, unchanged.

**This stream makes no claim about the signature's trustworthiness or
completeness.** That determination is explicitly root's — per instruction,
this stream produces checkable artifacts and does not self-certify.

## Holds, unchanged

No retry attempted after the exit-71 abort. No further diagnostic
re-execution of the script or `codesign` attempted. No permission-mode
setting anywhere; no settings file touched by this stream. Sparring-
classifier denial HELD, untouched. Launch remains HELD — a partial signing
attempt is not a sequencing decision, and any eventual launch still
requires fresh preflight against `zeoruntime-sparring-g6-v2.spec`
(`a3ef3d1c...`). 31 consoles + `93826` + `24803` + `dryrun-principal`
untouched. No authority to standby Principal.

## Location and commit record

Execution occurred under explicit operator+Master authorization; outcome
recorded verbatim, nothing retried, nothing further mutated beyond the one
authorized command and this stream's own durable transcript log. Local
commit, nothing pushed, per RULING-437.
