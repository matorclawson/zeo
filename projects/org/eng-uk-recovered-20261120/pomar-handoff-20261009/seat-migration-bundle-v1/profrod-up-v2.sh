#!/bin/sh
# profrod-up-v2.sh (2026-09-24): launch the PROFROD stream on matormini (R-35e, amendment 1).
#
# Run it with:   sh /Volumes/ZeoWork/tmp/profrod-up-v2.sh
# in a tmux pane whose seat is master (the pane shows "Seat verified: master -> matorclawson").
# It ends by starting the session in that same pane.
#
# v2 supersedes v1, which assumed the MacBook Pro's seat layout and stopped at its first step.
# Every path and name below comes from matormini-launch-probe-v1.sh, run 2026-09-24 05:51:
#   seat master = GitHub matorclawson, gh config ~/.config/gh-master, set per pane by @zeo_seat;
#   launcher /Volumes/ZeoWork/bin/zclaude <name> <dir> [gh-seat];
#   work repo profrodai/profrod-site; records repo rodriveracom/org-profrodai at .../profrodai/org.
#
# Safe to run again. It stops at the first check that fails and says why.
# It reads and prints no credential. It deletes nothing. It pushes nothing.
# It carries the stream's three files inside it and checks their sha256 before writing them:
#   PROFROD-SOW-01-charter-rev2-2026-09-24.md         4cc51b4ea325d639a34227450e0f3b6589461c571e9206db7d66d889ab742144
#   profrod-boot-prompt-v2-2026-09-24.md              4ae4b43963f9f8120d65a9657a119349cc5a4f57177af824cdf901d06f5f55e7
#   RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md efe775554c7d12be06af70ecfaf9b0bddefd2d067b1d334fa8bc9e61635be645
# Retired by `zeo stream up` (R-35c) once that ships.
set -eu

STREAM=profrod
SEAT=master
ACCOUNT=matorclawson
WORK_SLUG_WANT=profrodai/profrod-site
ORG_SLUG_WANT=rodriveracom/org-profrodai
BASE=/Volumes/AIPEMedia1/code/profrodai
WORK_CLONE=$BASE/profrod-site
WORK_WT=$BASE/profrod-site-profrod
WORK_BRANCH=profrod/work-2026-09-24
ORG_CLONE=$BASE/org
ORG_WT=$BASE/org-profrod
REC_BRANCH=records/profrod
WRONG_WT=/Volumes/AIPEMedia1/code/zeroemployeeorg/org-profrod
INBOX=/Volumes/ZeoWork/tmp/profrod/inbox
ZCLAUDE=/Volumes/ZeoWork/bin/zclaude
SETTINGS_SRC=/Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee/.claude/settings.local.json
SEAT_DIR=$HOME/.config/gh-$SEAT

F_CHARTER=PROFROD-SOW-01-charter-rev2-2026-09-24.md
F_BOOT=profrod-boot-prompt-v2-2026-09-24.md
F_RULING=RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md
SHA_CHARTER=4cc51b4ea325d639a34227450e0f3b6589461c571e9206db7d66d889ab742144
SHA_BOOT=4ae4b43963f9f8120d65a9657a119349cc5a4f57177af824cdf901d06f5f55e7
SHA_RULING=efe775554c7d12be06af70ecfaf9b0bddefd2d067b1d334fa8bc9e61635be645

step() { printf '\n[%s] %s\n' "$1" "$2"; }
ok()   { printf '    ok    %s\n' "$*"; }
note() { printf '    note  %s\n' "$*"; }
stop() { printf '    STOP  %s\n' "$*" >&2; printf '\nprofrod-up-v2: stopped. Nothing after this step ran. Fix the line above and run it again.\n' >&2; exit 1; }
sha()  { shasum -a 256 "$1" | awk '{print $1}'; }
real() { (cd "$1" 2>/dev/null && pwd -P); }
slug_of() { printf '%s' "$1" | sed -E 's#^.*github\.com[:/]##; s#\.git$##; s#/$##'; }

# ---------------------------------------------------------------- 1
step 1 "where this runs"
[ "$(id -un)" = rodbot ] || stop "run this as rodbot on matormini (you are $(id -un))"
ok "user rodbot on $(scutil --get LocalHostName 2>/dev/null || hostname -s)"
[ -d /Volumes/AIPEMedia1/code ] || stop "AIPEMedia1 is not mounted"
[ -d /Volumes/ZeoWork ] || stop "ZeoWork is not mounted"
ok "AIPEMedia1 and ZeoWork are mounted"
for t in git gh shasum tmux claude; do
  command -v "$t" >/dev/null 2>&1 || stop "$t is not on PATH"
done
[ -x "$ZCLAUDE" ] || stop "launcher missing: $ZCLAUDE"
[ -d "$SEAT_DIR" ] || stop "gh config for seat $SEAT missing: $SEAT_DIR"
ok "git, gh, tmux, claude, zclaude and $SEAT_DIR are present"
[ -n "${TMUX:-}" ] || stop "run this inside tmux, in the pane where the session should run"
if [ "${ZEO_TMUX_SEAT:-}" != "$SEAT" ] || [ "${ZEO_TMUX_ACCOUNT:-}" != "$ACCOUNT" ]; then
  stop "this pane's seat is '${ZEO_TMUX_SEAT:-none}' (${ZEO_TMUX_ACCOUNT:-none}), not $SEAT ($ACCOUNT). Run these two lines, then run this script again:
            tmux set-option -p @zeo_seat $SEAT
            exec zsh -l"
