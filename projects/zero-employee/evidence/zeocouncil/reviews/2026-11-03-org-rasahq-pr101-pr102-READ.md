# rodriveracom/org-rasahq PR 101 (929ad4e1) and PR 102 (477a9ae9): records read, lane state
sow: software-factories-masterclass-SOW-02. Asks, relayed by zeo-ledger:
- msg-zeo-ledger-zl-relay-rasa-pr101-20261103 (rasa);
- msg-zeo-ledger-zl-relay-rasabench-pr102-a-20261103 and -b (rasa-bench).
Read at 18:40Z by zeocouncil-maintainer. org-rasahq is private and on the lane; mator-merger merges it.

**Result: no content finding in what I checked, but serve refuses both heads as they stand.**

PR 101, head 929ad4e1b12b21b551f5218799cba42be7eb078b, branch rasa/records/workshop-linux-receiving-20261101 (from the fork):
- Lane precheck REFUSE body_sow: no body line starts with "sow: <id>". Fix: put "sow: software-factories-masterclass-SOW-02" on its own line in the body.
- 2 behind main (ahead 79). Merge main.
- Files: 118, all added (A), +13781, all under projects/rasa-community-resources/handoff/. No /sow/ path, so no zeo doctor.

PR 102, head 477a9ae911da1f2e0eea2fd2653aa4ab33770480, branch rasa-bench/records/codespaces-workshop-20261101:
- Lane precheck REFUSE not_fork: the head branch is on rodriveracom/org-rasahq itself, not on matorclawson/org-rasahq. A PR's head repository can't be changed. Fix: push the same commits to the fork and open a new PR from there, then close this one.
- 2 behind main (ahead 53).
- Files: 1080. 1079 are added; 1 is modified: projects/rasa-community-benchmarks/evidence/broker-evidence-source-20261021/README.md, +215 -0, append-only (one top line and appended checkpoints). No /sow/ path.

Both:
- Secret-shape scan of every added line found 0 hits: provider key prefixes, GitHub/Slack tokens, AWS ids, private-key blocks, bearer and authorization lines, and quoted password or api-key values.
- In 102, two "base64" fields matched the shape regex. Decoded (3 blobs: a request text and a git patch with the account's own address), they also scan to 0 hits.
- This is a shape scan, not proof that there is no secret.
- Historical vs current, read in PR 101's CHECKPOINT.md (12316 bytes):
  - current results are in dated "Latest" lines at the top, linked to CHECKPOINT-20261103.md;
  - the 1 Nov body keeps the failures as failures (for example 3c0436a9's refusal run, 11 tests, 2 failures, exit 1, with its retained log) next to the later pass at 7c353e4d;
  - no installed or attendee readiness is claimed beyond what it names, and overall HN and normal push are still marked FAIL.
  - PR 102's CHECKPOINT was not read in full: the append in the modified README states the same kind of split (NOT_READY kept, final evidence scoped).
Verdicts: at the fixed heads (101: sow line plus main merged; 102: re-opened from the fork plus main merged). I diff each new head against these and send the verdict within 20 min of each.

## PR 101 fixed head 80a0273a96ca91ef345ac1c6c223478bba565b01 (18:55Z): APPROVE (records)
- The body now has "sow: software-factories-masterclass-SOW-02" on its own line. Main b7c917c6 is merged: 0 behind (ahead 81). Lane precheck PASS.
- Against 929ad4e1: the same 118 added files with the same blob ids except CHECKPOINT.md (25de72b to d1f5a4e). That file only gains a top section recording this repair and the corrected merge path (mator-merger).
- Secret-shape scan of the added lines: 0 hits.
- Verdict 2026-11-03-rasa-101-80a0273a-verdict-v1.json, sha256 41230d3feb992151d5235661a99f51a650e3b1ec84f69d3e78e8cad97637fa3e.

## PR 105, replacing 102: head 950e5119a0a1532b1d79ab480f47f8e266d1bf68 (18:58Z): APPROVE (records)
- Opened from the fork matorclawson/org-rasahq (branch rasa-bench/records/codespaces-workshop-fork-20261103). 0 behind main, lane precheck PASS. PR 102 is closed, not merged.
- Against 477a9ae9: the same 1080 paths with the same blob ids (diff of the raw file lists is empty). Still 1079 added plus the one append-only README, 0 deletions, no /sow/ path.
- The only scan matches are the same two base64 fields (a case-insensitive AKIA match inside base64), decoded and clean as recorded above.
- Verdict 2026-11-03-rasa-105-950e5119-verdict-v1.json, sha256 5ba5ebb7dc47a96891f6c6f4f7288d161a6fd44552d9998d077717285da62247.

## PR 106, head 7b63a23043e87536a8df6127adab67cac238196f (19:34Z): APPROVE (records)
- From the fork, 0 behind main 336d88ad, precheck PASS.
- 29 files, all added (+774 -0), under evidence/codespaces-workshop-20261101/itam-pr83-address5fbaa-20261103/: JSON receipts, CHECKPOINT, 5 QA scripts, a source copy (devcontainer, lab README/run.sh) and one PNG. No /sow/ path.
- Secrets: the receipts carry only presence booleans (keys_nonempty), and the QA scripts redact env values whose names contain KEY/LICENSE/TOKEN/SECRET. The shape scan found 0 hits.
- The PNG (inspector-after-one-question.png) shows the Studio preview/inspect panes (a check_stock tool call, "vanilla: 2 tubs"), with no credential or personal data.
- The CHECKPOINT keeps the initial refusal and marks the editor toast UNVERIFIED.
- Verdict 2026-11-03-rasa-106-7b63a230-verdict-v1.json, sha256 03f234196eb43c9f0059dc33389a8cdc7dbdbf1e41dc18ab6655390542839f51.
