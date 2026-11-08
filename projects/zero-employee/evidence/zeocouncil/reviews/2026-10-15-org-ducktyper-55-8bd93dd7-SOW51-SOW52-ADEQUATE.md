sow: ducktyper cast-lateral-motion SOW-51 (routed by zeo-ledger, msg-zeo-ledger-20261015T204030Z-acee17). Council RECORDS review of rodriveracom/org-ducktyper-ai#55.
HEAD NOTE: the ask named cc40975f, but the live head MOVED to 8bd93dd768e19e251489add7b074aa6da0b56de9 during my review (one commit, parent cc40975f). My live-head gate aborted the first send. I reviewed BOTH: the asked delta 67b061b8..cc40975f, and the extra commit cc40975f..8bd93dd7. This verdict is at 8bd93dd7, live head verified before sending. Checked by me with git archive and node; nothing executed.
Verdict: ADEQUATE (records) at 8bd93dd7. 0 findings. Both of my 67b061b8 P3s are CLOSED.
(1) 67b061b8..cc40975f (4 commits, 48 files, +5603/−2):
- 46 files ADDED under projects/ducktyper/{evidence,sow}/. 2 intake records modified, each OPEN → PROMOTED with promoted_to naming the new SOW (SOW-51; dt-cli-adoption SOW-01).
- Every delta evidence directory's artifact-manifest.json verifies:
  - follow-outro-active-checkpoint 9/9, follow-outro-render-proof 9/9, follow-outro-qualified 9/9;
  - council-records-followups 3/3, dt-kit-adoption-design 4/4, consumer-ideas-20261017 3/3;
  - carousel-page-sources-design 2/2, a NEW manifest (my P3-2 CLOSED).
- The source binding is checked against GitHub: source-commit.json names d7a4dd72 / tree 46b84092 / parent 6d64a247. All 10 recorded blob ids equal ducktyper#323's head tree, and the pre-push receipt is 9034f089….
- P3-1 CLOSED: ci-exact-subcommand-refusal.json probes the exact `zeo ci server request --help` (exit 1, usage-only), labelled "Does not prove daemon liveness or ownership".
- The consumer note 2026-10-17 is verbatim, with its byte count and sha256, labelled abstract-only and unverified, with no claims adopted. My INFO-1 still applies.
- The dt adoption SOW is DESIGN-only, after ZEOCORE-SOW-34.
(2) cc40975f..8bd93dd7 (1 commit, 6 files, +283/−1): SOW-52 "harden canonical authoring inputs", promoted from its intake (OPEN → PROMOTED).
- Its four invariants are EXACTLY my four #322 P3s: dedupe amendments already included whole, code-unit ordering instead of localeCompare, refuse a declared cast member with no canon files, and validate cast ids before path joins.
- It keeps omitted-speaker party amendments, partial canon and frozen replay.
- evidence/canon-hardening-20261015 manifest 3/3 OK. Both baseline/ copies are byte-identical to the #322 head 6d64a247 blobs, as stated. Status PROGRESS, with no source yet.
- Secrets scan of both deltas: 0 hits.
Not checked by me: the 245 historical dirty files and 16 archive blobs revalidation (I verified the records' manifests, not the original Mini or ENG trees), tar.gz contents beyond their hashes, and the visual quality of the drawn PNGs.
Not covered: source (#323 SOURCE APPROVE is separate, ans_8229343b; SOW-52's future source PR needs its own review), story, visual, CI, release or publication.
