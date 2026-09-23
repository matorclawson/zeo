---
sow: zbs
n: 2
rev: 1
created: 2026-09-24
updated: 2026-09-24
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: FINDING
lifecycle: RECON
title: "ZBS Z-0 and Z-A: the naked session's work is already merged; recon of zeobroadcastingstudio; scaffold; proposed plan"
requested_by: "zbs#1 (ZBS-SOW-01 charter §3 and §4, not yet landed; cited by file name and sha256 per R-32b), operator directive 2026-09-24 ('Start with Z-0 and Z-A')"
authority: "ZBS-SOW-01 §3, §4"
charter: "ZBS-SOW-01-charter-2026-09-23.md sha256 c193fae0fbaab71e892869a7f74d3684947d5a0bb79a1ac629685837276d51da"
rulings_received:
  - "RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md sha256 d0a1122b8104918440235d9bf4cea7bc34d495140efb8cf8836abf513d31370a"
  - "RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md sha256 3b1260e9e1c9523a6a7c9423248b6c915df3c0257bf4521947bee9c7366b0537"
  - "RULING-NNN-briefs-R33-2026-09-23.md sha256 a00415ce0819d18fa161012b0727bf5cd66b3bcab127d73016b1a266cff9da56"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # PRIVATE (readback-04)
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: main
records_branch: records/zbs
records_path: projects/zeobroadcastingstudio/sow/zbs/
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-02/
last_host: Mac-mini   # LocalHostName as read; the charter calls this host matormini (§0)
last_head_sow_repo: ae2f9108a472ee190606270b075850ccdedea4ed   # base of this commit (= origin/main)
last_head_work_repo: a3326a993e4239ca56418da06679588613bdd162   # origin/main of the work repo
issue_first: true
ledger:
  - claim: Z-0 the naked session's work is accounted for and preserved
    state: FINDING
    commit: this commit
    check: "readback-06: old checkout main=435e9b4; `git merge-base --is-ancestor main origin/main` exits 0; `git log origin/main..main` is empty; origin/feat/mantle-context-and-director-network=435e9b4; origin/main=a3326a9 merges it (PR #10, MERGED 2026-09-23T12:47:37Z, readback-05). No handover file (readback-03)."
  - claim: Z-A recon and project scaffold
    state: FINDING
    commit: this commit
    check: "every §4 question answered below with a readback in evidence/zbs/ZBS-SOW-02/ (SHA256SUMS) or marked UNKNOWN; gate run once at a3326a9: make check exit 0 (astro check 0 errors, 75/75 tests, content:market PASS on all 24 episodes, readback-09), npm run build exit 0 (730 pages, readback-10)"
  - claim: Z-B the ITAM class of 2026-09-24, built from its brief
    state: HELD
    commit: none
    check: "none — the brief has not yet reached /Volumes/ZeoWork/tmp/zbs/inbox/ (readback-03); the operator judges the material by eye"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `FINDING` · **Resting:** `FINDING`. Z-B is `HELD` until the brief arrives.

# ZBS-SOW-02: Z-0 and Z-A recon

All evidence named below is in `projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-02/` and is covered by `SHA256SUMS`. Each `readback-*.txt` starts with the exact command and the UTC time it ran. Nothing is redacted except one filename pattern in readback-07 (`data/youtube-oauth-*`), which never matched.

## 0. Where the live state differs from the charter

1. **The three commits are not unpushed.** The charter (§2) says the old checkout was 3 commits ahead of origin and unpushed. That was true when the operator's terminal showed it. Since then the branch `feat/mantle-context-and-director-network` was pushed and merged as PR #10, at 2026-09-23T12:47:37Z. The old `main` (`435e9b4`) is now an ancestor of `origin/main` (`a3326a9`), which is 1 commit ahead of it (readback-06, readback-05).
2. **Host name.** `scutil --get LocalHostName` returns `Mac-mini`, and `hostname` returns `Mac-mini.local`, not `matormini` (readback-01). I take "matormini" to be the org's name for this machine. The elders may want the kit to name the real LocalHostName.
3. **The records checkout's branch tracked the wrong upstream.** `records/zbs` in `org-zbs` tracked `origin/main`, and `origin` had no `records/zbs` branch (readback-02). This filing creates `origin/records/zbs`.
4. **R-30 amendment 3 replaces amendment 2**, per the operator on 2026-09-24. The charter's anchor names amendment 2, and amendment 3 is the one in the inbox.
5. **`zeo-stream-boot-template-v2-2026-09-23.md`,** a charter anchor, is not in the inbox. Its content is UNKNOWN. I worked from the boot prompt the operator pasted.

