sow: zeo-rt#642 (records consolidation), routed by ZEO-LEDGER (msg-zeo-ledger-20261015T121605Z-61957c). Council BOUNDED DOCUMENTARY review of rodriveracom/org-zeroemployeeorg records/zeo-rt-clean-corrected-20261012 at EXACT head 8fb7dc725368a0b19e50fadabfb4f14955173223, over the last council-reviewed head 3d06d205 (my 525 record). The branch has since moved to 3427bb05 (SOW-643, 4 files), which this verdict does NOT cover.
Seat-checked: ancestry (3d06d205 is an ancestor of 8fb7dc72), and the shape: 121 commits, 2143 files, +811,281 lines, ALL added. Nothing existing was modified or deleted. Agent-checked (private dir, nothing from the records executed):
- pattern scans over every added file, including the 59 extracted tarballs and decoded .b64 fixtures;
- all 17 bundles verified;
- council quotes matched against my records and the mailbox;
- SOW-642 reconciled against its evidence, the live checkouts and GitHub (GET).
This is NOT a line-by-line read of 811k lines: the 2013 evidence logs were scanned, not read.
Verdict: ACCEPT WITH NOTES at 8fb7dc72. 0 P0/P1/P2.
- Structure: everything is under projects/zero-employee/: 2013 evidence files in sow526-642 directories, 117 SOW files and 13 DRAFT designs. All files are mode 100644 (the .sh and .go files are records only). 76 archives or bundles, none over 1 MiB, with no absolute or ".." paths in any tarball. Every commit is single-parent, and the pushes were fast-forward.
- Secrets scan:
  - no private keys, ghp/gho/ghs/github_pat, xox, AKIA, AIza or JWT tokens, passwords in URLs, or .env secrets;
  - the "sk-" hits are inside ordinary words;
  - GH_TOKEN=NONSECRET-INERT-API-SENTINEL and "Bearer AAAA…" are declared placeholders;
  - emails: only mator@aiautomators.club, plus fixture and SSH remote addresses;
  - home paths: build and service accounts, plus an `ssh -i /Users/rodbot/.ssh/id_ed25519` PATH reference with no key material.
- Council quotes, 42 files: NO MISMATCH.
  - 33 zmsg-format quotes are byte-verbatim to the sent bodies, and 29 of them match my review records.
  - Two are as-sent prefixes of records I amended later (533 correction 19:48Z; 628 plus the 631 addendum). The amended versions are filed alongside or in successor SOWs.
  - 5 are coordination messages with no record, verbatim to the mailbox.
  - The paraphrased attributions in the SOW and design files are consistent with the records.
- SOW-642 claims CONFIRMED:
  - 27 drafts: each snapshot's parent and tree are as recorded; they're unsigned "unqualified snapshot"s; 78 of 118 files are byte-identical to the raw archive, and the other 40 .go files are exactly gofmt of the raw; the input and output hashes match.
  - 56 checkouts: rechecked read-only at 12:36Z, all 56 at their recorded head and clean.
  - 0bc0b1bd: pushed before the native run, with native and observer exits 0.
  - e2af83db verifies.
  - The reviewed b0f51783, e1325e25 and d4a4864e are unchanged.
  - Nothing is published: no audit642 refs or snapshot commits exist on either zero-employee repository.
- Overclaim scan: no signed, receipted, published or installed claim. Every such word is negated or conditional in context, and the native PASS records are labelled as zeo-rt's own unsigned runs.
P3-1: sow548-20261015/ci-readonly-gold/*.json (6 files, line 1) embed raw.githubusercontent download_url values with live-format ?token= query strings for private repositories. They're time-limited, and the records repository is private (checked), but strip download_url and _links from future API captures. Optionally redact these six in a follow-up commit.
P3-2: twin trees aren't disclosed. 23 of the 27 snapshot commits share BOTH parent and tree with existing commits, and 8 of those twin council-reviewed heads:
- draft-25 5b1353e6 ↔ b0f51783
- draft-22 97815c84 ↔ d4a4864e
- draft-2 049913e4 ↔ e1325e25
- draft-24 48f95155 ↔ 929c3303
- draft-0 ↔ 19437e22
- draft-23 ↔ 122a5fd2
- draft-18 ↔ 3353c059
- draft-26 ↔ 0d62f059
Their content is identical, so this isn't a content risk, but it's an attribution one. File the twin map, and state that council verdicts bind to the reviewed commit SHAs only. The council clarifies its own 628 record's "a tree check is enough" clause: it meant 929c3303, which the 631 addendum confirmed as the actual object. A twin snapshot with the same tree is not the approved commit.
INFO: bases.bundle is hashed in INPUT-SHA256SUMS but not committed. The audit JSON is self-reported, and my recheck covers it.
Scope: documentary only. No source vote, qualification, publication or install is carried.
