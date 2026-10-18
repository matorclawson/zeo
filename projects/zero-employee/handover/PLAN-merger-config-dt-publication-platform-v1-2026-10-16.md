**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** `DRAFT` · **Author:** zeo-ledger

# PLAN: the merging app's config change adding rodriveracom/dt-publication-platform (v1, DRAFT, nothing installed)

Ordered by the Architect (`msg-architect-20261016T190530Z-25105c`): add `rodriveracom/dt-publication-platform` (private; both Apps are installed per the operator) as my reviewed config change, to go in with the next merger config install. Superseded scope note: the shared Astro integration lives in dt-publication-platform, not zeocreator (`msg-architect-20261016T190206Z-fda18e`).

## 1. What I read, and what I could not

- **Read (source, at the zeomerger worktree, gold main 766937ce):** the config struct `fileConfig` in `cmd/zeomerger/main.go`. A repository row is `repos["<owner>/<name>"] = {"id": <int64 repo id>, "base_policy": "<policy>"}`. `installations` maps the owner to its installation id string, `interim.seats` maps a repository to its seat prefixes, and the register's rows are keyed by repository name. The merger's id check (REPO_ID_MISMATCH, internal/merger/merger.go) runs on the ready event.
- **NOT read:** the installed config (`/Library/Application Support/zeomerger/config.json`, read refused by the harness classifier). I therefore cannot show a diff against it, cannot say whether `rodriveracom` already has an installation id there, and cannot see the current `interim` block.
- **NOT knowable to me:** the numeric repository id of `dt-publication-platform` (my GitHub reads are limited to rodriveracom/org-zeroemployeeorg). I will not invent it.

## 2. The change, as a fragment (placeholders marked, to be filled by the one who can read GitHub)

```json
{
  "repos": {
    "rodriveracom/dt-publication-platform": { "id": "<REPO_ID: int64, read from GitHub, REQUIRED>", "base_policy": "unchanged-base" }
  },
  "interim": {
    "seats": {
      "rodriveracom/dt-publication-platform": ["zeroemployee", "ducktyper"]
    }
  }
}
```

- `installations`: no change if the installed config already holds the `rodriveracom` installation (the operator says both Apps are installed on the repository); if it does not, the installation id is a REQUIRED input and I do not have it.
- `base_policy`: `unchanged-base`, matching the council's choice for the other repositories, and the merger refuses `BASE_MOVED` against the live tip once the live-base fix (SOW-204/205, parked) lands; until then the stale `base.sha` weakness applies to this repository exactly as to the others.
- **Seat prefixes ["zeroemployee", "ducktyper"] are my PROPOSAL, not a ruling.** Basis: the Architect says the repository is the dt- publishing layer assigned to ducktyper and that zeo-site (zeroemployee) builds the platform in it, and the council's seat map for org-ducktyper-ai lists ducktyper. They must be confirmed by the Architect and must match the council's own seat map for the same repository (the council config I can read is the approver's seat map, a different file). A seat prefix not listed there would make approvals and merges disagree.

## 3. The earlier coverage plan folds in, still open for the same reasons

The 2026-10-16 coverage ask (`msg-architect-20261016T014604Z-3a70d7`: ducktyper, ducktyper-visuals, org-ducktyper-ai, zeomerger, zeorecorder, profrodai/profrodai-resources) stays unwritten as a diff for the same two reasons (installed config unreadable, ids unknown). The rows would use the same shape as above, one `repos` row and one `interim.seats` row each. They go in the same single reviewed install with this row, not as separate installs.

## 4. Conditions before any install

1. The council reviews the final JSON (exact bytes) before it is installed; the rename-plan rule stands (nothing is renamed before the council passes the configs).
2. The one who installs is not me; I never install or sign a zeomerger build or config.
3. I need, to turn this DRAFT into the final change: (a) the repository id; (b) confirmation or correction of the seat prefixes; (c) either a stripped copy of the installed config or a read rule for it, so I can produce an exact diff and sha256; (d) the Architect's go.
4. Idempotence and undo: the change adds rows only; undo is deleting exactly those rows, so the install should keep the previous file and verify by readback, as for every operator act.

Nothing in this plan is an approval, a signature or an installed change.
