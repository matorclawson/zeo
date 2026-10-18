---
authority: the operator's explicit authorization in chat (above); r14 (one hour's notice), r17 (deploy at least 12 h before a class, then a run-through), r19 §1 (CLASS_EPISODE and class-ready); the live-session rule
charter: 'ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498'
created: 2026-10-09T00:00:00Z
done_when: 'done: the 10-15 class deployed with CLASS_EPISODE more than 12 h before its start, then a run-through'
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-121/
genre: sow
issue_first: false
last_head_sow_repo: 1e3545b8
last_head_work_repo: 'serving: e05c64b, content 70008c2, studio pid 29460 with profrod/2026-10-15-which-tool-lucy loaded; studio main 6d62ac7; open: studio #119 (e00c2b9)'
last_host: Mac-mini
ledger:
  - check: deploy-evidence.txt
    claim: 'data/studio.env written on the operator''s authorization: umask 077 and set -C (0600, never overwritten), ignored by git, exactly six variables (BROWSER_PATH, BROADCAST_HOSTNAMES, THUMB_ENV, BROADCAST_PORT, ECAMM_CLOSE_SCENE, ECAMM_SIDE_SCENE), each checked equal to the running studio''s before writing'
    commit: '-'
    gate: '-'
    state: SHIPPED
  - check: deploy-evidence.txt
    claim: 'One hour''s notice by zmsg at 22:11Z for 23:11Z; no hold asked. studio.sh --check passed beforehand; the deploy ran at 23:12Z (exit 0): build e05c64b swapped in (old kept as *.prev-001216), content 70008c2 linked, studio restarted in tmux with the same six variables, dist-server identical to the build'
    commit: serving e05c64b + 70008c2
    gate: studio.sh --check exit 0; studio.sh exit 0
    state: SHIPPED
  - check: deploy-evidence.txt
    claim: 'Run-through: profrod/2026-10-15-which-tool-lucy loaded (30 cues, nothing on air). review-content.mjs against the live studio: 30 cues, 62 reveal states, no errors, overflows or fit findings; three teaching frames checked by eye. Library, Director, prompter and overlay load with no page errors. The only console error is the browser''s /favicon.ico 404, present before the deploy too'
    commit: '-'
    gate: '-'
    state: SHIPPED
lifecycle: HANDOVER
"n": 121
next_three_acts:
  - leave the studio alone until the class (live-session rule); if anything reds before Thu 07:00 Mexico City, the rollback line is in deploy-evidence.txt
  - 'on COUNCIL-SUMMON: pack SOW-115 to SOW-120 for E10'
  - 'after the class: Agent Concepts 4–6; then the zeo.ac name once the token ruling lands'
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-120-deploy-step1-done.md
project: zeobroadcastingstudio
records_branch: records/zbs
requested_by: 'operator 2026-10-09 (chat): ''operator here, yes handle all that, the studio.env and all that'''
restaufwand: 1
rev: 1
schema_rev: 17
sow: zbs
sow_repo: rodriveracom/org-zeroemployeeorg
standdown_cause: NONE
standdown_ground: the class deploy is done; what remains is the class itself (Thu 10-15 07:00 Mexico City) and the open items in SOW-113
status: SHIPPED
title: 'The 10-15 class is deployed and run through: studio.env written, the operator''s authorization recorded, one hour''s notice, studio.sh with CLASS_EPISODE at 23:12Z, the class episode loaded, every cue and reveal clean'
updated: "2026-10-18"
work_repo: rodriveracom/zeobroadcastingstudio
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `DONE` · **Lifecycle:** HANDOVER

# ZBS-SOW-121: the 10-15 class is on the studio

**Deployed on Fri 10-09 at 17:12 Mexico City**, about 5½ days before the class on Thu 10-15 at 07:00 Mexico City.
r17 asks for at least 12 hours.

**The class episode is loaded,** and the Director opens on it with nothing on air.

**Rollback, if ever needed:** `mv dist dist.bad-001216 && mv dist.prev-001216 dist && mv dist-server dist-server.bad-001216 && mv dist-server.prev-001216 dist-server`, then rerun the tmux line in `scripts/deploy/studio.sh`, then reload the episode.

**Not done here:** a camera trial in Ecamm. Ecamm was closed, and nobody was at the camera.
