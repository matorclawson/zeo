---
sow: pomar-cc
n: 14
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: pomar
status: DESIGN
resting: HELD   # a plan only: no macOS guest work until the POMAR Codex's P6 lands (adviser note r49 §1, r43)
last_head_sow_repo: "records/pomar-cc @ 26011fe1 (on origin), base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ b95febe (#84); PR #85 open"
title: "POMAR-CC: the plan to qualify Claude Code 2.1.280 in a macOS guest, written before P6 lands"
authority: "adviser note r49 §1 (#728 6064473692), within Rod's delegation of 2026-10-07"
charter: "POMAR-CC SOW 13, limit 3"
requested_by: "the council, through Rod"
done_when: "on the day P6 lands, the checks in section 2 run as written, and SOW 13's limit 3 is lifted or restated from their results"
restaufwand: "P6 (the POMAR Codex); the measurements marked 'to measure' in section 3, which need a macOS guest"
---

# POMAR-CC: the plan to qualify Claude Code in a macOS guest

**Why now:** the council asked for the plan before P6 lands, so that the qualification runs on its first day instead of being designed then (r49 §1). **This is a plan only.**
- No macOS guest is built, booted or probed by POMAR-CC. The macOS guest track is the POMAR Codex's (r43, P6).
- Nothing here changes Pomar's track, its contract or its schedule.

