---
sow: zeoapp
n: 4
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "operator directive 2026-09-25, zeoapp#2#q2-artifact-second-copy"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 8648c11c
last_head_work_repo: 6b4c5dae
next_three_acts:
  - "operator: empty the two Trashes when satisfied (§3), or restore any folder with Finder's Put Back"
  - "ZEOAPP: the renderer spike on eng-uk-0006 (ZEOAPP-SOW-03 §2.3)"
  - "steward and elders: the rulings ZEOAPP-SOW-03 asks for"
ledger:
  - claim: zeoapp-folders-nothing-unique-in-git
    state: FINDING
    commit: e23baac2
    check: "evidence ZEOAPP-SOW-04/extraction-repo.txt: all 281 commits reachable from any ref or reflog of zeoapp-extraction-20260918 (and its four worktrees) are ancestors of rodriveracom/zeoapp main 89062b82; newsroom-mock-clone.txt: all 21 commits of zeoapp-newsroom-mock-source-20260919 exist on GitHub rodriveracom/zeonewsroom, both heads ancestors of its main; zeoapp-folders-survey.txt: every work tree clean, nothing untracked or ignored, no stash"
    gate: "read-only recon; retained readback in evidence/zeoapp/ZEOAPP-SOW-04/"
  - claim: zeoapp-folders-preserved
    state: SHIPPED
    commit: e23baac2
    check: "evidence ZEOAPP-SOW-04/extraction-artifacts-disposition.txt: each of the 42 artifact files is copied (27, into evidence/zeoapp/ZEOAPP-SOW-04/extraction-artifacts-20260918/), byte-identical already in the records repo (8), or a bundle whose heads are all on zeoapp main (7); SHA256SUMS verifies; the 52 local tags (26 annotated, full text) and the one unreachable tree are kept as text in extraction-repo.txt; pushed to origin/records/zeoapp before any disposal"
    gate: "preserve, never discard (charter §3); pushed before disposal"
  - claim: zeoapp-folders-disposed-reversibly
    state: SHIPPED
    commit: 8648c11c
    check: "evidence ZEOAPP-SOW-04/disposal-readback.txt: the 7 folders sit in /Volumes/AIPEMedia1/.Trashes/501 and their 7 symlinks in ~/.Trash; only zeoapp (the naked checkout, untouched, status empty) and zeoapp-zeoapp remain under /Volumes/AIPEMedia1/code/zeroemployeeorg"
    gate: "the operator's authorization of 2026-09-25; /usr/bin/trash, reversible until the Trash is emptied"
  - claim: sow-02-self-correction
    state: FINDING
    commit: 8648c11c
    check: "evidence ZEOAPP-SOW-02/extraction-artifacts-inventory.txt lists 42 sha256 lines, not the 43 SOW-02 claimed; ls -l /Users/rodbot/code/zeroemployeeorg showed every zeoapp-* entry as a symlink into /Volumes/AIPEMedia1 (zeoapp-folders-survey.txt and disposal-readback.txt)"
    gate: "read-only recon"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the rulings ZEOAPP-SOW-03 asks for · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEOAPP-SOW-04: the zeoapp-* folders, preserved and disposed of

**What the operator authorized.** In chat on 2026-09-25 (quoted verbatim in ZEOAPP-SOW-03 §0.2 item 2), the operator said: "if you look there are multiple worktrees named zeoapp-, look, … we have definitely to clean that up and make sure that we are not losing there anything relevant, you are authorized to copy them, integrate them into your worktree and dispose of them".

**What this SOW covers:** every `zeoapp-*` folder under `/Volumes/AIPEMedia1/code/zeroemployeeorg`, except two:
- `zeoapp`, the naked session's checkout, which charter §3 says never to change;
- `zeoapp-zeoapp`, this stream's own worktree.

## 1. What the folders were

