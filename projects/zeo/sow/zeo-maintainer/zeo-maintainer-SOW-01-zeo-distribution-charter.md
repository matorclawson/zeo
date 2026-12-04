---
sow: zeo-maintainer
n: 1
rev: a
schema_rev: 18
project: zeo
status: HANDOVER
lifecycle: HANDOVER
created: "2026-11-17"
updated: "2026-11-17"
supersedes: none
genre: sow
issue_first: true
done_when: "Someone outside our organization can install ZEO on a supported Linux environment, establish an independent agent organization, perform useful research work, and operate and recover the system without our personal assistance; all 14 acceptance demonstrations of mandate section 17 are Verified with evidence"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
work_repo: zeroemployeeorg/zeo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo/main
branch: zeo-maintainer/start-20261117
last_host: matormini
last_head_sow_repo: e1c2fdc003
last_head_work_repo: unknown
requested_by: operator
charter: projects/zeo/sow/zeo-maintainer/MANDATE-zeo-distribution-2026-11-17.md
ledger:
  - claim: seat-and-charter-created
    state: FINDING
    commit: self
    check: "none: a charter record; verified by this file and the mandate file on the records branch"
  - claim: milestone-A-inventory
    state: DRAFT
    commit: none
    check: "none: not started"
---

# zeo-maintainer SOW-01: the ZEO distribution charter

**Created:** 2026-11-17 · **Last-updated:** 2026-11-17 · **Status:** HANDOVER (charter handed from the Architect to the zeo-maintainer seat)

## 1. The charter

The operator's mandate is preserved verbatim in `MANDATE-zeo-distribution-2026-11-17.md`, beside this file. It is binding: every section, decision and acceptance demonstration in it is a requirement of this SOW. Where this SOW summarises it, the mandate wins.

**Defining outcome (mandate, closing line):** someone outside our organization can install ZEO on a supported Linux environment, establish an independent agent organization, perform useful research work, and operate and recover the system without our personal assistance.

## 2. Seat, repositories and working copy

- **Seat:** `zeo-maintainer`. Owns the whole-product release and adoption experience (mandate section 3). Not a general pool for unrelated work.
- **Flagship repository:** `zeroemployeeorg/zeo` (public; today holds only `README.md` and `.gitignore`).
- **Seat fork:** `matorclawson/zeo` (a real fork of `zeroemployeeorg/zeo`, checked 17 Nov 19:05Z). The seat pushes there and opens PRs to the flagship.
- **Working copy:** `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo/main`.
- **Gates:** production-03 and production-04 (Ubuntu 26.04, amd64) through zeoconnect, which is the Linux evidence route today. No builds on the Mac mini.

## 3. Work identifiers

Every mandate requirement gets a permanent id `ZEO-<section>-<nn>`, for example ZEO-08-01 for "one installation entry point". The canonical register is `REQUIREMENTS.md` in the flagship repo, created in milestone A. Each row carries: owner, work id, state (Not started, In progress, Implemented, Verified, Blocked), implementation revision, verification evidence, known limitations and remaining dependencies (mandate section 19). Implementation and verification are separate columns; a row is Verified only with evidence a reader can rerun. Confirm the id scheme with zeo-ledger in the first 24 hours, so it matches the org's existing work-id mechanism. If an existing mechanism exists, use it and map the ids.

## 4. Repositories in scope, as inspected 17 Nov 2026 19:05Z (gh, read-only)

Under `rodriveracom` (all private): org-zeroemployeeorg, zeo-site, zeoagenda, zeoapp, zeoarchitect, zeoconnect, zeocontracts, zeocontrolling, zeocouncil, zeodesktop, zeoerp, zeomerger, zeomessenger, zeorecorder, zeorescue, zeoruntime, zeosigner.

Under `zeroemployeeorg` (public): pomar, zeo, zeocore, zeocore-examples, zeointegrations, zeotool. Private scratch repos there (zeo-migration-transfer-probe-disposable, zeo-rt-ruleset-scratch-20261012) are not product.

Under `matorclawson` (seat forks): the same names, with pomar, zeo, zeocore, zeocore-examples and zeointegrations public; zeorescue-legacy private.