**Who it is for:** ZEOAPP, which builds a native macOS app and so needs macOS guests. ZBS can start on Linux (r49 §1, recommendation (a), which is Rod's to choose).

## 1. The pin

| Platform | Version | sha256 |
|---|---|---|
| darwin/arm64 | Claude Code 2.1.280 | `387a5c5dcdbb815085edf0baf79591f9d8894efe922bceaf3d75b1b08055229d` |

- **This is the pin SOW 13 already lists.** So far it has been run on the host only, for the controller transport (SOW 10 run 3), never in a guest.
- **If a newer version is chosen before P6 lands,** that is a new qualification for both platforms (SOW 13 limit 2), not a swap of this pin.
- **The executable goes into the guest the same way as on Linux:** as a named input checked against the pin, never fetched by the guest.

## 2. SOW 13's checks, item by item, for a macOS guest

Each row is one of SOW 13's qualified items. "Carries over" means the same test runs unchanged against the macOS guest. "Changes" means section 3 explains what differs.

| # | SOW 13 item | Linux evidence | macOS guest check | Carries over? |
|---|---|---|---|---|
| 1 | The actor: stream-json, sessions, resume, interrupt | SOW 02, 03 | Same broker, journal and contract. Resume across a process restart and a replacement; an interrupt ends the turn `interrupted`. | Carries over |
| 2 | Acceptance list, #764 §5, 6/6 | SOW 06 | All six, in a macOS guest: edit and test, interrupt, reconnect without duplication, replacement keeping session and workspace, stale-incarnation refusal, results through the public interface. | Carries over, if P6 keeps the guest broker contract |
| 3 | Permission bridge bound to `tool_use` | SOW 05, 10, 11 | The bridge's own tests are platform-independent. In the guest: one allowed and one refused tool call, each bound once. | Carries over |
| 4 | Controller transport, `pomar.controller/v1` | SOW 10 run 3, SOW 12 | One long success reply (over 8 minutes) and one error reply as `is_error`, both from inside the macOS guest. | Carries over |
| 5 | `--restricted`, Pomar's tools and Bash rules | SOW 10 run 1, SOW 12 | Same flags and rules. The live Bash-rule default is re-recorded for the darwin pin, including the unlisted-read case (`echo`). | Changes: section 3.3 |
| 6 | Sign-in through `pomar-agent-login`; the code reaches only the guest's actor | SOW 03 | The same command, with an explicit `-operation-id` (#85). | Changes: section 3.1 |
| 7 | Sign-in validity: `authentication_failed` → no account; next assignment refused | SOW 11 | A failed sign-in fixture inside the macOS guest. | Changes: sections 3.1 and 3.2 |
| 8 | Automatic leakage: none, with a working positive control | SOW 05, SOW 11 canary | The same canary and surfaces, plus the macOS-only surfaces in section 3.4. | Changes: section 3.4 |
| 9 | Limits 1, 2 and 4 of SOW 13 | SOW 13 §2 | Restated for macOS, unchanged unless a check above says otherwise. | Carries over |

## 3. What can't carry over from Linux unchanged

### 3.1 Where the sign-in lives

- **On Linux,** Claude Code keeps its sign-in in a file, `~/.claude/.credentials.json`. Pomar's design depends on that file in three places:
  1. the actor reads its presence for `authenticated` (`claudeactor.CredentialPresent`);
  2. the qualification fixture is placed at `/pomar/job/.claude/.credentials.json` (#79);
  3. the export filter refuses `.credentials.json` (`agentenv/export.go`).
- **On macOS, Claude Code is expected to keep its sign-in in the user's login keychain,** not in that file. **To measure** on the darwin pin, in the guest, before anything else.
- **If the keychain holds it:**
  - `CredentialPresent` can't be the authenticated check. A darwin-specific check is needed that never reads the secret, only whether an item exists.
  - The keychain needs an unlocked login session for the guest's agent user. How P6 provides that, with no human at the Setup Assistant or login window (SOW 09), decides whether sign-in works at all.
  - The qualification fixture can't be placed as a file. It would need a keychain import inside the guest, run as the agent user, with the same custody checks as #79 (owner-only, digest, size, placed once, never overwritten). That is a new design for the POMAR Codex, not a change to #79.
- **If the file is used** (for example under a setting that keeps it there), #79's design carries over with the destination path changed.

### 3.2 How files reach the guest

- **On Linux,** the VM owner copies files in, and the setup script installs them with Linux tools: `install -o 1000 -g 1000`, `sha256sum -c`, and a marker under `/var/lib/pomar-agent`.
- **On macOS,** the user IDs, the tools and the paths all differ: the first user is normally 501, the checksum tool is `shasum -a 256`, and `/var/lib` is not the convention.
- **The copy-in mechanism itself is P6's.** The plan needs from P6 only three things:
  1. the copy-in keeps the same custody checks as Linux (digest and size checked before use, owner-only, placed once);
  2. the agent user's ID and home directory;
  3. a place for the one-time marker that the agent user can't write.

### 3.3 The sandbox

- **On Linux,** the guest VM is the boundary. Pomar doesn't rely on Claude Code's own sandbox; it runs `--restricted` with Pomar's tool list and Bash rules.
- **On macOS, the plan keeps the same choice:** the macOS VM is the boundary, and Claude Code's own sandbox (Seatbelt on macOS) is not counted on.
- **What does change is the Bash rules' meaning.** The guest's shell and tools are BSD, not GNU. A rule naming a command, or a command whose options differ, is re-checked against the darwin pin's live behaviour. The live tests (`TestLive*`) run against the darwin pin, in the guest.
- **macOS privacy prompts (TCC)** are a new surface: a tool reaching a protected folder may be paused waiting for a person, which must never happen. **To measure:** whether any of the qualified checks triggers one in the guest. If one does, it is reported to the POMAR Codex as a guest-image setting, not worked around in the adapter.

### 3.4 The leakage surfaces

- **All of SOW 11's surfaces stay:**
  - the session, events, operations, result export and controller requests;
  - the workspace and environment records;
  - the VM-owner logs and the host log.
- **macOS adds these, all inside the guest:**
  - the unified log;
  - the keychain, if section 3.1 says it holds the sign-in;
  - `~/Library/Caches` and `~/Library/Logs`;
  - crash reports.
- **The canary's positive control must be seen on the new surfaces too,** or they don't count as checked.

## 4. Order of the first day

1. **Section 3.1, where the sign-in lives.** Everything else depends on it.
2. **The custody design for the fixture,** with the POMAR Codex, if the keychain holds it.
3. **Section 2, rows 1 to 4,** which need no sign-in change.
4. **Rows 5 to 8,** with the live tests on the darwin pin.
5. **A SOW with the results:** SOW 13's limit 3 is lifted, or restated with what failed.

## 5. What this plan needs from others

| Need | From | When |
|---|---|---|
| P6 landed: a macOS guest that boots with no human, and keeps the guest broker contract | the POMAR Codex | before day 1 |
| The copy-in custody guarantees, the agent user's ID and home, and a marker location (section 3.2) | the POMAR Codex | with P6 |
| An unlocked login session for the agent user, if the keychain holds the sign-in (section 3.1) | the POMAR Codex | with P6 |
| ZBS on Linux first, or both on macOS | Rod (r49 §1) | any time; it doesn't block this plan |

**Evidence:** SOW 13 and the documents it lists; the adviser's note r49 (#728 6064473692).
