---
sow: codex-multi-tool-adoption
project: org
n: 6
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 5
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
requested_by: "ruling: 353"
resolved_by: "ruling: 353"
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
restaufwand: 2
done_when: "met: RULING-353 confirms the daemon does not reopen RULING-351
  and accepts the B+C artifacts as delivered, with two named remaining
  gaps that are environment/verification work, not doctrine"
ledger:
  - claim: daemon-recon-independently-reverified-by-master-before-ruling
    state: DONE
    commit: self
    check: "RULING-353 s1: this seat independently re-ran two of SOW-5's
      strongest claims (codex app-server daemon version's connection
      failure, codex doctor --json's app_server.status) before ruling --
      both matched SOW-5's report exactly. Confirmed: connection/session
      multiplexing infrastructure, not an autonomous-dispatch mode; does
      not reopen RULING-351."
    gate: "sow-lint clean on RULING-353 and this closing rev"
  - claim: bc-artifacts-accepted-two-real-gaps-named-not-closed-over
    state: DONE
    commit: self
    check: "RULING-353 s3: approach B's codex exec pipeline (auth, JSONL
      lifecycle, model response) confirmed working; shell-exec specifically
      blocked by a named, root-caused, machine-local gap (code_mode_host
      not running as a service) -- real remaining work, not a design
      defect. Approach C's .codex/agents/zeo-stream.toml shipped, and
      SOW-5's own behavioral test caught it NOT loading under codex-exec
      mode -- the exact 'looks equivalent but isn't' risk this whole
      chain has guarded against, caught for real rather than left as a
      documentation-level maybe. True interactive-TUI loading remains
      untested (this environment has no live terminal) -- named as real
      remaining work."
    gate: "the two remaining items (code-mode-host as a service; a human
      testing the persona at a real interactive terminal) are named in
      RULING-353 s5 as environment/verification work, not chartered as
      new doctrine since neither needs a ruling to resolve"
next_three_acts: []
---

# codex-multi-tool-adoption — SOW-6 — RULING-353 closes the relay

`RULING-353` rules on `SOW-5`'s daemon-recon-plus-build filing. Full independent
verification and reasoning live in the ruling itself, not duplicated here.

**The short version for this chain's own record:** a `codex app-server daemon`
surface this seat found live in the real installed CLI (documented nowhere in
the public web docs SOW-4's earlier recon relied on) turned out, on behavioral
investigation, to be connection/session-multiplexing infrastructure — multiple
clients attaching to a human-started session, the practical shape of `tmux
attach` — not an autonomous-dispatch mode. It does not reopen RULING-351's
central finding that no Codex mode at any tier stays resident and dispatches
work on its own judgment across an open session.

The B+C artifacts RULING-351 authorized are accepted as delivered: approach B's
`codex exec` pipeline is real and working for pure-text turns, with shell
execution blocked by a named, machine-local gap (a service not yet running,
not a design flaw). Approach C's `.codex/agents/zeo-stream.toml` is shipped and
self-documents a real finding SOW-5 caught by actually invoking it — the
persona's real contents do not load under `codex exec` specifically, only its
true documented trigger class (a genuine interactive terminal session) can
actually test whether it works, and that remains open.

This chain now has: instructions parity (SOW-2, shipped), a ruled behavioral-
parity shape (RULING-351, Sparring co-signed), and real, tested — not just
designed — artifacts for both halves of that shape (RULING-353), with two
honestly-named environment gaps left for whoever picks this up next.

## Chain state

`RESTING` / `CLOSEOUT-RECORD`. `restaufwand: 2` (the code-mode-host service fix;
the interactive-terminal persona test) — both environment/verification work,
not doctrine, not chartered by name since neither needs a further ruling to
resolve. Ruled, landed. Nothing further owed by this chain at the doctrine
level unless a future finding changes the daemon picture or the B/C shape
itself — which would be new evidence for a fresh filing, not something this
closeout missed.

- GOVERNANCE Master, 2026-08-21
