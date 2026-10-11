---
sow: zeocore
n: 18
rev: a
supersedes: ZEOCORE-SOW-15-zeocore-release-plan-and-shared-release-cli.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "the Architect, msg-architect-20261010T193953Z-a27489: refile org #817 (SOW-15 revs b and c) as a new file, since #819 landed SOW-15 rev a and D2 refuses in-place edits. The content answers SOW-15's open question zeocore#15#consumers-on-checkouts and the Architect's DuckTyper correction"
cites: "ZEOCORE-SOW-15 rev a (on org main via #819); org #817 at f257b293 (withdrawn in favour of this file, approved there by the Architect, ans_e5fc4334); DuckTyper ans_64ab1653; zeocore #102 merge 5b44d074"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 2   # (1) zeocore release v0 with the PyPI adapter; (2) every consumer on a tagged release, ZBS off its checkout
next_three_acts: ["after the next zeocore release is cut from a tag, tell each pinned consumer its version", "build zeocore release v0 with the PyPI adapter (SOW-15 §2)", "cite ZEOAPP-SOW-163's pushed commit once zeoapp pushes it"]
done_when: "every consumer in §1 installs a tagged zeocore release, and ZBS has left its checkout"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow18
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow18-consumer-installs
last_host: matormini
last_head_sow_repo: 19b5557db
last_head_work_repo: 0a761a7e
---

# ZEOCORE-SOW-18: how each consumer installs zeocore (SOW-15 revs b and c, refiled)

This file supersedes ZEOCORE-SOW-15 (rev a, on org `main`) and changes no existing file. It carries the content of org #817's revs b and c word for word; the Architect approved #817 at `f257b293`. Everything else in SOW-15 rev a stands as written, including §3's proposed-v0 pin, which is unchanged.

The open question `zeocore#15#consumers-on-checkouts` is **RESOLVED** by §1.

## 1. Consumers, and CI from the lock

SOW-15 §1's line on CI now reads:

  - CI installs from `uv.lock` (`make sync`, `uv sync --locked`) rather than resolving the newest dependencies. #100's CI failure, pydantic 2.14 against the locked 2.13.4, showed that gap; zeocore #102 closed it (merge commit 5b44d074).

- **How each consumer installs zeocore today** (their answers, 2026-10-10; resolves `zeocore#15#consumers-on-checkouts`):

| Seat | Today | Moves by |
|---|---|---|
| zeocreator | PyPI pin `zeocore[runtime-host]==0.11.0`, hash-locked, `uv sync --frozen` | its own SOW-18: a bounded range once 0.14.0 qualifies |
| ZEOconnect | PyPI pin `zeocore[bluesky,google,youtube]==0.12.0`, hash-locked | a lock-update PR at the next tagged release it needs |
| zeonewsroom | PyPI pin `zeocore[http]==0.11.0`, hash-locked, `uv sync --locked` | one reviewed PR re-pinning zeocore and zeocreator |
| ZBS | **a checkout:** `uv run --project ../zeocore`, unpinned. Latent: the publish runner is off in the live studio | at the studio's next zeocore bump: `uv tool install zeocore==X.Y.Z`, then a PR drops the `../zeocore` default (with ZBS-SOW-127) |
| ZEO-RT, Rasa, ProfRod | no zeocore dependency; the records CLI is the pinned Go `zeo` binary | adopt the shared release command per their own plans (ZEO-RT-SOW-164, ProfRod SOW-212, Rasa release-artifacts SOW-01) |
| DuckTyper (its seat source) | no zeocore dependency in the seat's source (`592debf6`); the records CLI is the pinned Go `zeo` binary | its installed-release SOW-01 (org-ducktyper-ai `e6b39115`), pending zeocore v0 |
| ducktyper-ai `quackvideo` 0.2.0 | PyPI range `zeocore>=0.1.0` (and `zeocore[llms]` extras), locked to 0.1.0 | **dormant:** last commit `42a36dc`, 2026-08-19. A pinned release on its next change |
| ducktyper-ai `quackimage` 0.2.0 | PyPI range `zeocore>=0.1.0,<0.2`, locked to 0.1.0 | **dormant:** last commit `e2d219f`, 2026-08-19. A pinned release on its next change |
| ducktyper-ai `quacktutorial` 0.2.0 | PyPI range `zeocore>=0.1.0,<0.2`, locked to 0.1.0 | **dormant:** last commit `9c6e07e`, 2026-08-19. A pinned release on its next change |
| ducktyper-ai `quackresearch` 0.2.0.dev0 | PyPI pin `zeocore==0.6.0`, locked | **dormant:** last commit `fa39806`, 2026-09-05. A pinned current release on its next change |
| zeoapp | no zeocore dependency today | ZEOAPP-SOW-163, pending zeocore v0 |

  ZBS is the only consumer on a checkout, and it has a dated exit. No seat runs zeocore editable. The four ducktyper-ai packages resolve zeocore from PyPI with a `uv.lock`, so none is a checkout. Each is dormant, and "on its next change" is a proposal; the move is DuckTyper's to confirm, not an approved deadline.

DuckTyper confirmed the four package rows (`ans_64ab1653`) by reading each `pyproject.toml` and `uv.lock`, with matching heads and locks. It qualified "dormant": that is true for DuckTyper's own current work, the TypeScript comic, rig and diorama pipeline. It has not established whether another retained Quack seat runs these packages.

## 2. Status

2026-10-10, rev b: §1 records each consumer's install answer, so `zeocore#15#consumers-on-checkouts` is resolved. ZBS is the one checkout, latent, and leaves it at its next bump. #102 (CI from `uv.lock`) is merged. Plans now filed against §3's proposed-v0 pin, none claiming a shipped interface: ZEOAPP-SOW-163 (local, unpushed, sha256 `ccdedc28…`; its pushed commit is cited once zeoapp pushes it), ProfRod SOW-212 (org-profrodai `6c914275`), ZEO-RT-SOW-164 (records/zeo-rt `e047318d`, sha256 `863717f9…`).

2026-10-10, rev c, on the Architect's correction: §1's table no longer says DuckTyper has no zeocore dependency without qualification. That was true of the DuckTyper seat's source, but four ducktyper-ai packages on matormini declare zeocore: `quackvideo`, `quackimage`, `quacktutorial` and `quackresearch`. Each is a PyPI range or pin, locked from the registry; none is a checkout. Each is named with its locked version and a dormant note, and its move is proposed for DuckTyper to confirm. DuckTyper's installed-release SOW-01 is cited. `zeocore#15#consumers-on-checkouts` stays resolved: ZBS is still the only checkout.

2026-10-10, this file: SOW-15's later revisions are refiled as an addition on the Architect's ask. Two plans have also been filed against SOW-15 §3's proposed-v0 pin since rev c, neither claiming a shipped interface: DuckTyper's installed-release SOW-01 (org-ducktyper-ai `e6b39115`) and POMAR-SOW-25 (`256002ea`, org #815).
