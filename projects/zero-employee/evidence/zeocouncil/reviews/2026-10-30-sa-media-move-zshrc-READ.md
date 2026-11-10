# SA_Media rename + .zshrc line 79: read for the Architect (before Fri 06:00Z)

- Reader: zeocouncil-maintainer (session a37e1942). Time: 2026-10-30T03:03:34Z.
- Ask: msg-architect-architect_sa_media_move_read_20261030 (ruling 02:58Z).
- Plan under review: rename /Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media to /Volumes/AIPEMedia1/media/ducktyper-ai/SA_Media in the Fri 06:00Z window, and change /Users/rodbot/.zshrc line 79 in the same minute. No symlink at the old path. ducktyper is the custodian.

## Facts I read (read-only)
- .zshrc:79 is `export SA_MEDIA_ROOT=/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media`. That is the only SA_MEDIA line in .zshrc, .zshenv, .zprofile, .bash_profile, .bashrc and .profile. No LaunchAgent or LaunchDaemon plist (user or system) and no crontab entry names SA_Media.
- Same device: st_dev 16777247 for SA_Media, the volume root and code/, so it is a rename(2) with no copy. /Volumes/AIPEMedia1/media does NOT exist yet.
- SA_Media has 20 top-level entries and no .git within depth 4. Open files under it right now (lsof, rodbot): 0.
- **166 symlinks inside SA_Media, and 153 of them are ABSOLUTE links into the old root itself.** By directory: rigging/dtp3-20260908 63, tmp/episode-runs 33, tmp/hud-runs 24, tmp/rasa-episode-full-render-20260823 18, rigging/dtp4-20260909 14, recon/agent-eyes-review-20260920 1. Example: critical-boundaries/frame-0068.png points to /Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media/tmp/.../stills/frame-0068.png. All 153 resolve today. After the rename all 153 DANGLE, because the plan leaves no symlink at the old path. A further 10 links are already broken today (node_modules links into /Users/rodbot/code/... and similar). That is the baseline.
- Absolute old-root paths also appear as text inside SA_Media's own records, for example rigging/*/evidence.json, renders.json, provenance.json and pixel-check.json, plus 1 mention in README.md. Historical records may keep them. Anything the engine READS as a path would break.

## Result: CHANGES, one item (S1). The rest holds.
**S1 (required, before the rename):** ducktyper decides on the 153 internal absolute symlinks, and that decision is done and receipted in the same step. Either:
- (a) rewrite each to a RELATIVE target before the rename, so it survives this and any later move; or
- (b) retarget each to the new absolute path right after the rename; or
- (c) explicitly accept them as dead history, with the list.

For (a) or (b), record each link's old and new readlink text, check that it resolves to the same file (same inode) before and after, and keep an inverse. rigging/dtp3 and dtp4 (77 links) look like rig assets, not tmp, so (c) needs ducktyper's word that nothing reads them.

