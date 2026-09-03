---
ruling: "425"
title: "SOW-05 escalated a real fork - accept the argv/ps exposure as documented risk, or authorize the keyring dependency to close it. Neither option was ever exercised. SOW-06/07, filed and merged before this ruling, closed the channel structurally by moving put/rotate onto stdin transport - a third path named in the Principal's own step-three lease and never briefed to the stream that opened SOW-05. Verified directly against zeocore trunk at 93d9f374: run_with_secret_stdin exists, put/rotate raise ValueError before spawning any subprocess if the argv does not end in a bare -w, no keyring import exists in pyproject.toml, and RULING-423's positive-guarantee hardening (commit 5757dcac) is the last word on how that closure is verified. SOW-05's ruling request is CLOSED, not answered on its own terms - the fork it named no longer exists."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "zc0-kernel-seam#5"
created: 2026-09-03
updated: 2026-09-03
landing_commit: self
binds: [zc0-kernel-seam]
binds-class: stream
genre: ruling
conformance: "zc0-kernel-seam's next SOW cites RULING-425 and does not re-open the argv/keyring fork; if a future step reopens argv exposure as a live question, it does so as a NEW fork against the stdin-transport baseline, not a resumption of SOW-05's terms"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring not yet seated this session; offered for adversarial review on seating."
cites:
  - "projects/zeocore/sow/zc0-kernel-seam/zc0-kernel-seam-SOW-05-step-three-keychain-shipped-argv-exposure-escalated.md section 3 - the fork as posed: accept bounded risk, or authorize keyring"
  - "projects/zeocore/sow/zc0-kernel-seam/zc0-kernel-seam-SOW-06-step-three-stdin-transport-sow05-stdin-claim-falsified.md section 4 - 'THE FORK SOW-05 SECTION 3 OPENED IS CLOSED, BY NEITHER OF ITS TWO NAMED OPTIONS', citing the Principal's step-three lease msg_e79f76af as the source of the stdin-transport shape SOW-05 was never briefed on"
  - "projects/zeocore/sow/zc0-kernel-seam/zc0-kernel-seam-SOW-07-step-three-ps-guarantee-hardened-ruling423-positive-control.md - the positive-guarantee hardening that makes the stdin-transport claim behaviourally trustworthy, not merely asserted"
  - "live, this session: grep -n 'run_with_secret_stdin\\|def put\\|def rotate\\|ValueError' src/zeo_core/connections/adapters/macos_keychain.py on zeocore@main (93d9f374) -> run_with_secret_stdin present, put/rotate both present, ValueError guards present at lines 173/175/208/224/294"
  - "live, this session: grep -n keyring pyproject.toml on zeocore@main -> no match"
  - "live, this session: git log --oneline --all | grep -i ruling-423 -> 5757dcac on zeocore main, 'fix the ps positive guarantee test to require a same run argv visible positive control per RULING-423'"
  - "zeocore trunk merge commit 93d9f374 (PR #39, stream/zc0-kernel-seam/step3-keychain) - the chain landed before this ruling was drafted"
---

# RULING-425 — the argv/`ps` fork SOW-05 escalated is mooted, not answered

**Execution model: AGENT (RULING-206).**

## 0 — WHY THIS IS A RULING AND NOT A SILENT CLOSE

`zeo --triage` still lists `zc0-kernel-seam SOW-5` as NEEDS MASTER — `status:
RULING-REQUESTED`, dated 2026-09-03, unanswered. Reading the chain to EOF (SOW-05
through SOW-07, all filed and merged to zeocore trunk before this session) shows
the fork it opened was closed by engineering, not adjudication. That is not the
same as the ruling request being moot to ignore: SOW-05's frontmatter still
asserts an open question, a future reader triaging this stream inherits a ghost
fence, and the doctrine that governs zc0-kernel-seam's next step deserves a
citable answer, not silence. This ruling exists so `RULING-425` is what that
next SOW cites, and so the board stops surfacing an already-dead question.

## 1 — THE FORK AS POSED (SOW-05 section 3)

