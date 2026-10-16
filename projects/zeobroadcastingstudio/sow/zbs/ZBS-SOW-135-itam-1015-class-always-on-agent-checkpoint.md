---
sow: zbs
n: 135
rev: 1
created: 2026-10-15
updated: 2026-10-15
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "The 10-15 ITAM class (build Lucy's always-on agent in Colab, every output a recorded run), the recording gate, and the checkpoint before the account change"
requested_by: "the operator via the Architect: the DECISIONS of 2026-10-14 ~21:20Z (sha 3ccb818b...) items 1 and 2, and the checkpoint order msg-architect-20261014T230139Z-2517fa"
authority: "the operator's decisions above; the fork rule RULING-471; one PR per project (the Architect allowed #131 ahead); the live-session rule; never push onto an approved head"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-134-class-visuals-round3-cms-renderer.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio (engine), rodriveracom/zeobroadcastingstudio-assets (content)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-135/
handover: projects/zeobroadcastingstudio/evidence/zbs/ZBS-HANDOVER-20261015.md
last_host: Mac-mini
issue_first: false
standdown_cause: AWAITING-ARCHITECT
standdown_ground: "the operator's yes on one exact class sha256, the class start time, and the Jev key; the merge and deploy window for #128 to #131"
done_when: "the class is taught from an episode the operator approved by exact sha256, recorded by Ecamm; #128 to #131 are merged and deployed in an agreed window with a real-Ecamm trial; the CMS renderer and catch-up PRs are open"
restaufwand: 4
next_three_acts: ["on the operator's yes (via the Architect) load the approved episode by POST /api/episode in the agreed window and confirm card 1, not live", "if the Jev key arrives, record the real Jev calls for s09 and s10, rebuild, re-gate, re-render and send the new sha256", "after the merges, the LOW follow-up PRs and the render-one engine PR (dates given to the Architect: 10-16)"]
roles:
  producer: "the studio engine (#128 to #131, render-one, rec-watch) and the class content (assets)"
  consumer: "the studio deploy on matormini (only in an agreed window, an hour's notice, the operator's yes); the editorial CMS (render-one); Ecamm (the recording)"