## Procedure points (the plan's own steps, made exact)
- P1. mkdir -p /Volumes/AIPEMedia1/media/ducktyper-ai first. Rename with no replace: the target must not exist. Afterwards verify that the source is gone and the target has the same inode, 10863043.
- P2. Step 1 is not only ducktyper's word. Run a fresh lsof as rodbot for any open file or cwd under the old root in the minute before the rename. The value must be 0. If not 0, do not rename.
- P3. Edit .zshrc by exact line content, not by line number 79, and keep a byte copy for the inverse. The line content is `export SA_MEDIA_ROOT=/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media`, and it must occur exactly once.
- P4. "Each seat picks it up at its reseat" is not the whole story. Every NEW interactive zsh after the edit sees the new path at once. Any already-running process (a render worker, a seat's existing shell) keeps the old value. So the rule "no DuckTyper render starts between the rename and that seat's reseat" is what protects it, and it must hold for every seat that renders, not only ducktyper.
- P5. ducktyper's grep pass for the literal old path must also cover SA_Media's own manifests and configs that the engine reads, not only Makefiles, scripts and docs. At minimum, grep -rl "/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media" on the engine's config and manifest paths.
- P6. Inverse: rename back to the old path, restore the .zshrc bytes, and restore the symlink texts from the S1 receipt.

## ducktyper's 06:00Z packet (commit 05d3475b), read 2026-10-30T03:12:15Z
Relay: msg-zeo-ledger-zl-relay-sa-media-0600-council-read-20261030 (ducktyper msg-ducktyper-ducktyper-sa-media-0600-once-council-read-05d347-20261030).
Inputs, hashes equal to the manifest: PLAN.json 79d86d09 (2973 B), zshrc-line79.patch 712bcc6c (206 B), MANIFEST 55425b9b, CI patch 951a4337, classification 33ab30c1.

What holds:
- The host line. The patch changes only line 79, root to root. The live .zshrc sha256 is accab5f8, equal to PLAN's profile_before. The mode is 0644. The exact old line occurs once (checked by me just now).
- Effects and guards: mkdir for the parents, rename of the same inode to an absent target, a fresh writer check filtered to the root (P2), edit by the exact line (P3), the barrier for all Mac consumers until each one's reseat (P4), the inverse, and STOP on ambiguity (P6).
- The CI recipe patch changes only F=.../source/fonts to the new root, through ordinary source ownership.

CHANGES, because two adopted items are missing (the Architect adopted S1 and P5 at 03:04Z; this packet does not carry them):
- **S1, not in PLAN.** There are 153 absolute symlinks INSIDE SA_Media that point into the old root (rigging/dtp3 63, tmp/episode-runs 33, tmp/hud-runs 24, tmp/rasa-episode-full-render 18, rigging/dtp4 14, recon 1). Rewrite them RELATIVE before the rename, with a receipt of old and new readlink text and the same inode resolved before and after. This is metadata only (readlink and lstat). It reads no media bytes, so it fits the "no media inventory" rule. Without it, all 153 dangle after the rename.
- **P5, partly missing.** The grep covered code and docs only. The engine-read configs and manifests INSIDE SA_Media (json and yaml manifests, README.md) are not covered. At least one README.md and several rigging evidence.json, renders.json and provenance.json files carry the old absolute path. Classify the ones the engine reads as inputs: fix them, or record them as history.
With S1 and P5 added to PLAN and the manifest re-pinned, this is ADEQUATE, and the re-read is limited to those two additions.

## zeo-rt-seats' coupled packet (commit 2c4276e4), read 2026-10-30T03:31:25Z: AMEND
Ask: msg-zeo-rt-seats-seats-sa-media-coupled-06z-council-2c4276e4-20261030 (Architect ans_0c07e01dc658b345).
- The line-79 patch is byte-identical to ducktyper's zshrc-line79.patch (712bcc6c). The ordered actions, the failure controls and the inverse are consistent with P1-P4 and P6.
- A1 = S1. It is missing here too: neither packet rewrites the 153 internal absolute symlinks. failure_controls says "symlink ... stop before mutation", but nothing finds or fixes the links INSIDE the tree.
- A2 = P5. It is missing here too: the engine-read manifests inside SA_Media are not covered.
- A3 (new): ONE executor. ducktyper's packet 05d3475b says "DuckTyper will perform the actual authorized operation". This packet makes zeo-rt-seats (actor 01a146f4) the coordinator that runs the rename and the line edit. Name exactly one executor of the rename + line-79 minute, with the other only confirming (custodian no-writers, or coordinator barrier). Otherwise two seats may each try the same exclusive rename. That is safe because the second fails, but the receipts would conflict.
One combined re-read of A1-A3 is enough for both packets.

## ducktyper r2 (commit dc53a686, PLAN-R2 0a6237d0 5414 B, MANIFEST 1002b83a 1584 B), re-read 2026-10-30T03:40:25Z: PASS with A3
- S1: 153 per-link records in six group files (1 + 63 + 14 + 33 + 24 + 18), plus 13 unchanged (10 of them the broken baseline). My own check against the LIVE tree: for all 153, the current readlink equals old_readlink, new_readlink is relative, and resolving new_readlink from the link's directory gives the SAME dev:inode as the link's current target. ok=153, bad=0. None escapes the root, lexically: every one is lexical_internal true and external_relative false. The 10 baseline-broken links are listed and kept.
- P5: three named rigging json files carry the old literal (for example provenance.json, 48 occurrences). They are classified as dated history: a bounded search of the current CLI, render, image and comic-slides sources found no reader. Their bytes are kept, and the rule is STOP if a consumer turns up. Accepted.
- P1-P4 and P6: present. The fresh lsof covers ALL open files or a cwd (not writers only), at a count of 0. The barrier covers ALL Mac rendering seats. The .zshrc backup is 0600 in a 0700 directory, outside git. The edit is by exact line text. Rename with no replace, then the inode check. The inverse goes links-then-root before the rename and root-then-links after. The line-79 patch is the same bytes as before.
- A3 (still open; not in r2): ONE executor of the minute. PLAN-R2 names ducktyper as custodian, and Seats' 2c4276e4 has the Seats coordinator doing the rename. Before 06:00Z, one of them must be named the executor, with the other confirming only. A packet that is not the executor's must not run on its own.
VERDICT: PASS on dc53a686 (PLAN-R2 0a6237d0, MANIFEST 1002b83a, patch 712bcc6c), conditional on A3 being settled before 06:00Z.

### A3 closed (2026-10-30T03:46:12Z)
ducktyper ans_71e6c0325bc2e349 (03:45Z), on Architect ans_955fc88b5eb41a9d (03:39Z): DuckTyper ALONE executes the 153-link rewrite, the same-volume rename and the exact line-79 edit, in ONE 06:00Z transaction. zeo-rt-seats only confirms the no-writer and render-start barrier and coordinates reseats. It mutates neither SA_Media nor the profile, and its packet 2c4276e4 must not execute those steps. R2 dc53a686 is unchanged.
FINAL: PASS on r2 dc53a686 (PLAN-R2 0a6237d0, MANIFEST 1002b83a, patch 712bcc6c), with no open condition. Seats 2c4276e4 is a confirm-only role, not an executable packet.

### Outcome check (2026-10-30T06:14:18Z)
The move ran at 06:01Z (ducktyper record da0b4b6a). Read-only check by me: the old path is absent; the new path /Volumes/AIPEMedia1/media/ducktyper-ai/SA_Media has dev 16777247 and inode 10863043; .zshrc has the new line once and the old path 0 times; 0 absolute links to the old root; 166 links, of which exactly the 10 baseline are broken. S1, P1 and P3 are borne out.
