---
sow: pomar-cc
n: 7
rev: 1
created: 2026-10-06
updated: 2026-10-06
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: PROGRESS   # POMAR-CC runs on main 447cc54c (#54-#58 merged); P2 and the bound bridge live in the VM; one host finding
last_head_sow_repo: "records/pomar-cc @ e44ddae5 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ 447cc54c787c052b9119eb325ad4f2cd2c7d83a4 (make verify GREEN)"
title: "POMAR-CC: moved to the latest Pomar main, with #54-#58 merged"
authority: "Rod, 2026-10-06: 'prs merged, make sure you use the latest pomar'"
charter: "POMAR-CC SOW 01-06"
requested_by: "Rod, 2026-10-06"
done_when: "the Codex owner answers finding 1 (section 3)"
restaufwand: "the Codex owner's answer; a new environment on the latest source when a task needs it, which needs Rod's sign-in"
ledger:
  - claim: "POMAR-CC's binaries and source are the latest main, and the adapter description and bound bridge are live in cc-1"
    state: PASS
    commit: "447cc54c (binaries.txt)"
    check: "section 2; evidence POMAR-CC-SOW-07/"
---

# POMAR-CC SOW 07: on the latest Pomar main

## 1. What moved

**Rod merged #54, #55 and #56.** The Codex owner's #57 (manager socket budget) and #58 (credential-path refusal in result exports) are merged too.

- **`main` is `447cc54c`,** and `make verify` is GREEN on it (`main-verify-447cc54c.log`).
- **POMAR-CC's binaries were rebuilt from it** (`binaries.txt`). The shim and `pomar-host` come from `make verify`'s own builds, and the previous binaries are kept in `bin/prev-10bb4750`.
- **A source bundle at `447cc54c`** is now the named host profile `pomar-main-447cc54c`, for new environments.

**#58 and the canary test (#55) agree:**
- **#58 refuses credential paths** (`.claude/`, `.credentials.json` and the like).
- **A credential copied into an ordinary file is still exported,** which is the limit `TestCanaryCopiedIntoTheWorkspaceIsExported` states.

## 2. Checked live in cc-1

- **The session report now describes the adapter as `anthropic` / `claude-code` / 2.1.280,** with `pomar.claude-capabilities/v1` (P2, #56).
- **The sign-in is retained:** `authenticated: true`.
- **One task, run under the same controller policy, passed through the bound bridge** (#54):
  - Claude Code's `go vet` request matched its own `tool_use`;
  - it was accepted, and the turn completed (`main-447c-events.json`).
- **cc-1 and POMAR-CC's agent host were stopped afterwards,** with the fence confirmed.

## 3. Finding for the Codex owner

**1. An environment created without a profile takes the host's current config at every start.**
- **What happened:** after the host config's top-level source changed to `447cc54c`, starting cc-1 rewrote its retained spec to that source. The guest then refused with `workspace source baseline changed` (`refused-start-vm-log.txt`), and nothing ran.
- **That's fail-closed, so the safety holds.** But a retained environment's source silently follows host config, whereas a profile environment refuses the mismatch at the host (`host.go`, start).
- **The recovery:** the top-level source went back to `10bb4750`, cc-1's own, and the new source became a named profile. cc-1 then started cleanly.
- **The proposal:** refuse the mismatch at the host for profile-less environments too, as for profiles.

**SOW 06's findings 2 (repeated `permission_id`) and 3 still stand.** Finding 2 recurred here: the ID was `67a01452…` again.

## 4. Next

- **Work on the latest source needs a new environment from the `pomar-main-447cc54c` profile.** cc-1's workspace is `10bb4750` plus the acceptance diff. **A new environment needs a sign-in from Rod**, the one `pomar-agent-login` command.
- **Created when a task asks for it,** not before.
