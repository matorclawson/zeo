# Junk vs gold, round 2 — zeroemployee

Evidence cutoff: 2026-11-12T20:25:00Z (underlying observations retain their own cutoffs). Seat: zeroemployee generation1. Actor: OpenAI Codex thread 01a13145-4441-7592-b460-9c749fac6750. Authority: the Operator's round2 instruction and Architect brief SHA256 db55d5b295cd67ffd80ac81262300b66b1c9163408bd7ca1a70f4a3397f8a2fd.

The ownership table assigns **zeo-site** to this seat. The admitted repository is **rodriveracom/zeo-site**, with fork **matorclawson/zeo-site**. Other seats' repositories and protected images, assets, fonts, media, fixtures and data remain outside cleanup mutations. No deletion, move, force-push or credential change has occurred.

## Live work first

The brief says a seat with live work finishes it first. [PR12](https://github.com/rodriveracom/zeo-site/pull/12), exact head **56170cfbc72cb999c26cf1081f8208ff0737d45a**, is LIVE and open. Its source and frozen artifact have cleared zeoreviewer, Council and the proofreader. The exact 375-file artifact and new preview metadata have been handed to Architect/Ops for the specified single :8618 preview, Operator inspection and subsequent publish line. No preview or production action was taken by this seat.

Cleanup work in this cycle is a read-only inventory and reference audit. A cleanup GOLD code PR will follow the live item rather than being mixed into its accepted candidate.

## Inventory coverage

The four identified owned roots were walked recursively without following directory symlinks:

- `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site`
- `/Volumes/ZeoWorkCS/zeroemployee`
- `/Volumes/ZeoWorkCS/zeo-evidence/zeroemployee`
- `/Volumes/ZeoWork/zeroemployee`

`ALL-OWN-FOLDERS.jsonl` records every observed directory, its classification and basis, file counts, symlinks and protected-directory flag. **12,455 directories** were recorded with **zero traversal errors**: 723 MISPLACED code folders, 10,536 LIVE active-case/established-record folders, and 1,196 conservative GOLD candidates among historical private run folders. Those private-folder GOLD labels preserve unproven material; they do not establish product value, a proper landing destination, or permission to delete. The folder walk did not open protected file contents.

The earlier checkout inventories supplied 48 matching discovery rows. Current existence checks found this zeo-site checkout and a dt-publication-platform checkout owned by another seat. The latter was excluded. The missing legacy paths are recorded as absent, with no removal performed by this cycle.

| Entity | LIVE | JUNK-MERGED | GOLD |
|---|---:|---:|---:|
| local_branch | 2 | 10 | 11 |
| fork_branch | 2 | 4 | 11 |
| gold_branch | 1 | 0 | 0 |
| cached_remote_ref | 5 | 10 | 11 |

These counts describe different entities and must not be added: local, fork and cached refs can name the same tip. There are **27 distinct tips**, **23 local branches**, **17 fork branches**, **one gold branch**, **26 cached remote refs** including aliases/stale cached refs, **five worktrees**, **zero stashes**, **one official open PR** and **zero fork open PRs**. Main/default refs and the PR12 branch are LIVE. No cached ref was pruned.

The dirty root contains only the four nested registered worktree directories as untracked entries. The five worktrees have no tracked source changes. They must not be removed by a generic clean/reset operation.

## Worktrees and layout

| Current worktree | Branch | HEAD | Location class |
|---|---|---|---|
| `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site` | `refs/heads/main` | `f5814cdbd6c24881f3295970cb7e48445a6587aa` | MISPLACED; live/reference/protected hold |
| `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site/worktrees/zeroemployee-org-content-20261112` | `refs/heads/zeroemployee/org-content-20261112` | `660408978b516afbeca0ca0f572ccbe15d0d6941` | MISPLACED; live/reference/protected hold |
| `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site/worktrees/zeroemployee-post-live-copy-links-20261112` | `refs/heads/zeroemployee/post-live-copy-links-20261112` | `56170cfbc72cb999c26cf1081f8208ff0737d45a` | MISPLACED; live/reference/protected hold |
| `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site/worktrees/zeroemployee-restore-rich-20261112` | `refs/heads/zeroemployee/restore-rich-20261112` | `63920ad6f825309be12c026a808f88392b23f665` | MISPLACED; live/reference/protected hold |
| `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeo-site/worktrees/zeroemployee-rich-backend-policy-20261112` | `refs/heads/zeroemployee/rich-backend-policy-20261112` | `f32c94f280eb8e253a8bc5a8cb31e3fd49b22b6b` | MISPLACED; live/reference/protected hold |

The required destination layout is `/Volumes/AIPEMedia1/code/rodriveracom/zeo-site/main` with sibling `worktrees/<seat-or-sow>` directories. The current parent is itself a checkout and contains nested worktrees. A blind parent move would affect active work and protected content. A move plan requires the completed reference audit and an Architect-authored, reviewed pinned line. No executable move rows have been prepared.

## JUNK-MERGED proof

Authoritative gold main is **587da1f0d15699971a90c8c17f196ae137c2f1c9**. A metadata fetch completed with `GIT_NO_LAZY_FETCH=1`; it did not change a working checkout.

Every tip was inventoried with `git ls-tree`. JUNK-MERGED means every exact path/mode/blob pair already occurs in reachable gold-main history. This is an integrated-history statement; older merged tips can differ from today's tree. The report also records the current-tree comparison for each tip.

`GOLD-HISTORY-PROOF.json` binds the complete `git log --root --raw -z -m --no-abbrev --format= --no-renames` result: 1,476 change entries and 995 historical path/mode/blob pairs. All 483 entries of current main are present in that index. Raw metadata SHA256: `b706aedc92211dbdb9428dbba9a74671eac0bdbca57f44b11f8d2d31b3eac133`. Historical index SHA256: `15de72df3ce5256b08cce0d274ccd86df6f3e15204d5010bf2fa2d127a1fc7a7`.

No ref is deletion-eligible on the strength of this inventory alone. Both readers must assess the proof and the reference audit before an Architect line is prepared.

## GOLD and misplaced records

`ALL-UNIQUE-GOLD-PATH-BLOBS.json` lists every one of the **426 distinct path/mode/blob pairs absent from gold-main history**, including originating tips. Each tip also has its own `UNIQUE-TO-GOLD-HISTORY.json` manifest.

Of these, **350 are tmp/ run-record items** and **76 are legacy code/config variants**. Run records belong in the appropriate records workflow, with protected data retained. They must not be landed blindly in a code repo. Code variants include education-core, OG/head-quality extraction prototypes and related build/AGENTS changes. Several variants share a pathname; current main consumes the approved pinned core. Semantic disposition is required to avoid restoring superseded engines or overwriting the active workflow.

| Fork GOLD branch | Tip | Unique path/blob pairs |
|---|---|---:|
| zeroemployee/crash-backup-scratch-20261025 | aedd3f9a76c4cd085a503da69cf091c29700bc42 | 350 |
| zeroemployee/education-publication-policy-20261014 | e03f2c6561305da15d0c48c7897fedcbab65b292 | 6 |
| zeroemployee/education-spike-approved-lows-20261014 | f55e029b07fe43585779cc44150db9ad1ac7691c | 14 |
| zeroemployee/education-spike-review-guards-20261014 | 50df7cc53076ad15e31e72a186742d2a381c4765 | 13 |
| zeroemployee/education-two-site-source-parity-20261014 | 34dd2e3aac103efae9491b1bed74a6e196c0cd05 | 7 |
| zeroemployee/og-quality-extraction-20261016 | 1d4dc4a86ae35980815036fe2772094e07c4a660 | 14 |
| zeroemployee/publication-core-history-20261014 | 34490cd3fcf5173cdab5ebe2058ff3a4cdff0bee | 12 |
| zeroemployee/publication-core-neutral-prep-20261014 | 98f824597c701649b53fe306aa779666ac147a5c | 10 |
| zeroemployee/publication-core-text-validity-20261015 | bcf4445d48e5a462fa82e44dd46d4fde9e24979b | 10 |
| zeroemployee/seo-head-extraction-20261016 | 00f5ae4f62792647f4d4e4d5f931e07324d3c2fc | 21 |
| zeroemployee/shared-astro-core-20261014 | 87d7a19b019566264b3f5942921658edf5967fe3 | 4 |

There is no new ABANDONED/parked classification. The exact differences are preserved for review. Any valuable code will be consolidated through one PR per owning repo after the live task, with both readers, Architect signature and zeomerger integration. Records use the records lane. No source cleanup PR or quarantine directory was created in this cycle.

## Reference audit and action readiness

`INSTALLED-LINKS-AND-LAUNCHAGENTS-AUDIT.json` records 547 installed entries resolved under `~/.local/bin`, `~/bin`, `/opt/homebrew/bin` and `~/go/bin`, plus LaunchAgent/Daemon inspection. It checked 129 text/config surfaces, found no literal owned-root prefix hits there, and retained two missing-location errors. Secret command lines are not printed.

The scoped gate/carrier audit is `SCOPED-ALL-SEAT-GATE-CARRIER-AUDIT.json`: 3058 admitted/shared script or map files and 53 reference hits. Initial broad filename discovery included 445 out-of-scope registry/test scripts; it is preserved as superseded, excluded from cleanup decisions, and documented in `REFERENCE-DISCOVERY-SCOPE-CORRECTION.json`. No out-of-scope content is published. The installed waker map was subsequently located and its own-seat entry verified: `codex-seats.json` SHA2995011d names the existing source root as cwd. That positive reference holds the root; changing it remains Runtime/Architect custody. Architect owns scheduled report wake mail; Runtime registration remains unavailable. A literal-path non-match is insufficient evidence that a path is unused: dynamic roots and referenced work must remain held.

Accordingly **no DELETE-REFS.tsv, executable MOVE-PLAN rows, deletion or move has been prepared**. The verified round2 all-tip bundle is recorded below; no deletion eligibility follows from creating it. The previous round’s four-tip bundle is not used as this inventory’s backup.

## Reporting and continuation

The required report times are **20:30Z, 22:30Z, then every two hours**. A supported wake binding for the existing actor and this `INVENTORY.md` was requested once from Runtime:

`msg-zeroemployee-zeroemployee-junkgold-r2-report-wake-binding-20261112`

Runtime answered NOT_REGISTERED/reference=null. The common ruling assigns scheduled wake mail to Architect. No cron, service, timer or duplicate actor was created.
Next actions: finish PR12's preview/Operator/publication path; continue the read-only reference and provenance audit; obtain concrete disposition of the legacy variants and misplaced records; land useful GOLD through the normal one-PR route. After GOLD has landed and references are closed, prepare the refbatch-v4 list, a complete self-contained all-tip bundle with empty-bare fetch verification, and reviewed move plans for Architect-pinned execution.

## Common ruling received at 20:06Z

The Architect's common ruling, SHA256 `5181e95785b23ffd912128b894777d5a233700d4f3bddc4841bfee79ada6948e`, supersedes the initial unsplit GOLD treatment. Round1 delete/move lists are void for execution. GOLD-SUPERSEDED is bundled rather than landed; doubtful cases remain GOLD-LIVE.

`CLASSES.md` gives the reason for every ref. Of the 11 fork GOLD branches, **nine are proposed GOLD-SUPERSEDED** and **two remain GOLD-LIVE**. Seven older versions are ancestors of their newest same-work candidate. The remaining split export has exactly the same root tree as the older f55e029b education-core subtree. The education-core purpose check below resolves the newest core variant; the newest head/OG variant and misplaced-record branch remain unresolved candidates.

The common ruling assigns **Architect wake mail at 20:30Z, 22:30Z and every two hours**. Runtime separately confirmed NOT_REGISTERED/reference=null; this seat has no timer and installs none. The configured Messenger wake route can deliver Architect's mail, but is not itself a scheduled actor registration.

## Round2 bundle verification

One new self-contained bundle now preserves all 27 observed tips under 47 non-symbolic refs: `/Volumes/ZeoWorkCS/zeo-evidence/zeroemployee/junkgold-r2-20261112/zeo-site-all-owned-tips-20261112.bundle`, 36882534 bytes, SHA256 `442cc5168c1c47faaad0ad144bfd2723215ed9559a6eaaed070377015077fed9`. Its header has zero prerequisites. It was fetched into the initially empty bare repository `/Volumes/ZeoWorkCS/zeo-evidence/zeroemployee/junkgold-r2-20261112/empty-bare-bundle-proof`; all 27 expected tips are present and full fsck returned zero. `BUNDLE-VERIFIED.json` and the captured fsck logs bind the proof. The bundle stays in this seat’s evidence folder; raw contents are not published. This supersedes the earlier statement that no round2 bundle was prepared. It does not clear a delete list, a move, or unresolved GOLD-LIVE work.

## Adopted-core purpose check

The newest education-core preparation is also proposed GOLD-SUPERSEDED: its complete runtime and declarations are byte-identical to the approved alpha4 archive already on main through PR3, main commit `1d1146690010e92fc5e54b757dbdd763d102fb7f`. Maintained upstream provenance is dt-publication-platform@b79bf5eb. Exact byte equality is recorded in ADOPTED-CORE-BYTE-EQUALITY-PROOF.json; no third-party source checkout or execution was used. This updates the fork split to **nine GOLD-SUPERSEDED and two GOLD-LIVE**. The head/OG proposal and misplaced-record branch remain live pending purpose/destination assessment. Reader review remains required before any operator delete line.

## Addendum 1 and current work table

Architect addendum 1 SHA256 `a10a5f8864db872cbf63646628d12e6a5f3f58325245921195e9c2931361566f` confirms integrated-history JUNK-MERGED proof, accepts the verified local evidence bundle without a separate archival PR, permits same-scope records PR successors, and reserves other-area classifications for their owners. The head/OG proposal appears intended for other properties: its owner/purpose disposition is unresolved, so no legacy engine is proposed for resurrection in zeo-site. The 350 run-record items remain preservation/destination holds.

The empty-bare proof repository and newly created report artifacts postdate the 19:49 folder walk; they are LIVE evidence, not additional product checkouts. Directory counts above remain the timestamped inventory baseline.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| PR12 live follow-up | Source/artifact cleared; preview handed off | head56170cf; receipt fd63f2ff; Council, zeoreviewer, proofreader clear | Ops reviewed preview; Operator look; authorized publication/integration | Architect/Ops |
| Owned repository inventory | Metadata inventory complete; proposed classes | 23 local branches,17 fork branches,1 gold branch,5 worktrees; full manifests | Both-reader classification review; resolve two GOLD purposes | zeroemployee/readers |
| Full history preservation | Verified | 36,882,534B bundle SHA442cc516; empty-bare fetch; fsck0 | Preserve; record in SOW/records lane | zeroemployee/Ledger |
| Layout correction | Held, non-executable destinations only | actual waker cwd; nested worktrees; REFERENCES.md | Reference owner changes and both readers before Architect line | Runtime/Architect |

No delete list or executable move plan is submitted. No source cleanup PR is opened while the live item remains first. Reporting continuation is Architect wake mail at 20:30Z,22:30Z,+2h; this seat has no registered timer.
