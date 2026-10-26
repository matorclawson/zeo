---
authority: 'the operator''s release principle (Architect record 2026-10-10-release-not-checkout-principle.md); the actor-policy ruling (ZBS-SOW-126); ZEOCORE-SOW-14 (draft, org #813); r14, r17, r19; the live-session rule; the council''s tested-pair ruling'
charter: 'ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498'
created: 2026-10-10T00:00:00Z
done_when: a class has been deployed from an installed release by one command, with its run-through, and the serving checkout no longer runs the studio
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-127/
genre: sow
issue_first: false
last_head_sow_repo: 61bdd5d4
last_head_work_repo: 'studio main 5871f28c; open: studio #121 (9d78d063, approved by the Architect); serving e05c64b + 70008c2 from the operator''s checkout, untouched'
last_host: Mac-mini
ledger:
  - check: runtime-evidence.txt
    claim: 'Today: the studio runs from the operator''s git checkout (dist/, dist-server/, scripts/, node_modules, data/ all under it). studio.sh swaps the builds in place, link.mjs --live checks out content, and a tmux session restarts it. The server resolves everything from the checkout root, and /api/health carries no release id'
    commit: '-'
    gate: '-'
    state: SHIPPED
  - check: '-'
    claim: Plan, steps 1-6 below; nothing built yet
    commit: '-'
    gate: '-'
    state: PLANNED
lifecycle: HANDOVER
"n": 127
next_three_acts:
  - send this record to the Architect for review
  - 'after the 10-15 class: PR 1 (the state directory and the release id in /api/health), under Architect review'
  - 'then PR 2 (make release: the artifact and SHA256SUMS) and PR 3 (the zbs-studio command), then the dry run on 4398'
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-126-actor-policy-release-facts.md
project: zeobroadcastingstudio
records_branch: records/zbs
requested_by: 'the operator 2026-10-10, via the Architect (msg-architect-release-principle-zbs): ''we need to decouple development from release, we should never need to work with the checkout branch, there should always be a release version and it should be straightforward to get started'''
restaufwand: 5
rev: 1
schema_rev: 17
sow: zbs
sow_repo: rodriveracom/org-zeroemployeeorg
standdown_cause: AWAITING-COUNCIL
standdown_ground: the plan waits for the Architect's review; steps 1-3 are engine PRs ZBS can start after the 10-15 class; step 5 waits for ZEOCORE-SOW-14's adoption and build
status: DESIGN
title: 'The studio''s release plan: a versioned, fingerprinted tested pair (engine + pinned content) installed by one command into an immutable release directory, with state outside it; the studio stops running from the serving checkout; built on ZEOCORE-SOW-14''s ''process restart on a host'' adapter'
updated: "2026-10-18"
work_repo: rodriveracom/zeobroadcastingstudio
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `PLANNED` · **Lifecycle:** HANDOVER

# ZBS-SOW-127: the studio runs a release, not a checkout

## The artifact

**One release is one tested pair:** an engine commit on main, plus the content commit in its `CONTENT.lock`, built once.
The council's tested-pair ruling already requires this.

- **Name:** `zbs-studio-<version>-darwin-arm64.tar.gz`, tagged `studio-vX.Y.Z` on the main merge commit.
- **Contents:**
  - `dist/` (the built site, with the pinned episodes and media), `dist-server/`, and the run-time `scripts/`
    (`yt.mjs`, `post/`, `thumbnails/`);
  - `vendor/ducktyper/content/music`;
  - `package.json`, the lockfile, and production `node_modules`;
  - `RELEASE.json`: the engine commit, the content commit, the Node version, and each file's digest;
  - `SHA256SUMS`.
- **What it never holds:** `data/`, any `.env`, tokens, or a git directory.

## Install, upgrade and rollback: one command

**The command:** `zbs-studio install|upgrade|rollback|status`. It ships inside the release, plus a small bootstrap that fetches
and verifies the release.

- **Layout:**
  - each release unpacks read-only into `~/.local/share/zbs-studio/releases/<version>/`;
  - a pointer file, `ACTIVE`, names the current one;
  - state lives in `~/.local/share/zbs-studio/state/` (today's `data/`: studio.env, the database, publish jobs, post
    output, OAuth files), named by `ZBS_STATE_DIR`.
- **`upgrade <version> --class <show/slug>`:**
  - checks: SHA256SUMS before unpacking and after; class-ready (r19); Ecamm idle; refuses during a live session; refuses
    to install into a dev tree or through a symlink;
  - effects: switches `ACTIVE` and restarts the launchd agent `ac.zeo.zbs.studio`, which replaces the tmux session;
  - it keeps the previous release.
- **Health** is checked separately from activation: `/api/health` must report the new release id, then the r17
  run-through (`pages-check.mjs` and `review-content.mjs`).
- **`rollback`** activates the previous release's exact digest, as its own act.
- **A new host** needs one command: the bootstrap fetches the GitHub release asset, verifies it, and installs it.

## On ZEOCORE-SOW-14, not a new component

**The studio's adapter** is the "process restart on a host" adapter that SOW-14 lists. Each stage maps onto it:
- `plan`: the active release compared with the manifest;
- `admit`: the operator's standing rule for this target (r14's window and notice, r17 and the live-session rule),
  recorded in ZEOconnect;
- `apply`: unpack, switch `ACTIVE`, restart;
- `reconcile`: read `ACTIVE` and `/api/health` (read-only);
- `health`: the run-through.

**The manifest** is a reviewed `release.yaml`, added to the repo by PR. ZBS builds no signing, promotion or custody of its
own.

## Order of work (each step a PR, reviewed by the Architect)

1. **State and release id:** add `ZBS_STATE_DIR` (default `data/`, so nothing changes yet), and put the release id in
   `/api/health`.
2. **`make release`:** build the artifact, `RELEASE.json` and `SHA256SUMS` from a clean clone, and check that a second
   build reproduces the digests.
3. **The `zbs-studio` command and the launchd agent,** with the checks above.
4. **Dry run on 4398** from an installed release. Then the first class deploy from a release, after the 10-15 class
   and with notice; your serving checkout becomes development-only.
5. **Moving the adapter into SOW-14's component** once it is adopted and built. studio.sh is then retired by PR.
6. **Expiry of the legacy path:** as answered for SOW-14 §6 (ZBS-SOW-126). It ends at the first class deploy after the
   dry run and one release-based class deploy, at the latest 2026-12-31, and goes back to the operator rather than
   lapsing silently.

**Not before the 10-15 class:** nothing here touches the live studio until then.
