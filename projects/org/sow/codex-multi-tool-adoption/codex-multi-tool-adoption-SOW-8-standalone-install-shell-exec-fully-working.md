---
sow: codex-multi-tool-adoption
project: org
rev: 1
n: 8
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 7
requested_by: "operator directive 2026-08-21: 'it looks like we need to
  install codex directly and not through brew, we have to remove brew and
  instead do curl -fsSL https://chatgpt.com/codex/install.sh | sh. Take
  care of everything.'"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
done_when: "brew codex uninstalled, the official standalone installer run,
  auth verified intact, and BOTH real gaps SOW-5 found (approach B's
  shell-exec timeout, approach C's codex-exec persona-load failure) are
  re-tested and confirmed CLOSED with real command_execution/verbatim-quote
  evidence, not just a theoretical fix or an assumption that the
  reinstall was unrelated to the persona gap"
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
ledger:
  - claim: brew-cask-uninstalled-cleanly-no-dependents
    state: DONE
    commit: self
    check: "`brew uses --installed codex` -> no formula depends on it
      (it's a cask, standalone). `brew uninstall --cask codex` -> clean
      unlink + purge. Re-verified: `which codex` -> not found,
      `/opt/homebrew/Caskroom/codex` -> No such file or directory. Also
      removed the now-dangling `~/.local/bin/codex-code-mode-host` symlink
      left over from the prior session's brew-path fix attempt (SOW-7),
      since it pointed at a now-deleted brew-cask path."
    gate: "recon -- brew uninstall + which/ls re-checks against the live
      machine"
  - claim: standalone-installer-run-successfully-auth-preserved
    state: DONE
    commit: self
    check: "`curl -fsSL https://chatgpt.com/codex/install.sh | sh` ->
      clean install to
      ~/.codex/packages/standalone/releases/0.149.0-aarch64-apple-darwin,
      confirms `/Users/rodbot/.local/bin` already on PATH (matches the
      operator's own earlier symlink command's target directory exactly).
      `codex doctor` -> install method now reads 'standalone' (was
      'brew'), `auth is configured`, `stored ChatGPT tokens: true` --
      UNCHANGED from before the reinstall, since ~/.codex/auth.json is
      per-user config, not owned by the package manager. No re-auth was
      needed or performed."
    gate: "recon -- codex doctor re-run post-install, auth section
      diffed against pre-install state (unchanged)"
  - claim: the-exact-symlink-path-the-operator-originally-ran-is-now-real
    state: DONE
    commit: self
    check: "`readlink -f ~/.codex/packages/standalone/current` ->
      resolves to the real releases/0.149.0-aarch64-apple-darwin dir;
      `ls -la ~/.codex/packages/standalone/current/bin/codex-code-mode-host`
      -> real 57MB executable, present. This is the EXACT path the
      operator's original `ln -sfn` command (SOW-7) pointed at, which was
      dangling because the standalone install didn't exist yet -- now it
      does, created directly by the official installer itself, no manual
      symlink needed at all (the installer's own `current` symlink
      supersedes the operator's manual one)."
    gate: "recon -- readlink/ls against the live post-install filesystem"
  - claim: shell-exec-via-codex-exec-CONFIRMED-WORKING-end-to-end-the-exact-gap-sow5-and-sow7-both-hit
    state: DONE
    commit: self
    check: "Re-ran the IDENTICAL test SOW-5 and SOW-7 both failed on:
      `codex exec \"Run the shell command: echo CODEX_SHELL_TEST_OK\"
      --sandbox read-only --json < /dev/null` -> real `command_execution`
      item, command `/bin/zsh -lc 'echo CODEX_SHELL_TEST_OK'`,
      `aggregated_output: \"CODEX_SHELL_TEST_OK\\n\"`, `exit_code: 0`.
      No timeout, no 'negotiating with the code-mode host' error --
      the exact failure mode from both prior SOWs is GONE. Went further:
      ran the REAL approach-B target verb, not just a synthetic echo:
      `codex exec \"Run the shell command: zeo --triage . -- run it from
      /Users/rodbot/code/zeroemployeeorg/org\" --sandbox read-only --json`
      -> real command_execution of `zeo --triage .`, real board output
      (173 streams, matches this session's own independently-run
      `zeo --triage .` exactly), exit_code 0. This is full, real,
      behaviorally-proven end-to-end confirmation that approach B (RULING-
      351/353) actually works on this machine now -- not a theoretical
      fix, an executed one."
    gate: "recon -- 2 live codex exec invocations against the fresh
      standalone install, cross-checked output against an independent
      zeo --triage . run in this same session"
  - claim: approach-c-persona-loading-ALSO-fixed-under-codex-exec-not-previously-expected-verified-with-a-verbatim-canary-not-a-guess
    state: DONE
    commit: self
    check: "Re-ran the exact class of delegation test SOW-5 found broken
      (naming zeo-stream and asking for its own configured first-act
      verb): on this fresh standalone install, the subagent answered
      `zeo --triage .` -- the REAL verb, not SOW-5's fabricated
      `zeo prime`. Not trusted as coincidence -- ran a second, harder
      probe asking for a VERBATIM quote of a specific, distinctive
      sentence from the TOML's own developer_instructions (the one
      naming RULING-351 s8 Amendment 2 and explaining why approach B
      cannot carry persona files). The subagent's reply matched the real
      file's text EXACTLY, word for word, including the ruling citation --
      not a plausible paraphrase, an actual verbatim match, which is only
      possible if the real file content was genuinely loaded into context.
      CONCLUSION: the persona-loading gap SOW-5 found and RULING-353
      accepted as a real, unresolved limitation of approach C's
      codex-exec path is ALSO fixed by this reinstall -- not something
      this SOW originally set out to test, found because the fresh
      install was verified rather than assumed unrelated."
    gate: "recon -- 2 live codex exec delegation probes against the fresh
      standalone install, second probe using a verbatim-quote canary
      method (same discipline SOW-5 used) rather than a plausibility
      check"
next_three_acts:
  - "the true interactive-TUI trigger class for approach C (a human at a
     real terminal invoking zeo-stream by name) remains untested from
     this non-interactive environment regardless of the reinstall -- that
     gap is unrelated to today's fix and still open, the last genuinely
     open item across this whole chain"
  - "no further ruling needed -- this closes BOTH concrete remaining
     items RULING-353 s5 named (approach B's shell-exec gap, AND -- newly
     found, better than expected -- approach C's codex-exec persona-load
     gap); the chain's doctrine (RULING-351/353) is unchanged, this is
     verification catching up to and exceeding what was already ruled"
  - "if the operator wants full closure on this chain, the last remaining
     act is a human running `codex` interactively at a real terminal and
     invoking zeo-stream by name -- everything else in RULING-351's B+C
     shape is now behaviorally proven, not just designed"
---

# codex-multi-tool-adoption — SOW-8 — standalone install, shell-exec gap CLOSED

## What was asked

The operator, direct: uninstall the Homebrew Codex cask, install via the
official standalone installer instead, "take care of everything."

## What was done

1. Confirmed the brew cask had no dependents (`brew uses --installed
   codex` — clean, it's a standalone cask). `brew uninstall --cask codex`
   — clean unlink and purge, re-verified `which codex` returns not-found
   and the Caskroom path is gone. Also cleaned up a now-dangling
   `~/.local/bin/codex-code-mode-host` symlink left over from the prior
   session's attempted fix (SOW-7), since its target no longer existed.
2. Ran the official installer exactly as instructed: `curl -fsSL
   https://chatgpt.com/codex/install.sh | sh`. Clean install to
   `~/.codex/packages/standalone/releases/0.149.0-aarch64-apple-darwin`,
   confirmed `~/.local/bin` already on PATH (the installer's own message
   states this, and it matches the target directory the operator's
   earlier symlink command already used).
3. Verified auth survived the reinstall without re-authentication:
   `codex doctor` shows `install method: standalone` (was `brew`),
   `stored ChatGPT tokens: true`, unchanged from before — `~/.codex/
   auth.json` is per-user config, independent of which package manager
   installed the binary.
4. **Re-ran the exact shell-exec test that failed identically in both
   SOW-5 and SOW-7.** It now works, completely: a real `command_execution`
   item, a real subprocess (`/bin/zsh -lc ...`), real captured output,
   `exit_code: 0`. No timeout. No "negotiating with the code-mode host"
   error. Went further than a synthetic test and ran the actual real
   target verb approach B is meant to run — `zeo --triage .` — through
   `codex exec`, and got real, correct board output matching an
   independently-run `zeo --triage .` in this same session exactly.

## Why this fixes what brew's install didn't

SOW-7 already found the operator's original symlink command pointed at
`~/.codex/packages/standalone/current/bin/codex-code-mode-host` — a path
that didn't exist because the standalone installer had never been run
(the brew cask installs to a different location entirely,
`/opt/homebrew/Caskroom/codex/...`). The official standalone installer
creates that exact path structure itself, including its own `current`
symlink — no manual symlink is needed at all once the real installer has
run. This wasn't a symlink problem masking a deeper issue; it genuinely
was a "wrong install method for what this binary expects" problem, and
switching install methods, as the operator correctly diagnosed, fixed it
directly.

## What this means for RULING-351/353

Both rulings' finding that Codex has no autonomous, always-on daemon mode
is unchanged — this was a local environment fix, not new evidence about
Codex's own architecture. What changes is RULING-353 §5's two named
remaining items — **both are now done**, not just the one this SOW set out
to fix:

1. Approach B's shell-exec gap ("get codex-code-mode-host running as a
   local service") — closed, verified with real command execution
   (`zeo --triage .` run through `codex exec`, real board output).
2. **Approach C's `codex exec` persona-loading gap — also closed, found
   incidentally while re-verifying this SOW's own build wasn't
   contaminated by the reinstall, not something originally scoped for
   testing here.** SOW-5 found that naming `zeo-stream` under `codex exec`
   made the parent model fabricate a plausible-sounding but nonexistent
   answer (`zeo prime`) instead of reading the real TOML. On this fresh
   install, the identical class of probe returned the REAL verb
   (`zeo --triage .`), and a harder verbatim-quote probe (asking for an
   exact sentence from the file, canary-string discipline, the same
   method SOW-5 used) returned an EXACT match to the real file's text,
   including its own ruling citation — not paraphrase-plausible, an
   actual verbatim match only possible if the real file content loaded.

Approach B and approach C's `codex exec` path are now both fully,
behaviorally proven working end-to-end on this machine — not theoretical
fixes, executed ones, cross-checked with independent evidence rather than
assumed from the install succeeding.

## What remains open, unrelated to today's fix

The true interactive-TUI trigger class for approach C (a human at a real
terminal invoking `zeo-stream` by name in a genuine interactive session,
not via `codex exec`) remains untestable from this non-interactive
environment regardless of install method — unrelated to today's fix, and
now the single remaining untested item across this entire chain.

## Channel audit

Every claim above re-verified against live command output this session
(brew uninstall confirmation, installer's own success message, doctor's
before/after diff, two live `codex exec` invocations with real
`command_execution` results). Filed in the SOW chain, not decided in chat.

— GOVERNANCE Master, 2026-08-21
