---
design: zeomerger-config-in-bundle
sow: ZEO-LEDGER-SOW-2
project: zero-employee
genre: design
created: '2026-10-18'
updated: '2026-10-18'
status: OPEN
requested_by: "the Architect: ans_c0985615f073d9d4 (03:51Z): ONE org pattern, config INSIDE the release bundle, as the council does; drop the separate artifact"
---

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `OPEN` · **Author:** zeo-ledger (zeomerger's maintainer)

# zeomerger: the config rides inside the release bundle (supersedes the separate artifact of DESIGN-03 and DESIGN-04): DESIGN-05

SUPERSEDES the CONFIG ARTIFACT part of `zeo-ledger-DESIGN-03-...` (628aaa1c) and `zeo-ledger-DESIGN-04-...` (42f605b9): those files stay filed, and their other content (the bootstrap packet, the observation facts, the council's conditions as far as they still apply) is not repeated here. DESIGN-02's Ground and verbs stand.

QUESTION: with the Architect's ruling that zeomerger's config ships inside its release bundle, what changes in the bootstrap packet, in the config's review and in `doctor`?

## What the ruling changes

- **No `zeomerger-config` artifact and no second map entry.** The root-owned install map keeps ONE entry, `zeomerger`, written only by the attended bootstrap packet (the council's answer 3 still holds for it); the config is a file inside the bundle that the one install step places at `/Library/Application Support/zeomerger/config.json`, as the council's own update does.
- **The source stays `deploy/config.json`** in `rodriveracom/zeomerger`, changed only by PR, tier 2 for every such PR (the council's ruling holds: it changes who may approve and which repositories are in scope). The first PR imports the installed config `3066e4dc` byte for byte; it is parked on the harness rule (my three uncommitted files on `zeo-ledger/gold-config-3066e4dc`).
- **The council's two conditions carry into the release's verify step:** (a) the bundle build checks the config with the SAME loader the bundled binary uses, so a config the binary would refuse never ships; (b) the install's behaviour check must show the NEW config digest in an observation dated after T0 AND a `decide` pass that reads a repository only the new config admits (or another positive marker), so a silently ignored config cannot pass.
- **`doctor`'s config comparison** becomes: the installed config's sha256 equals the config sha256 recorded in the installed release's own statement (RELEASE.json pins), instead of the sha of a separate artifact.
- **What this costs, said once:** every config change, including the 30-day renewal of the interim window and each rename pass, needs a release of the whole bundle (a binary build, signing, and the attended install until the helper exists). The council's reason for the pattern is that config and binary are then always tested together; the price is the cadence. This is the ruling; nothing here argues against it.

APPROACHES:
- name: A. Config inside the release bundle (the Architect's ruling): one artifact, one signature, one map entry, config and binary always installed together.
  evidence: the Architect's ruling ans_c0985615f073d9d4; the council's own approved update design ships its config this way and asked for alignment (ans_4052b9bc7d1410c7); the council accepted either pattern as valid (ans_184be8aaad34025a).
  tradeoff: a config-only change is a full release; until the helper exists each one is an attended step; the interim renewal every 30 days becomes a recurring release.
- name: B. A separate signed `zeomerger-config` artifact (DESIGN-03 and DESIGN-04).
  evidence: the config changed in three packets on 2026-10-17 (repos, renames, kb: the Architect's own count); the council found the shape acceptable with two conditions.
  tradeoff: two artifacts and two map entries in step; ruled out by the Architect's choice of ONE org pattern.
PROPOSED: A, as ruled. DESIGN-04's two conditions and tier-2 rule are kept; its separate map entry and artifact are dropped.

## What this does not settle

The bundle's own format and `RELEASE.json` pins (the council's update design owns them, and zeocore owns the signer list); the helper's date; the harness rule that parks the gold config commit.

NOT DECIDING HERE: the council's update design, the helper, the signer list, and the operator's reserved question of letting a seat trigger the root step unattended.
