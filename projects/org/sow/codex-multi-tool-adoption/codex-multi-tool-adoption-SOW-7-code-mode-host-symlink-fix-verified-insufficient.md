---
sow: codex-multi-tool-adoption
project: org
rev: 1
n: 7
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 6
requested_by: "operator directive 2026-08-21: ran
  `ln -sfn ~/.codex/packages/standalone/current/bin/codex-code-mode-host
  ~/.local/bin/codex-code-mode-host`, asked Master to verify whether
  codex-code-mode-host is running or works"
status: FINDING
lifecycle: RECON-RECORD
issue_first: true
done_when: "the exact symlink fix attempted is verified against real bytes
  (it was NOT sufficient, see ledger) and the remaining real gap is named
  precisely, not guessed at"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger:
  - claim: the-symlink-as-run-pointed-at-a-path-that-does-not-exist-on-this-machine
    state: FINDING
    commit: self
    check: "The exact command run: `ln -sfn
      ~/.codex/packages/standalone/current/bin/codex-code-mode-host
      ~/.local/bin/codex-code-mode-host`. Verified: `readlink -f
      ~/.local/bin/codex-code-mode-host` resolved to
      `~/.codex/packages/standalone/current/bin/codex-code-mode-host`, and
      `ls` on that target -> No such file or directory. Deeper check:
      `~/.codex/packages/` does not exist at all on this machine. This path
      belongs to Codex's SEPARATE standalone installer
      (releases.openai.com/codex/install.sh), which SOW-5 already found and
      explicitly did NOT run (out of a stream's authorized scope to install
      a second Codex distribution unilaterally) -- this machine's real,
      active Codex install is the brew cask (`codex doctor` ->
      'install method: brew', confirmed again this session). The symlink,
      as run, was dangling: it pointed at a binary that has never existed
      here."
    gate: "recon -- ls/readlink against the live filesystem"
  - claim: real-binary-located-and-correctly-relinked-still-insufficient
    state: FINDING
    commit: self
    check: "The real, existing binary on this machine is at
      `/opt/homebrew/Caskroom/codex/0.149.0/bin/codex-code-mode-host`
      (57MB, executable, confirmed present -- this is the exact path SOW-5
      already identified). Re-pointed the symlink at this real path
      (`rm` + `ln -sfn` to the brew-cask location), confirmed resolvable
      (`readlink -f` and `which codex-code-mode-host` both now succeed).
      Re-ran the exact test SOW-5 could not complete:
      `codex exec \"Run the shell command: echo CODEX_SHELL_TEST_OK\"
      --sandbox read-only --json < /dev/null` -> IDENTICAL failure to
      SOW-5's own finding: 'timed out negotiating with the code-mode
      host', twice, turn completes honestly reporting failure rather than
      fabricating output. A correct, resolvable symlink alone does NOT fix
      this -- matches SOW-5's own prediction exactly ('it needs to be
      running as a service, not just resolvable')."
    gate: "recon -- live codex exec re-run against the corrected symlink"
  - claim: attempted-to-actually-run-it-as-a-service-still-failed-real-blocker-identified-not-worked-around
    state: FINDING
    commit: self
    check: "Launched the binary directly as a background process
      (`codex-code-mode-host &`, confirmed alive via `ps`) -- re-ran the
      same codex exec test with the process live: IDENTICAL timeout,
      unchanged. Checked for a proper launch mechanism rather than guess
      further: no launchd/service definition anywhere
      (`launchctl list | grep -i codex` -> empty), no `~/.codex/config.toml`
      exists to carry a host address/port/socket setting, `codex doctor`'s
      own diagnostic list (JSON and text) has no code-mode-host-specific
      entry at all, `codex sandbox --help` is unrelated macOS-Seatbelt
      plumbing, not this component. Explicitly forced the feature flag
      both ways to isolate the failure: `-c features.code_mode_host=false`
      -> fails closed immediately ('Code Mode is unavailable... install
      codex-code-mode-host'), confirming the flag IS the enforcement point;
      `-c features.code_mode_host=true` (the default, explicit) -> back to
      the identical negotiation timeout. CONCLUSION: this is a real,
      reproducible gap in how this specific brew-installed Codex build
      expects to discover/launch its own code-mode-host companion process
      -- a bare background launch is not the mechanism it expects, and
      this session found no documented alternative. Did NOT install the
      separate standalone Codex distribution to chase this further (the
      one remaining untried path, per SOW-5's own citation of the install
      script) -- that is a real, separate software-install decision on
      this machine, not something to do unilaterally without it being
      asked for plainly, distinct from the symlink fix that was actually
      requested and tested here."
    gate: "recon -- ps/launchctl checks, doctor JSON+text re-read, 2 codex
      exec re-runs with the feature flag forced both directions, all
      against the live machine"
next_three_acts:
  - "if this gap is still worth closing: the one untried real path is
     running Codex's own SEPARATE standalone installer
     (curl -fsSL https://chatgpt.com/codex/install.sh | sh, which SOW-5
     already found redirects to releases.openai.com/codex/install.sh) --
     this installs a second Codex distribution alongside the brew cask,
     which is why this stream/Master did not do it unilaterally; naming it
     as the concrete next act rather than more guessing at the brew
     install's own internals"
  - "alternatively, if shell-exec via codex exec specifically is not
     actually load-bearing for the operator's real near-term need (a
     human-driven interactive swap session, approach C, does not depend on
     this component at all per RULING-351/353's own trigger-class split),
     this gap may not need closing before Codex is usable for the
     originally-named swap scenario -- worth naming plainly rather than
     treating shell-exec-under-codex-exec as a blocker for everything"
  - "no further ruling needed unless the operator wants the standalone
     installer path attempted -- this is recon/verification, not a design
     fork"
---

# codex-multi-tool-adoption — SOW-7 — the code-mode-host symlink fix, verified: real but insufficient

## What was asked, and what was actually verified

The operator ran `ln -sfn ~/.codex/packages/standalone/current/bin/codex-code-mode-host
~/.local/bin/codex-code-mode-host` and asked Master to verify whether
`codex-code-mode-host` is running or works. Both were checked directly
against real bytes, not assumed from the command having been run.

## Finding 1: the symlink as run was dangling

The target path (`~/.codex/packages/standalone/current/bin/...`) does not
exist on this machine — `~/.codex/packages/` doesn't exist at all. This is
Codex's *separate* standalone-installer path, which SOW-5 already found and
did not run. This machine's actual, active Codex install is the brew cask
(`codex doctor` confirms `install method: brew`). The symlink pointed at a
binary that has never been installed here.

## Finding 2: re-pointed at the real binary, still doesn't fix the negotiation timeout

Re-linked `~/.local/bin/codex-code-mode-host` at the real, existing binary
(`/opt/homebrew/Caskroom/codex/0.149.0/bin/codex-code-mode-host`, the exact
path SOW-5 already identified as present-but-unwired). Confirmed resolvable
on PATH. Re-ran the identical shell-exec test SOW-5 attempted:

```
codex exec "Run the shell command: echo CODEX_SHELL_TEST_OK" --sandbox read-only --json < /dev/null
```

**Identical failure**: `timed out negotiating with the code-mode host`,
twice, exactly matching SOW-5's own prior result. A correctly-resolvable
symlink alone does not fix this — SOW-5 predicted this precisely ("it needs
to be running as a service, not just resolvable"), and this session's
re-test confirms that prediction rather than leaving it as an untested
guess.

## Finding 3: attempted running it as a live process — still failed; the real launch mechanism is undocumented, not attempted unilaterally

Launched the binary directly in the background, confirmed it was alive via
`ps`, re-ran the same test with the process live: same timeout, unchanged.
Checked for how this is *supposed* to launch rather than guess further —
no launchd/service definition exists, no `~/.codex/config.toml` carries a
host address/socket setting, `codex doctor` has no dedicated diagnostic for
this component, and `codex sandbox` is unrelated Seatbelt plumbing.
Explicitly isolated the failure by forcing the feature flag both directions:
disabling it fails closed immediately with an explicit "install
codex-code-mode-host" message (confirming the flag is real and enforced);
enabling it (the default) reproduces the identical timeout. This is a real,
reproducible gap in how this brew-installed Codex build discovers or
launches its own code-mode-host companion — this session found no
documented, working mechanism for it.

**Not attempted**: installing Codex's separate standalone distribution
(the one remaining untried real path, per SOW-5's own citation of the
install script). That is a distinct software-install decision on this
machine — installing a second, parallel Codex distribution alongside the
brew cask — not something to do unilaterally as a side effect of verifying
a symlink fix that was specifically what was asked about here.

## Bottom line, stated plainly

The requested verification is complete: **`codex-code-mode-host` is not
running as a service that `codex exec` can actually reach, and the symlink
fix alone — corrected to point at the real binary — does not change that.**
This blocks shell-command execution specifically inside `codex exec`
(approach B). It does **not** block approach C (human-in-the-loop
interactive sessions), which RULING-351/353 already established as a
separate trigger class with no dependency on this component. Whether this
gap is worth pursuing further (via the standalone installer) or is simply
not load-bearing for the operator's actual near-term need depends on which
approach matters more right now — named as an open question, not decided
here.

## Channel audit

All verification run live against the real machine this session (`ls`,
`readlink`, `which`, `ps`, `launchctl`, `codex doctor`, 3 live `codex exec`
invocations). No result assumed from the symlink command having been run
without checking it. Filed in the SOW chain.

— GOVERNANCE Master, 2026-08-21
