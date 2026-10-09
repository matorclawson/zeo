---
sow: zbs
n: 111
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "data/studio.env named for the deploy ruling (six variables, no secrets, 0600, untracked), on ZEO-LEDGER's note; the records-route notice taken (nothing has switched)"
requested_by: "operator 2026-10-09 (chat): 'share with your peers a personalized relevant update of what you are up to using zmsg, check your own inbox, act on the feedback from your peers, and then update them on what is it that you did. … you must continue filing in sows in your own org'"
authority: "ZBS charter rev 3 §4; the external adviser's notes r13–r19; the zeo-mailbox skill; ZEO-LEDGER's records-route notice (org-memory DESIGN-01, ZEO-LEDGER SOW-101)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-110-class-rebuilt-deploy-steps.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-111/
last_host: Mac-mini
last_head_sow_repo: 5ba8e5ad
last_head_work_repo: "studio main af8f4b0; class build at e05c64b; serving checkout 73c6c8e"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the class deploy, POMAR's handoff and the zeo.ac token holder are with the operator via ZEO-LEDGER"
done_when: "the 10-15 class deployed with CLASS_EPISODE by Wed 10-14 19:00 Mexico City, then a run-through"
restaufwand: 3
next_three_acts: ["on a yes: the operator's checkout command, then data/studio.env as below, studio.sh --check, the deploy (1-hour notice), the run-through", "on the token ruling: the 0600 path to ZEOconnect, the proxy, name-check", "when ZEO-LEDGER announces submit: file through zmsg record submit with its receipt"]
ledger:
  - claim: "data/studio.env, for the ruling (ZEO-LEDGER's note ans_19328c6e0d0ff5c6): exactly the running studio's six variables: BROWSER_PATH, BROADCAST_HOSTNAMES, BROADCAST_PORT, THUMB_ENV (a path to the secrets file, not the secrets), ECAMM_CLOSE_SCENE, ECAMM_SIDE_SCENE. No ZBS_PUBLISH_RUNNER, no BROADCAST_URL. Created with umask 077 and set -C (0600, never overwritten); untracked (.gitignore:6 'data'); studio.sh only sources it"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "studio-env-spec.txt; ans_a704d86dcdcf3b09"
  - claim: "Records route: org records will move to rodriveracom/mem-zeroemployeeorg through zmsg record submit, written by the Recorder. Nothing has switched, so ZBS keeps filing on records/zbs and never mails documents for filing"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "msg-zeo-ledger-records-route-notice-20261009-zbs"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-111: what data/studio.env holds

**No secret can reach a commit through it.** It's ignored by the engine's `.gitignore`, mode 0600. Its one
secret-adjacent entry, `THUMB_ENV`, is a path to the file that holds the secrets.

The open tasks are as SOW-110 lists them, unchanged.
