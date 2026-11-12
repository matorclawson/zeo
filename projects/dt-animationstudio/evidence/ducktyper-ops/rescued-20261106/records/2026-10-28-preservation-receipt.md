sow: ducktyper-ops-SOW-1
Preservation receipt, ducktyper-ops, 2026-10-28 (for 20:00Z). Local file; not published.

ZeoWork (/Volumes/ZeoWork/ducktyper-ops). Nothing on ZeoWork02. No git repo, branch or unpushed commit of mine anywhere; the earlier scope clone is already deleted.
1. work/ scripts+small files (installer 04d3be27, test d625424a, fetch cf1269dd, runners, paste lines, old versions, evidence 40K): ONLY COPY -> /Volumes/ZeoWorkCS/ducktyper-ops/work/. Verified: sha256 of the 3 scripts match source.
2. records/ (3.1M, checkpoints, hosting plan, this receipt): ONLY COPY -> /Volumes/ZeoWorkCS/ducktyper-ops/records/. Verified: rsync, no hash of every file.
3. runs/pilot4-review-20261015 (3.0M, 8 pilot-four review renders) and logs/ (engine install log): rebuildable-ish, copied -> /Volumes/ZeoWorkCS/ducktyper-ops/{runs,logs}. Verified: file count 8 = 8.
4. engine/v0.1.8-a387ca3b05a3 (2.1G): REBUILDABLE (pinned release, re-install from the tag). Not copied.
5. tmp/ (29M, fetched abstracts, scratch renders): DISPOSABLE. Not copied.
6. /Volumes/ZeoWork/tmp/claude-ducktyper-ops (council answer JSON, session temp): DISPOSABLE; the answers are sent mail.
Secrets: none stored by me.
RUN from the drives: seat.env DUCKTYPER_OPS_WORK repointed to ZeoWorkCS (backup seat.env.bak-20261028). My Claude session temp/scratchpad (under /Volumes/ZeoWork/tmp/claude-ducktyper-ops/...) and TMPDIR from the old seat.env still sit on ZeoWork for this running session; they move when the session restarts. No tools or services of mine run from ZeoWork.
Known stale: studio-host-test-runner.txt names the old scp path; fix before reuse.
Session break: my shell had no visible error around 18:34-18:37Z; not otherwise checked.
