---
design: zeomerger-rulings-applied
sow: ZEO-LEDGER-SOW-2
project: zero-employee
genre: design
created: '2026-10-18'
updated: '2026-10-18'
status: OPEN
requested_by: "the Architect: ans_54f1716ed51b9279 (his five answers on DESIGN-01; 'send the council this shape for its word in your next design revision')"
---

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `OPEN` · **Author:** zeo-ledger (zeomerger's maintainer)

# zeomerger: the Architect's rulings applied, the bootstrap, and the signed config artifact (for the council's word): DESIGN-03

Continues `zeo-ledger-DESIGN-02-zeomerger-cli-lifecycle-corrected-on-gold.md` (commit 43824995), which stays filed and holds the Ground, the verbs table and Forks 1 to 5. This file changes only what the Architect ruled and what I found since.

QUESTION: given the Architect's rulings, what is the exact shape of the one bootstrap install and of the signed config artifact, and what does the council need to rule on before I build?

## The Architect's rulings (ans_54f1716ed51b9279), applied

1. **Plist first, bundled with the kit-slice-1 binary into ONE bootstrap install, each with its own undo; the last packet for zeomerger.** After it, every change reaches the operator as `zeomerger update`.
2. **`plan` renamed `decide` now, `plan` kept as a hidden alias for one release;** I update my own callers. Checked: the only callers of `zeomerger plan` in anything of mine are two historical operator guides (`GUIDE-part2-step6-1-merger-live-operator-v1` and `-v2`, 2026-10-13), which are filed history and are not edited; no live script of mine calls it. The monitor he mentions is not mine.
3. **The config is a signed release artifact** through the existing install shape, built from the gold copy after a merged PR, installed by the same attended root step as the binary. Nothing writable by the merger or a seat. Shape below, for the council.
4. **Rename pass 2 waits for `config apply`;** the old names keep working through the rename pairs. A NEW repo or seat that must run before then (register first) gets one packet named by the Architect.
5. **The gold copy:** `rodriveracom/zeomerger` `deploy/config.json`, changed only by PR; `doctor` compares the installed config's sha256 with the released artifact's. The first PR imports the installed `3066e4dc`.

## What I found since DESIGN-02 (read on the host, 2026-10-18 03:15Z)

- **The root helper does not exist yet.** `/usr/local/libexec/zeo/zeo-install`, `/usr/local/etc/zeo/apps.d/` and `/usr/local/var/zeo/inbox/` are absent; `/usr/local/libexec/zeo/` holds only the `zeo` binary (35 MB, Sep 26). So ruling 1's bootstrap cannot go through the helper: it is a standalone attended act until the helper's own one-time attended install has happened.
- **The installed zeomerger is older than gold.** `/usr/local/libexec/zeomerger/zeomerger` (sha256 `0188f8e0...`, Oct 12) answers `help` with plan, run, keycheck, help only: no `explain`, and the observation directory `/private/var/db/zeo-merger/observation` does not exist. So `status` and `doctor`, which DESIGN-02 builds on the observation file, have nothing to read until the gold-based binary is installed AND the directory is provisioned (the code's own defaults call the path and uid 452 "to be confirmed").
- **The first PR is held by the harness.** The deploy/config.json import is built and tested on a branch, but the harness refuses to commit it (reason "Sensitive-Source Provenance"); the Architect has the exact text (msg-zeo-ledger-20261018T031442Z-507329). Nothing about the config content changes in this design.

APPROACHES:
- name: BOOTSTRAP A. One standalone attended packet now: change the plist argument `-config` to `--config`, then install the kit-slice-1 binary (built from gold plus the kit), plist first, each with its own undo, automatic undo in reverse order, hash guards, one RESULT line.
  evidence: the helper is absent (above), so there is no signed path to use; the earlier packets (`zeomerger-renames-v1.sh`) already have this shape and its parts (hash guard, undo copy, atomic rename, one pass and an exit check). The Architect ruled it the LAST packet. The old binary accepts `--config` (go1.27 test, DESIGN-01), so the plist step is safe alone and first.
  tradeoff: it is a packet, the thing the operator is tired of; it is justified only because it is the last one, and it must say so and name the verb that retires it (`zeomerger update`).
- name: BOOTSTRAP B. Wait until the helper exists, then deliver the plist change and the binary as `zeo update zeomerger`.
  evidence: the helper's own install is an attended packet too (SOW-05 rev d section 7: "the one acknowledged exception to no pastes"), and the plist is outside the update verbs (`protected[]`).
  tradeoff: no packet for zeomerger itself, but the plist problem is still unsolved (the update verbs may not touch the plist), the new binary would refuse the old plist, and the date of the helper is not mine to give.
- name: CONFIG ARTIFACT A (the ruling). Each config is a signed artifact `zeomerger-config`, a second entry in the root-owned install map beside `zeomerger`, installed through the existing `install` command shape with no new command.
  evidence: ruling 3. Shape for the council: (1) SOURCE: `deploy/config.json`, changed only by a merged PR in `rodriveracom/zeomerger`, and the PR carries the council's review as for any change to who may approve; (2) BUILD: the release process, from the merged commit, produces the artifact (the file's bytes, its sha256, the source commit, a monotonic `config_serial`) and signs it with the zeocore signer list; (3) STAGE AND VERIFY as the user: `zeomerger config check FILE` runs the merger's own strict loader (`loadConfig`) before anything is staged, so the helper never needs to run app code; (4) INSTALL: `sudo /usr/local/libexec/zeo/zeo-install install zeomerger-config <sha256>` with the map entry's target `/Library/Application Support/zeomerger/config.json`; the previous config is kept by the helper's own undo store; (5) VERIFY BY BEHAVIOUR: one `decide` pass against the new config exits 0, then a completed pass whose observation shows the new config digest, finished after T0; (6) UNDO: automatic, in the same order, and `recovery_required` if the old config cannot be proved running; (7) `doctor` fails when the installed config's sha256 differs from the latest released artifact's.
  tradeoff: every config change becomes a signed, content-addressed release (heavier than a plan file), and it needs the helper, the map entry and the signer list, none of which exist yet. In exchange: no new helper command shape, nothing writable by the merger or a seat, and the installed config is always a reviewed one.
- name: CONFIG ARTIFACT B. Ship the config inside the binary's release as one artifact.
  evidence: one signature and one install step.
  tradeoff: a config change (for example, adding a repository, or the interim window renewing every 30 days) would force a binary release; the two change at very different rates and need different reviews.

PROPOSED: Bootstrap A, because B has no date; Config artifact A, as ruled. Until the helper exists, a config change needs the explicit packet the Architect names (ruling 4), and the bootstrap packet is the only other act.

## What the council is asked to rule (nothing is built on these before the word)

1. Config artifact A: is the shape in (1) to (7) acceptable, and which review tier does a `deploy/config.json` PR get (it changes who may approve and which repos are in scope, so I propose the council keeps it at tier 2)?
2. Does the config artifact share the signer list and release path of the binary, or does it need its own signer?
3. The map entry for `zeomerger-config` (target, no `protected[]` overlap with the binary's entry) is root-owned: who writes it, and in which attended step?

## Still open, not ruled

- **Fork 5** of DESIGN-02: the kit's exit table and double-dash flags as one breaking-change PR. It gates step 1. The Architect has not ruled it.
- The harness refusal on committing `deploy/config.json` (his; text sent).
- The observation directory and uid for `status` and `doctor` (provisioned by zeo-rt, to be confirmed).

NOT DECIDING HERE: the helper's own design and install (zeocore and zeo-rt), the signer list, the operator's reserved question of letting a seat trigger the root step unattended, the council's own update design, and the date of the helper.