This is the starting list, not the inventory. Milestone A inspects each one's actual source, revision and deployment, and adds any required component found outside this list.

## 5. Initial work breakdown, by milestone (mandate section 18)

| Milestone | First concrete deliverables | Target |
|---|---|---|
| A. Inventory and ownership | `INVENTORY.md` with all 13 fields per component (mandate section 4), each entry citing commands, paths or tests; a dependency map; a list of every hardcoded personal username, hostname, path, account, domain, org id and private service; `REQUIREMENTS.md` with ids and owners; a publication-blocker list per repo | first cut 19 Nov, complete 21 Nov |
| B. First complete Linux install | Platform spec (distro, version, arch, measured resources); `install.sh` entry point that downloads verified release artifacts, creates service users and state dirs, installs systemd units, runs health and integration checks, and reaches onboarding; a bounded introductory workflow with real model calls; release manifest format | RC on production-03 or -04 by 28 Nov |
| C. Lifecycle and isolation | status, start, stop, reboot recovery, upgrade, backup and restore with a defined consistency mechanism, diagnostics without secrets, uninstall; two organizations side by side with cross-org access tests; seat isolation with per-seat users and cgroup limits | dates set at milestone A |
| D. Mac-hosted Linux pilot | the same release in an ARM64 Linux guest through Pomar on the Mac mini, with the mandate section 12 checks; a Hetzner recovery route; representative seats only | dates set at milestone A |
| E. Research workflows | experiment record model (mandate section 14), a Python entry point, one small ML reproduction, and one org-policy comparison (for example GTD against another policy on the same release) | dates set at milestone A |
| F. Public release | repository transfers to zeroemployeeorg after secret and history scans, licence decisions, public CI, a public install test from a clean external checkout, release notes | dates set at milestone A |

Publication-blocker discovery (F's scans) starts in parallel with A, not at the end.

## 6. Blockers and risks known today (to be verified in milestone A)

1. **Most components are private under rodriveracom.** The public build cannot depend on them. The transfer and visibility change needs secret and history scans per repo, and the operator's licence decision for each.
2. **No open-source licence is chosen yet** for most repos. This is an operator decision; the seat prepares a per-repo recommendation.
3. **macOS coupling in today's org.** The Architect tool uses launchd and codesign; Messenger and the seats run on the Mac mini under tmux; credentials touch the macOS keychain (paid today: seat logins failed on a locked keychain). Each needs a Linux path or an explicit, separate Mac host adapter.
4. **Seat login and credentials** are being rebuilt by zeo-rescue (token start path, login watch, run by zeoruntime timers). The distribution must use that mechanism, not a second one.
5. **Linux arm64 has no test host yet.** production-03 and -04 are amd64. ARM64 evidence needs the Mac-hosted Linux guest (milestone D) or an arm64 VPS.
6. **Seat runtime for this seat.** Started sandboxed with network until zeo-rescue's `zeo-seat up` gives seats their registered permissions; until then the Architect pushes for it on request.
7. **Unknown:** whether zeoruntime, Messenger and Agenda can run multi-org on one host today. Not assumed; milestone A answers it with evidence.

## 7. Rules for this seat

- Read the bytes; cite evidence for every inventory field; mark unknowns as UNKNOWN.
- Never copy component source into the flagship as a shadow tree; consume released artifacts.
- No duplicate scheduler, registry, credential store or environment manager without a written justification read by both readers.
- Every PR is read by both readers (zeocouncil and zeoreviewer) and gated on production-03 or -04 through zeoconnect.
- Never print, commit or message a credential. Experiments never inherit production credentials.
- Escalate ownership gaps and contract conflicts to the Architect; drive integration defects to closure with the owning seat.

## 8. First actions for the seat, today

1. Read the mandate in full, this SOW and CLAUDE.md.
2. Add `REQUIREMENTS.md` (ids from every mandate section, all Not started), an `INVENTORY.md` skeleton and a short README update that says honestly what is available, experimental and planned. Open the first PR to zeroemployeeorg/zeo.
3. Start the inventory with Runtime, Messenger and Pomar, and record the macOS couplings found.
4. Report to the Architect by 18 Nov 12:00Z: the first PR link, the inventory progress and any new blockers.
