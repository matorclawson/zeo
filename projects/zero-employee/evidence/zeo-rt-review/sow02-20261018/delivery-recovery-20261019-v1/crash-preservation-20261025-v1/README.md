# Crash-preservation artifacts

sow: zeo-rt-review-SOW-02

These are inert recovery copies of already committed source and existing independent reviews. They do not authorize source execution, source-branch publication, a PR, credentials, installation or adoption. Preserve the current qualification holds.

`source/*/tracked-source.tar.gz` preserves all tracked source bytes at each exact head. The adjacent `committed-changes.bundle` preserves the branch commits relative to the explicit prerequisite in `PRESERVATION-MANIFEST.json`; it is not self-contained Git history. Restore from a matching qualified base or use the complete tracked snapshot for investigation. `COMMIT.txt` preserves original author, tree, parents and message.

`independent-reviews/` copies83 already-authored, secret-free review/ready-control artifacts without changing their historical contents. Historical dispositions remain dated; later operator policy and current obligations supersede stale statements. `OBLIGATIONS-snapshot.json` preserves the current outstanding work and message outcomes.

Raw mail, private transcripts, credentials, unrelated private content, foreign worktrees and shared Git databases are excluded. Full source archives contain tracked repository source only, not untracked account state or environments. Cleanup is recorded separately after actual remote readback.
