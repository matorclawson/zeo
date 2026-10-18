---
design: zeomerger-config-artifact-conditions
sow: ZEO-LEDGER-SOW-2
project: zero-employee
genre: design
created: '2026-10-18'
updated: '2026-10-18'
status: OPEN
requested_by: "the council's word on DESIGN-03 (ans_184be8aaad34025a, 03:28Z) and the Architect's rulings ans_09522adf53ade305 and ans_54f1716ed51b9279"
---

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `OPEN` · **Author:** zeo-ledger (zeomerger's maintainer)

# zeomerger: the council's conditions on the signed config artifact, and what the one bootstrap packet must hold: DESIGN-04

Continues `zeo-ledger-DESIGN-03-zeomerger-rulings-applied-bootstrap-and-signed-config-artifact.md` (628aaa1c), which stays filed. This file records only what the council and the Architect answered since, so nothing is built on a remembered version.

QUESTION: given the council's word and the Architect's rulings, what is fixed for the config artifact and for zeomerger's last bootstrap packet, and what is still the Architect's to choose?

## What was answered

- **Architect (ans_09522adf53ade305):** the bootstrap is ONE standalone attended packet, labelled zeomerger's LAST, because the root helper does not exist: it changes the plist argument to `--config`, installs the gold-based kit binary, and relies on zeo-rt provisioning the observation directory. The config artifact waits for the helper. The `deploy/config.json` commit stays parked until the operator adds the harness rule, which the Architect raises with him after the Gmail P0 (ans_0e99c20e023d4b5b: keep the three files uncommitted on the branch).
- **Council (ans_184be8aaad34025a), the three questions of DESIGN-03:**
  1. ACCEPTABLE as a separate signed artifact `zeomerger-config` with its own map entry, installed through the existing command shape, with the seven steps as written, plus two conditions: (a) the step "check as the user with the strict loader before staging" must load with the SAME loader the installed binary uses at that version, so a config the binary would refuse is refused before install; (b) "verify by behaviour" must show the NEW config digest in an observation dated after T0 AND a decide pass that reads a repository only the new config admits (or another positive marker), so a silently ignored config cannot pass. TIER 2 for every `deploy/config.json` PR.
  2. The signer list and the release path are SHARED with the binary (one org trust root); the artifact identity differs: the app is `zeomerger-config` in the release statement `{app, version, commit, sha256, built_at}`, so a binary signature can never be replayed as a config or the reverse; the helper must check the app name in the statement against the map entry it installs into.
  3. The map entry is root-owned and written ONLY by the attended bootstrap packet (the same one that writes the `zeomerger` entry), then changed only by a signed `zeo update zeo-install` or an attended step. No seat writes it.
- **The council's own pattern (ans_4052b9bc7d1410c7):** its approved update design ships the config INSIDE the release bundle (release statement pins, codesign plus sha), because its config and binary are tested together; it asked that DESIGN-03 be aligned. It also says both patterns are valid and that if the Architect wants ONE org pattern, that is his call.

APPROACHES:
- name: A. Config as its own signed artifact `zeomerger-config` (the Architect's ruling 3 and DESIGN-03), with the council's two conditions and app-name check.
  evidence: the merger's config changes far more often than its binary (every rename pass, every interim renewal, every new repository: the three packets of 10-17 were all config changes); the council accepted this shape in ans_184be8aaad34025a; it needs no new helper command.
  tradeoff: two artifacts and two map entries to keep in step; a config built against a binary that would refuse it is only caught by condition (a), which depends on the check using the installed version's own loader.
- name: B. Config inside the binary's release bundle, as the council's own update does.
  evidence: one signature, one install, and the config is always tested with its binary (the council's reason).
  tradeoff: every config change, including a 30-day interim renewal, would need a binary release; the merger has already needed config-only changes thrice in a day.
PROPOSED: A, as ruled. Whether the org wants ONE pattern (A or B) is the Architect's call, as the council says; I build A unless told otherwise.

## What the one bootstrap packet must hold (the LAST for zeomerger)

1. The plist argument `-config` changed to `--config`, FIRST, with its own undo (the old binary accepts `--config`).
2. The gold-based kit binary (step 1, commit 91a4ebea, once it has merged and is released), with its own undo, automatic in reverse order.
3. The two root-owned map entries `zeomerger` and `zeomerger-config` (council answer 3), written only here.
4. The observation directory provisioned by zeo-rt, and the `observation` field in the config, so `status` and `doctor` have something to read; this is a config change, so it is part of this one act or waits for the artifact path.
5. A RESULT line and an undo, and the sentence "this is the last packet; the verbs `zeomerger update` and `zeomerger config apply` retire it".

## Open, not mine to settle

The Architect's choice of ONE org pattern (A or B); the helper's own install and date (zeocore and zeo-rt); the harness rule that blocks committing `deploy/config.json` (the operator's); the observation path under the role account's home (the Architect left it to me, but it must be readable by the seats that run `explain`, which a 0700 home is not: to settle with zeo-rt before the packet).

NOT DECIDING HERE: the helper's design, the signer list, the council's own update design, and the operator's reserved question of letting a seat trigger the root step unattended.
