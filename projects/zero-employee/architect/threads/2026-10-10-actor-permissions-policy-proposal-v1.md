# Actor permissions policy: proposal v1

**Created:** 2026-10-10 · **Status:** DRAFT, for the seats' input and then the operator's ruling · **Author:** the Architect
**Asked by:** the operator, 2026-10-10: "each claude seat seems to have different permissions on what they are allowed to do, some of them can't even open prs! We need to unify this and have a very structure policy by actors on what is it that they are allowed to do, their permissions, etc".

## 1. What is true today (measured on matormini, 2026-10-10)

There are 9 seat sessions here: architect, zbs (plus zbs-studio), zeo-ledger, zeoconnect, zeocore, zeocreator, zeomessenger and zeonewsroom. Other seats run elsewhere and were not measured: zeo-rt, ducktyper, profrod, rasa, zeoapp and pomar.

| Seat | Claude settings | `git push` | `gh` | Notes |
|---|---|---|---|---|
| zbs | settings.local.json: 19 allow, 17 deny | allowed (`git:*`) | allowed (`gh:*`) | denies force-push, `gh auth`, `gh secret`, `security`, `rm -rf`, `*.pem`, and edits in ducktyper |
| zeo-ledger | settings.local.json: 23 allow, 17 deny | allowed | allowed | same deny list as zbs, plus the Architect's wrapper allowed |
| zeocore | settings.json: 32 allow, 7 deny | **not allowed** | **not allowed** | git read/add/commit only; denies `.env`, publish, vercel |
| zeocreator | settings.json: 32 allow, 9 deny | **not allowed** | **not allowed** | as zeocore, plus deny on live publish |
| architect | no rules; constraints given by prompt | n/a | wrapper only, by instruction | gh-architect-v4: reads, and comments on seats' threads |
| zeoconnect, zeomessenger, zeonewsroom | no project rules | as the session prompts | as the session prompts | |

Launch modes differ too: one session runs `--permission-mode auto`, the others run the default mode.

- **Why some seats can't open PRs:** nothing allows `git push` or `gh pr create` for them, so every attempt waits for a prompt or is refused.
- **Why the others can do anything:** `gh:*` also allows `gh pr merge`, `gh api -X DELETE` and `gh repo edit`. Every seat authenticates as `matorclawson`.

## 2. The proposal: one policy, generated everywhere

**One source of truth:** `actors.yaml`, a reviewed file in the tools repository. Changes to it go through PRs the Architect reviews, and the operator rules on them. It names every actor, its role, its repositories and its branch prefix. **Every enforcement layer is generated from it,** never hand-edited:

1. **GitHub, the real wall:** App permissions per role, and rulesets per repository. Require a PR on default branches. No direct pushes. The merger is the only bypass of restrict-updates (amendment 3 r12).
2. **ZEOconnect's role topology (contract 1.4):** which principal may get which scoped token. It is derived from the same roles.
3. **Claude Code settings per seat:** `.claude/settings.json`, written by a generator, with a drift check that fails when a seat's file differs from what the policy produces.
4. **Codex and other runtimes:** the same rules in that runtime's own config. That part is zeo-rt's.

## 3. Roles and what each may do

| Capability | Stream seat | zeo-ledger (records) | zeo-rt (runtime) | Architect | Merger | Operator |
|---|---|---|---|---|---|---|
| read any repo it works with, GitHub reads | yes | yes | yes | yes | yes | yes |
| edit and commit in its own worktree | yes | yes | yes | its own repo only | no | — |
| **push to its own branch prefix** | **yes** | yes (records lanes) | yes | own repo only | no | — |
| **open and update a PR from its own branch** | **yes** | yes | yes | own repo only | no | — |
| comment on its own PRs and threads | yes | yes | yes | yes, on every seat's | no | — |
| review, and set `architect/approve` | no | no | no | **yes, only it** | no | — |
| merge | **no** | **no** | **no** | **no** | **only it**, with a ready receipt | reserved, break-glass |
| force-push, delete branches or tags, rewrite history | no | no | no | no | no | reserved |
| repo settings, rulesets, secrets, Actions secrets | no | no | no | no | no | **only the operator** |
| deploy, publish, release, tag | no | no | no | no | no | **only the operator** |
| read or print credentials (`.env`, `*.pem`, `security`, `gh auth`) | no | no | no | no | no | — |
| destructive local commands (`rm -rf`, `git clean`, `reset --hard`) | no | no | no | no | no | — |

- **Everyone gets the same baseline:** every seat can push its own branch and open a PR. That is the gap the operator saw.
- **No one but the merger merges,** and no one but the operator administers.
- **Additions per seat are named exceptions in `actors.yaml`,** each with its reason, for example zbs's colima commands. Nothing is granted silently.

## 4. What it does not solve yet

Every seat on matormini is the macOS user `rodbot` and logs in to GitHub as `matorclawson`. So any seat could bypass its own Claude settings and use another seat's power. Claude settings are therefore **guard rails, not a boundary**. The boundaries are the GitHub rulesets (layer 1) today, and per-seat principals tomorrow: za-architect, Pomar guests, and ZEOconnect tokens by role (council item 11).

## 5. Order of work, once ruled

1. The operator rules on §3.
2. zeo-rt and the Architect write `actors.yaml` and the Claude-settings generator, with a drift check. Every seat gets the baseline; zeocore and zeocreator can then open PRs.
3. GitHub rulesets are applied per repository from the policy. That is the operator's act, with a paste-ready guide.
4. zeoconnect's 1.4 role topology reads the same roles.
5. The seat Apps replace `matorclawson`, and the per-seat principals follow.
