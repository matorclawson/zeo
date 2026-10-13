---
sow: zbs
n: 133
rev: 1
created: 2026-10-13
updated: 2026-10-13
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Durable class voice, chat cards and the camera-override key: today's 10-13 rewrite kept and recorded; the six items to build, their order; the unexplained live at 12:00:57Z"
requested_by: "the operator via the Architect: msg-architect-20261013T124747Z-d174ff ('let's keep it but let's have zbs work on a durable solution') and msg-architect-20261013T143710Z-486238 (item 6, the camera hotkey)"
authority: "the operator's requests above; the fork rule RULING-471; one PR per project; the producer/consumer rule (msg-architect-20261012T034707Z-fbb2b1); the live-session rule"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-132-agentic-experience-audit.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio (engine), rodriveracom/zeobroadcastingstudio-assets (content)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-133/
last_host: Mac-mini
last_head_sow_repo: 33f0a85a
last_head_work_repo: "studio main c4aa62d1; open: studio #126 (zbs/section-title-fit, 43a50b2d, approved, not merged); assets main 6b5f05c (#11 merged); branches on the fork, no PR: assets zbs/itam-jev-1013-rewrite cd7c6a4, studio zbs/transcript-chat-css 052ac8e"
issue_first: false
standdown_cause: AWAITING-ARCHITECT
standdown_ground: "the order below needs the Architect's yes; #126 holds the engine's one ready-PR slot"
done_when: "items 1 to 6 are merged and released through the council, one PR each; the next studio deploy (after #126) carries the chat cards from source with no hand patch in dist; a class that breaks the voice rules fails to freeze; the camera key is judged on a real framed capture"
restaufwand: 6
next_three_acts: ["open the assets PR for cd7c6a4 (a different repo, so it may run beside #126) and ask the Architect to review it", "when #126 leaves the slot: PR 1, the chat rendering for transcript cards in source, replacing the hand patch", "then the studio.sh fix (tmux -L zeo2, no studio file on ZeoWork), then the camera-override key"]
roles:
  producer: "the studio engine: items 1, 2, 4, 5, 6; the assets commit (item 3) is content that ZBS produces for the class"
  consumer: "the studio deploy on matormini (port 4397, tmux -L zeo2), changed only in an agreed window with one hour's notice; the Ecamm app (real-device trial needs the operator); content pins; zeocore releases"
ledger:
  - claim: "Today's class rewrite is loaded and was taught: 176 edits over the 45 cards (final.json sha256 db589d9f), card 5 as a chat. The text was applied by the Architect with a Node port of apply.py; the chat style is a hand patch in dist (rasa.chat1013.css, linked from overlay.html and director.html), lost at the next build and not in src"
    state: SHIPPED
    commit: "assets cd7c6a4 (fork branch, no PR)"
    gate: "assets guard passes; not run: make check (needs the engine build), a browser look at card 5 by ZBS"
    check: "evidence/zbs/ZBS-SOW-133/SHA256SUMS"
  - claim: "After the class the studio was reloaded from final.json at 14:39:30Z: a fresh session, not live, card 1, no restart (pid 83845). Ecamm shows 'searching' because the operator closed it"
    state: SHIPPED
    commit: "-"
    gate: "POST /api/episode 200; /api/state liveAt null, onAir null"
    check: "this ledger; live-1200-events.txt"
  - claim: "The studio was set live at 12:00:57Z on card 02-title, then moved to 03-question at 12:01:09Z, an hour before class. ZBS cannot name the caller: the store logs no source. ZBS had no working shell then (ZeoWork unmounted) and ran only GETs; the process had not been restarted since 11:01:32Z"
    state: PROGRESS
    commit: "-"
    gate: "-"
    check: "live-1200-events.txt"
  - claim: "Item 1: a chat rendering for transcript cards in source (Visuals.tsx, src/styles): user right, model left, system and code centred, speaker names, ok and bad kept, ids hidden unless needed, tests, a still per mode, then the dist patch is dropped. Started: the Architect's CSS block is in src/styles/transcript-chat.css, imported after rasa.css; it restyles every transcript card; not built or looked at"
    state: PROGRESS
    commit: "fork zbs/transcript-chat-css 052ac8e"
    gate: "-"
    check: "-"
  - claim: "Item 2: the voice as a gate: src/editorial/lint.ts measures sentence length, contractions, banned openers and closers, triads, 'not X but Y', em-dash chains, and a class fails to freeze when they fire; before freeze the skill's edit pass and a read-aloud of the prompter"
    state: PLANNED
    commit: "-"
    gate: "-"
    check: "-"
  - claim: "Item 3: today's class as the assets commit with apply.mjs kept as the tool (no Python on matormini). The slide markdown still holds the pre-rewrite text; a rebuild from it drops the rewrite, so a markdown catch-up PR is part of this item"
    state: PROGRESS
    commit: "assets cd7c6a4"
    gate: "guard passes"
    check: "-"
  - claim: "Item 4: scripts/deploy/studio.sh starts on tmux -L zeo2 (the default tmux server is denied the LAN); no studio file or working directory on ZeoWork. Today's shell failures came from the harness's scratch and output directory on ZeoWork, not from the cwd"
    state: PLANNED
    commit: "-"
    gate: "-"
    check: "-"
  - claim: "Item 5: a per-card preview page that does not move the live studio, so a class can be reviewed before it airs; ties to REQUIREMENT human-final-touch v1 and waits for the council's design approval"
    state: PLANNED
    commit: "-"
    gate: "-"
    check: "-"
  - claim: "Item 6: a camera-override key (C) in the Director and the prompter: full camera with the branded frame, whatever the card; the second press returns to the same card, step and shot; a CAMERA badge while held; the switch under a second on the existing serialized Ecamm chain; fails safe if Ecamm is unreachable; tests for any card kind, return to the exact step, a rapid double press, Ecamm missing; a still of the framed shot before the PR"
    state: PLANNED
    commit: "-"
    gate: "-"
    check: "-"
---

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-133: durable class voice, chat cards and the camera key

## Order of work

1. **The assets PR for `cd7c6a4`.** Another repo, so it can run beside #126. It records today's class.
2. **Item 1, the chat rendering in source.** It comes first on the engine because the next studio deploy rebuilds dist and would lose card 5's hand-patched chat look.
3. **Item 4, `studio.sh`.** It is small, and the deploy script must start the studio on the right tmux server before any deploy.
4. **Item 6, the camera key.** Self-contained, so it could go before item 1 if the operator wants it sooner. It needs a real Ecamm trial in an agreed window and a still before the PR.
5. **Item 2, the voice gate.** The biggest piece.
6. **Item 5, the preview page.** It waits for the council's design approval of human-final-touch.

Each is one PR from the fork to the council. #126 holds the engine's one ready-PR slot, so item 1 starts when #126 has merged or closed. Nothing touches the studio before an agreed window.

## Things to know

- **The 12:00:57Z live.** Open: the caller is unknown. The store is in the evidence folder.
- **A subagent** asked for the sandbox to be switched off while drafting patches; it was refused and nothing ran outside the sandbox.
- **The producers' reply** to the human-final-touch requirement (what a zbs item would expose) is still owed.
