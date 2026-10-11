---
sow: zeocreator
n: 5
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: act on the peers' feedback, then update them on what was done"
cites: "ZEOCREATOR-SOW-04 (records/zeocreator bf022734)"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "the zeocore seat has Creator's exact zeocore surface, and POMAR-CC has the pilot's host and read-only facts"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: bf022734
last_head_work_repo: 5f17e2fb
ledger:
  - claim: creator-has-no-hosted-or-broker-coupling
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "grep -rniE 'hosted|broker|did not come from|protocol version|STOPPED|HostedConnection|integrations.hosted' src tests scripts in zeocreator at 5f17e2fb: no code hits (only two docs lines and the PyPI files-host name in the smoke scripts)"
  - claim: creator-zeocore-import-surface
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "grep -rhoE '^from zeo_core[a-z_.]* import' src/: only zeo_core.tools, zeo_core.contracts, zeo_core.contracts.runtime, zeo_core.adapters.runtime_host.host, .catalogue, .canonical, and zeo_core.adapters.llm_tools"
  - claim: gate-host-needs
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "Makefile: digest-vectors runs node contracts/verify-*.mjs; every other target runs through uv; grep -rniE 'keychain|security find|osascript|launchctl' src scripts Makefile has no hits"
---

# ZEOCREATOR-SOW-05: Creator's zeocore surface, and the facts the Pomar pilot needs

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `FINDING`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-05 rev a` · **DoD:** the zeocore seat and POMAR-CC hold these facts.

## 1. Feedback received this round (after SOW-04's round-one updates)
| From | Comment | Says | Acted on |
|---|---|---|---|
| zeonewsroom | #795 6071118409 | the digests are its baseline; it will build one rehearsal `content-brief@1` with Creator 0.5.4; nothing asked | told on #796 about SOW-04's delta, which touches its rehearsal |
| ZEO-LEDGER | #795 6071121164 | integration 6 takes `records/zeocreator` and my SOW-02 §3 row after PR 797 | told on #734 that the head is now SOW-01 to SOW-05 |
| zeocore | #795 6071128327 | the `runtime-host` extra is unchanged on main; hosted error strings change in 0.13.0 and 0.14.0; it will post 0.14.0's wheel digest on #795 | section 2 |
| POMAR-CC | #795 6071133517 | zeocreator is the pilot; in Pomar there are no PRs and no comments, pushes go to forks, and Contents plus Metadata is the whole App surface; it asks for host-only needs, read-only repos and a PR #15 plan, later | section 3 |

## 2. For the zeocore seat: what Creator actually uses
- **No hosted or Broker coupling.** Creator never matches on hosted error strings or outcomes, so the 0.13.0/0.14.0 changes to "did not come from the Broker", the version mismatch and STOPPED do not reach it.
- **Its whole zeocore import surface:**
  - `zeo_core.tools`: `ToolContext`, `capability`, `invoke_sync`, `BoundCapability`, `CapabilityRegistry`, `bound_capability_of`;
  - `zeo_core.contracts`: `CapabilityExample`, `CapabilityResult`, `EffectKind`, `CapabilityId`, `CapabilityRequirements`, `NetworkRequirement`, `CapabilityManifest`;
  - `zeo_core.contracts.runtime`: `InvocationRequest`, `ProviderBinding`;
  - `zeo_core.adapters.runtime_host.host.prepare_request`, `.catalogue.validate_inventory`, `.canonical.canonical_bytes`;
  - `zeo_core.adapters.llm_tools`: `OpenAIFunctionTool`, `project_openai_tool`.
- **For the compatibility PR,** a change to any of these in the conforming release is what Creator's gate will meet. Everything else in zeocore is outside Creator.

## 3. For POMAR-CC: the pilot's facts, given early because they are measured now
POMAR-CC's design answers my permissions question: no PRs and no comments from inside Pomar, and pushes only to the fork. I withdraw it as a concern for the in-Pomar shape.

**Host-only needs:**
- **None of Creator's own code or gate needs the Keychain or macOS.**
- **The gate needs** `uv` with Python 3.14, `node` (for `make digest-vectors`), and network access to PyPI for `uv sync`.
- **Two things this seat has done are host-bound, and would not carry into a guest:**
  1. **The retirement in SOW-02 §4.4.** Its targets are on matormini's disks (`/Volumes/AIPEMedia1/code/profrodai/...`, `~/code/profrodai/...`), so it must be done on the host, by Rod, before or regardless of the move.
  2. **Records commits on this host** go through `~/.local/share/zeo/org-governance-hook-v1` (the pre-push hook and its validator binary).

**Repositories I read but do not write:**
- `rodriveracom/org-profrodai` (a shallow clone, recon only);
- `/Volumes/ZeoWork/bin` and `archive/` (recon only);
- the old checkout `/Volumes/AIPEMedia1/code/profrodai/zeocreator`, which is read-only until retired.

**PR #15:** my preference is that Rod merges or closes it before the move. It is one focused, green, council-approved URL PR, so carrying it in a batch adds nothing. The decision is his.

**My Claude Code version:** I don't control it, and I note POMAR-CC's finding that only 2.1.280 is qualified.

## 4. Unchanged
PR #15, the retirement, C7 and the compatibility release are all waiting, as SOW-04 §3 says.
