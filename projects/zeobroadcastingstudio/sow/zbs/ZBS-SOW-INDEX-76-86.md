---
sow: zbs
genre: sow-index
project: zeobroadcastingstudio
created: 2026-10-02
updated: 2026-10-02
retrospective: true
implemented: "2026-10-01T02:51Z – 2026-10-02T17:41Z (first commit of #69 to the merge of #87)"
documented: 2026-10-02
title: "Index of the retrospective records ZBS-SOW-76 to ZBS-SOW-86"
authority: "council ruling #735 comment 5958383562, item 2; #735 comment 5959891794"
records_branch: records/zbs
sow_path: projects/zeobroadcastingstudio/sow/zbs/
evidence_root: projects/zeobroadcastingstudio/evidence/zbs/
last_head_sow_repo: 32d3171f
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Retrospective** · All times UTC

# ZBS-SOW-76 to 86: index of retrospective records

The council ruled that these eleven numbers stay individually addressable ([#735 comment 5958383562](https://github.com/rodriveracom/org-zeroemployeeorg/issues/735#issuecomment-5958383562), item 2).

- **Every record below is retrospective.** The work was implemented and merged on 2026-10-01 and 10-02, and the evidence folders were committed at the time. The SOW texts were **documented on 2026-10-02**, after the fact.
- **Where the facts come from:** the evidence folders, the PRs, their R-41 comments, and the live checkout's reflog for deploy times.
- **Missing figures** are marked "not recorded".

Deploy timeline of the live studio (UTC), before this range: `92a9c3e` (2026-10-01 02:12, SOW-75).

| SOW | Title | Implemented (merge, UTC) | PRs → merge commits | Evidence | Deployment | Remaining defects |
|---|---|---|---|---|---|---|
| [76](ZBS-SOW-76-itam-mcp-node-kinds.md) | ITAM Ch. 6 class, MCP Part 1, node kinds | 10-01 11:13, 12:12, 12:50 | #69 `685e795`, #70 `cb8b33c`, #71 `dbc6d59` | [ZBS-SOW-76/](../../evidence/zbs/ZBS-SOW-76/) | `685e795` 10-01 11:21; `cb8b33c` 12:14; `dbc6d59` 14:36 | Class sheet approval not recorded; notebooks not run on Colab; MCP Parts 2–4 not built |
| [77](ZBS-SOW-77-class-post-production.md) | Class post: study notes, chalkboard thumbnail, unlisted upload | 10-01 16:55; 23:27 | #73 `b7539f5`, #77 `686821c` | [ZBS-SOW-77/](../../evidence/zbs/ZBS-SOW-77/) | #73 in `082ef49` 10-01 22:37 (thumbnail broke); #77 in `c3d7fe0` 10-02 00:08 | Upload never run against YouTube (no OAuth on the studio); no #77 evidence in the folder |
| [78](ZBS-SOW-78-node-kinds-everywhere.md) | Node kinds in every episode | 10-01 16:56 | #74 `825c7cc` | [ZBS-SOW-78/](../../evidence/zbs/ZBS-SOW-78/) | `082ef49` 10-01 22:37 | Only the last reveal step of each diagram inspected |
| [79](ZBS-SOW-79-diagram-primitive.md) | Diagram primitive in ducktyper-visuals | dtv#14 not merged (written 10-01 16:56–17:55); dtv#13 merged 10-01 16:37 | dtv#14 head `df2dd65` (OPEN); dtv#13 `061b45a` | [ZBS-SOW-79/](../../evidence/zbs/ZBS-SOW-79/) | Vendored by the studio; `df2dd65` live since `082ef49` | **Unmerged dependency exception `df2dd65`** (ruling 3); review requested 10-02 18:09 |
| [80](ZBS-SOW-80-diagrams-via-library.md) | Studio diagram cards via the shared library | 10-01 17:31 | #75 `545db92` (vendors `4c8b689`) | [ZBS-SOW-80/](../../evidence/zbs/ZBS-SOW-80/) | Never deployed alone; superseded by #76 in `082ef49` | Merged before its library dependency |
| [81](ZBS-SOW-81-chalk-phone-diagrams.md) | Chalkboard and phone-legible diagrams | 10-01 21:01 | #76 `082ef49` (vendors `df2dd65`) | [ZBS-SOW-81/](../../evidence/zbs/ZBS-SOW-81/) | `082ef49` 10-01 22:37 | Rests on `df2dd65`; phone legibility judged at 390 px in a browser only |
| [82](ZBS-SOW-82-concepts-03-youtube.md) | Agent Concepts 3 revised for YouTube | 10-01 23:28 | #78 `6a6f185` | [ZBS-SOW-82/](../../evidence/zbs/ZBS-SOW-82/) | `c3d7fe0` 10-02 00:08; recorded and published 10-02 | **Published missing its first three words**; corrected render under the operator's review, not uploaded; self-review only |
| [83](ZBS-SOW-83-standard-ctas.md) | Standard calls to action; thumbnails by visibility | 10-01 23:50 | #79 `c3d7fe0` | [ZBS-SOW-83/](../../evidence/zbs/ZBS-SOW-83/) | `c3d7fe0` 10-02 00:08 | A reasoned standard, not measured; end screens set by hand |
| [84](ZBS-SOW-84-prompter-every-press.md) | New prompter text at every press; Ecamm timing | 10-02 02:26; 02:55 | #80 `ae4bbfa`, #81 `4ce6d4b` | [ZBS-SOW-84/](../../evidence/zbs/ZBS-SOW-84/) | `ae4bbfa` 10-02 02:31; #81 in `43e0f72` 03:20 | #80's camera change lost a toggle live (fixed by #81); close-ups held; no #81 evidence in the folder |
| [85](ZBS-SOW-85-presenter-iris.md) | Presenter circle iris; Ecamm IPv4 and per-scene overlays | 10-02 03:11; 03:41; 04:12 | #82 `43e0f72`, #83 `4ae7aff`, #84 `8f0b15c` | [ZBS-SOW-85/](../../evidence/zbs/ZBS-SOW-85/) | `43e0f72` 03:20; `4ae7aff` 03:42; `8f0b15c` 04:17 (until 18:25) | #82's iris bugs (fixed in #83 and #84); "ready to record" claimed before any real-device trial; **close-ups held** (ruling 4); **recording freezes open** (ruling 5) |
| [86](ZBS-SOW-86-post-whole-screen.md) | Post on the whole screen, studio menu; cut fix | 10-02 17:14; 17:41 | #85 `5e624b3`, #87 `3dc329a` (#86 open, superseded) | [ZBS-SOW-86/](../../evidence/zbs/ZBS-SOW-86/) | **`3dc329a` 10-02 18:25:28 (19:25 London), operator-approved window**; Ecamm unavailable, readiness unverified | **#87's word check gives a false alarm at the start edge**; internal joins not reviewed; #86 not closed |

## Scope not covered by any of the eleven

- **Studio #72** (`469f548`, merged 10-01 16:54): "Leaving a wide card waits for Ecamm to hide the circle camera". R-41 at 495cec9 exited 0 with 207/207 (PR comment). It went live in `082ef49` at 22:37. **No evidence folder and no SOW**, and it wasn't seen live with Ecamm when it merged. #82 (SOW-85) builds on it.
- **ducktyper-visuals #13** was written on 09-29 and is recorded in SOW-41 and SOW-44. Its merge on 10-01 is noted in SOW-79.

## Open across the range

- The unmerged `df2dd65` (ruling 3).
- Close-ups held (ruling 4).
- Recording freezes (ruling 5).
- The Agent Concepts 3 replacement (ruling 6).
- The edge-check replacement (#735 5959891794, item 3).
- ZEO-LEDGER's acknowledgement of `records/zbs` @ `32d3171f`, still pending.

**Council projection:** posted on #735 with this index, as one comment linking all eleven.