fi
login=$(gh api user --jq .login 2>&1) || stop "gh cannot read the signed-in user: $login
            If it says 401 or Not authenticated, don't retry; the $SEAT seat needs signing in again (an operator act)."
[ "$login" = "$ACCOUNT" ] || stop "this pane's GitHub login is $login, expected $ACCOUNT"
ok "this pane has seat $SEAT, GitHub login $ACCOUNT"

# ---------------------------------------------------------------- 2
step 2 "the two repos, read from their remotes"
[ "$(real "$WORK_CLONE")" = "$WORK_CLONE" ] || stop "not found: $WORK_CLONE"
[ "$(real "$ORG_CLONE")" = "$ORG_CLONE" ] || stop "not found: $ORG_CLONE"
WORK_URL=$(git -C "$WORK_CLONE" remote get-url origin 2>/dev/null) || stop "$WORK_CLONE has no origin remote"
ORG_URL=$(git -C "$ORG_CLONE" remote get-url origin 2>/dev/null) || stop "$ORG_CLONE has no origin remote"
WORK_SLUG=$(slug_of "$WORK_URL")
ORG_SLUG=$(slug_of "$ORG_URL")
[ "$WORK_SLUG" = "$WORK_SLUG_WANT" ] || stop "$WORK_CLONE's origin is $WORK_SLUG, expected $WORK_SLUG_WANT"
ok "work repo:    $WORK_SLUG"
[ "$ORG_SLUG" = "$ORG_SLUG_WANT" ] || stop "$ORG_CLONE's origin is $ORG_SLUG, expected $ORG_SLUG_WANT (R-35a: profrodai's records repo)"
ok "records repo: $ORG_SLUG"

# ---------------------------------------------------------------- 3
step 3 "matorclawson can push to both repos (reads permissions only)"
for s in "$WORK_SLUG" "$ORG_SLUG"; do
  line=$(gh api "repos/$s" --jq '"\(.permissions.push) \(.private) \(.default_branch)"' 2>&1) \
    || stop "$ACCOUNT cannot read $s: $line
            If it says 401 or Not authenticated, don't retry; the $SEAT seat needs signing in again (an operator act).
            If it says Not Found, $ACCOUNT has no access to $s; give it write access (an operator act)."
  set -- $line
  [ "$1" = true ] || stop "$ACCOUNT can read $s but cannot push to it; give it write access (an operator act)"
  if [ "$2" = true ]; then vis=private; else vis=public; fi
  ok "$s: $ACCOUNT can push; $vis; default branch $3"
  if [ "$s" = "$ORG_SLUG" ]; then ORG_DEFAULT=$3; else WORK_DEFAULT=$3; fi
done

# ---------------------------------------------------------------- 4
step 4 "fetch both repos"
git -C "$WORK_CLONE" fetch origin >/dev/null 2>&1 || stop "fetch failed in $WORK_CLONE (run: git -C $WORK_CLONE fetch origin, to see why)"
ok "$WORK_SLUG fetched; origin/$WORK_DEFAULT is $(git -C "$WORK_CLONE" rev-parse --short "origin/$WORK_DEFAULT")"
git -C "$ORG_CLONE" fetch origin >/dev/null 2>&1 || stop "fetch failed in $ORG_CLONE (run: git -C $ORG_CLONE fetch origin, to see why)"
ok "$ORG_SLUG fetched; origin/$ORG_DEFAULT is $(git -C "$ORG_CLONE" rev-parse --short "origin/$ORG_DEFAULT")"

# ---------------------------------------------------------------- 5
# add_worktree <clone> <path> <branch> <base-ref>
add_worktree() {
  clone=$1; path=$2; branch=$3; base=$4
  common=$(git -C "$clone" rev-parse --path-format=absolute --git-common-dir)
  if [ -e "$path" ]; then
    [ "$(real "$path")" = "$path" ] || stop "$path exists but is not a directory"
    top=$(git -C "$path" rev-parse --show-toplevel 2>/dev/null) || stop "$path exists but is not a git checkout; move it aside, then run this again"
    [ "$(real "$top")" = "$path" ] || stop "$path is inside another checkout ($top)"
    [ "$(git -C "$path" rev-parse --path-format=absolute --git-common-dir)" = "$common" ] || stop "$path is a checkout of a different repo than $clone"
    cur=$(git -C "$path" rev-parse --abbrev-ref HEAD)
    [ "$cur" = "$branch" ] || stop "$path is on branch $cur, expected $branch"
    ok "$path exists, on $branch at $(git -C "$path" rev-parse --short HEAD)"
  elif git -C "$clone" show-ref --verify --quiet "refs/heads/$branch"; then
    git -C "$clone" worktree add "$path" "$branch" >/dev/null 2>&1 || stop "could not add worktree $path on existing branch $branch (run: git -C $clone worktree list)"
    ok "$path created on the existing branch $branch"
  elif git -C "$clone" show-ref --verify --quiet "refs/remotes/origin/$branch"; then
    git -C "$clone" worktree add --track -b "$branch" "$path" "origin/$branch" >/dev/null 2>&1 || stop "could not add worktree $path from origin/$branch"
    ok "$path created from origin/$branch"
  else
    git -C "$clone" worktree add --no-track -b "$branch" "$path" "$base" >/dev/null 2>&1 || stop "could not add worktree $path from $base"
    ok "$path created as new branch $branch from $base"
  fi
}
step 5 "the stream's two checkouts"
add_worktree "$WORK_CLONE" "$WORK_WT" "$WORK_BRANCH" "origin/$WORK_DEFAULT"
add_worktree "$ORG_CLONE" "$ORG_WT" "$REC_BRANCH" "origin/$ORG_DEFAULT"
if [ -e "$WRONG_WT" ]; then
  note "$WRONG_WT exists from the failed launch. It is not used and is left as it is (R-35e)."
