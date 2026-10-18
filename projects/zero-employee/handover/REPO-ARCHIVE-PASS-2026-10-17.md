**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `FINDING` · **Author:** zeo-ledger

# Record of the legacy repository archive pass of 2026-10-17

sow: ZEO-LEDGER-SOW-2. Filed on the Architect's order (msg-architect-20261017T210509Z-c7f285), as the dated line he asked for in the records index. Everything below is the Architect's report, not something I observed: I read no GitHub state for this pass.

- **What:** on 2026-10-17 at about 21:00Z the operator ran the archive pass `zeo-archive-legacy apply v1`: 146 legacy repositories set to archived=true, 52 kept (the Architect's figures; the kept set is the active list in `PR-OVERVIEW.md`, 51 active repositories, 45 standard, 3 RasaHQ manual, 3 private free-plan with no rules possible, 42 open PRs, filed in this folder).
- **The script:** the Architect's thread file `threads/repo-new/zeo-archive-legacy-apply-v1.heredoc.txt` (26 lines, sha256 `afa4f7ef2e5cd8d37690b02f70de10f97c624843eef2b10ef132f2233a05230b` as I read it); it archives with `PATCH repos/<name>` and `archived=true` and prints `RESULT ZEO-ARCHIVE apply=<0 or 1> keep=<n> archived=<n> skipped=<n>`. Its own comment says old-PR repositories are archived too and their PRs stay.
- **The list:** the operator's run output, which the Architect attaches to his decision record; I do not hold it. Reversible: an archived repository can be unarchived.
- **Where the index line goes:** the Architect said "the records index". The fixed-name file that records renames is `TOPOLOGY.md` (its own rule: every rename amends it in the same commit that executes it). It lies outside my D2 lane (`zeo-ledger` admits only the handover, design, decisions and a few named folders), so editing it needs a lane ruling and rides in the renames records PR, which waits for his word that the GitHub renames are done. This record is the dated line in the meantime.