`KeychainSecretStore.put`/`rotate` had exactly one non-interactive way to supply
material to `security add-generic-password`: argv (`-w <password>`), which
`ps -ww <pid>` exposes to any same-user local process for the subprocess's
lifetime. SOW-05 measured this directly (caught 5/5 in a manual poll, then
automated), measured that stdin appeared unsafe (a single-piped value hits a
second confirm-match prompt via EOF and silently stores an empty password,
exit 0), and escalated two options: accept the argv exposure as a documented,
bounded risk, or authorize `keyring` (a new dependency, a checkpoint under this
org's NEW-DEPENDENCIES rule) to close it via `SecKeychainAddGenericPassword`
through its own C bindings.

## 2 — WHAT ACTUALLY CLOSED IT

SOW-06, filed the same day as `lifecycle: SELF-CORRECTION`, found the stdin
claim itself was a narrow measurement wrongly generalised: piping the value
**twice** (matching the real confirm-match prompt) works, verified 3/3 against
the real `/usr/bin/security` binary, independently re-reproduced before any code
changed rather than accepted on the correcting Master's authority alone. This
shape was not invented mid-stream — it was already specified in the Principal's
own step-three lease (`msg_e79f76af`), which had never been passed down to the
stream that opened SOW-05.

`subprocess_runner.py` gained `run_with_secret_stdin`, structurally distinct
from the argv-only `run` — the two call shapes are visibly different at every
call site, and `macos_keychain.py`'s `put`/`rotate` route through a helper that
**raises `ValueError` before spawning any subprocess** if the argv does not end
in a bare `-w`. Material never reaches argv, an environment variable, or a
shell string. `ps -ww` observed zero samples of the canary across an 8-sample
poll during the twice-piped invocation. SOW-07 then hardened the *verification*
itself per RULING-423 (a same-run positive control, so the negative "ps never
saw it" cannot pass vacuously against a blind instrument) — independently
re-reproduced in both directions before SOW-07 was filed.

**Neither of SOW-05's two named options was exercised.** `keyring` stays closed
— SOW-01's original no-new-dependency ruling stands, untouched and unrevisited.
The argv/`ps` exposure is not accepted as documented risk — it is structurally
gone, not merely mitigated.

## 3 — VERIFIED AGAINST LIVE BYTES, NOT THE SOW'S OWN TESTIMONY

Per this org's instrument-vs-ground doctrine, a SOW's SHIPPED claim is an
instrument, not proof. Before ruling, this session re-ran the check directly
against zeocore trunk (`93d9f374`, current `main`):

    grep -n 'run_with_secret_stdin\|def put\|def rotate\|ValueError' \
      src/zeo_core/connections/adapters/macos_keychain.py
    -> run_with_secret_stdin present; put/rotate both present; ValueError
       guards present (material must be non-empty; the argv-shape guard
       before any subprocess spawns)

    grep -n keyring pyproject.toml -> no match

    git log --oneline --all | grep -i ruling-423
    -> 5757dcac on zeocore main: "fix the ps positive guarantee test to
       require a same run argv visible positive control per RULING-423"

All three confirm the SOW chain's claims are true on trunk, not merely
asserted in prose.

## 4 — THE RULING

**SOW-05's `RULING-REQUESTED` is CLOSED.** The fork it posed does not need an
answer on its own terms, because the premise that both options shared — that
argv `-w` is the only non-interactive transport — was false, and SOW-06
falsified it before any ruling could be issued. This is not this Master
choosing option A or option B; it is recording that the fork evaporated, so a
future reader of SOW-05 does not treat it as live and does not re-litigate a
choice that was never actually needed.

**What this ruling does NOT do:** it does not re-open whether `keyring` should
ever be adopted (SOW-01's ruling stands), and it does not certify any exposure
channel beyond the one SOW-05 named — env-var exposure via `ps -wwE` was
measured as equally real and is retired by the same stdin-transport fix for the
same reason (material never reaches the child's argv or environment either
way), but that is SOW-06's own claim, re-confirmed here only insofar as
`run_with_secret_stdin` structurally cannot leak either channel — not a
separate adjudication.

## 5 — EXECUTION ORDER THIS CLEARS

`zc0-kernel-seam`'s next SOW may proceed without carrying SOW-05's open
question forward. `zeo --triage` should stop surfacing `zc0-kernel-seam SOW-5`
as NEEDS MASTER once this ruling lands and the chain's next filing cites it.