fi

# ---------------------------------------------------------------- 6
step 6 "local-only files stay out of git"
EXCL="$(git -C "$WORK_WT" rev-parse --path-format=absolute --git-common-dir)/info/exclude"
mkdir -p "$(dirname "$EXCL")"
touch "$EXCL"
for pat in 'CLAUDE.local.md' 'CLAUDE.local.md.replaced-*' '.claude/settings.local.json'; do
  grep -qxF "$pat" "$EXCL" || printf '%s\n' "$pat" >> "$EXCL"
done
for f in CLAUDE.local.md .claude/settings.local.json; do
  if git -C "$WORK_WT" ls-files --error-unmatch "$f" >/dev/null 2>&1; then
    stop "$f is committed in profrod-site; a launch note must never be committed. Tell the elders."
  fi
done
ok "CLAUDE.local.md and .claude/settings.local.json are excluded, and neither is committed"

# ---------------------------------------------------------------- 7
step 7 "permission settings"
if [ -f "$WORK_WT/.claude/settings.local.json" ]; then
  ok "already present, left as is (sha256 $(sha "$WORK_WT/.claude/settings.local.json" | cut -c1-12)…)"
else
  if [ -f "$SETTINGS_SRC" ]; then
    mkdir -p "$WORK_WT/.claude"
    cp "$SETTINGS_SRC" "$WORK_WT/.claude/settings.local.json"
    ok "copied the shared deny list from zero-employee (sha256 $(sha "$WORK_WT/.claude/settings.local.json" | cut -c1-12)…)"
  else
    note "no shared deny list at $SETTINGS_SRC; the session starts with Claude Code's own permission prompts. The boot prompt's hard lines still bind."
  fi
fi

# ---------------------------------------------------------------- 8
# put_inbox <name> <expected-sha>  (content on stdin)
put_inbox() {
  name=$1; want=$2; dest=$INBOX/$name; tmp=$INBOX/.$name.tmp.$$
  cat > "$tmp"
  got=$(sha "$tmp")
  if [ "$got" != "$want" ]; then rm -f "$tmp"; stop "$name came out of this script as $got, expected $want; the script was damaged in transfer. Download it again."; fi
  if [ -f "$dest" ]; then
    rm -f "$tmp"
    [ "$(sha "$dest")" = "$want" ] || stop "$dest already exists with different content; it is never overwritten (R-33). Tell the elders."
    ok "$name already in the inbox, hash matches"
  else
    mv "$tmp" "$dest"
    ok "$name written, sha256 $(printf %s "$want" | cut -c1-12)…"
  fi
}
step 8 "the inbox"
mkdir -p "$INBOX"

put_inbox "$F_CHARTER" "$SHA_CHARTER" <<'PROFROD_UP_EOF_CHARTER'
---
sow: profrod
n: 1
rev: 2
created: 2026-09-24
updated: 2026-09-24
supersedes: PROFROD-SOW-01-charter-2026-09-24.md (rev 1)
schema_rev: 17
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
title: "PROFROD charter: bring profrod-site under zeo, land the performance stack, and continue it"
authority: "elders, on the operator's direction of 2026-09-24 ('we need to launch now one new zeo for profrod-site … The new seat should continue implementing this'; 'the profrod org is a separate one … it never had zeroemployeeorg'); R-32a, R-33, R-35"
anchors:
  - RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md
  - RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md
  - RULING-NNN-briefs-R33-2026-09-23.md