## 1. Z-0: preserving the naked session's work

- **Handover file.** `/Volumes/ZeoWork/tmp/zbs/handover-2026-09-23.md` does not exist (readback-03).
- **The commits** (readback-06):

| Commit | Subject | Files | Finished? |
|---|---|---|---|
| `b59aa46` | Add Rasa Office Hours episode on Mantle context management | `src/content/episodes/rasa/2026-09-23-mantle-context.yaml` plus 17 slides under `src/content/slides/rasa/2026-09-23-mantle-context/` (+914) | Merged in PR #10. The gate passes on the merge, including `content:market` for this episode (readback-09). |
| `37ef2d1` | Add a show switcher and newest-first episode list to the Director | `src/components/director/Director.tsx`, `src/lib/manifest.ts`, `src/styles/director.css` | Merged; builds (readback-10). Its UI is not judged here. |
| `435e9b4` | Serve the studio on the network from make today | `Makefile`, `server/live.ts` | Merged; builds. `make today` is used by the class sheet (`CLASS-ITAM-2026-09-17.md`, "Show day" step 1). |

- **The branch `zbs/naked-main-2026-09-23` was not pushed.** The charter's check asks for "a pushed branch whose head is the old checkout's local main". `origin/feat/mantle-context-and-director-network` is already exactly that (`435e9b4`), and `origin/main` contains it, so a new ref would duplicate one that exists. If the elders want the literal ref anyway, the command is `git push origin 435e9b46d3e2270f431f736c900fa32e2e48d741:refs/heads/zbs/naked-main-2026-09-23`.
- **The old checkout.** It has no tracked changes and no stash (readback-07). It holds these ignored files:
  - `data/`: `studio.db` and session JSON files, the controller's cue log. Per `server/live.ts:38` this includes chat. Chat from a live YouTube stream is third parties' messages, so see §5, item 4. I did not read it.
  - `broadcast-studio-v2.3.zip`, the import archive (`.gitignore`);
  - `previews/`, `dist/`, `dist-server/`, `.run/`, `.astro/`, `node_modules/`.

  There is no `data/youtube-oauth-*.json`, so the YouTube admin (schedule, publish) has never been authorized from that checkout.

## 2. Z-A: answers to charter §4

**1. Identity** (readback-04).

- **Repo:** `git@github.com:rodriveracom/zeobroadcastingstudio.git`, owner `rodriveracom`, name `zeobroadcastingstudio`.
- **Visibility:** `PRIVATE`.
- **Default branch:** `main`. `origin/main` is at `a3326a993e4239ca56418da06679588613bdd162`.

**2. What it is.** It is an Astro site plus a local Node controller (`README.md`, and the `Makefile` header).

- **What it produces:**
  - live-broadcast pages served at `127.0.0.1:4310`: the Ecamm overlay widget, the Director, the prompter, audio, and per-episode contact sheets;
  - YouTube broadcast metadata: schedule, description, chapters and cover;
  - per-section video cuts of the recording, through `ffmpeg` stream copy.
- **Inputs:**
  - `src/content/{shows,episodes,slides,audio}`: YAML episodes and one Markdown file per card;
  - `public/lessons/*` companion files;
  - `.env`, for the YouTube keys.
- **Entry points.** All are in the `Makefile`, which calls these `package.json` scripts (full `Makefile` in readback-11):
  - show: `setup` (`npm ci`), `build`, `start`, `today`, `stop`, `status`, `logs`, `report`, `load`, `director`;
  - authoring: `new-episode`, `dev`, `check`, `phonecheck`;
  - YouTube: `yt-auth`, `schedule`, `publish`, `thumbnail`, `describe`, `cuts`;
  - `package.json` scripts: `content:lint`, `content:packet`, `content:rank`, `content:verify`, `content:market`, `book:verify`;
  - generators: `scripts/authoring/ch03-agent-loop.mjs` and `scripts/book-series/author.mjs`.

**3. Toolchain** (readback-08).

- **Languages and lockfile:**
  - Node (`engines >=22.13.0`; host `v24.19.0`), npm `11.17.0`, TypeScript, Astro 5 and React 19.
  - One lockfile, `package-lock.json`. Five packages in it run install scripts: esbuild ×3, fsevents and sharp.
