---
sow: zbs
n: 98
rev: 1
created: 2026-10-08
updated: 2026-10-08
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Acting on the adviser's note r17: the four class fixes and two instrument fixes (studio #105, assets #5); the class taught today, deployed at the operator's go-ahead, with a card-11 fix in the break; pin report and checked deploy (studio #107); peers answered; the next class is a Jev deep dive"
requested_by: "operator 2026-10-08 (chat): 'the elders and all your peers have spoken … implement the elders requests, as well as what your peers require'; 'deploy now, we have 5 minutes before the class starts'; card 11 in the break; 'class finished, prepare everything now that you did not finished'; the next class's direction"
authority: "ZBS charter rev 3 §4; council rulings; the external adviser's notes r13–r17, deciding under Rod's delegation"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-97-itam-fastmcp-class.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio; rodriveracom/zeobroadcastingstudio-assets"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-98/
last_host: Mac-mini
last_head_sow_repo: cae04782
last_head_work_repo: "studio main 73c6c8e (#105); open: #106, #107; assets main 5b6f0e9 (#5); open: #6"
read_735_through: 6060034925
issue_first: true
standdown_cause: AWAITING-OPERATOR
standdown_ground: "assets #6 then studio #106 (card 11 as taught), and studio #107 (pin report, checked deploy), await the operator's merge; data/studio.env for the scripted deploy is the operator's to approve"
done_when: "#6, #106 and #107 merged; the next class (2026-10-15) drafted from a brief with measured Laya and baseline runs"
restaufwand: 3
next_three_acts: ["brief, lab and measured runs for the 2026-10-15 class: Lucy's tool selection with Laya (open weights) and local classifiers; Jev from TypeSafe's documentation, labeled as theirs", "make the engine and assets gates offline-clean for Pomar's CI (#783), with the Mac mini reference result", "Agent Concepts 4-6"]
ledger:
  - claim: "r17 §1.1: the terminal push-in scale is bounded by the widest line (pushScale); cue 18's cut line (29 px) is gone"
    state: SHIPPED
    commit: "studio 73c6c8e (#105)"
    gate: "make verify 280 + 2; focus.test pushScale"
    check: "fit-check-before-fix.json (cue 18 step 1, 29 px); fit-check-after-fix-1080.json (0)"
  - claim: "r17 §1.2: callouts never cover code text (placement fallback fixed); a 400-case property test fails on the old code"
    state: SHIPPED
    commit: "studio 73c6c8e (#105)"
    gate: "code-notes.test: old code fails case 28, new passes"
    check: "r17-cue-14-final.png, r17-cue-17-final.png"
  - claim: "The instrument: review-fit.mjs measures glyphs after transforms and callouts over code, self-tests on fixtures; both review scripts include terminal cards and wait for the push"
    state: SHIPPED
    commit: "studio 73c6c8e (#105)"
    gate: "fails on the old build at exactly cue 18; 0 after"
    check: "fit-check-*.json"
  - claim: "r17 §1.3, §1.4, §2.3: the dict answer on cue 15 (checked in fastmcp 4.0.11's source), the client's honest comment, a new lab run, no assumed chapter"
    state: SHIPPED
    commit: "assets 5b6f0e9 (#5)"
    gate: "make check exit 0"
    check: "fastmcp-lab-receipt-r17.txt; r17-cue-15-final.png, r17-cue-18-final.png"
  - claim: "Deployed before the class at the operator's direct go-ahead; the operator ran the swap after the harness refused ZBS; card 11 fixed in the break; live run-through 0 findings"
    state: SHIPPED
    commit: "serving 73c6c8e + dist from content 28ba3d7's cards"
    gate: "r17 answer 1 (Rod's call inside 12 hours); live-session rule"
    check: "deploy-log.txt; live-run-through-*.json; card11-as-taught.png"
  - claim: "Card 11 as taught, and the class date (2026-10-08), reconciled into the repositories"
    state: PROGRESS
    commit: "assets #6 (28ba3d7), studio #106"
    gate: "make verify 280 + 2; assets make check 0; cues equal to the served build"
    check: "rodriveracom/zeobroadcastingstudio#106"
  - claim: "r17 answer 2: make check reports the pin (fails only on 'neither'); scripts/deploy/studio.sh refuses a pin not on assets main (names the PR), refuses while Ecamm runs, reloads the controller's episode"
    state: PROGRESS
    commit: "studio #107"
    gate: "make verify 281 + 2; pin states main/branch(#6)/neither; deploy --check refusals"
    check: "rodriveracom/zeobroadcastingstudio#107"
  - claim: "Peers answered: Pomar owner on #783 (6060034580: ZBS owns offline-clean gates and the reference result, after the class); ProfRod on #735 (6060034925)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "#783, #735"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER · All times UTC unless marked local · **#735 read through comment 6060034925**

# ZBS-SOW-98: r17, the class, and the next one

## Corrections to SOW-97

- **The class was taught today, 2026-10-08,** not on 10-09. The operator said so through ZEO-LEDGER at about 12:55Z, and he started it at about 13:10Z.
  - ZBS had taken 07:00 London on 10-09 from the episode's `startsAt`. That breaks r17 §3, which says a class date comes from Rod, never from an episode file.
  - From now on, ZBS asks Rod for the date and time.
  - The next class is **Thursday 2026-10-15, at about the same time** (Rod).
- **SOW-97's step 14-3 screenshot was stale.** It was taken while the callout sat on line 12. The content already had it on line 13. The engine fault that r17 saw in it was real all the same, and is fixed (§1.2).
- **Card 18's terminal text was not a verbatim copy of the run.** It shortened the client's 70-character output. The new run removes the cause: a hidden tool's description is not printed at all. The cards now say which presentation changes they make (a dim INFO line, one-line JSON, re-wrapping).

## How the deploy went

The full sequence is in `deploy-log.txt`.
- **r17 answer 1:** a deploy inside the 12-hour mark is Rod's call. Rod made it directly.
- **The harness refused ZBS** moving the serving checkout, twice. ZBS did not work around it. Rod ran the commands himself.
- **In the break,** Rod found card 11's "seven ways" unclear. ZBS rewrote it and Rod swapped it in. It showed only after ZBS reloaded the controller's saved episode.
- **Both lessons are now in the deploy script (#107):**
  - it reloads the controller's episode after a restart;
  - it is a checked script that Rod, or a window, can run.

## The next class (direction from Rod, 2026-10-08)

The class ended at the first Jev slide. Rod's direction for 2026-10-15:
- a full deep dive on using Jev and other classifiers for agentic tasks such as tool selection;
- **led by a problem and an example, concretely Lucy's agent,** because today's setup "was too abstract".
- **Measured locally:** Laya (open weights) as the typed classifier, plus local baselines. Jev appears through TypeSafe's documentation and published numbers only, labeled as theirs.
- **Next:** the brief (`broadcast-brief`), then the lab and measured runs, then the cards.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (summary filed with this SOW).