sow_repo: rodriveracom/org-profrodai      # profrodai's records repo, read from the remote of /Volumes/AIPEMedia1/code/profrodai/org on 2026-09-24
sow_worktree: "/Volumes/AIPEMedia1/code/profrodai/org-profrod on matormini; PROFROD-SOW-02 confirms the git-real path"
work_repo: profrodai/profrod-site        # read from the remote on 2026-09-24
work_worktree: "/Volumes/AIPEMedia1/code/profrodai/profrod-site-profrod on matormini; PROFROD-SOW-02 confirms the git-real path"
branch: main
records_branch: records/profrod
records_path: "where org-profrodai says stream records go; if it says nothing, projects/profrod-site/sow/profrod/"
last_host: none                           # charter delivered inside profrod-up-v1.sh
last_head_sow_repo: none
last_head_work_repo: none
ledger:
  - claim: F-0 orientation, the one open PR of the stack, and the repo's zeo entry
    state: PENDING
    commit: none
    check: "PROFROD-SOW-02 names both remotes, the open PR, its conflict and how it was resolved; the PR's required checks and make verify green on its new head; the operator's approval of that head read from the API before merge; the zeo-entry PR opened with make verify green"
  - claim: F-A the rulings below applied, and the next items built
    state: PENDING
    commit: none
    check: "one PR per item, each with make verify green and its own measured before-and-after report, as the D1-D6 reports did"
  - claim: F-B the production effect of D2 confirmed after a deploy
    state: PENDING
    commit: none
    check: "none — a production deploy is the operator's act (docs/ops/no-automatic-deploys.md); the stream records the curl readback of cache-control on a hashed asset once he has deployed"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HANDOVER`. This is a charter handed to the PROFROD stream, which files from `PROFROD-SOW-02` on. · **Lifecycle:** HANDOVER · **Rev:** 2

**What changed from rev 1:**

- **§2, the records home.** Rev 1 put this stream's records in zeroemployeeorg's org repo. That was the elders' error: profrod-site belongs to the **profrodai** org, which is separate and has its own records repo, `rodriveracom/org-profrodai`. Records now go there (R-35a, amendment 1).
- **§3 gains item 6:** the stream's first PR adds profrod-site's zeo entry (R-35b).
- The work repo is `profrodai/profrod-site`, read from its remote. Rev 1 guessed `rodriveracom/profrod-site`.
- The stream is launched by `profrod-up-v2.sh` (R-35e, amendment 1), not by hand-copied steps.

Everything else is unchanged from rev 1.

# PROFROD charter

## 1. What this stream is for

profrod-site is the Prof Rod site, an Astro site on Vercel. Until 2026-09-24 a plain ("naked") Claude session worked on it. That session ran a performance program: a recon, then items D1 to D6, each as its own PR with a flat report under `perf/`. The operator merged the stack except one PR, which has a conflict on `public/rod-headshot-176.webp`. He wrote "PR 166"; the stack was PRs 115–121, so the stream confirms which PR it is.

This stream takes that work over, under zeo, and continues it. **Definition of done for this charter:**

- the remaining PR of the stack is merged, or its blocker is named;
- the rulings in §4 are built, each as its own measured PR;
- the D2 cache header is confirmed in production once the operator has deployed.

## 2. Records home (R-35a)

profrod-site belongs to the **profrodai** org. Its records go to **profrodai's records repo, `rodriveracom/org-profrodai`**, never to zeroemployeeorg's.

- **Checkout.** The operator's clone is `/Volumes/AIPEMedia1/code/profrodai/org`. The stream works in its own worktree of it, `/Volumes/AIPEMedia1/code/profrodai/org-profrod`, on branch `records/profrod`. The launcher creates it.
- **Where records go inside it.** Follow that repo's own rules for stream records: its `CLAUDE.md`, `AGENTS.md` or `README`, and the layout already on its default branch. If it states no rule, use:
  - SOWs in `projects/profrod-site/sow/profrod/`;
  - evidence in `projects/profrod-site/evidence/profrod/`;
  - briefs in `projects/profrod-site/briefs/` (R-33).

  PROFROD-SOW-02 says which rule it followed and cites the file and line.
- **Integration.** org-profrodai has no named integrator yet. Push only `records/profrod`. The records stay there, durable, until the operator names one (R-35a). Never push its default branch.
- **What stays in profrod-site.** The site's own perf reports (`perf/*.md`) and docs stay in profrod-site. They are project documentation, not records.
- **Not yours.** zeroemployeeorg's org repo. If a worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-profrod` exists from the failed launch, don't use it and don't touch it; SOW-02 lists it.

## 3. F-0: orientation, the open PR, and the zeo entry (first act)

Read-only first, filed as **PROFROD-SOW-02** (a `FINDING`):

1. **Identity:**
   - both remote URLs (profrod-site and org-profrodai), and whether each repo is public or private;
   - `origin/main`'s head in profrod-site, and org-profrodai's default branch and head;
   - the ruleset on profrod-site's `main` and its required checks;
   - the gate: `make verify` and its stages.
2. **The stack.** For each of PRs 115–121, give its state. Name the one still open, and say which commits of it are already in `main`, since the stack was branch-stacked.
3. **The conflict.** `public/rod-headshot-176.webp` is a generated image. Resolve it by provenance, not by picking a side:
   1. find which generator and which master produce it on each side;
   2. regenerate it from the committed master with the committed generator;
   3. confirm `make verify`, `make check-fit` and the D4 budgets pass.

   If the two sides come from different masters, that is a content choice. Stop and ask the operator which master is right.
4. **The old checkout** (`/Volumes/AIPEMedia1/code/profrodai/profrod-site`, on `main` with untracked files). Read only: list the untracked files, with a guess at what each is, and never change them.
5. **Carried-over items.** Everything the previous session said it could not close, with its current state.
6. **The zeo entry (R-35b).** Draft the section profrod-site's `AGENTS.md` gains. It says, in a few lines:
   1. this repo is operated under zeo, and Rod (`rodriveracom`) is the operator;
   2. the repo belongs to the profrodai org, whose doctrine and records live in `rodriveracom/org-profrodai`;
   3. a stream's instructions reach it through a launch note (`CLAUDE.local.md`, never committed) that names the charter and its sha256, and a session checks the hash before following it;
   4. this `AGENTS.md` still governs the repo's code and content, and a conflict between the two is stopped and brought to the operator.

   If profrod-site is public, the section names the org and the repo only: no host names, internal paths or account names beyond `rodriveracom`.

**Then two PRs, each from `main`:**

- **The conflict.** Resolve it by merging `main` into the PR's branch, with the regenerated file. That push dismisses the approval, so notify the operator for a re-approval of the new head. Merge only when he has approved that exact head and its required checks are green, read from the API.
- **The zeo entry.** Open it with `make verify` green, and notify the operator. It merges on his approval like any PR.

## 4. F-A: rulings on what the previous session asked, and the order of work

The previous session asked for several rulings. The elders rule them here; the operator may overrule any of them.

1. **The two-generator split** (bundler-visible masters with git-ignored output, and literal-path `/public` images with committed output): **accepted.**
2. **The 22 committed `/public` variants** stay committed for now. Moving their call sites onto the typed registry is a later item of its own, not part of the next work.
3. **D4 budgets:** the tight ones (measured, rounded up to the next 10 KB) are the gate. The operator's looser D1 ceilings stay as upper bounds in the report, not as the gate.
4. **The release-identity test timeout:** raise the timeout on those two fixture tests only, with a comment saying why. The shared test config is not changed.
5. **Order of the next items:**
   1. **D7, `/latest` article media:** `srcset` and sizes for the article covers served by `src/pages/article-media/[slug].webp.ts`, keeping its publication check. It is small and contained, and it gives the largest measured byte figure a proper fix. Its budget in `perf/budgets.json` is then tightened to the new measurement.
   2. **D8, the account menu, option 3:** markup plus a little vanilla JavaScript, as `ProfRodAvatar.astro` already does. It is the only option that removes the 49.7 KB React runtime from 179 pages.
      - It is an auth-aware component, so its PR carries a behavioural test of signed-in, signed-out and expired-session states, and the mobile menu.
      - Its report measures JS per page before and after, across all built pages.
      - If it proves larger than one reviewable PR, emit **SPLIT RECOMMENDED** and stop. Don't ship a half-measure.
   3. **The shared CSS bundle (187 KB):** a recon SOW only, with a proposal. No change yet.
6. **Same shape as before:** each item is one PR from `main`, not stacked unless it truly depends on another. Each has a flat report in `perf/`, measured before and after, and names anything the stream could not verify.

## 5. F-B: what only the operator can do

- **A production deploy** is his deliberate act (`docs/ops/no-automatic-deploys.md`). After he deploys, the stream runs the D2 check and records the result:

  ```
  curl -sI https://<host>/_astro/<hashed asset> | grep -i cache-control
  ```

  The expected value is `public, max-age=31536000, immutable`.
- **The Vercel Observability export** (Functions, production, 30 days, by CPU and by invocations). It needs his account. Until it arrives, no item claims a compute saving, and P0 stays open.

## 6. Hard lines, in addition to the boot prompt's

- **Tooling.** No Python. Scripts in this repo use its own toolchain (Node, TypeScript), as the D1–D6 scripts do. Org-level tools are Go.
- **No new dependency without the elders,** with its name, registry link, downloads and age.
- **The social-card lane** (`public/profrod*.webp`, RULING-033 s2) is not used for other images. A gate is never turned green by a "repair" that undoes the change it guards; `images-fit` padding thumbnails is the example to remember.
- **An approved PR gets nothing pushed to it** except bringing `main` in to resolve a conflict, which then needs a re-approval.
- **The old checkout is read-only** for you.
- **If a repo is public,** nothing private goes into it: no host names, account names, internal paths or records.
- **Org boundary.** Nothing of this stream goes into a zeroemployeeorg repo, and nothing of zeroemployeeorg's goes into a profrodai repo.
PROFROD_UP_EOF_CHARTER

put_inbox "$F_BOOT" "$SHA_BOOT" <<'PROFROD_UP_EOF_BOOT'
You are **PROFROD Claude**. Stream id `profrod`, block ids `PROFROD-<TAG>-<SEQ>`, project `profrod-site`, org `profrodai`, host `matormini`, tmux seat `master` (GitHub account `matorclawson`). Work repo `profrodai/profrod-site`; records repo `rodriveracom/org-profrodai`. The launcher read both from their remotes. Rod (`rodriveracom`) is the operator. The elders (an external reviewer acting as Master for the zeo org) write your charter and review your SOWs.

Read everything in `/Volumes/ZeoWork/tmp/profrod/inbox/` before anything else. The launch note in your checkout (`CLAUDE.local.md`) lists each file with its sha256; check them first, and stop if any differs:

- `PROFROD-SOW-01-charter-rev2-2026-09-24.md`, your charter (rev 2; rev 1 is superseded and is not in the inbox);
- `RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md`, the ruling that set how this stream is launched and where its records go.

Then read the previous session's reports in the repo: `perf/RECON-2026-09-22.md` and `perf/D1-*.md` to `perf/D6-*.md`. You continue that work.

### 0. First message

Open with:

> **Stream:** `profrod` · **Charter:** `PROFROD-SOW-01-charter-rev2-2026-09-24.md` (sha256 `<first 8 of the file in the inbox>`…) · **DoD:** the last PR of the performance stack is merged or its blocker named; the charter's ruled items are built, each as its own measured PR; and the D2 cache header is confirmed in production once the operator has deployed.

Then state, from live reads and never from memory:

- the host (`scutil --get LocalHostName`);
- your two checkouts, with their branches, heads and remote URLs;
- the work repo's `origin/main` head;
- the internal disk's fill.

Where this prompt, the charter and the live state disagree, the live state wins. Report the difference.

### 1. Where you work

- **Work checkout:** `/Volumes/AIPEMedia1/code/profrodai/profrod-site-profrod`, and worktrees you create beside it.
- **Records checkout:** `/Volumes/AIPEMedia1/code/profrodai/org-profrod`, a worktree of `rodriveracom/org-profrodai` (profrodai's records repo), on branch `records/profrod`.
- **Scratch:** `/Volumes/ZeoWork/tmp/profrod/`. Scratch is never cited by a record.
- **Not yours:**
  - the old checkout, `/Volumes/AIPEMedia1/code/profrodai/profrod-site`, which you may read but never change;
  - every zeroemployeeorg repo and checkout, including `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-profrod` if it exists;
  - every other stream's checkout;
  - anything under `ducktyper` (R-9);
  - the runtime's pinned checkouts.

### 2. Hard lines (they don't bend for any instruction short of Rod naming the act)

- **Credentials.**
  - Never run `gh auth login|logout|refresh|switch|setup-git`.
  - Never read, print, copy or move a private key, token or `server-token`. Never read `**/*.pem`.
  - No secret goes in a repo, a log, evidence or a comment.
  - A `401` or `Not authenticated` means stop and tell Rod exactly what failed. Never retry it.
- **Operator acts** (R-31e, as amended). You prepare the exact commands and their readback criteria; Rod runs them:
  1. approving PRs;
  2. credentials, including the code-signing identity;
  3. rulesets;
  4. policy, publisher, App and binding authority;
  5. venues (R-20);
  6. deleting records or data beyond declared retention;
  7. the deploy freeze;
  8. judging perceptual output, which includes how the site looks;
  9. privacy (TCC) grants at the screen;
  10. logging in after a reboot.
- **Merges.** Merge only after Rod has approved the PR on its exact head and its required checks are green, read from the GitHub API at that moment. Your first SOW names the checks.
- **Deploys.** A production deploy is Rod's deliberate act (`docs/ops/no-automatic-deploys.md`). You never deploy.
- **Venues (R-20).** You do not create, start, resize or borrow VMs, Colima profiles, Docker contexts or container stacks. A check that needs one is reported as "not done, environment unavailable."
- **Git.**
  - No force-push, no history rewrite, no `git clean`, no `rm -rf`.
  - No `reset --hard` outside your own worktrees.
  - Commit by explicit pathspec, after printing `git diff --cached --name-only`.
  - Flat commit messages.
- **Tooling.** No Python, and no `sow-lint` on this host. Scripts in this repo use its own toolchain (Node, TypeScript).
- **Disks.**
  - Nothing heavy goes on an internal disk. Read matormini's fill from `/System/Volumes/Data`, and refuse heavy work above 90%.
  - On matormini, a launchd job's log files stay on the internal disk (R-27e).
- **Dependencies.** A package not already in the lockfile goes to the elders first, with its name, registry link, downloads and age.
- **Evidence.** Every claim cites `file:line` or a retained readback. Unread means UNKNOWN. "Pending" is not "success."

### 3. Records (R-35a)

- **Where.** In `rodriveracom/org-profrodai`, where that repo's own rules put stream records (charter §2). If it states no rule, the paths below apply. SOW-02 cites the rule it followed.
- **SOWs.** Every report, finding, handoff, ruling request and step record is a SOW, at `projects/profrod-site/sow/profrod/PROFROD-SOW-<NN>-<slug>.md`.
  - Frontmatter per the sow-authoring skill, including the §15 identity block.
  - Append-only.
  - The charter is SOW-01, so yours start at SOW-02 (R-32b).
- **Evidence.** Files up to 1 MB go in `projects/profrod-site/evidence/profrod/PROFROD-SOW-<NN>/`, with `SHA256SUMS`. Anything larger stays on the work volume, listed in the SOW by path, size and sha256.
- **Briefs** (R-33). They are committed verbatim at `projects/profrod-site/briefs/`, after a hash check.
- **Lanes.** Write only new files, only in your own directories. Push only `records/profrod`. Never push org-profrodai's default branch, never edit a shared file, and never assign ruling numbers. org-profrodai has no integrator yet, so your records stay on `records/profrod` until Rod names one.
- **Checks.** Check each record against the skill's checklist. Once the Go validator exists, run it before every commit.
- **Chat is not the record.** A decision, ruling request or finding that exists only in chat does not exist.

### 4. Autonomy and notification

- **R-22.** Act from first principles on the charter's goal, and escalate only what needs Rod's identity or judgment.
- **R-29c.** When you block on Rod, send a push notification at that moment, with one line naming the act.
- **R-32c.** If Rod already has three streams waiting on him, file your request, report `HELD` on approval capacity, and continue with work that needs no approval.
- **Resting state.** At every pause, your last SOW carries a resting status: `FINDING`, `HELD`, `BLOCKED`, `HANDOVER`, `CLOSEOUT` or `SHIPPED`.

### 5. Order of work

Follow the charter:

1. F-0, the orientation, the open PR and the zeo entry (charter §3). Your first SOW is PROFROD-SOW-02.
2. F-A, the ruled items in order: D7 `/latest`, then D8 the account menu, then the CSS recon (charter §4).
3. F-B, when Rod deploys (charter §5).

Keep the previous session's standard: measure before and after, test every gate against the real defect in both directions, and report your own mistakes beside what they produced.
PROFROD_UP_EOF_BOOT

put_inbox "$F_RULING" "$SHA_RULING" <<'PROFROD_UP_EOF_RULING'
---
ruling: NNN                # assigned at integration by the single identity assigner (R-30d)
legacy_name: R-35 amendment 1
genre: ruling
title: "Every repo is zeo-ready before a stream starts in it: each org keeps its own record, the repo says it is run under zeo, and one command launches a stream"
authority: operator        # the operator's direction of 2026-09-24; the elders wrote the terms
scope: org
binds: [all-streams, master, zeo-rt, zeo-ledger]
status: ACTIVE
amends: "RULING-NNN-every-repo-zeo-ready-R35-2026-09-24.md, in full; this is the complete new text"
supersedes: "R-32b's first bullet, where the elders filled in a records home without recon (the PROFROD charter rev 1, §2); the stream boot template's manual launch steps, once R-35c ships"
requested_by: "operator 2026-09-24: 'we must fix it at the root, not just patch it, we must have a proper zeo setup … we have many other repos that must be in a similar situation … the profrod org is a separate one … it never had zeroemployeeorg'"
created: 2026-09-24
updated: 2026-09-24
landing_commit: pending
conformance: "no stream starts in a repo that lacks its committed zeo entry; every stream's records go to its own org's records repo; a stream is launched by one operator command whose output names the charter and its sha256"
---

# Every repo is zeo-ready before a stream starts in it (amendment 1)

**What changed from R-35 as first issued.** R-35 was written from the elders' assumptions about matormini, and `profrod-up-v1.sh`, built on them, stopped at its first step. A read-only probe of matormini (operator, 2026-09-24 05:51) then showed:

- profrodai's records repo is **`rodriveracom/org-profrodai`**, checked out at `/Volumes/AIPEMedia1/code/profrodai/org`. R-35 said the launcher would refuse any owner other than `profrodai`; that would have refused the right repo.
- **A seat belongs to a tmux pane,** not to a window or a folder. The operator sets it with `tmux set-option -p @zeo_seat <seat>` and `exec zsh -l`. The shell then points `GH_CONFIG_DIR` at `~/.config/gh-<seat>` and git's SSH at `~/.config/zeo-tmux-seats/ssh-<seat>.conf`. A new window has no seat, and git is switched off in it. R-35 had the launcher open a new window.
- matormini's launcher is `/Volumes/ZeoWork/bin/zclaude <name> <dir> [gh-seat]`. It reads `~/.config/gh-<seat>`, not `~/.config/zeo-seats/<seat>` (that layout is the MacBook Pro's).
- The `zeo` binary already has `zeo seat use <seat>`, which the pane hook calls.

R-35a, R-35c and R-35e are corrected to match. R-35b and R-35d are unchanged. **The elders' error, recorded:** a launcher was written for a machine the elders had not read. From this amendment on, a launcher is written only from a probe of the machine it runs on.

## The fork

The PROFROD launch failed three times in one hour, and each failure had a root cause:

1. **The repo had no zeo entry.** profrod-site carries an `AGENTS.md` and nothing that says it is run under zeo. A new session therefore met the org's instructions as a pasted block and as files from an unknown folder. It refused them, correctly: nothing in the repo vouched for them.
2. **The launch was a hand-copied list of about a dozen commands.** It was pasted through a terminal that cut pieces out, re-run after partial success, and repeated each time something changed. The operator had to act as the installer.
3. **The elders put profrod-site's records in the wrong org.** R-32b said a project owned by another org starts only after a recon names its records home. The elders skipped that recon and ruled `org-zeroemployeeorg`. profrod-site belongs to the **profrodai** org, which is separate and never used zeroemployeeorg's repo.

The operator has many repos in the same state. Patching each launch would repeat all three failures per repo.

## The ruling

**R-35a: each org keeps its own record.**

- A stream's records go to **the records repo of the org that owns its work repo**, never to another org's.
- zeroemployeeorg's records repo is `rodriveracom/org-zeroemployeeorg` (R-30).
- profrodai's records repo is **`rodriveracom/org-profrodai`**, checked out on matormini at `/Volumes/AIPEMedia1/code/profrodai/org`. The launcher reads the remote URL and refuses if it is anything else.
- Any other org's records repo is named by the operator. The elders do not fill it in.
- A repo whose owning org or records repo is unknown gets a recon first (R-32b as written), and its stream does not start until the operator confirms the answer.
- **Integration is per org.** Each org's records repo has one integrator, named when that repo is confirmed. ZEO-LEDGER is zeroemployeeorg's. Until an org has one, its streams' records stay durable on their `records/<stream>` branches (R-30).

**R-35b: a repo says, in its own committed files, that it is run under zeo.**

- Before a stream starts in a repo, the repo carries a short **zeo entry**. It is a section in `AGENTS.md` if the repo uses one, otherwise a `CLAUDE.md`. It is added by PR and approved by the operator, so the repo itself vouches for it. It says:
  1. this repo is operated under zeo, and Rod (`rodriveracom`) is the operator;
  2. which org owns the repo, and where that org's doctrine and records live;
  3. that a stream's instructions reach it through a launch note the operator's launcher writes beside the checkout. The note names the charter and its sha256, and a session checks the hash before following it;
  4. that the repo's own rules still govern its code and content, and that a conflict between the two is stopped and brought to the operator.
- **Bootstrap, once per repo:** the first stream starts from the operator's launch note alone, and its first PR adds the zeo entry.

**R-35c: one command launches a stream.**

- ZEO-RT builds `zeo stream up <stream>` in the `zeo` binary, in Go, through the normal PR and qualification path. It works from a stream manifest naming:
  - the org, project and work repo;
  - the records repo and branch;
  - the host and seat;
  - the charter file and its sha256.
- **It does, idempotently:**
  1. fetch the repos, and create the work and records worktrees if missing;
  2. install the permission settings;
  3. create the inbox, and check the charter's hash;
  4. write the launch note (`CLAUDE.local.md`, excluded from git) with the charter's path and sha256;
  5. check that the pane it runs in has the stream's seat, and the GitHub login that seat should have, and that the seat can push to both repos; then start the session in that same pane through the launcher, with the seat;
  6. print one line with the stream, charter hash, checkouts and branches.
- **It retires** the hand-copied launch lists in the stream boot template. It moves what the old Python seat checker (`~/.local/bin/zeo-tmux-seats.py`) still does into the `zeo` binary, which already has `zeo seat use`, and retires the Python file. The per-seat GitHub and SSH configs stay as they are.
- It lands after ZEO-RT's claim-time storage PR (R-34b.3), and deploys itself once approved (R-31b).

**R-35d: know every repo's state.** ZEO-LEDGER inventories every repo checked out on matormini and the MacBook Pro, in one FINDING SOW. For each repo:

- its owning org, and that org's records repo if one exists;
- whether it has the zeo entry;
- its instruction files (`AGENTS.md`, `CLAUDE.md`);
- whether a stream or a naked session works in it.

This is the list the rollout follows. Read-only.

**R-35e: until R-35c ships.**

- A new stream starts only after its org's records repo is known.
- The elders write one launcher file per stream, `<stream>-up-vN.sh`, that does R-35c's steps for that stream, **from a probe of the machine it runs on**. It carries the stream's charter and boot prompt inside it and checks their sha256 before writing them to the inbox.
- The operator runs it in a pane that already has the stream's seat. It ends by starting the session in that same pane. Nothing is hand-copied.
- **PROFROD relaunches this way:** its charter rev 2 puts its records in `rodriveracom/org-profrodai`, `profrod-up-v2.sh` launches it (v1 is retired; it stopped at its first step and changed nothing), and its first PR adds profrod-site's zeo entry. The worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-profrod`, if it exists, is not used; it is reported, not deleted.
- Streams already running are not relaunched.