- **Network at build time:**
  - `npm ci` reaches the npm registry.
  - Whether `astro build` fetches anything is UNKNOWN; I ran with `ASTRO_TELEMETRY_DISABLED=1`.
  - `yt-auth`, `schedule`, `publish` and `thumbnail` need Google OAuth for the channels @profrodai and @rasahq. Those are the operator's accounts, and running them is an operator act.
  - `phonecheck` and `thumbnail` launch the system Chrome (or Edge) through `playwright-core` (`scripts/phonecheck.mjs:8`, `scripts/yt.mjs:176`).
- **Python is used in three places.** It is reported here, not changed. The host has `python3` 3.14.3 via pyenv.
  - `public/lessons/latency_lab.py`, `book_companion.py` and `response_contract.py` are course material the students run.
  - `scripts/market/us-book.py` is a book-adaptation checkpoint called by `scripts/book-series/author.mjs:47`.
  - `scripts/editorial/lessons.test.mjs` shells out to `python3`, so `make check` needs Python on the host.

**4. Gate** (readbacks 04, 09, 10).

- **`make verify`:** none exists. The equivalent is `make check` (`astro check && npm test && npm run content:market`, `Makefile` target `check`) plus `npm run build`, as AGENTS.md prescribes.
- **Run once at `a3326a9`** in the stream's worktree, after `npm ci` from the lockfile with the npm cache on `/Volumes/ZeoWork`:
  - `make check`: exit 0, with 0 errors, 0 warnings and 8 hints; 75/75 tests pass; 0 U.S.-convention findings on all 24 episodes.
  - `npm run build`: exit 0, 730 pages.
- **CI:** none. There are 0 GitHub Actions workflows, and no `.github/` or `.woodpecker*` exists.
- **Ruleset:** one ruleset, `main` (id 23671822), active on the default branch. Its rules:
  - no deletion and no non-fast-forward;
  - PRs required, with 1 approval, `require_last_push_approval: true`, stale approvals dismissed, and merge method `merge` only;
  - no bypass actors.
- **Required status check: none.** Per the boot prompt, I merge nothing in this repo until the elders rule (§5, item 1).

**5. State** (readbacks 05, 07).

- PRs #1 to #10 are all `MERGED`, and none is open.
- Remote branches: `main` and `feat/mantle-context-and-director-network`. The latter is merged and could be deleted, but deleting it is not mine to do.
- The three commits: see §1.
- The old checkout: clean, 1 behind `origin/main`, with the ignored files listed in §1.

**6. Where it writes** (readback-11). Every path outside the repo sits on the disk listed here. Most output stays inside the checkout.

| Path | Kind | Disk |
|---|---|---|
| `<checkout>/data/studio.db`, `data/*.json` | cue log, sessions, chat; `data/youtube-oauth-<channel>.json` once `yt-auth` runs (secrets, gitignored) | checkout's volume (AIPEMedia1) |
| `<checkout>/.run/` | controller log and pid; editorial reports (`.run/editorial/`) | AIPEMedia1 |
| `<checkout>/dist`, `dist-server`, `previews/`, `node_modules` | build output (dist 101 MB, node_modules 285 MB) | AIPEMedia1 |
| `~/Movies/Ecamm Live/<recording>.mp4` | the recording, read by `make cuts`; `-part-N.mp4` files are written **beside the input** (`scripts/cuts.mjs:9,45-48`) | **internal disk** (61% full). The class sheet's `in=~/Movies/…` puts multi-GB cuts on the internal disk. |
| `~/.npm` | npm cache under the default config | internal disk. I used `npm_config_cache=/Volumes/ZeoWork/tmp/zbs/npm-cache` instead. |
| system Chrome profile | launched by playwright for `phonecheck` and `thumbnail` | internal disk, small |

**7. Course material** (readback-12).

- **The most recent session:** `CLASS-ITAM-2026-09-17.md` at the repo root, the show sheet for ITAM **Chapter 3 · The model and tool loop**.
  - Its episode is `profrod/2026-09-17-agent-loop`, with 65 cards, 80 minutes and 4 cuttable parts.
  - Its cards are generated by `scripts/authoring/ch03-agent-loop.mjs`.
  - The format: an episode YAML under `src/content/episodes/profrod/`, one Markdown file per card under `src/content/slides/profrod/<id>/`, and a `CLASS-ITAM-<date>.md` sheet with three sections (evening before, show day, after) and a card script.
