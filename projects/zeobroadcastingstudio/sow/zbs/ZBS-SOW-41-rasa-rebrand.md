---
sow: zbs
n: 41
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Rasa surfaces on Rasa's September 2026 brand (studio PR #28, library PR #13) with the licensed STK Bureau faces under the operator's and Rasa's sign-off; Mantle installed and trained, but the supplied OpenAI key is invalidated, so no real run yet"
requested_by: "operator 2026-09-29 (chat): 'in the repo /Volumes/AIPEMedia1/code/rasahq/brand … we have all details for the new rasa brand and reskin. Your task is to update the rasa surfaces with this new content, both the office hours, and the video series of mantle, for keys, copy the .env in …/rasa-community … real mantle runs are required to showcase, but we are not running this live, rather we are only simulating it'; then 'In ~/Downloads you will find these two zip files with all the fonts … use it on the site such that we have the official fonts of the rasa brand'; then 'we own the license of the fonts and our repo is also private, we are not releasing it in public'; 'there is a sign off from me and from rasa'"
authority: "ZBS charter rev 3 §4; the operator's direction and sign-off above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/rasa-rebrand-2026-09-29
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-41/
last_host: Mac-mini
last_head_sow_repo: 2236eac0
last_head_work_repo: c22b2ba6245130aede03766ee02716297ad8a518
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "merge order: library #13, then ZBS moves the studio lock to its merge commit, then studio #28; the real Mantle runs need a valid LLM key (the one in rasa-community/.env is rejected by OpenAI as invalidated)"
next_three_acts: ["after library #13 merges: move the studio's VENDOR.lock to the merge commit, re-run make verify at the new #28 head, post the R-41 record; after #28 merges, verify main", "with a valid LLM key: run the documented Mantle examples through the REST channel and the tracker API, capture the replies and events as replay logs, and add them to the six videos as recorded runs (not live)", "after #27 (done): the post-recording work once the operator says what was recorded"]
ledger:
  - claim: R-41 after #27 merged, main green
    state: FINDING
    commit: "zeobroadcastingstudio@df18adacde12d0d233ad3c32987d71320bbf4d99"
    gate: "make verify"
    check: "exit 0 in 19 s in a fresh worktree; posted on PR #27"
  - claim: the library rasa theme on the new brand
    state: SHIPPED
    commit: "ducktyper-visuals@3701c61b9e9e2c3f0f21d4a8ad01621ded68ad7e (PR #13)"
    gate: "make verify"
    check: "exit 0 in 183 s in a fresh worktree at the exact head: 24/24 tests, 36 visuals, 584 screenshots, 0 issues (tail in evidence; posted on PR #13)"
  - claim: the studio's Rasa surfaces on the new brand, with the STK Bureau faces
    state: SHIPPED
    commit: c22b2ba6245130aede03766ee02716297ad8a518
    gate: "make verify"
    check: "exit 0 in 29 s in a fresh worktree at the exact head (check-vendor 20 files match 3701c61, astro 0 errors, 102/102); review-brand rasa 0 errors 0 overflows, STK Bureau Serif, Sans and Sans Mono loaded; review-simulations 312 states 0 issues; six concepts videos 239 frames 0 overflows; frames looked at (evidence)"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-41: Rasa's new brand, and the Mantle runs

## 1. The rebrand

**Source.** `rasahq/brand@ec1763a`, read only: warm cream and taupe, ink, selective pink, STK Bureau. It retires the purple palette, fractals and gradients.

**The PRs:**

| PR | What it does |
|---|---|
| Studio #28 @ `c22b2ba` | Office Hours and Agent Concepts |
| Library #13 @ `3701c61` | the `rasa` figure theme |

**Merge order:** #13 first, then ZBS moves the studio lock, then #28. The details are in each PR body.

## 2. The fonts: licence and sign-off

**Where the files came from.** The operator supplied `STK BUREAU BOOK WEIGHTS.zip` (sha256 `212a8d54ff751c7c9d755e1f1129a681b141900dbe6fbfd5004041e6cb036e25`) and `STK BUREAU OTHER WEIGHTS.zip` (sha256 `208bc6065e57e11b50c039ee6d8ac1ddd8c9df006a663dfda372e3f8d23d7a80`). Both carry "EULA Smuss Type Kiosk 2.3".

**Why ZBS paused.** The EULA forbids using the typefaces "with AI or machine learning technologies" (§4.1). It also forbids hosting them on repositories or servers reachable by unauthorised third parties (§4.1). ZBS stopped and told the operator.

**The operator's answer (2026-09-29):** "we own the license of the fonts and our repo is also private, we are not releasing it in public", and "there is a sign off from me and from rasa". ZBS proceeded on that.

**How the fonts are used:**
- only the eight WOFF2 faces the brand uses, the format §4.1 allows for web serving;
- no inspection or analysis of the font files;
- the rules are recorded in the fonts folder's README: keep the repository private, no redistribution, no conversion, delete at the project's end (§3.3).

**Rasa's to confirm:** whether YouTube counts as a "third-party streaming platform" for the broadcasting add-on (§2.6: lower thirds and on-screen text; identity use is exempt).

## 3. Mantle: installed, trained, but no LLM

**What happened.**
- **The key file.** The operator's `.env` was copied from `rasahq/rasa-community` without being read. It is mode 600, in `/Volumes/ZeoWork/tmp/zbs/mantle/agent/` and in each project.
- **The projects.** `rasa init --no-prompt --engine mantle` scaffolded the finance and telco templates, and **`rasa train` succeeded, so the Rasa license is valid.**
- **The model call.** `rasa run --enable-api` served the model on port 5099, and a REST message reached the model call. **OpenAI rejected the key:** "AuthenticationError … Your API key has been invalidated" (evidence, with key material filtered).
- **Stopped there.** ZBS stopped the server. It did not search the `.env` for other providers' keys: listing key names is credential exploration, which its tooling refused on 2026-09-27.

**Needed from the operator:** a valid LLM key, or the name of the provider and variable to use.

**Then:** ZBS runs the documented examples through the REST channel, and the tracker API for events. The captured replies and events become replay logs, added to the six videos as recorded runs, which is how the operator wants them shown: simulated, not live.

## 4. Also this session

- **R-41 after #27:** `main` `df18ada` is green (19 s).
- **A port conflict.** Another session's Astro dev server (`rasa-community-reskin`) listens on `[::1]:4399`. ZBS's review server moved to 4397. The other server was left alone.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