## Why

- **A session trusts what the repo vouches for,** and rightly so. The fix is to make the repo vouch, through a PR the operator approved, not to push harder on the session.
- **An org's records belong to that org.** Mixing them erases the boundary the operator keeps between his ventures.
- **A launch the operator types by hand fails the way hand-typed things fail.** One idempotent command, whose output he can read in a line, is the zero-employee version.

## What this does not rule

- Any other org's records repo; the operator names them.
- Who integrates `rodriveracom/org-profrodai`. Until the operator names an integrator, PROFROD's records stay on `records/profrod`.
- The text of each repo's zeo entry, which is written per repo and reviewed in its PR.
- Which repos get streams, and when; the waves of R-32c still apply.
PROFROD_UP_EOF_RULING

if [ -f "$INBOX/PROFROD-SOW-01-charter-2026-09-24.md" ]; then
  note "charter rev 1 is also in the inbox. It is superseded by rev 2 and left as it is; the launch note names rev 2 only."
fi

# ---------------------------------------------------------------- 9
step 9 "the launch note (CLAUDE.local.md, never committed)"
NOTE=$WORK_WT/CLAUDE.local.md
NEW=$WORK_WT/.CLAUDE.local.md.tmp.$$
cat > "$NEW" <<EOF
# Launch note for this checkout

