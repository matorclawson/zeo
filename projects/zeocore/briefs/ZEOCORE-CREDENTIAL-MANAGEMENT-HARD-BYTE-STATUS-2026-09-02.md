---
title: Zeocore Credential Management — Hard-Byte Status
date: 2026-09-02
status: FINDING
scope: Credential custody, enrollment, disclosure, and ZC0 readiness
---

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `FINDING`

# Zeocore Credential Management — Hard-Byte Status

## Executive finding

The credential foundation is partly shipped, but Zeocore is not ready to receive real credentials safely.

Credential-file location and permissions have improved. Zeocore still lacks the shared credential-custody seam, a first-party enrollment workflow, and protection against raw-token disclosure through `AuthResult`. No real Google-to-Bluesky demonstration has run.

## Current state

| Area | Status |
|---|---|
| `.env` ignore and documentation | Shipped |
| OS-specific Google credential paths | Shipped |
| One-shot migration from repo-local credentials | Shipped |
| Credential files written with mode `0600` | Shipped |
| Manual Google and Bluesky authentication through Python | Available, but developer-operated |
| First-party setup or login command | Absent |
| Generic `SecretStore` and opaque `SecretRef` | Absent from `origin/main` |
| macOS Keychain adapter | Absent |
| `ConnectionStore` and authorization verifier | Absent |
| Prevention of raw-token disclosure | Not shipped |
| Successful live Google-to-Bluesky demonstration | Never performed |

## What the predecessor briefings got right

- `projects/zeocore/ruling/RULING-407-credential-location-rides-with-gate-one.md` moved Google's default credential custody out of the repository and into an OS-specific per-user location.
- `projects/zeocore/ruling/RULING-411-sheets-continues-and-the-credential-seam-is-late-by-one.md` correctly stopped further connector work until the shared credential seam exists.
- `projects/zeocore/briefs/ZEOCORE-PRINCIPAL-BRIEFING-LOCAL-TO-ZEOCONNECT-2026-09-02-Rev-2.md` correctly specifies opaque secret references, a real `SecretStore`, Keychain custody, connection persistence, and explicit effect authorization.
- The enduring distinction is `CARRY` versus `POINT`: domain and configuration objects should point to secrets through opaque handles, not carry secret values that can escape through serialization or logging.

## Necessary correction to the earlier account

Credential creation is not technically impossible today.

`src/zeo_core/integrations/google/auth.py` can run Google's installed-app OAuth flow and save credentials. `GET-STARTED.md` documents the required developer-console and Python procedure. The Bluesky tutorial likewise shows Python that accepts an identifier and app password and saves credentials.

What is absent is a coherent first-party enrollment experience. Zeocore has no CLI entry point, `__main__.py`, project script, authentication command, or setup workflow. The operator would need to perform provider-console work and run custom Python. That is technically possible but fails the sustainable-cadence standard.

## Live security defect

`src/zeo_core/integrations/core/results.py` exposes a plain `token: str | None` on `AuthResult`.

A synthetic canary survives all of the following:

- `repr(...)`
- `str(...)`
- model dumping
- JSON serialization

Google constructs `AuthResult` with the actual access token. GitHub and Notion service code consumes `auth_result.token`, so fixing this is a compatibility migration rather than a safe one-line deletion.

The existing full repository gate passes despite this behavior. Therefore, green `make verify` is not proof that credential disclosure is contained.

## ZC0 status

- Canonical Zeocore `origin/main`: `4abc7f5717cdaec331a4bfbea2ab792cd150e584`
- Local ZC0 step-one commit: `4f83841cf19f61553f9e28201f7c6d393ccf9760`
- Worktree: `/private/tmp/zc0-kernel-seam`
- Branch: `stream/zc0-kernel-seam/step1-contracts`
- Worktree state at verification: clean
- Remote branch: absent
- ZC0 SOW state: `HELD`, pending Sparring's sampled descent

The local commit contains contracts only. It does not contain a secret store implementation, Keychain adapter, SQLite persistence, or orchestration. It is also stale against the Principal's state-machine ruling because it still contains the superseded `FAILED` and `RECONCILED` states.

Master reported that the pre-push gate is blocked by the machine's unaccepted Xcode licence. The hook was not bypassed.

## Required execution order

1. Sparring completes the sampled descent across the five must-NOT paths.
2. The stream revises step one to the ruled state machine. Master then gets the branch durably pushed after the machine prerequisite is resolved.
3. Complete ZC0 custody: `SecretStore`, opaque references, macOS Keychain adapter, connection persistence, and authorization verification.
4. Migrate internal consumers away from raw `AuthResult.token` disclosure and add behavior-proving negative tests before any real credential is introduced.
5. Build a first-party enrollment path that can import or create credentials, store only opaque references, report connection status, support revocation, and never echo secrets.
6. Repair the documented Google Docs initialization-order defect.
7. Only then request provider consent and credentials from the operator and run the first Google-to-Bluesky proof.

## Principal disposition

No new connector work should begin. Credential custody, leakage containment, and enrollment are the Zeocore critical path.

The current operator checkpoint is not "provide credentials." The immediate work remains inside Zeocore and its review chain. Operator credentials and perceptual review become necessary only after custody and disclosure controls exist and the first-party enrollment path is executable.

## Ground inspected

- `/Users/rodbot/code/zeroemployeeorg/org/projects/zeocore/ruling/RULING-407-credential-location-rides-with-gate-one.md`
- `/Users/rodbot/code/zeroemployeeorg/org/projects/zeocore/ruling/RULING-411-sheets-continues-and-the-credential-seam-is-late-by-one.md`
- `/Users/rodbot/code/zeroemployeeorg/org/projects/zeocore/briefs/ZEOCORE-PRINCIPAL-BRIEFING-LOCAL-TO-ZEOCONNECT-2026-09-02-Rev-2.md`
- `/Users/rodbot/code/zeroemployeeorg/org/projects/zeocore/sow/zc0-kernel-seam/zc0-kernel-seam-SOW-01-charter-from-zc0-kernel-seam-01.md`
- `/Users/rodbot/code/zeroemployeeorg/zeocore/src/zeo_core/integrations/core/results.py`
- `/Users/rodbot/code/zeroemployeeorg/zeocore/src/zeo_core/integrations/google/auth.py`
- `/Users/rodbot/code/zeroemployeeorg/zeocore/src/zeo_core/integrations/google/credential_paths.py`
- `/Users/rodbot/code/zeroemployeeorg/zeocore/GET-STARTED.md`
- `/Users/rodbot/code/zeroemployeeorg/zeocore/docs/tutorials/bluesky-integration.md`
- `/Users/rodbot/code/zeroemployeeorg/zeocore/docs/tutorials/google-docs-integration.md`
- `/Users/rodbot/code/zeroemployeeorg/zeocore/pyproject.toml`

