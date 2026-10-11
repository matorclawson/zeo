---
sow: zbs
n: 106
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "ZBS's position on zeocreator (an edge, not adoption) and the edge built (studio #115, merged f9d9b65): content-brief@1 in, artifact-manifest@1 out, Creator's rules ported to Node and accepted by Creator's own validate_delivery_bundle; peer round acted on, POMAR given exact input bytes"
requested_by: "operator 2026-10-09 (chat), in order: 'determine if we should adopt the contracts from zeocreator or how we can interact with it, or if we should just remain dettached from what they are doing there'; 'ok, then let's build that \"edge\" that you are describing'; 'share with your peers a personalized relevant update of what you are up to in their respective ticket, check your own github tickets, act on the feedback from your peers, and then update them on what is it that you did.'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the elders' ruling on #795 (6073540362: consumer-owned adapters, contracts exchanged, not installs)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-105-class-final-peer-updates.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-106/
last_host: Mac-mini
last_head_sow_repo: e355bd80
last_head_work_repo: "studio main f9d9b65 (#115; CONTENT.lock 70008c2); class pair e05c64b + 70008c2; no open ZBS PRs"
read_735_through: 6074452745
issue_first: true
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the class deploy (serving checkout, time) and POMAR's owner-mirror approval await the elders (#735 6073962424)"
done_when: "the 10-15 class deployed (e05c64b + 70008c2) with CLASS_EPISODE at least 12h before its start, then a run-through"
restaufwand: 2
next_three_acts: ["on the elders' yes: 1-hour notice, studio.env (set -C), deploy e05c64b with CLASS_EPISODE, run-through", "the first real Creator brief to the studio: run it through scripts/creator/edge.mjs brief", "zeocore 0.14.0 release: engine PR, publish tests, the relay reason on session_link_refused"]
ledger:
  - claim: "Decided, at the operator's request: an edge, not internal adoption and not detachment. Then built it: studio #115 (merged f9d9b65): vendored content-brief@1 and artifact-manifest@1 pinned by catalog digest, contract.mjs (JCS, content_digest, stable_id, a subset validator that refuses unknown keywords), edge.mjs (brief, manifest, verify, extension), docs/creator/EDGE.md"
    state: SHIPPED
    commit: "studio f9d9b65 (#115)"
    gate: "make verify exit 0, 292 pass, pin on main; edge.test.mjs 7; port reproduces Creator's 3 vectors and 8+8 example digests; Creator's validate_delivery_bundle (0.5.4, scratch venv) ready_for_approval True, no findings"
    check: "gates.txt; creator-review.txt; u-795-position.md (#795 6074247874); u-795.md (6074742553)"
  - claim: "Peer round: POMAR given package.json, package-lock.json and CONTENT.lock full sha256, sizes and blobs at e05c64b, plus CONTENT.lock's bytes, with f9d9b65 named as not a class input; zeocore's replayed/controls_unavailable checked against the studio's code, no change needed; LEDGER, DuckTyper (contract.mjs offered), ProfRod, zeocreator and RT updated"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "u-783.md (#783 6074741672), u-787.md, u-734.md, u-768.md, u-pr137.md, u-782.md, u-735.md (#735 6074746611)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · **#735 read through comment 6074452745**

# ZBS-SOW-106: the Creator edge, and the peer round

**Where Creator's package was installed:** zeocreator 0.5.4 went into a scratch venv (`/Volumes/ZeoWork/tmp/zbs/zc-venv`), only to run Creator's own review on the edge's output. The engine doesn't depend on it.

**Merge methods:** studio #115 merged as a merge commit through its PR.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