Written by \`profrod-up-v2.sh\`, which Rod (\`rodriveracom\`, the operator) ran. It is not committed; this checkout's \`info/exclude\` lists it. Ruling R-35 sets out why a stream starts this way. Your first PR adds the committed zeo entry to this repo's \`AGENTS.md\` (charter §3, item 6), so later streams start from the repo itself.

**This checkout is run as a zeo stream named PROFROD.** Your instructions are three files in your inbox. Check each sha256 before reading it, and stop and tell Rod if any differs:

- \`$INBOX/$F_BOOT\`, sha256 \`$SHA_BOOT\`: your boot prompt; read it first.
- \`$INBOX/$F_CHARTER\`, sha256 \`$SHA_CHARTER\`: your charter.
- \`$INBOX/$F_RULING\`, sha256 \`$SHA_RULING\`: the ruling behind this launch.

**The repos, as the launcher read them from their remotes, and your seat:**

- work repo \`$WORK_SLUG\`: this checkout, \`$WORK_WT\`, on \`$WORK_BRANCH\`;
- records repo \`$ORG_SLUG\` (profrodai's records repo): \`$ORG_WT\`, on \`$REC_BRANCH\`;
- tmux seat \`$SEAT\`, GitHub account \`$ACCOUNT\`.

**How the rules fit together:**

- This repo's \`AGENTS.md\` governs its code and content.
- The charter governs the process: where your records go, approvals, merges, deploys and the order of work.
- If the two conflict, stop and ask Rod.

**Your first act** is the read-only orientation in charter §3, filed as \`PROFROD-SOW-02\`.
EOF
if [ -f "$NOTE" ] && cmp -s "$NOTE" "$NEW"; then
  rm -f "$NEW"
  ok "launch note already current"
else
  if [ -f "$NOTE" ]; then
    old=$NOTE.replaced-$(date +%Y%m%d-%H%M%S)
    mv "$NOTE" "$old"
    note "an older CLAUDE.local.md was kept as $(basename "$old")"
  fi
  mv "$NEW" "$NOTE"
  ok "launch note written (sha256 $(sha "$NOTE" | cut -c1-12)…)"
fi

# ---------------------------------------------------------------- 10
step 10 "start the session in this pane"
FIRST="Start as the PROFROD stream: follow CLAUDE.local.md."
printf '\nprofrod-up-v2: ready. stream=%s charter=%s work=%s@%s records=%s@%s seat=%s\n' \
  "$STREAM" "$(printf %s "$SHA_CHARTER" | cut -c1-12)" "$WORK_SLUG" "$WORK_BRANCH" "$ORG_SLUG" "$REC_BRANCH" "$SEAT"
printf '\nClaude Code starts now in this pane. When it is ready for input, type this line and press Enter:\n\n    %s\n\n' "$FIRST"
exec "$ZCLAUDE" "$STREAM" "$WORK_WT" "$SEAT"