ledger:
  - claim: "Class build: ten independent notebook sections (s00 to s09) plus s10 (one integrated morning), 115+ code cells, each recorded on the Mac mini with a sha256 MANIFEST; the notebook run top to bottom in one kernel gives outputs identical to the recordings (checked after s10: all 16 s10 cells equal their recordings)"
    state: SHIPPED
    commit: "assets fork zbs/itam-lucy-1015-rewrite 2ba0804"
    gate: "runcells.py --check twice, 0 differ, per section; whole-notebook run vs recordings 0 differ"
    check: "assets shows/profrod/lessons/lucy-1015/class/runs/*/MANIFEST.sha256 and SHA256SUMS"
  - claim: "Two class episodes built from the beat specs by deck/build_deck.py, which refuses any terminal line not found in a recorded cell and any code line over 68 columns; voice gate and text budget PASS (exit 0) on both. FALLBACK f6576315762cee242db048b85f584743f9de72b2728e05b946341d8cee508863 (99 cards, 88 min, beat 10 a recap); ALTERNATIVE 0876791cc960a979f0481b5323c06c01ebd7b599c8dfb92be5ee40de7411e3bd (102 cards, 89 min, beat 10 one integrated morning, beats 5 and 7 shortened). Rendered review copies on the tailnet; sent to the Architect for the operator. NOTHING is loaded into the studio"
    state: PROGRESS
    commit: "assets 2ba0804 (deck/episode.json, deck/episode-alt.json); this evidence folder"
    gate: "gate-report-f6576315.txt, gate-report-alt-0876791c.txt (one non-blocking note: a run of text cards at the end); the review copies render 99 and 102 cards with 0 page errors"
    check: "evidence/zbs/ZBS-SOW-135/SHA256SUMS"
  - claim: "What the class says on screen and in Rod's lines: ch1 uses a toy bigram model and every model turn in beats 1 to 8 is scripted or recorded; ch5 stale memory and ch7 'if True' are the book's own failure harness; beat 7's purchase call is hard-coded (our construction); beat 8 is a recorded run on a local qwen2.5:1.5b, n=10, one of five injections fired; beat 9 and s10's routing REPLAY answers from the open model Laya and say NOT Jev, because no key reached the Mac. The Colab setup cells and the key cell are UNTESTED IN COLAB"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "the section facts files (class/sections/*.facts.md)"
  - claim: "Key file /Users/rodbot/.config/zbs/jev.env created (owner rodbot, 0600, folder 0700, NO key). keyload.load_key() reads TYPESAFE_API_KEY or JEV_API_KEY, never prints it (tested with a dummy value in each name). Jev's documented variable is TYPESAFE_API_KEY (docs.typesafe.ai quickstart); my first message said JEV_API_KEY and was corrected"
    state: PROGRESS
    commit: "-"
    gate: "dummy-value test of both names"
    check: "-"
  - claim: "Studio #131 (auto-record at go-live, refuse without recording, REC with elapsed time, named confirm): council APPROVE at d6b1a251 and at the merge head 6da7dacb; the Architect re-signed 6da7dacb. It caught that a deliveryOf=stream exemption would have skipped the class episodes (they carry startsAt); removed and pinned by a test. NOT deployed. #128 d419cb28 council APPROVE; #129 2884ff70 and #130 505e1056 signed by the Architect. All open, mergeable, BLOCKED on review only"
    state: PROGRESS
    commit: "fork zbs/auto-record 6da7dacb; zbs/camera-override d419cb28; zbs/visual-components 2884ff70; zbs/source-labels 505e1056"
    gate: "npm test 336 of 336, astro check 0 errors; smoke against a fake Ecamm with the real class episode; council records in zeo-evidence/zeocouncil/reviews/"
    check: "-"
  - claim: "Read-only recording watcher running in tmux zbs-recwatch since 2026-10-14 12:07Z: p1 to the Architect when the studio is live and Ecamm is not recording for 60 s; fyi at the end of a live stretch"
    state: PROGRESS
    commit: "fork zbs/rec-watch 9d08caf"
    gate: "tried against a fake studio in dry mode"
    check: "-"
  - claim: "render-one (one card as one deterministic HTML file) and its test: two runs, two time zones, byte-identical, no sha or ISO time. Not a PR. Dates given to the Architect for the CMS first slice: engine PR 2026-10-16, 10-13 Markdown catch-up PR 2026-10-16, 10-15 catch-up PR 2026-10-17"
    state: PLANNED
    commit: "fork zbs/render-one ee68010"
    gate: "npm test 330 of 330 then; render-one tests pass"
    check: "-"
  - claim: "CI inventory for both repos reported to the Architect (both private, no workflows, no legacy CI, no hooks, make verify 70 s warm). Round 3 routing section review copy 2d24c13c kept for a later class"
    state: SHIPPED
    commit: "assets fork 5048733 and 6ea0756 (round3 files moved into shows/profrod/lessons)"
    gate: "-"
    check: "zmsg ans_fc7a6ee0e37f88fc"
---

**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-135: the 10-15 class build, the recording gate, the checkpoint

The state, the exact next steps and the open asks are in the handover file: `projects/zeobroadcastingstudio/evidence/zbs/ZBS-HANDOVER-20261015.md`. A fresh session reads it first.

## Mistakes made on the way (kept so they are not repeated)
- I pushed a follow-up commit onto #131 after the council approved it and the Architect had signed; the signature stopped covering the head. Rule now: never push onto an approved head.
- I first placed the round-3 and class files outside the content folders (`lessons/` at the repository root); the content guard found it once they were tracked. They are now in `shows/profrod/lessons/`, with code only directly in `lessons/` and the rest as `.py.txt`.
- A commit swept in 18 unrelated slide Markdown edits (someone's pre-existing working-tree changes under `shows/profrod/slides/2026-10-13-jev-use-cases/`); I removed them from the commit and force-pushed my own fork branch. Those edits are still uncommitted in the assets clone and are not mine.
- My first reply on the key file named the wrong variable (JEV_API_KEY) before I read Jev's quick start; corrected the same hour.