| Folder | What it was | What was unique in it |
|---|---|---|
| `zeoapp-extraction-20260918` | A standalone git repo, with no `origin`. Its remote `destination` is `https://github.com/rodriveracom/zeoapp.git`. It is the naked session's extraction workspace. | **Nothing in git.** All 281 commits reachable from any ref or reflog are ancestors of zeoapp `main` `89062b82`. Two leftovers were kept as text in `extraction-repo.txt`: its **52 tags** (zero-employee's `v0.1.0`…`v0.12.0`, the `zeo-app-*` playtest and review tags, and `recovery/*`, 26 of them annotated, with their full text), and **one unreachable root tree** whose `Makefile` blob differs from `main`'s only by merge-conflict markers. |
| `zeoapp-ci-observability-20260919`, `zeoapp-ci-release-20260919`, `zeoapp-extraction-review-20260918`, `zeoapp-newsroom-20260919` | Linked worktrees of that repo, on `codex/*` branches at `32025bec`, `44870d92`, `32025bec` and `1ecdafc8` | Nothing: each was clean, with nothing untracked or ignored and no stash. |
| `zeoapp-newsroom-mock-source-20260919` | A clone of the local `zeonewsroom-connected-20260918`, whose remote is `rodriveracom/zeonewsroom`, on a detached HEAD at `1d7b3e99`, the newsroom contract pin zeoapp uses | Nothing: all 21 of its commits are on GitHub `rodriveracom/zeonewsroom`, with both heads ancestors of its `main`. |
| `zeoapp-extraction-artifacts-20260918` | 42 plain files: 7 git bundles, PR bodies and check JSON, credential-discovery notes and Linux-enrollment receipts | **27 files.** 8 others were already byte-identical in the records repo, and the 7 bundles hold only commits on `main`. |

**The tags stay off gold.** They aren't on `rodriveracom/zeoapp`, and R-36l says no automated identity tags gold. So they are preserved as text, not pushed. If the operator wants any of them on the repo, that is his act.

**"Integrate them into your worktree":** there was nothing to integrate. No commit or file in these folders is missing from zeoapp's `main` or from the records.

## 2. The credential check on the copied artifacts

The artifacts include `credential-discovery-20260919/`, and two of its files were mode 0600. Before copying, I checked them without printing any value. The details are in `extraction-artifacts-credential-check.txt`:
- **No known token formats:** zero hits for `gh*_`, `github_pat_`, private-key headers, AWS keys, Slack tokens, `sk-` keys or JWTs.
- **Credential words only in prose.** "token", "secret" and similar words appear only in prose, and in one *path* naming where a token file lives, never with a value.
- **The two 0600 files hold no secret field.** Their keys are Woodpecker agents, pipelines, queue and identity, with no key holding a token or secret.
- **Every long opaque string is harmless:** a hex digest, a path or label, "at" run into a commit SHA, or a JSON `\n` run into a commit SHA.

**This did clear a denial.** Earlier in the session, the permission guard declined copying this folder (zeoapp#2 §4). The operator's authorization and this check are what cleared it. The copies are mode 644 in the private records repo.

## 3. Disposal, reversible

- **Preserved first.** The evidence was committed as `e23baac2` and **pushed** to `origin/records/zeoapp`, with the pre-push governance gate passing, before anything was moved.
- **Nothing was using the folders.** `lsof` and `tmux list-panes` showed no process or pane inside them.
- **Moved with `/usr/bin/trash`, not deleted:**
  - the 7 folders are in `/Volumes/AIPEMedia1/.Trashes/501`, on the same disk;
  - their 7 symlinks are in `~/.Trash`.
- **Reversible until the operator empties the Trash.** Finder's Put Back restores any of them.
- **What remains** under `/Volumes/AIPEMedia1/code/zeroemployeeorg` is `zeoapp` (untouched, clean) and `zeoapp-zeoapp` (`disposal-readback.txt`).

## 4. Self-correction: two wrong statements in ZEOAPP-SOW-02

1. **"43 files".** The inventory SOW-02 filed has **42** sha256 lines. I miscounted by hand.
2. **"on the internal disk".** `~/code/zeroemployeeorg/zeoapp-*` were **symlinks** into `/Volumes/AIPEMedia1/code/zeroemployeeorg/`, created 2026-09-22. The artifacts were on AIPEMedia1 all along.
   - `stat` without `-L` reported the symlink's own device, and I took that as the folder's.
   - The steward's ruling r1 §2.2 repeated this. What it rests on is corrected here.

SOW-02 is not edited; records are append-only. This SOW is the correction.

## 5. Also recorded here: reaching the build host

ZEOAPP-SOW-03 §3.2 relies on this (`pomar-host-access.txt`).
- `ssh rodbot@ENG-UK-0006` failed host-key verification, because matormini has no `known_hosts` entry under that name.
- The Tailscale address `100.125.183.112` is already trusted. Its stored ED25519 key `SHA256:Vi2z06vRQSu0u47ylhXqFRkWM6jW/ZfVDABqrMge88I` matches the key the host serves now.
- The stream uses that address and adds no new trust.
- Authentication has not been tried yet.

## 6. Resume pointer

- **Resting status:** `HELD` on the rulings ZEOAPP-SOW-03 asks for.
- **Next act:** the renderer spike on eng-uk-0006.
- **Channel audit:** the operator's authorization is quoted in ZEOAPP-SOW-03 §0.2. No decision exists only in chat.