- **The next one is already drafted.** `profrod/2026-09-24-voice-agent-latency` ("Prof Rod · Measure a voice turn"):
  - dated 2026-09-24, starting 18:00 `America/Mexico_City` (2026-09-25T00:00Z), in the playlist `Prof Rod · ITAM · Always-On AI Agent`;
  - `status: draft`, with 20 slide files and its evidence in `public/lessons/latency_lab.py`;
  - `content:lint`: 16 of 16 lesson cues have a spoken track, and the audience, voice and visual quality is "unreviewed";
  - it has no class sheet (`CLASS-ITAM-2026-09-24.md` does not exist) and no chapter number.
- **The book series is a separate track.** It has 19 episodes, `profrod/book-ch01` to `book-ch19` (90-minute workshops), including `book-ch04-sqlite-state`.
- **Which topic tomorrow's class covers is UNKNOWN.** By the sequence "one chapter per class" it would be Chapter 4, which in the book is SQLite state. The draft dated for the day is voice-turn latency. The brief decides.

**8. Scaffold** (readback-13). Other projects on `origin/main` use `projects/<p>/sow/<stream>/`, and some add `evidence/`, `briefs/`, `design/` and similar. The sibling stream POMAR uses `projects/pomar/sow/pomar/` and `projects/pomar/evidence/pomar/POMAR-SOW-NN/`. This filing creates:

- `projects/zeobroadcastingstudio/sow/zbs/`, with this file;
- `projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-02/`.

`projects/zeobroadcastingstudio/briefs/` is created by the first brief's commit, since git does not track an empty directory. I write nothing outside those paths, and propose no shared file.

**9. What the class needs that isn't there.**

- The brief.
- A decision on the episode: the existing draft, a Chapter 4 episode, or new.
- A class sheet in the 09-17 format.
- An evidence-bound review of the episode (the `episode-review` skill). Its semantic quality is unreviewed.
- A rendered-cue browser review of every reveal step.
- The operator's `make schedule`, which needs `yt-auth` for @profrodai, and no token exists in the old checkout. That is an operator credential act.
- The operator's judgment by eye.

Nothing found in Z-0 or Z-A blocks the class.

## 3. Proposed plan

1. **The three commits:** nothing to do. They are on `main` through PR #10. I recommend the elders close Z-0 on this finding.
2. **The gate (§6a):**
   - Add `make verify` = `make check && npm run build`, with `content:lint` on the episodes a change touches. That is a small `Makefile` PR in the work repo.
   - Then the elders rule whether this repo gets a CI (Woodpecker now, or Pomar later) and a required status check on the `main` ruleset. The ruleset change is the operator's act.
   - Until then, every PR carries the gate readback, run by the seat on its exact head.
3. **Documentation it lacks:**
   - A written brief-to-class workflow: brief → episode → class sheet → review → schedule.
   - A map of ITAM chapter to episode id.
   - A note that `make cuts in=~/Movies/…` writes its parts beside the recording, on the internal disk.
   - A statement that `make check` requires `python3` on the host.

   README, SHOW-DAY and `docs/editorial/` exist and are not reviewed here.
4. **Rulings and operator questions:**
   - **(a) Merge authority.** No required check exists. I don't merge until the elders rule, and I ask them to name the check.
   - **(b) Python in course material.** `public/lessons/*.py` is subject matter students run, not org tooling. I ask the elders to confirm it is outside the Go-only rule, and that `scripts/market/us-book.py` stays as existing tooling.
   - **(c) Records home.** This stream records in `org-zeroemployeeorg` (R-32b, zero-employee org project). No ruling is needed.
   - **(d) Chat retention.** The old checkout's `data/studio.db` may hold viewers' chat messages, which are third parties' data. Retention and deletion are the operator's act. I note it and touch nothing.

## 4. Resume pointer

- **Next act:** Z-B. When the operator names the brief and its sha256:
  1. Check the hash.
  2. Commit it verbatim at `projects/zeobroadcastingstudio/briefs/2026-09-24-<slug>.md` on `records/zbs`, and push.
  3. Build on `zbs/class-2026-09-24` in the work repo, from `origin/main` `a3326a9`.
- **The gate command, from the work worktree:**
  ```
  npm_config_cache=/Volumes/ZeoWork/tmp/zbs/npm-cache ASTRO_TELEMETRY_DISABLED=1 make check && npm run build
  ```
  `node_modules` is already installed there.

**Channel audit:** all decisions and ruling requests this session are filed in the SOW chain: yes (§3, item 4).
