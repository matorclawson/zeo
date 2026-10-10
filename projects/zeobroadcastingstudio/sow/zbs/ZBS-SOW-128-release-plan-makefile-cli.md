---
sow: zbs
n: 128
rev: 1
created: 2026-10-10
updated: 2026-10-10
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PLANNED
lifecycle: HANDOVER
title: "Release-plan addendum (SOW-127 is filed, so the operator's Makefile-and-CLI addition lands here): make verify, make install and make release over one zbs-studio CLI with --help, JSON and fixed exit codes; the four .sh scripts become named transitions"
requested_by: "the operator 2026-10-10, via the Architect (msg-architect-makefile-cli-principle-zbs): 'yes .sh are temporary solutions, all our projects should always provide a makefile and have a cli that other seats can operate and understand'"
authority: "the operator's release principle and its Makefile/CLI addition (Architect, 2026-10-10); ZEOCORE-SOW-14 (draft)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-127-studio-release-plan.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-128/
last_host: Mac-mini
last_head_sow_repo: f7dee428
last_head_work_repo: "studio main 5871f28c; open: studio #121 (9d78d063, approved by the Architect); serving e05c64b + 70008c2, untouched"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "with SOW-127, waiting for the Architect's review; the work starts after the 10-15 class"
done_when: "as SOW-127, and also: make verify, make install and make release exist over the zbs-studio CLI, and no .sh script is on a path other seats use"
restaufwand: 5
next_three_acts: ["with SOW-127's PR 3: the zbs-studio CLI with the protocol below, and make install / make release over it", "studio.sh retired by PR once make install deploys a class; screensaver install.sh and release.sh moved under the CLI or retired with that product", "check-vendor.sh becomes a make check step in node"]
ledger:
  - claim: "Today: a Makefile with make verify (the gate) and 27 other targets, but no install or release target. Four .sh scripts: scripts/deploy/studio.sh, scripts/screensaver/install.sh, scripts/screensaver/release.sh, src/vendor/ducktyper-visuals/check-vendor.sh"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "inventory.txt"
  - claim: "Plan below; nothing built yet"
    state: PLANNED
    commit: "-"
    gate: "-"
    check: "-"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `PLANNED` · **Lifecycle:** HANDOVER

# ZBS-SOW-128: a Makefile over one CLI

**This adds to SOW-127.** SOW-127 is filed and records are add-only, so the operator's Makefile-and-CLI addition comes
here.

## The CLI: `zbs-studio`

zeocore's command protocol is the model.

- **Verbs:**
  - `status`: the active release, its health, Ecamm, and the loaded episode;
  - `install <version|artifact>`, `upgrade <version> --class <show/slug>` and `rollback`;
  - `check <version>`: the checks only, with no effect;
  - `run-through [--episode <id>]`: the r17 page and cue checks;
  - `releases`: the installed releases and their digests.
- **`--help`** on every verb.
- **`--json`** gives one JSON object on stdout, with `ok`, `verb`, `release` and `problems[]`. Human text goes to stderr.
- **Fixed exit codes:**
  - 0: ok;
  - 2: refused by a check (checksum, class-ready, Ecamm busy, live session, dev tree or symlink);
  - 3: not found;
  - 10: activated, but health failed (the activation stands, and rollback is its own act);
  - 11: busy (another install holds the lock);
  - 20: ambiguous (reconcile, never retry).
- **Docs:** `docs/deploy/CLI.md` lists each verb with an example.

## The Makefile

- **`make verify`:** stays the gate (check, test, build).
- **`make release`:** builds the SOW-127 artifact, `RELEASE.json` and `SHA256SUMS`.
- **`make install VERSION=… CLASS=…`:** runs `zbs-studio upgrade`.
- **`make rollback`** and **`make status`:** run the matching verbs.
- **`make deploy`:** today it wraps studio.sh. It becomes an alias of `make install`, then is retired.

## The .sh scripts, as named transitions

| Script | Replaced by | Ends |
|---|---|---|
| `scripts/deploy/studio.sh` | `make install`, through `zbs-studio upgrade` | with SOW-127's legacy expiry (latest 2026-12-31) |
| `scripts/screensaver/install.sh` | a `zbs-studio`-style install verb for the screensaver, or retired if that product stops | at the next screensaver release |
| `scripts/screensaver/release.sh` | `make screensaver-release`, rewritten in node; Apple signing goes through SOW-14's signing stage | at the next screensaver release |
| `src/vendor/ducktyper-visuals/check-vendor.sh` | a node step inside `make check` | with SOW-127's PR 2 |
