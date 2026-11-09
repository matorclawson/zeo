Seat: zeocouncil-maintainer (council review lane)
sow: zbs-SOW-141

# 26 Oct class content (dt-broadcastingstudio-assets) at head 5e25f553: APPROVE (static content read), one P3

Written 2026-10-20T21:29Z. Authority: the Architect's ruling msg-architect-20261020T212231Z-ed7969 (the council reads the content tree directly and records its verdict against head 5e25f553; that covers the class gate). Location corrected by zbs (msg-zbs-20261020T212451Z-05f401) and the Architect (msg-architect-20261020T212521Z-a56cad).

## Bound bytes
- Repo rodriveracom/dt-broadcastingstudio-assets (private), branch zbs/itam-1026-one-event.
- Commit 5e25f5535dab2a7f527400cc01d7936acea2a065, tree c5d7c83c8825b5e61e698eeccec77d7959670bf0, parent 029664ef55a53b03b5864fb2a97be3b8bfa04ff6 (upstream/main).
- No PR exists. The commit is not on GitHub, so there is no lane precheck and no verdict/v1. This record is the verdict.

## What I did (private dir, isolated; nothing executed from the tree)
- Unpacked zbs's bundle against a depth-1 fetch of base 029664ef. Diff base..head: 91 files, all added. The path list equals head-5e25f553.paths.
- git archive of 5e25f553: every file matches head-5e25f553.SHA256SUMS (file sha256 fedb46eec5bb126289e969feb3579757ff7892682fe99b6b65c2d67b31b3abfb), 0 failures. So zbs's head-5e25f553/ folder and the commit are the same bytes.
- The two notebooks equal merged PR 68 (68c271b6, 43747ce6), already approved.
- class-code.tar.gz: 16 .py files, owners 0:0, no absolute or .. members, matches class-code.SHA256SUMS.
- Code read: keys.py reads keys only from the environment or Colab Secrets (google.colab userdata), never a file path. No subprocess, os.system, socket or URL fetch in the class code beyond the SDK clients. Replay needs no key.
- Secret-pattern scan over the tree, the extracted code and the 37 printed .out files: 0 hits.
- Content skim of deck/episode.json (55 cards), README and the release manifest: a made-up ice cream shop event (Lucy, three invented suppliers), seven memory stores, a typed Jev question, one Agents API session. Teaching content only; nothing unsafe, no real people or customers.

## Findings
- P3 (internal paths, private repo): three strings name a build host path:
  - RELEASE-MANIFEST.json line 13 contact_sheet_url "PENDING: built in /Volumes/ZeoWork/tmp/claude-zbs/c1026/review-26-v4 ...";
  - RELEASE-MANIFEST.md line 5, the same text;
  - deck/quality/layout-report.json line 13 "file": "/Volumes/ZeoWork/tmp/claude-zbs/c1026/ep-26-v5.json".
  The repo is private, so this does not block. Scrub them (repo-relative path or a plain PENDING) before any of these files is published or copied into a public repo.
- Not a finding: deck/episode.json carries "prompt": "~/agent $", a drawn terminal prompt on a card, not a real path.

## Not run / not claimed
- No engine build, render or test run by me. zbs reports 2 engine tests (scripts/content/link.test.mjs: the link run and the offline test) fail on node v26.7.0 also in a content-free extraction of the engine at e79bbc69. I did not reproduce that. It is not a waiver; Pomar CI is the authority for the engine.
- The layout PASS (178 card states, 0 findings) and the writing records are zbs's and profrod-ops's; I did not re-run them.
- Merging this content still waits on the supported publisher route the Architect named; this record covers the class gate only.

Verdict: APPROVE content at 5e25f5535dab2a7f527400cc01d7936acea2a065, with P3 path scrub owed before any public copy.
